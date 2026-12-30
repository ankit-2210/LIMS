/*
 *  Copyright (c) 2000-2003 LabVantage Solutions, Inc.  All rights reserved.
 *
 *  No part of this work may be reproduced or distributed without the
 *  permission of LabVantage Solutions, Inc.
 *
 * 	If you are not authorized by LabVantage to utilize this
 * 	software and/or documentation, you must immediately discontinue any
 * 	further use or viewing of this software and documentation.
 * 	Violaters will be prosecuted to the fullest extent of the law by
 * 	LabVantage Solutions, Inc.
 *
 * 	Developed by LabVantage Solutions, Inc.
 * 	1160 US Highway 22 East
 * 	Bridgewater, NJ, 08807
 */
package com.labvantage.sapphire.admin.ddt;

import sapphire.SapphireException;
import sapphire.action.BaseSDCRules;
import sapphire.util.DataSet;
import sapphire.util.SDIData;
import sapphire.util.StringUtil;
import sapphire.xml.PropertyList;

import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * Description: This class defines the SDC rules for SDC "SampleType"
 * <p/>
 * SDC(s) accessed/modified: SampleType
 * <p/>
 *
 * @author Jitendra Rana
 * @version Copyright (c) 2000-2003 LabVantage Solutions, Inc.  All rights reserved.<br />
 *          <br />
 *          <br />$Author: chiranjits $
 *          <br />$Source: /extra/CVS/development/java/classes/com/labvantage/sapphire/admin/ddt/SampleType.java,v $
 *          <br />$Revision: 1.2 $
 *          <br />$Date: 2014/02/28 13:23:01 $
 *          <br />$State: Exp $
 *          <br />$Id: SampleType.java,v 1.2 2014/02/28 13:23:01 chiranjits Exp $
 */
public class
        SampleType
        extends BaseSDCRules {
    // CVS Tag
    public static String LABVANTAGE_CVS_ID = "$Revision: 1.2 $";

    public static final String COLUMN_PARENTSAMPLETYPEID = "parentsampletypeid";
    public static final String COLUMN_SUBTYPEFLAG = "subtypeflag";
    public static final String COLUMN_S_SAMPLETYPEID = "s_sampletypeid";


    /**
     * This method is called before the SDI is added
     *
     * @param sdiData
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            preAdd( SDIData sdiData,
                    PropertyList list )
            throws sapphire.SapphireException {
        DataSet primary = sdiData.getDataset( "primary" );
        validateAndSetSubType( primary );
    }

    /**
     * This method is called after the SDI is added
     *
     * @param sdiData
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            postAdd( SDIData sdiData,
                     PropertyList list )
            throws sapphire.SapphireException {

    }

    /**
     * This method is called before the SDI is edited
     *
     * @param sdiData
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            preEdit( SDIData sdiData,
                     PropertyList list )
            throws sapphire.SapphireException {
        DataSet primary = sdiData.getDataset( "primary" );
        validateAndSetSubType( primary );
    }

    /**
     * This method is called after the SDI is edited
     *
     * @param sdiData
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            postEdit( SDIData sdiData,
                      PropertyList list )
            throws sapphire.SapphireException {

    }

    /**
     * This method is called before the SDI is deleted
     *
     * @param string
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            preDelete( String string,
                       PropertyList list )
            throws sapphire.SapphireException {

    }

    /**
     * This method is called after the SDI is deleted
     *
     * @param rsetid
     * @param list
     * @throws sapphire.SapphireException
     */
    public void
            postDelete( String rsetid,
                        PropertyList list )
            throws sapphire.SapphireException {
        // removes mappings to LV_PrepType from s_preptypesampletypemap table
        String keyid1 = list.getProperty( "keyid1" );
        if ( keyid1.length() > 0 ) {
            String key = StringUtil.replaceAll( keyid1, ";" , "','" );
            StringBuffer sql = new StringBuffer();
            sql.append( "delete from s_preptypesampletypemap" );
            sql.append( " where ( sourcesampletypeid in ( '" ).append( key ).append( "' ) or destsampletypeid in ( '" ).append( key ).append( "' ) )" );
            database.executeSQL( sql.toString() );
        }
    }

    private void validateAndSetSubType( DataSet primary ) throws SapphireException {
        try {
            PreparedStatement subTypeStatement = database.prepareStatement( "subtypes",
                    "SELECT s_sampletypeid FROM s_sampletype WHERE " + COLUMN_PARENTSAMPLETYPEID + " = ?" );

            PreparedStatement isSubTypeStatement = database.prepareStatement( "issubtype",
                    "SELECT " + COLUMN_SUBTYPEFLAG + " FROM s_sampletype WHERE " + COLUMN_S_SAMPLETYPEID + " = ?" );
            for ( int i = 0; i < primary.size(); i++ ) {
                String parentSampleTypeId = primary.getValue( i, COLUMN_PARENTSAMPLETYPEID, "" );
                String sampleTypeId = primary.getValue( i, COLUMN_S_SAMPLETYPEID, "" );
                if ( parentSampleTypeId.equals( sampleTypeId ) ) {    // subtypeid and parentsubtypeid cannot be same.
                    throw new SapphireException( getTranslationProcessor().translate( "Parent Sample Type ID cannot be same as Sample Type ID" ) );
                }
                if ( parentSampleTypeId.length() > 0 ) {
                    isSubTypeStatement.setString( 1, parentSampleTypeId );
                    DataSet subTypeFlag = new DataSet( isSubTypeStatement.executeQuery() );
                    if ( subTypeFlag.getRowCount() > 0 && subTypeFlag.getValue( 0, COLUMN_SUBTYPEFLAG, "N" ).equals( "Y" ) ) {
                        // The parentsampletype choosen is acually defined as a subtype. a subtype cannot be a parent of another subtype.
                        throw new SapphireException( getTranslationProcessor().translate(
                                "Select a Parent SampleType which is not a SubType. Following Parent SampleType is defined as SubType" ) + " : "+  parentSampleTypeId );
                    }

                    //Now check whether sample is permitted to mark as subtype. It may already have child types assigned.
                    subTypeStatement.setString( 1, sampleTypeId );
                    DataSet subTypes = new DataSet( subTypeStatement.executeQuery() );

                    if ( subTypes.getRowCount() > 0 ) {
                        // Cannot make this sampletype a subtype since it has already subtypes defined.
                        throw new SapphireException( getTranslationProcessor().translate(
                                "Cannot set this SampleType as SubType as it is defined as Parent SampleType of the following SubTypes" ) + " : "+ subTypes.getColumnValues( "s_sampletypeid", ", " ) );
                    }

                    primary.setString( i, COLUMN_SUBTYPEFLAG, "Y" );
                }
                else {
                    // this is a parent sampletype.
                    primary.setString( i, COLUMN_SUBTYPEFLAG, "N" );
                }
            }

            isSubTypeStatement.close();
            subTypeStatement.close();
        }
        catch ( SQLException e ) {
            logger.error( "Failed to retrieve data from s_sampletype", e );
        }
    }
}
