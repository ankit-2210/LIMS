/**
 * Example: GenericPullSample Task
 * Copyright 2005 LabVantage Solutions, Inc.
 */

package com.labvantage.opal.actions.tasks;

import com.labvantage.sapphire.scheduler.BaseScheduleTask;
import com.labvantage.sapphire.scheduler.ScheduleEvent;
import com.labvantage.sapphire.stability.PlanItem;
import com.labvantage.sapphire.stability.ScheduleGrid;
import com.labvantage.sapphire.stability.task.GridTask;
import com.labvantage.sapphire.stability.task.GridTaskStatus;
import com.labvantage.sapphire.stability.task.PullAmount;
import sapphire.accessor.ActionProcessor;
import sapphire.accessor.QueryProcessor;
import sapphire.util.DataSet;
import sapphire.util.StringUtil;
import sapphire.xml.PropertyList;
import sapphire.xml.PropertyListCollection;

import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Iterator;

public class GenericPullSample extends BaseScheduleTask implements GridTask, GridTaskStatus, PullAmount {
	private DataSet allSamples;
	private DataSet allWorkorders;

	private static final String SUMMARY = "Summary";
	private static final String TESTINFO = "Tests only";
	private static final String PULLAMOUNTS = "Pull Amounts";
	private static final String FULL = "Amounts & Tests";
	private static final String WORKORDER = "Workorder Info";

	SimpleDateFormat sdf = new SimpleDateFormat();
	public static String LOG_NAME = "GenericPullSample";
	private int copies = 1;
	private String quantity = "";
	private String units = "";
	private String studyid = "";
    private String productid = "";
    private String controlsubstanceflag = "";
    private String cocrequiredflag = "";
    private String batchid = "";
	private String condition = "";
	private String timerule = "";

