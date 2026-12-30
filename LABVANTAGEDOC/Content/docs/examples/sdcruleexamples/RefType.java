/*
 *  Copyright (c) 2000-2006 LabVantage Solutions, Inc.  All rights reserved.
 *
 *  No part of this work may be reproduced or distributed without the
 *  permission of LabVantage Solutions, Inc.
 *
 *  If you are not authorized by LabVantage to utilize this
 *  software and/or documentation, you must immediately discontinue any
 *  further use or viewing of this software and documentation.
 *  Violaters will be prosecuted to the fullest extent of the law by
 *  LabVantage Solutions, Inc.
 *
 *  Developed by LabVantage Solutions, Inc.
 *  1160 US Highway 22 East
 *  Bridgewater, NJ, 08807
 */
package com.labvantage.sapphire.admin.ddt;

import com.labvantage.sapphire.platform.Configuration;
import sapphire.action.BaseSDCRules;
import sapphire.xml.PropertyList;
import sapphire.SapphireException;
import sapphire.util.SDIData;
import sapphire.util.DataSet;
import com.labvantage.sapphire.services.ConfigService;
import com.labvantage.sapphire.services.SapphireConnection;

/**
 * Reference type business rules
 * - Core and system types cannot be deleted
 * - Core type values cannot be modified
 *
 * @author dkemp
 * @version $Author: dkemp $
 *          $Source: /extra/CVS/development/java/classes/com/labvantage/sapphire/admin/ddt/RefType.java,v $
 *          $Revision: 1.6 $
 *          $Date: 2013/02/27 13:53:37 $
 *          $State: Exp $
 *          $Id: RefType.java,v 1.6 2013/02/27 13:53:37 dkemp Exp $
 */
public class RefType extends BaseSDCRules {
    static final String LABVANTAGE_CVS_ID = "$Revision: 1.6 $";

    public void preAdd( SDIData sdiData, PropertyList actionProps ) throws SapphireException {
        String compcode = Configuration.getCompcode( connectionInfo.getDatabaseId() );
        String typeflag = Configuration.isDevmode( connectionInfo.getDatabaseId() ) ? "S" : "U";
        if ( compcode.length() > 0 ) {
            typeflag = "S";
        }

        DataSet primary = sdiData.getDataset( "primary" );
        for ( int i = 0; i < primary.size(); i++ ) {
            primary.setString( i, "typeflag", typeflag );
        }
    }

    public void preDelete( String rsetid, PropertyList actionProps ) throws SapphireException {
        if ( !Configuration.isDevmode( connectionInfo.getDatabaseId() ) && Configuration.getCompcode( connectionInfo.getDatabaseId() ).length() == 0 ) {
            checkCoreType( rsetid, "You cannot delete 'Core' or 'System' reference types", false );
        }

        String sdclinkCheck =
                "SELECT sdclink.sdcid, sdclink.reftypeid " +
                "FROM   sdclink, rsetitems " +
                "WHERE  rsetitems.rsetid = ? " +
                "AND    sdclink.reftypeid = rsetitems.keyid1 " +
                "ORDER BY 1";
        database.createPreparedResultSet( sdclinkCheck, new Object[] { rsetid } );
        StringBuffer sdclinkRefs = new StringBuffer();
        for ( int i = 0; i < 10 && database.getNext(); i++ ) {
            sdclinkRefs.append( "<br/>" ).append( database.getString( "sdcid" ) );
        }
        if ( sdclinkRefs.length() > 0 ) {
            boolean more = database.getNext();
            throwError( "RefTypeUsed", TYPE_VALIDATION, "Reftype(s) cannot be deleted because of " + ( more ? "at least" : "" ) + " the following SDC link references:" + sdclinkRefs + ( more ? "<br/>..." : "" ) );
        }

        String sdcdetaillinkCheck =
                "SELECT sdcdetaillink.sdcid, sdcdetaillink.reftypeid " +
                "FROM   sdcdetaillink, rsetitems " +
                "WHERE  rsetitems.rsetid = ? " +
                "AND    sdcdetaillink.reftypeid = rsetitems.keyid1 " +
                "ORDER BY 1";
        database.createPreparedResultSet( sdcdetaillinkCheck, new Object[] { rsetid } );
        StringBuffer sdcdetaillinkRefs = new StringBuffer();
        for ( int i = 0; i < 10 && database.getNext(); i++ ) {
            sdcdetaillinkRefs.append( "<br/>" ).append( database.getString( "sdcid" ) );
        }
        if ( sdcdetaillinkRefs.length() > 0 ) {
            boolean more = database.getNext();
            throwError( "RefTypeUsed", TYPE_VALIDATION, "Reftype(s) cannot be deleted because of " + ( more ? "at least" : "" ) + " the following SDC detail link references:" + sdcdetaillinkRefs + ( more ? "<br/>..." : "" ) );
        }

    }

    public boolean requiresEditDetailPrimary() {
        return true;
    }

    public void preAddDetail( SDIData sdiData, PropertyList actionProps ) throws SapphireException {
        if ( !Configuration.isDevmode( connectionInfo.getDatabaseId() ) ) {
            checkCoreType( sdiData );
        }
    }

    public void preEditDetail( SDIData sdiData, PropertyList actionProps ) throws SapphireException {
        ConfigService config = new ConfigService( new SapphireConnection( database.getConnection(), connectionInfo )  );
        if ( !Configuration.isDevmode( connectionInfo.getDatabaseId() ) ) {
            checkCoreType( sdiData );
        }
    }

    public void preDeleteDetail( String rsetid, PropertyList actionProps ) throws SapphireException {
        if ( !Configuration.isDevmode( connectionInfo.getDatabaseId() ) ) {
            checkCoreType( rsetid, "You cannot delete 'Core' reference values", true );
        }
    }

    private void checkCoreType( SDIData sdiData ) throws SapphireException {
        DataSet primary = sdiData.getDataset( SDIData.PRIMARY );
        if ( primary == null ) throw new SapphireException( "Primary dataset not available" );
        for ( int i = 0; i < primary.size(); i++ ) {
            if ( primary.getString( i, "typeflag" ).equals( "C" ) ) throw new SapphireException( "You cannot modify 'Core' reference types" );
        }
    }

    private void checkCoreType( String rsetid, String message, boolean allowSystem ) throws SapphireException {
        database.createPreparedResultSet( "SELECT typeflag FROM reftype, rsetitems WHERE reftype.reftypeid = rsetitems.keyid1 AND rsetid = ?", new Object[] { rsetid } );
        while ( database.getNext() ) {
            if ( database.getString( "typeflag" ) != null && ( ( !allowSystem && database.getString( "typeflag" ).equals( "S" ) ) || database.getString( "typeflag" ).equals( "C" ) ) ) {
                throw new SapphireException( message );
            }
        }
    }
}
