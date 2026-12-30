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

import com.labvantage.sapphire.webservices.transport.*;
import org.apache.axis.client.Call;
import org.apache.axis.client.Service;
import org.apache.axis.encoding.ser.BeanDeserializerFactory;
import org.apache.axis.encoding.ser.BeanSerializerFactory;
import sapphire.util.ActionBlock;
import sapphire.util.DataSet;
import sapphire.util.SDIData;
import sapphire.util.SDIRequest;
import sapphire.xml.PropertyList;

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

public class RunWebService4 {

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

        call    = (Call) service.createCall();

        call.setTargetEndpointAddress( new java.net.URL(endpoint) );
        call.setOperationName(new QName("http://soapinterop.org/", "getSDCProperties"));


        // R5.2 web services use Beans to transport real objects accross soap. In .NET you then just see the real object returned, however in Axis
        // you need to register the type mapping for the bean
        // You can also use WSDLToJava to build the stubs instead of manual type mapping
        QName propertyListTransportBeanQname = new QName( "com.labvantage.sapphire.webservices", "PropertyListTransport" );
        Class propertyListTransportBeanClass = PropertyListTransportBean.class;
        call.registerTypeMapping( propertyListTransportBeanClass, propertyListTransportBeanQname, BeanSerializerFactory.class, BeanDeserializerFactory.class );
        QName propertyListCollectionTransportBeanQname = new QName( "com.labvantage.sapphire.webservices", "PropertyListCollectionTransport" );
        Class propertyListCollectionTransportBeanClass = PropertyListCollectionTransportBean.class;
        call.registerTypeMapping( propertyListCollectionTransportBeanClass, propertyListCollectionTransportBeanQname, BeanSerializerFactory.class, BeanDeserializerFactory.class );
        QName propertyValueTransportBeanQname = new QName( "com.labvantage.sapphire.webservices", "PropertyValueTransport" );
        Class propertyValueTransportBeanClass = PropertyValueTransportBean.class;
        call.registerTypeMapping( propertyValueTransportBeanClass, propertyValueTransportBeanQname, BeanSerializerFactory.class, BeanDeserializerFactory.class );

        // now need to specify the types of the parameters and return object
        call.setReturnType( propertyListTransportBeanQname );
        call.addParameter( "connectionId", org.apache.axis.Constants.XSD_STRING, javax.xml.rpc.ParameterMode.IN );
        call.addParameter( "sdcid", org.apache.axis.Constants.XSD_STRING, javax.xml.rpc.ParameterMode.IN );

        // finally run the method converting back and forth from bean transport
        PropertyList pl = ((PropertyListTransportBean) call.invoke( new Object[] { connectionid, "Sample" } )).toPropertyList();

        System.out.println("Object sdc details...");


        System.out.println( pl.toXMLString() );


    }
    catch (Exception e) {
        System.err.println(e.toString());
    }


    }

}