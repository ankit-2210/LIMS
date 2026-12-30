/*
 *  Copyright (c) 2000-2008 LabVantage Solutions, Inc.  All rights reserved.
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
package com.labvantage.training;

import sapphire.accessor.ActionProcessor;
import sapphire.accessor.ConnectionProcessor;
import sapphire.accessor.SDIProcessor;
import sapphire.SapphireException;
import sapphire.util.SDIRequest;
import sapphire.util.SDIData;
import sapphire.util.DataSet;
import sapphire.xml.PropertyList;

import org.apache.axis.client.Service;
import org.apache.axis.client.Call;

import javax.xml.namespace.QName;

/**
 * Enter description here
 *
 * @author gstimson
 * @version $Author: dkemp $
 *          $Source: /extra/CVS/development/procedures/idea/config/fileTemplates/includes/File\040header.java,v $
 *          $Revision: 1.1 $
 *          $Date: 2006/06/30 21:08:51 $
 *          $State: Exp $
 *          $Id: File\040header.java,v 1.1 2006/06/30 21:08:51 dkemp Exp $
 */
//@todo Update JavaDoc

public class RunWebService3 {

    /**
     * Another simple example of calling the LABVANTAGE web services.
     *
     * Simple change the end point to the correct WSDL address and update the database, username and password when obtaining the correction.
     *
     */

    public static void main( String[] args ){

    try {
        String endpoint = "http://sskocypect400us:8080/sapphire/services/SapphireWS?wsdl";

        Service service = new Service();
        Call call    = (Call) service.createCall();

        call.setTargetEndpointAddress( new java.net.URL(endpoint) );
        call.setOperationName(new QName("http://soapinterop.org/", "getConnectionId"));


        String connectionid = (String) call.invoke( new Object[] { "lab060040jbs512", "lab060040jbs512", "lab060040jbs512" } );   // dbid, user, pass

        System.out.println("Sent....connectionid = '" + connectionid + "'");


        call    = (Call) service.createCall();

        call.setTargetEndpointAddress( new java.net.URL(endpoint) );
        call.setOperationName(new QName("http://soapinterop.org/", "processAction"));

        PropertyList pl = new PropertyList();
        pl.setProperty( "sdcid", "Sample" );
        pl.setProperty( "sampledesc", "Hello From WS" );
        pl.setProperty( "copies", "1" );

        String ret = (String) call.invoke( new Object[] { connectionid, "AddSDI", "1", pl.toXMLString() } );

        System.out.println("ret = " + ret);
        System.out.println("Sent....action");


    }
    catch (Exception e) {
        System.err.println(e.toString());
    }


    }

}