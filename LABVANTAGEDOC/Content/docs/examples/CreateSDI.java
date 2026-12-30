/**
 * Example: CreateSDI Schedule Task
 * Copyright 2005 LabVantage Solutions, Inc.
 */

package com.labvantage.sapphire.scheduler;

import com.labvantage.sapphire.stability.task.GridTask;
import sapphire.accessor.ActionException;
import sapphire.accessor.ActionProcessor;
import sapphire.xml.PropertyList;
import sapphire.xml.PropertyListCollection;

import java.text.SimpleDateFormat;
import java.util.HashMap;

public class CreateSDI extends sapphire.action.BaseScheduleTask {
	SimpleDateFormat sdf = new SimpleDateFormat();
	public static String LOG_NAME = "CreateSDI";

	public void execute() {
        long start = System.currentTimeMillis();
        HashMap props = new HashMap();
        String sdcid = scheduleProperties.getProperty( "sdcid" );
        props.put( "sdcid", sdcid );
        //handle single key SDIs for now
        props.put( "keyid1", "(auto)" );

        PropertyList template = scheduleProperties.getPropertyList( "template" );
        if ( template.getProperty( "templateid" ).length() > 0 ) props.put( "templateid", template.getProperty( "templateid" ) );
        if ( "Y".equals( template.getProperty( "excludedataset" ) ) ) {
            props.put( "Excludedataset", "Y" );
            props.put( "Excludedatalimit", "Y" );
            props.put( "Excludedataitem", "Y" );
            props.put( "Excludedataset", "Y" );
            props.put( "Excludedataapproval", "Y" );
        }
        if ( "Y".equals( template.getProperty( "excludeworkflow" ) ) ) props.put( "Excludeworkflow", "Y" );
        if ( "Y".equals( template.getProperty( "excludeworkitem" ) ) ) props.put( "Excludeworkitem", "Y" );
        if ( "N".equals( template.getProperty( "applyworkitem" ) ) ) props.put( "applyworkitem", "N" );
        if ( "Y".equals( template.getProperty( "excludespec" ) ) ) props.put( "Excludespec", "Y" );

        String copiesStr = scheduleProperties.getProperty( "copies" );
        int copies = 1;
        if ( copiesStr.length() > 0 ) {
            try {
                copies = Integer.parseInt( copiesStr );
            }
            catch ( NumberFormatException nfe ) {
                copiesStr = "1";
            }
        }
        else
            copiesStr = "1";

        int events = 1;
        if ( scheduleEvents != null ) {
            java.util.ArrayList columnidlist = new java.util.ArrayList();
            java.util.HashMap valuemap = new java.util.HashMap();
            events = scheduleEvents.size();
            logTrace( "Event List:" + scheduleEvents.toString() );
            logTrace( "Processing " + events + " Events with properties:" + scheduleProperties.toString() );
            PropertyListCollection columns = scheduleProperties.getCollection( "columnvalues" );
            if ( columns != null && columns.size() > 0 ) { //populate custom columns
                for ( int i = 0; i < events; i++ ) { //event generated
                    //props.put( "copies", ( "" + events ) );
                    ScheduleEvent event = (ScheduleEvent)scheduleEvents.get( i );
                    for ( int copy = 0; copy < copies; copy++ ) {
                        for ( int col = 0; col < columns.size(); col++ ) {
                            String colid = columns.getPropertyList( col ).getProperty( "columnid" );
                            String valuefrom = columns.getPropertyList( col ).getProperty( "valuefrom" );
                            String value = columns.getPropertyList( col ).getProperty( "value" );
                            String overridetemplate = columns.getPropertyList( col ).getProperty( "overridetemplate" );
                            if ( template.getProperty( "templateid" ).length() == 0 || overridetemplate.length() == 0 || "Y".equals( overridetemplate ) ) {
                                if ( i == 0 && copy == 0 ) {
                                    columnidlist.add( colid );
                                    valuemap.put( colid, new StringBuffer() );
                                }
                                String tempvalue = "";
                                if ( valuefrom.length() > 0 ) {
                                    tempvalue = getTokenValue( valuefrom, event );
                                }
                                else {
                                    //replace tokens here
                                    tempvalue = replaceTokens( value, event );
                                }
                                ( (StringBuffer)valuemap.get( colid ) ).append( ";" + tempvalue );
                            }
                        }
                    }
                }
            }
            if ( columnidlist.size() > 0 && ( (StringBuffer)valuemap.get( columnidlist.get( 0 ) ) ).length() > 0 ) {
                for ( int col = 0; col < columnidlist.size(); col++ ) {
                    String colid = (String)columnidlist.get( col );
                    props.put( colid, ( (StringBuffer)valuemap.get( colid ) ).substring( 1 ).toString() );
                }
            }
            props.put( "copies", "" + ( copies * events ) );
        }
        else { //execute now need to query planitem table to get source info
            //getQueryProcessor().getSqlDataSet( "select linkkeyid1 from scheduleplanitem where scheduleplanid='' and scheduleplanversionid='' and scheduleplanitemid=''").getString( 0, "linkkeyid1" );
            props.put( "copies", copiesStr );
        }

        try {
            ActionProcessor ap = getActionProcessor();
            ap.processAction( "AddSDI", "1", props );
            //System.out.println( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddSDI. Took " + ( System.currentTimeMillis() - start ) + "ms" );

            String newkeyid1 = (String)props.get( "newkeyid1" );
            //handle dataset and dataitem
            HashMap datasetProps = new HashMap();
            datasetProps.put( "sdcid", sdcid );
            datasetProps.put( "keyid1", newkeyid1 );

            PropertyListCollection datasets = scheduleProperties.getCollection( "DataSets" );
            StringBuffer paramlistid = new StringBuffer();
            StringBuffer paramlistversionid = new StringBuffer();
            StringBuffer variantid = new StringBuffer();
            StringBuffer param = new StringBuffer();

            for ( int i = 0; i < datasets.size(); i++ ) {
                if ( datasets.getPropertyList( i ).getProperty( "dataset" ).length() > 0 ) {
                    String paramlistprops = datasets.getPropertyList( i ).getProperty( "dataset" );
                    String paramliststr = paramlistprops;
                    String params = "";
                    if ( paramlistprops.indexOf( "[" ) > 0 ) {
                        paramliststr = paramlistprops.substring( 0, paramlistprops.indexOf( "[" ) );
                        params = paramlistprops.substring( paramlistprops.indexOf( "[" ) ).trim();
                    }

                    String[] paramlist = paramliststr.split( ";" );
                    if ( i == 0 ) {
                        paramlistid.append( paramlist[0] );
                        paramlistversionid.append( paramlist[1] );
                        variantid.append( paramlist[2] );
                        param.append( params );
                    }
                    else {
                        paramlistid.append( ";" + paramlist[0] );
                        paramlistversionid.append( ";" + paramlist[1] );
                        variantid.append( ";" + paramlist[2] );
                        param.append( ";" + params );
                    }
                }
            }
            if ( paramlistid.length() > 0 ) {
                datasetProps.put( "paramlistid", paramlistid.toString() );
                datasetProps.put( "paramlistversionid", paramlistversionid.toString() );
                datasetProps.put( "variantid", variantid.toString() );
                datasetProps.put( "param", param.toString() );

                ap.processAction( "AddDataSet", "1", datasetProps );
                logTrace( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddDataSet. Took " + ( System.currentTimeMillis() - start ) + "ms" );
            }
            //handle workflow
            PropertyListCollection workflows = scheduleProperties.getCollection( "Workflows" );
            if ( workflows.size() > 0 ) {
                HashMap workflowProps = new HashMap();
                //String [] keyid1s = newkeyid1.split( ";" );
                //StringBuffer keyid1str = new StringBuffer();
                StringBuffer workflowids = new StringBuffer();
                StringBuffer workflowversionids = new StringBuffer();
                StringBuffer workflowinstances = new StringBuffer();

                for ( int w = 0; w < workflows.size(); w++ ) {
                    if ( workflows.getPropertyList( w ).getProperty( "workflowid" ).length() > 2 ) {
                        String[] workflow = sapphire.util.StringUtil.split( workflows.getPropertyList( w ).getProperty( "workflowid" ), "|" );
                        if ( workflow.length == 2 ) {
                            workflowids.append( ";" + workflow[0] );
                            workflowversionids.append( ";" + workflow[1] );
                            workflowinstances.append( ";1" );
                        }
                        else
                            this.logTrace( "Error: Wrong workflow key format." + workflows.getPropertyList( w ).getProperty( "workflowid" ) );
                    }
                }

                if ( workflowids.length() > 1 ) {
                    workflowProps.put( "sdcid", sdcid );
                    workflowProps.put( "keyid1", newkeyid1 );
                    workflowProps.put( "workflowid", workflowids.substring( 1 ) );
                    workflowProps.put( "workflowversionId", workflowversionids.substring( 1 ) );
                    workflowProps.put( "workflowinstance", workflowinstances.substring( 1 ) );
                    ap.processAction( "AddSDIWorkflow", "1", workflowProps );
                    logTrace( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddWorkFlow. Took " + ( System.currentTimeMillis() - start ) + "ms" );
                }
            }
            //handle workitems
            PropertyListCollection workitems = scheduleProperties.getCollection( "WorkItems" );
            if ( workitems.size() > 0 ) {
                HashMap workitemProps = new HashMap();
                StringBuffer workitemids = new StringBuffer();
                StringBuffer applyworkitems = new StringBuffer();

                for ( int w = 0; w < workitems.size(); w++ ) {
                    if ( workitems.getPropertyList( w ).getProperty( "workitemid" ).length() > 0 ) {
                        workitemids.append( ";" + workitems.getPropertyList( w ).getProperty( "workitemid" ) );
                        applyworkitems.append( ";" + workitems.getPropertyList( w ).getProperty( "applyworkitem" ) );
                    }
                }

                if ( workitemids.length() > 1 ) {
                    workitemProps.put( "sdcid", sdcid );
                    workitemProps.put( "keyid1", newkeyid1 );
                    workitemProps.put( "workitemid", workitemids.substring( 1 ) );
                    workitemProps.put( "applyworkitem", applyworkitems.substring( 1 ) );
                    ap.processAction( "AddSDIWorkItem", "1", workitemProps );
                    logTrace( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddSDIWorkItem. Took " + ( System.currentTimeMillis() - start ) + "ms" );
                }
            }

            //handle specs
            PropertyListCollection specs = scheduleProperties.getCollection( "Specs" );
            if ( specs.size() > 0 ) {
                HashMap specProps = new HashMap();
                //String [] keyid1s = newkeyid1.split( ";" );
                //StringBuffer keyid1str = new StringBuffer();
                StringBuffer specids = new StringBuffer();
                StringBuffer specversionids = new StringBuffer();

                for ( int w = 0; w < specs.size(); w++ ) {
                    if ( specs.getPropertyList( w ).getProperty( "specid" ).length() > 0 ) {
                        String[] spec = sapphire.util.StringUtil.split( specs.getPropertyList( w ).getProperty( "specid" ), "|" );
                        specids.append( ";" + spec[0] );
                        specversionids.append( ";" + spec[1] );
                    }
                }
                if ( specids.length() > 1 ) {
                    specProps.put( "sdcid", sdcid );
                    specProps.put( "keyid1", newkeyid1 );
                    specProps.put( "specid", specids.substring( 1 ) );
                    specProps.put( "specversionid", specversionids.substring( 1 ) );
                    ap.processAction( "AddSDISpec", "1", specProps );
                    logTrace( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddSDISpec. Took " + ( System.currentTimeMillis() - start ) + "ms" );
                }
            }

        }
        catch ( ActionException ae ) {
            ae.printStackTrace();
            throw new java.lang.RuntimeException( ae );
        }
        logTrace( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done Task. Took " + ( System.currentTimeMillis() - start ) + "ms" );
    }

	private String replaceTokens( String value, ScheduleEvent event ) {
		if ( value.indexOf( "[" ) >= 0 ) {
			String[] tokens = sapphire.util.StringUtil.getTokens( value );
			for ( int i = 0; i < tokens.length; i++ ) {
				value = sapphire.util.StringUtil.replaceAll( value, "[" + tokens[i] + "]", getTokenValue( tokens[i], event ) );
			}
		}
		return value;
	}

	private String getTokenValue( String valuefrom, ScheduleEvent event ) {
		String tempvalue = "";
		if ( "Event Date".equals( valuefrom ) )
			tempvalue = sdf.format( event.getEventDt().getTime() );
		else if ( "Source Keyid1".equals( valuefrom ) )
			tempvalue = event.getLinkKeyid1();
		else if ( "Source Keyid2".equals( valuefrom ) )
			tempvalue = event.getLinkKeyid2();
		else if ( "Source Keyid3".equals( valuefrom ) )
			tempvalue = event.getLinkKeyid3();
		else if ( "Source Sdcid".equals( valuefrom ) )
			tempvalue = event.getLinkSdcid();
		else if ( "Plan Id".equals( valuefrom ) )
			tempvalue = event.getSchedulePlanid();
		//else if ( "Plan Version Id".equals( valuefrom ) ) tempvalue = event.getSchedulePlanversionid();
		else if ( "Plan Item Id".equals( valuefrom ) ) tempvalue = event.getSchedulePlanitemid();
		return tempvalue;
	}
}