	public void execute() {
		logTrace( "Start GenericPullSample Task" );
		try {
			long start = System.currentTimeMillis();
			HashMap props = new HashMap();
			String sdcid = "Sample";
			props.put( "sdcid", sdcid );
			//handle single key SDIs for now
			props.put( "keyid1", "(auto)" );

			PropertyList createsdi = scheduleProperties.getPropertyList( "createsdi" );
			if ( createsdi.getProperty( "templateid" ).length() > 0 ) props.put( "templateid", createsdi.getProperty( "templateid" ) );

			String copiesStr = createsdi.getProperty( "copies" );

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
				HashMap valuemap = new HashMap();
				events = scheduleEvents.size();
				logTrace( "Event List:" + scheduleEvents.toString() );
				logTrace( "Processing " + events + " Events with properties:" + scheduleProperties.toString() );
				PropertyListCollection columns = createsdi.getCollection( "columnvalues" );
				QueryProcessor qp = getQueryProcessor();

                boolean isOracle = getConnectionProcessor().isOra();
				for ( int i = 0; i < events; i++ ) { //event generated
					//props.put( "copies", ( "" + events ) );
					ScheduleEvent event = (ScheduleEvent)scheduleEvents.get( i );
					String scheduleplanid = event.getSchedulePlanid();
					String scheduleplanitemid = event.getSchedulePlanitemid();

					if ( condition.length() == 0 ) {
						String sql = "SELECT sc.conditionlabel, sc.scheduleconditionid, sr.schedulerulelabel, sr.schedulerule from scheduletimerule sr, schedulecondition sc, scheduleplanitem si " +
								"where si.scheduleplanid='" + scheduleplanid + "' AND si.scheduleplanitemid='" + scheduleplanitemid + "' AND sc.scheduleplanid = si.scheduleplanid AND sr.scheduleplanid = si.scheduleplanid " +
								"AND sc.scheduleconditionid = si.scheduleconditionid " +
								"AND sr.scheduletimeruleid = si.scheduletimeruleid";

						DataSet ds = qp.getSqlDataSet( sql );
						if ( ds.getRowCount() > 0 ) {
							condition = ds.getString( 0, "conditionlabel", "" );
							timerule = ds.getString( 0, "schedulerulelabel" ) != null ? ds.getString( 0, "schedulerulelabel" ) : ds.getString( 0, "schedulerule", "" );
						}
					}

					if ( studyid.length() == 0 ) {
						DataSet ds = qp.getSqlDataSet( "SELECT studyid, study.s_productid, controlsubstanceflag, cocrequiredflag, s_batchid from study, s_product where " + ( isOracle ? "study.s_productid = s_product.s_productid(+)" : "study.s_productid *= s_product.s_productid" ) + " and studyid in ( SELECT studyid from scheduleplan sp, study_scheduleplan ss where sp.scheduleplanid='" + scheduleplanid + "' AND sp.scheduleplanid=ss.scheduleplanid )" );
						if ( ds.getRowCount() > 0 ) {
                            studyid = ds.getString( 0, "studyid" );
                            productid = ds.getString( 0, "s_productid", "" );
                            controlsubstanceflag = ds.getString( 0, "controlsubstanceflag", "" );
                            cocrequiredflag = ds.getString( 0, "cocrequiredflag", "" );
                            batchid = ds.getString( 0, "s_batchid", "" );
                        }
					}

					for ( int copy = 0; copy < copies; copy++ ) {
						if ( columns != null && columns.size() > 0 ) { //populate custom columns
							for ( int col = 0; col < columns.size(); col++ ) {
								String colid = columns.getPropertyList( col ).getProperty( "columnid" );
								String valuefrom = columns.getPropertyList( col ).getProperty( "valuefrom" );
								String value = columns.getPropertyList( col ).getProperty( "value" );
								String overridetemplate = columns.getPropertyList( col ).getProperty( "overridetemplate" );
								if ( createsdi.getProperty( "templateid" ).length() == 0 || overridetemplate.length() == 0 || "Y".equals( overridetemplate ) ) {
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

						DataSet columnsDS = getSDCProcessor().getColumnData( "Sample" );
						for ( int col = 0; col < columnsDS.getRowCount(); col++ ) { //populate standard columns
							String colid = columnsDS.getString( col, "columnid" );
							String value = "";
							if ( colid.equals( "conditionlabel" ) )
								value = condition;
							else if ( colid.equals( "schedulerulelabel" ) )
								value = timerule;
							else if ( colid.equals( "eventplan" ) )
								value = scheduleplanid;
							else if ( colid.equals( "eventplanitem" ) )
								value = scheduleplanitemid;
							else if ( colid.equals( "eventdt" ) )
								value = sdf.format( event.getEventDt().getTime() );
							else if ( colid.equals( "studyid" ) )
								value = studyid;
							else if ( colid.equals( "productid" ) )
								value = productid;
							else if ( colid.equals( "controlsubstanceflag" ) )
								value = controlsubstanceflag;
                            else if ( colid.equals( "cocrequiredflag" ) )
								value = cocrequiredflag;
                            else if ( colid.equals( "batchid" ) )
								value = batchid;
							else
								value = scheduleProperties.getProperty( colid );
							if ( value != null && value.length() > 0 ) {
								if ( valuemap.get( colid ) == null )
									valuemap.put( colid, new StringBuffer( value ) );
								else
									( (StringBuffer)valuemap.get( colid ) ).append( ";" + value );
							}
						}
					}
				}
				//loop through valuemap
				java.util.Set keySet = valuemap.keySet();
				if ( keySet.size() > 0 ) {
					java.util.Iterator itr = keySet.iterator();
					while ( itr.hasNext() ) {
						String colid = (String)itr.next();
						String value = ( (StringBuffer)valuemap.get( colid ) ).indexOf( ";" ) == 0 ? ( (StringBuffer)valuemap.get( colid ) ).substring( 1 ).toString() : ( (StringBuffer)valuemap.get( colid ) ).toString();
						props.put( colid, value );
					}
				}
				props.put( "copies", "" + ( copies * events ) );
			}
			else {
				props.put( "copies", copiesStr );
			}

			try {
				ActionProcessor ap = getActionProcessor();
				ap.processAction( "AddSDI", "1", props );
				//System.out.println( "$$$$$$$$$$$$$$$$$$$$$$$$$$Done AddSDI. Took " + ( System.currentTimeMillis() - start ) + "ms" );

				String newkeyid1 = (String)props.get( "newkeyid1" );
				//handle dataset and dataitem
				//handle workitems
				PropertyListCollection workitems = createsdi.getCollection( "WorkItems" );
				if ( workitems != null && workitems.size() > 0 ) {
					HashMap workitemProps = new HashMap();
					StringBuffer workitemids = new StringBuffer();
					StringBuffer applyworkitems = new StringBuffer();

					for ( int w = 0; w < workitems.size(); w++ ) {
						if ( workitems.getPropertyList( w ).getProperty( "workitemid" ).length() > 0 ) {
							workitemids.append( ";" + workitems.getPropertyList( w ).getProperty( "workitemid" ) );
							applyworkitems.append( ";Y" );// + workitems.getPropertyList( w ).getProperty( "applyworkitem" ) );
						}
					}

					if ( workitemids.length() > 1 ) {
						workitemProps.put( "sdcid", sdcid );
						workitemProps.put( "keyid1", newkeyid1 );
						workitemProps.put( "workitemid", workitemids.substring( 1 ) );
						workitemProps.put( "applyworkitem", applyworkitems.substring( 1 ) );
						ap.processAction( "AddSDIWorkItem", "1", workitemProps );
						logTrace( "Done AddSDIWorkItem. Took " + ( System.currentTimeMillis() - start ) + "ms" );
					}
				}
				//handle specs
				PropertyListCollection specs = createsdi.getCollection( "Specs" );
				if ( specs != null && specs.size() > 0 ) {
					HashMap specProps = new HashMap();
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
						logTrace( "Done AddSDISpec. Took " + ( System.currentTimeMillis() - start ) + "ms" );
					}
				}
				//populating generating workorder and populating workorderproperties
				PropertyList workorder = scheduleProperties.getPropertyList( "workorder" );
				PropertyList pullamount = scheduleProperties.getPropertyList( "pullamount" );
				quantity = pullamount.getProperty( "quantity" );
				units = pullamount.getProperty( "units" );

				if ( "Y".equals( workorder.getProperty( "create" ) ) ) {
					HashMap woprops = new HashMap();
					woprops.put( "sdcid", "WorkOrderSDC" );
					woprops.put( "copies", "" + events );
					woprops.put( "eventplan", this.schedulePlanidList );
					woprops.put( "eventplanitem", this.schedulePlanitemidList );
					woprops.put( "duedt", this.eventDateList );
					String messagetext = workorder.getProperty( "message" );
					if ( messagetext.length() == 0 ) {
						messagetext = "Pull " + quantity + " " + units + " for " + copies + " sample" + ( copies == 1 ? "" : "s" ) + ".";
					}
					else {
						messagetext = replaceTokens( messagetext, (ScheduleEvent)scheduleEvents.get( 0 ) );
					}
					woprops.put( "messagetext", messagetext );
					woprops.put( "assignedto", workorder.getProperty( "assignto" ) );
					woprops.put( "workorderlabel", "Pull" );
					woprops.put( "workordertype", "Pull" );
					woprops.put( "workorderstatus", "Pending" );
					woprops.put( "scheduleplanid", this.schedulePlanidList );
					woprops.put( "scheduleplanitemid", this.schedulePlanitemidList );
					woprops.put( "studyid", studyid );

					ap.processAction( "AddSDI", "1", woprops );

					//populate workorderproperty
					String[] workorderids = StringUtil.split( (String)woprops.get( "newkeyid1" ), ";" );
					String[] propertyids = {"quantity", "units", "copies"};
					String[] propertyvalues = {quantity, units, "" + copies};
					java.sql.PreparedStatement insert = database.prepareStatement( "insert into workorderproperty values ( ?, ?, ? )" );
					for ( int i = 0; i < workorderids.length; i++ ) { //event generated
						insert.setString( 1, workorderids[i] );
						for ( int j = 0; j < propertyids.length; j++ ) {
							insert.setString( 2, propertyids[j] );
							insert.setString( 3, propertyvalues[j] );
							insert.execute();
						}
					}
					logTrace( "Done Create WorkOrder. Took " + ( System.currentTimeMillis() - start ) + "ms" );
				}
			}
			catch ( Exception ae ) {
				ae.printStackTrace();
				throw new RuntimeException( ae );
			}
			logTrace( "End GenricPullSample Task. Took " + ( System.currentTimeMillis() - start ) + "ms" );
		}
		catch ( Exception e ) {
			e.printStackTrace();
			throw new RuntimeException( e );
		}
	}

	private String replaceTokens( String value, ScheduleEvent event ) {
		if ( value.indexOf( "[" ) >= 0 ) {
			String[] tokens = StringUtil.getTokens( value );
			for ( int i = 0; i < tokens.length; i++ ) {
				value = StringUtil.replaceAll( value, "[" + tokens[i] + "]", getTokenValue( tokens[i], event ) );
			}
		}
		return value;
	}

	private String getTokenValue( String valuefrom, ScheduleEvent event ) {
		String tempvalue = "";
		if ( "Event Date".equals( valuefrom ) )
			tempvalue = sdf.format( event.getEventDt().getTime() );
		else if ( "Plan Id".equals( valuefrom ) )
			tempvalue = event.getSchedulePlanid();
		else if ( "Plan Item Id".equals( valuefrom ) )
			tempvalue = event.getSchedulePlanitemid();
		else if ( "Quantity".equals( valuefrom ) )
			tempvalue = quantity;
		else if ( "Units".equals( valuefrom ) )
			tempvalue = units;
		else if ( "How Many".equals( valuefrom ) ) tempvalue = "" + copies;
		return tempvalue;
	}

	public String[] getDetailLevels() {
		return new String[]{SUMMARY, TESTINFO, PULLAMOUNTS, FULL, WORKORDER};
	};

	public String getColor() {
		return "gold";
	}

	public String gettitle() {
		return "Pull Sample";
	}

	public String getSummaryHTML( PropertyList propertyList, String detailLevel ) {
		StringBuffer displayValue = new StringBuffer();

		if ( detailLevel.equals( SUMMARY ) || detailLevel.equals( "" ) ) {
			displayValue.append( getSummary( propertyList ) ).append( "<br />" );
		}
		else if ( detailLevel.equals( TESTINFO ) ) {
			getTests( propertyList, displayValue );
		}
		else if ( detailLevel.equals( PULLAMOUNTS ) ) {
			getPullAmounts( propertyList, displayValue );
		}
		else if ( detailLevel.equals( FULL ) ) {
			displayValue.append( getSummary( propertyList ) ).append( "<br />" );
			getPullAmounts( propertyList, displayValue );
			getTests( propertyList, displayValue );
		}
		else if ( detailLevel.equals( WORKORDER ) ) {
			getWorkorder( propertyList, displayValue );
		}

		return displayValue.toString();
	}

	public String getSummaryText( PropertyList propertyList, String detailLevel ) {
		PropertyList pullamount = propertyList.getPropertyList( "pullamount" );
		StringBuffer displayValue = new StringBuffer();

		String quantity = pullamount.getProperty( "quantity" );

		if ( quantity.length() > 0 ) {
			displayValue.append( "Pull " + quantity );

			String units = pullamount.getProperty( "units" );
			if ( units.length() > 0 ) {
				displayValue.append( " " + units );
			}
		}
		else {
			displayValue.append( "No amount defined" );
		}

		displayValue.append( " for " ).append( getSummary( propertyList ) );

		PropertyList workorder = propertyList.getPropertyList( "workorder" );
		String message = workorder.getProperty( "message" );
		if ( message.length() > 0 ) displayValue.append( "\nInstructions: " + message );

		return displayValue.toString();
	}

	public double getQuantity( PlanItem planItem ) {
		PropertyList pullamount = planItem.propertyList.getPropertyList( "pullamount" );
		String quantity = pullamount.getProperty( "quantity" );

		double d = 0;
		try {
			d = Double.parseDouble( quantity );
		}
		catch ( NumberFormatException ignore ) {
		}

		return d;
	}

	public String getUnits( PlanItem planItem ) {
		PropertyList pullamount = planItem.propertyList.getPropertyList( "pullamount" );

		return pullamount.getProperty( "units" );
	}

	private StringBuffer getSummary( PropertyList propertyList ) {
		StringBuffer output = new StringBuffer();
		PropertyList createsdi = propertyList.getPropertyList( "createsdi" );
		String copies = createsdi.getProperty( "copies" );
		String templateid = createsdi.getProperty( "templateid" );

		if ( copies.length() == 0 ) copies = "0";
		output.append( copies + " " );
		if ( templateid.length() > 0 ) output.append( templateid + " " );

		output.append( "Sample" );
		if ( !copies.equals( "1" ) ) output.append( "s" );

		return output;
	}

	private void getTests( PropertyList propertyList, StringBuffer displayValue ) {
		PropertyList createsdi = propertyList.getPropertyList( "createsdi" );
		PropertyListCollection datasets = createsdi.getCollection( "WorkItems" );
		if ( datasets == null ) {
			displayValue.append( "No tests defined<br />" );
		}
		else {
			for ( Iterator iterator = datasets.iterator(); iterator.hasNext(); ) {
				PropertyList workitem = (PropertyList)iterator.next();
				String workitemid = workitem.getProperty( "workitemid" );
				displayValue.append( workitemid + "<br />" );
			}
		}
	}

	private void getPullAmounts( PropertyList propertyList, StringBuffer displayValue ) {
		PropertyList pullamount = propertyList.getPropertyList( "pullamount" );
		String quantity = pullamount.getProperty( "quantity" );
		String units = pullamount.getProperty( "units" );

		if ( quantity.length() > 0 ) {
			displayValue.append( quantity ).append( units );
		}
		else {
			displayValue.append( "<span style='color:red'>Not Defined</span>" );
		}
		displayValue.append( "<br />" );
	}

	private void getWorkorder( PropertyList propertyList, StringBuffer displayValue ) {
		PropertyList workorder = propertyList.getPropertyList( "workorder" );
		if ( workorder.getProperty( "create" ).equals( "Y" ) ) {
			String assignTo = workorder.getProperty( "assignto" );
			String daysEarly = workorder.getProperty( "daysearly" );
			String message = workorder.getProperty( "message" );
			displayValue.append( message.length() > 0 ? message : "No message" );
			if ( assignTo.length() > 0 ) displayValue.append( "<br />Assign To: " + assignTo );
			if ( daysEarly.length() > 0 && !daysEarly.equals( "0" ) ) displayValue.append( "<br />" + daysEarly + " day" + ( !daysEarly.equals( "1" ) ? "s" : "" ) + " early" );
		}
		else {
			displayValue.append( "Not Generated" );
		}
	}

	public void statusInit( ScheduleGrid grid, PropertyList propertyList ) {
		String sampleSQL = "SELECT s_sampleid, samplestatus, eventplan, eventplanitem FROM s_sample where eventplan = '" + grid.planid + "'";
		allSamples = grid.queryProcessor.getSqlDataSet( sampleSQL );

		String workorderSQL = "SELECT workorderid, workorderstatus, scheduleplanid, scheduleplanitemid FROM workorder where scheduleplanid = '" + grid.planid + "'";
		allWorkorders = grid.queryProcessor.getSqlDataSet( workorderSQL );
	}

	public String getStatusHTML( PlanItem planItem, String detailLevel ) {
		StringBuffer output = new StringBuffer();

		HashMap sampleFilter = new HashMap();
		sampleFilter.put( "eventplan", planItem.grid.planid );
		sampleFilter.put( "eventplanitem", planItem.planItemid );
		DataSet samples = allSamples.getFilteredDataSet( sampleFilter );
		if ( samples.size() > 0 ) {
			for ( int i = 0; i < samples.size(); i++ ) {
				String sampleid = samples.getValue( i, "s_sampleid" );
				String samplestatus = samples.getValue( i, "samplestatus" );
				output.append( "<img src='WEB-OPAL/pagetypes/stability/images/sample.gif'>&#160;<a target='taskdetails' href='rc?command=page&page=SampleGridStatus&keyid1=" + sampleid + "'>" + sampleid + "</a>&#160;(" + samplestatus + ")<br />" );
			}
		}

		HashMap workorderFilter = new HashMap();
		workorderFilter.put( "scheduleplanid", planItem.grid.planid );
		workorderFilter.put( "scheduleplanitemid", planItem.planItemid );

		DataSet workorder = allWorkorders.getFilteredDataSet( workorderFilter );
		if ( workorder.size() > 0 ) {
			for ( int i = 0; i < workorder.size(); i++ ) {
				String workorderid = workorder.getValue( i, "workorderid" );
				String workorderstatus = workorder.getValue( i, "workorderstatus" );
				output.append( "<img src='WEB-OPAL/pagetypes/stability/images/workorder.gif'>&#160;<a target='taskdetails' href='rc?command=page&page=WorkorderGridStatus&keyid1=" + workorderid + "'>" + workorder.getValue( i, "workorderid" ) + "</a>&#160;(" + workorderstatus + ")<br />" );
			}
		}

		return output.toString();
	}
}
