"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>com.sap.gateway.srvd_a2x.aps_com_api_cs_read.v0001</em>
CLASS zcs_read DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of COMM_SYSTEM_OPEN_IDCONNE_2</p>
      BEGIN OF tys_value_controls_1,
        "! CS_UUID
        cs_uuid                 TYPE /iwbep/v4_value_control,
        "! OIDC_CLIENT_SECRET_UUID
        oidc_client_secret_uuid TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_1.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of COMMUNICATION_SYSTEMS_TYPE</p>
      BEGIN OF tys_value_controls_2,
        "! LAST_CHANGED_DATE_TIME
        last_changed_date_time     TYPE /iwbep/v4_value_control,
        "! COMMUNICATION_ARRANGEMENTS
        communication_arrangements TYPE /iwbep/v4_value_control,
        "! EVENT_CHANNEL
        event_channel              TYPE /iwbep/v4_value_control,
        "! INBOUND_USERS
        inbound_users              TYPE /iwbep/v4_value_control,
        "! OIDCPROVIDER
        oidcprovider               TYPE /iwbep/v4_value_control,
        "! OUTBOUND_USERS
        outbound_users             TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_2.

    TYPES:
      "! <p class="shorttext synchronized">CommunicationSystemsType</p>
      BEGIN OF tys_communication_systems_type,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_2,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id    TYPE c LENGTH 60,
        "! CommunicationSystemName
        communication_system_name  TYPE c LENGTH 80,
        "! HostName
        host_name                  TYPE c LENGTH 256,
        "! UIHostName
        uihost_name                TYPE c LENGTH 256,
        "! TCPPort
        tcpport                    TYPE int4,
        "! LogicalSystemID
        logical_system_id          TYPE c LENGTH 10,
        "! BusinessSystemID
        business_system_id         TYPE c LENGTH 60,
        "! InboundOnly
        inbound_only               TYPE abap_bool,
        "! HubSystem
        hub_system                 TYPE abap_bool,
        "! SAPClient
        sapclient                  TYPE c LENGTH 3,
        "! RFCLoadBalancing
        rfcload_balancing          TYPE abap_bool,
        "! RFCSAPSystemID
        rfcsapsystem_id            TYPE c LENGTH 8,
        "! RFCSAPSystemNumber
        rfcsapsystem_number        TYPE c LENGTH 2,
        "! RFCLogonGroup
        rfclogon_group             TYPE c LENGTH 64,
        "! RFCMessageServerTargetHost
        rfcmessage_server_target_h TYPE c LENGTH 256,
        "! IsRFCFastSerializationActive
        is_rfcfast_serialization_a TYPE abap_bool,
        "! OwnSystem
        own_system                 TYPE abap_bool,
        "! CipherSuites
        cipher_suites              TYPE c LENGTH 14,
        "! IsCipherSuiteDefault
        is_cipher_suite_default    TYPE abap_bool,
        "! SystemCipherSuiteDefault
        system_cipher_suite_defaul TYPE string,
        "! OAuth2IdentityProviderActive
        oauth_2_identity_provider  TYPE abap_bool,
        "! OAuth2IdentityProviderName
        oauth_2_identity_provide_2 TYPE c LENGTH 255,
        "! OAuth2IDPUserLogonType
        oauth_2_idpuser_logon_type TYPE c LENGTH 1,
        "! OAuth2AuthEndpoint
        oauth_2_auth_endpoint      TYPE c LENGTH 256,
        "! OAuth2TokenEndpoint
        oauth_2_token_endpoint     TYPE c LENGTH 256,
        "! OAuth2Audience
        oauth_2_audience           TYPE c LENGTH 256,
        "! SAPCloudConnectorActive
        sapcloud_connector_active  TYPE abap_bool,
        "! SAPCloudConnectorLocationID
        sapcloud_connector_locatio TYPE c LENGTH 255,
        "! SAMLBearerAssertionProvActive
        samlbearer_assertion_prov  TYPE abap_bool,
        "! SAMLBearerAssertionProvName
        samlbearer_assertion_pro_2 TYPE c LENGTH 255,
        "! SAMLBearerAssProvUserLogonType
        samlbearer_ass_prov_user_l TYPE c LENGTH 1,
        "! OwnerContactPersonName
        owner_contact_person_name  TYPE c LENGTH 256,
        "! OwnerContactPersonPhone
        owner_contact_person_phone TYPE c LENGTH 256,
        "! OwnerContactPersonEMail
        owner_contact_person_email TYPE c LENGTH 256,
        "! LastChangedDateTime
        last_changed_date_time     TYPE timestampl,
        "! LastChangedByUserID
        last_changed_by_user_id    TYPE c LENGTH 12,
        "! LastChangedByUserName
        last_changed_by_user_name  TYPE c LENGTH 40,
        "! LastChangedByUserDescription
        last_changed_by_user_descr TYPE c LENGTH 80,
        "! LastChangedByEMailAddress
        last_changed_by_email_addr TYPE c LENGTH 241,
        "! LastChangedByGlobalUserID
        last_changed_by_global_use TYPE c LENGTH 36,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_communication_systems_type,
      "! <p class="shorttext synchronized">List of CommunicationSystemsType</p>
      tyt_communication_systems_type TYPE STANDARD TABLE OF tys_communication_systems_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">CommSystemCommArrangementsType</p>
      BEGIN OF tys_comm_system_comm_arrange_2,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id    TYPE c LENGTH 60,
        "! <em>Key property</em> CommunicationArrangementUUID
        communication_arrangement  TYPE sysuuid_x16,
        "! CommunicationArrangementName
        communication_arrangemen_2 TYPE c LENGTH 80,
        "! CommunicationScenarioID
        communication_scenario_id  TYPE c LENGTH 30,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_comm_system_comm_arrange_2,
      "! <p class="shorttext synchronized">List of CommSystemCommArrangementsType</p>
      tyt_comm_system_comm_arrange_2 TYPE STANDARD TABLE OF tys_comm_system_comm_arrange_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">CommSystemEventChannelType</p>
      BEGIN OF tys_comm_system_event_channe_2,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id TYPE c LENGTH 60,
        "! <em>Key property</em> DbKey
        db_key                  TYPE sysuuid_x16,
        "! Eventcommarrangement
        eventcommarrangement    TYPE c LENGTH 80,
        "! Communicationscenarioid
        communicationscenarioid TYPE c LENGTH 30,
        "! Commscenariodescription
        commscenariodescription TYPE c LENGTH 80,
        "! odata.etag
        etag                    TYPE string,
      END OF tys_comm_system_event_channe_2,
      "! <p class="shorttext synchronized">List of CommSystemEventChannelType</p>
      tyt_comm_system_event_channe_2 TYPE STANDARD TABLE OF tys_comm_system_event_channe_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">CommSystemInboundUsersType</p>
      BEGIN OF tys_comm_system_inbound_user_2,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id TYPE c LENGTH 60,
        "! <em>Key property</em> InboundUUID
        inbound_uuid            TYPE sysuuid_x16,
        "! <em>Key property</em> UserID
        user_id                 TYPE c LENGTH 12,
        "! UserName
        user_name               TYPE c LENGTH 40,
        "! OAuth2ClientID
        oauth_2_client_id       TYPE c LENGTH 40,
        "! OAuth2GrantType
        oauth_2_grant_type      TYPE c LENGTH 20,
        "! AuthMethod
        auth_method             TYPE c LENGTH 20,
        "! odata.etag
        etag                    TYPE string,
      END OF tys_comm_system_inbound_user_2,
      "! <p class="shorttext synchronized">List of CommSystemInboundUsersType</p>
      tyt_comm_system_inbound_user_2 TYPE STANDARD TABLE OF tys_comm_system_inbound_user_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">CommSystemOpenIDConnectType</p>
      BEGIN OF tys_comm_system_open_idconne_2,
        "! <em>Value Control Structure</em>
        value_controls           TYPE tys_value_controls_1,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id  TYPE c LENGTH 60,
        "! <em>Key property</em> OIDCProviderID
        oidcprovider_id          TYPE sysuuid_x16,
        "! CsUUID
        cs_uuid                  TYPE sysuuid_x16,
        "! OidcEnabled
        oidc_enabled             TYPE abap_bool,
        "! OidcProvider
        oidc_provider            TYPE c LENGTH 1000,
        "! OidcClientID
        oidc_client_id           TYPE c LENGTH 1000,
        "! OidcClientSecret
        oidc_client_secret       TYPE string,
        "! OidcClientSecretUUID
        oidc_client_secret_uuid  TYPE sysuuid_x16,
        "! OidcClientSslID
        oidc_client_ssl_id       TYPE c LENGTH 6,
        "! OidcSslClientDep
        oidc_ssl_client_dep      TYPE abap_bool,
        "! OidcTokenEndPointUrl
        oidc_token_end_point_url TYPE c LENGTH 1000,
        "! OidcAuthEndPointUrl
        oidc_auth_end_point_url  TYPE c LENGTH 1000,
        "! OidcRedirectUrl
        oidc_redirect_url        TYPE c LENGTH 1000,
        "! OidcIDTokenMaxAge
        oidc_idtoken_max_age     TYPE int2,
        "! OidcAuthMech
        oidc_auth_mech           TYPE c LENGTH 1,
        "! OidcModeBearer
        oidc_mode_bearer         TYPE abap_bool,
        "! OidcModeInteractive
        oidc_mode_interactive    TYPE abap_bool,
        "! OidcUserMapping
        oidc_user_mapping        TYPE c LENGTH 1,
        "! OidcUserMappingClaim
        oidc_user_mapping_claim  TYPE c LENGTH 1,
        "! OidcCustomClaim
        oidc_custom_claim        TYPE c LENGTH 1000,
        "! OidcCustomScope
        oidc_custom_scope        TYPE string,
        "! OidcAudienceEval
        oidc_audience_eval       TYPE c LENGTH 1,
        "! OidcImportWebKeys
        oidc_import_web_keys     TYPE abap_bool,
        "! OidcWebKeysUrl
        oidc_web_keys_url        TYPE c LENGTH 1000,
        "! odata.etag
        etag                     TYPE string,
      END OF tys_comm_system_open_idconne_2,
      "! <p class="shorttext synchronized">List of CommSystemOpenIDConnectType</p>
      tyt_comm_system_open_idconne_2 TYPE STANDARD TABLE OF tys_comm_system_open_idconne_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">CommSystemOutboundUsersType</p>
      BEGIN OF tys_comm_system_outbound_use_2,
        "! <em>Key property</em> CommunicationSystemID
        communication_system_id TYPE c LENGTH 60,
        "! <em>Key property</em> OutboundUUID
        outbound_uuid           TYPE sysuuid_x16,
        "! <em>Key property</em> UserName
        user_name               TYPE c LENGTH 254,
        "! <em>Key property</em> OAuth2ClientID
        oauth_2_client_id       TYPE c LENGTH 254,
        "! CertificateID
        certificate_id          TYPE c LENGTH 6,
        "! AuthMethod
        auth_method             TYPE c LENGTH 20,
        "! odata.etag
        etag                    TYPE string,
      END OF tys_comm_system_outbound_use_2,
      "! <p class="shorttext synchronized">List of CommSystemOutboundUsersType</p>
      tyt_comm_system_outbound_use_2 TYPE STANDARD TABLE OF tys_comm_system_outbound_use_2 WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! CommunicationSystems
        "! <br/> Collection of type 'CommunicationSystemsType'
        communication_systems      TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMMUNICATION_SYSTEMS',
        "! CommSystemCommArrangements
        "! <br/> Collection of type 'CommSystemCommArrangementsType'
        comm_system_comm_arrangeme TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMM_SYSTEM_COMM_ARRANGEME',
        "! CommSystemEventChannel
        "! <br/> Collection of type 'CommSystemEventChannelType'
        comm_system_event_channel  TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMM_SYSTEM_EVENT_CHANNEL',
        "! CommSystemInboundUsers
        "! <br/> Collection of type 'CommSystemInboundUsersType'
        comm_system_inbound_users  TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMM_SYSTEM_INBOUND_USERS',
        "! CommSystemOpenIDConnect
        "! <br/> Collection of type 'CommSystemOpenIDConnectType'
        comm_system_open_idconnect TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMM_SYSTEM_OPEN_IDCONNECT',
        "! CommSystemOutboundUsers
        "! <br/> Collection of type 'CommSystemOutboundUsersType'
        comm_system_outbound_users TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'COMM_SYSTEM_OUTBOUND_USERS',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for CommunicationSystemsType</p>
        "! See also structure type {@link ..tys_communication_systems_type}
        BEGIN OF communication_systems_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! CommunicationArrangements
            communication_arrangements TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'COMMUNICATION_ARRANGEMENTS',
            "! EventChannel
            event_channel              TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'EVENT_CHANNEL',
            "! InboundUsers
            inbound_users              TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'INBOUND_USERS',
            "! OIDCProvider
            oidcprovider               TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'OIDCPROVIDER',
            "! OutboundUsers
            outbound_users             TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'OUTBOUND_USERS',
          END OF navigation,
        END OF communication_systems_type,
        "! <p class="shorttext synchronized">Internal names for CommSystemCommArrangementsType</p>
        "! See also structure type {@link ..tys_comm_system_comm_arrange_2}
        BEGIN OF comm_system_comm_arrange_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF comm_system_comm_arrange_2,
        "! <p class="shorttext synchronized">Internal names for CommSystemEventChannelType</p>
        "! See also structure type {@link ..tys_comm_system_event_channe_2}
        BEGIN OF comm_system_event_channe_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF comm_system_event_channe_2,
        "! <p class="shorttext synchronized">Internal names for CommSystemInboundUsersType</p>
        "! See also structure type {@link ..tys_comm_system_inbound_user_2}
        BEGIN OF comm_system_inbound_user_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF comm_system_inbound_user_2,
        "! <p class="shorttext synchronized">Internal names for CommSystemOpenIDConnectType</p>
        "! See also structure type {@link ..tys_comm_system_open_idconne_2}
        BEGIN OF comm_system_open_idconne_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF comm_system_open_idconne_2,
        "! <p class="shorttext synchronized">Internal names for CommSystemOutboundUsersType</p>
        "! See also structure type {@link ..tys_comm_system_outbound_use_2}
        BEGIN OF comm_system_outbound_use_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF comm_system_outbound_use_2,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define CommunicationSystemsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_communication_systems_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CommSystemCommArrangementsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_comm_system_comm_arrange_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CommSystemEventChannelType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_comm_system_event_channe_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CommSystemInboundUsersType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_comm_system_inbound_user_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CommSystemOpenIDConnectType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_comm_system_open_idconne_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CommSystemOutboundUsersType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_comm_system_outbound_use_2 RAISING /iwbep/cx_gateway.

ENDCLASS.


CLASS zcs_read IMPLEMENTATION.

  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'com.sap.gateway.srvd_a2x.aps_com_api_cs_read.v0001' ) ##NO_TEXT.

    def_communication_systems_type( ).
    def_comm_system_comm_arrange_2( ).
    def_comm_system_event_channe_2( ).
    def_comm_system_inbound_user_2( ).
    def_comm_system_open_idconne_2( ).
    def_comm_system_outbound_use_2( ).

  ENDMETHOD.


  METHOD def_communication_systems_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMMUNICATION_SYSTEMS_TYPE'
                                    is_structure              = VALUE tys_communication_systems_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommunicationSystemsType' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'COMMUNICATION_SYSTEMS' ).
    lo_entity_set->set_edm_name( 'CommunicationSystems' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_NAME' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HOST_NAME' ).
    lo_primitive_property->set_edm_name( 'HostName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'UIHOST_NAME' ).
    lo_primitive_property->set_edm_name( 'UIHostName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TCPPORT' ).
    lo_primitive_property->set_edm_name( 'TCPPort' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Int32' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LOGICAL_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'LogicalSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INBOUND_ONLY' ).
    lo_primitive_property->set_edm_name( 'InboundOnly' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HUB_SYSTEM' ).
    lo_primitive_property->set_edm_name( 'HubSystem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAPCLIENT' ).
    lo_primitive_property->set_edm_name( 'SAPClient' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RFCLOAD_BALANCING' ).
    lo_primitive_property->set_edm_name( 'RFCLoadBalancing' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RFCSAPSYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'RFCSAPSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RFCSAPSYSTEM_NUMBER' ).
    lo_primitive_property->set_edm_name( 'RFCSAPSystemNumber' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RFCLOGON_GROUP' ).
    lo_primitive_property->set_edm_name( 'RFCLogonGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 64 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RFCMESSAGE_SERVER_TARGET_H' ).
    lo_primitive_property->set_edm_name( 'RFCMessageServerTargetHost' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_RFCFAST_SERIALIZATION_A' ).
    lo_primitive_property->set_edm_name( 'IsRFCFastSerializationActive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OWN_SYSTEM' ).
    lo_primitive_property->set_edm_name( 'OwnSystem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CIPHER_SUITES' ).
    lo_primitive_property->set_edm_name( 'CipherSuites' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 14 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_CIPHER_SUITE_DEFAULT' ).
    lo_primitive_property->set_edm_name( 'IsCipherSuiteDefault' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SYSTEM_CIPHER_SUITE_DEFAUL' ).
    lo_primitive_property->set_edm_name( 'SystemCipherSuiteDefault' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_IDENTITY_PROVIDER' ).
    lo_primitive_property->set_edm_name( 'OAuth2IdentityProviderActive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_IDENTITY_PROVIDE_2' ).
    lo_primitive_property->set_edm_name( 'OAuth2IdentityProviderName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 255 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_IDPUSER_LOGON_TYPE' ).
    lo_primitive_property->set_edm_name( 'OAuth2IDPUserLogonType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_AUTH_ENDPOINT' ).
    lo_primitive_property->set_edm_name( 'OAuth2AuthEndpoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_TOKEN_ENDPOINT' ).
    lo_primitive_property->set_edm_name( 'OAuth2TokenEndpoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_AUDIENCE' ).
    lo_primitive_property->set_edm_name( 'OAuth2Audience' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAPCLOUD_CONNECTOR_ACTIVE' ).
    lo_primitive_property->set_edm_name( 'SAPCloudConnectorActive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAPCLOUD_CONNECTOR_LOCATIO' ).
    lo_primitive_property->set_edm_name( 'SAPCloudConnectorLocationID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 255 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAMLBEARER_ASSERTION_PROV' ).
    lo_primitive_property->set_edm_name( 'SAMLBearerAssertionProvActive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAMLBEARER_ASSERTION_PRO_2' ).
    lo_primitive_property->set_edm_name( 'SAMLBearerAssertionProvName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 255 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAMLBEARER_ASS_PROV_USER_L' ).
    lo_primitive_property->set_edm_name( 'SAMLBearerAssProvUserLogonType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OWNER_CONTACT_PERSON_NAME' ).
    lo_primitive_property->set_edm_name( 'OwnerContactPersonName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OWNER_CONTACT_PERSON_PHONE' ).
    lo_primitive_property->set_edm_name( 'OwnerContactPersonPhone' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OWNER_CONTACT_PERSON_EMAIL' ).
    lo_primitive_property->set_edm_name( 'OwnerContactPersonEMail' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 256 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_USER_ID' ).
    lo_primitive_property->set_edm_name( 'LastChangedByUserID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_USER_NAME' ).
    lo_primitive_property->set_edm_name( 'LastChangedByUserName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_USER_DESCR' ).
    lo_primitive_property->set_edm_name( 'LastChangedByUserDescription' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_EMAIL_ADDR' ).
    lo_primitive_property->set_edm_name( 'LastChangedByEMailAddress' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 241 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_GLOBAL_USE' ).
    lo_primitive_property->set_edm_name( 'LastChangedByGlobalUserID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 36 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'COMMUNICATION_ARRANGEMENTS' ).
    lo_navigation_property->set_edm_name( 'CommunicationArrangements' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'COMM_SYSTEM_COMM_ARRANGE_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'EVENT_CHANNEL' ).
    lo_navigation_property->set_edm_name( 'EventChannel' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'COMM_SYSTEM_EVENT_CHANNE_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'INBOUND_USERS' ).
    lo_navigation_property->set_edm_name( 'InboundUsers' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'COMM_SYSTEM_INBOUND_USER_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'OIDCPROVIDER' ).
    lo_navigation_property->set_edm_name( 'OIDCProvider' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'COMM_SYSTEM_OPEN_IDCONNE_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'OUTBOUND_USERS' ).
    lo_navigation_property->set_edm_name( 'OutboundUsers' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'COMM_SYSTEM_OUTBOUND_USE_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_comm_system_comm_arrange_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMM_SYSTEM_COMM_ARRANGE_2'
                                    is_structure              = VALUE tys_comm_system_comm_arrange_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommSystemCommArrangementsType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'COMM_SYSTEM_COMM_ARRANGEME' ).
    lo_entity_set->set_edm_name( 'CommSystemCommArrangements' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_ARRANGEMENT' ).
    lo_primitive_property->set_edm_name( 'CommunicationArrangementUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_ARRANGEMEN_2' ).
    lo_primitive_property->set_edm_name( 'CommunicationArrangementName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SCENARIO_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationScenarioID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_comm_system_event_channe_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMM_SYSTEM_EVENT_CHANNE_2'
                                    is_structure              = VALUE tys_comm_system_event_channe_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommSystemEventChannelType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'COMM_SYSTEM_EVENT_CHANNEL' ).
    lo_entity_set->set_edm_name( 'CommSystemEventChannel' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DB_KEY' ).
    lo_primitive_property->set_edm_name( 'DbKey' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EVENTCOMMARRANGEMENT' ).
    lo_primitive_property->set_edm_name( 'Eventcommarrangement' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATIONSCENARIOID' ).
    lo_primitive_property->set_edm_name( 'Communicationscenarioid' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMSCENARIODESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Commscenariodescription' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_comm_system_inbound_user_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMM_SYSTEM_INBOUND_USER_2'
                                    is_structure              = VALUE tys_comm_system_inbound_user_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommSystemInboundUsersType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'COMM_SYSTEM_INBOUND_USERS' ).
    lo_entity_set->set_edm_name( 'CommSystemInboundUsers' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INBOUND_UUID' ).
    lo_primitive_property->set_edm_name( 'InboundUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'USER_ID' ).
    lo_primitive_property->set_edm_name( 'UserID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'USER_NAME' ).
    lo_primitive_property->set_edm_name( 'UserName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_CLIENT_ID' ).
    lo_primitive_property->set_edm_name( 'OAuth2ClientID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_GRANT_TYPE' ).
    lo_primitive_property->set_edm_name( 'OAuth2GrantType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'AUTH_METHOD' ).
    lo_primitive_property->set_edm_name( 'AuthMethod' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_comm_system_open_idconne_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMM_SYSTEM_OPEN_IDCONNE_2'
                                    is_structure              = VALUE tys_comm_system_open_idconne_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommSystemOpenIDConnectType' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'COMM_SYSTEM_OPEN_IDCONNECT' ).
    lo_entity_set->set_edm_name( 'CommSystemOpenIDConnect' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDCPROVIDER_ID' ).
    lo_primitive_property->set_edm_name( 'OIDCProviderID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CS_UUID' ).
    lo_primitive_property->set_edm_name( 'CsUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_ENABLED' ).
    lo_primitive_property->set_edm_name( 'OidcEnabled' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_PROVIDER' ).
    lo_primitive_property->set_edm_name( 'OidcProvider' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CLIENT_ID' ).
    lo_primitive_property->set_edm_name( 'OidcClientID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CLIENT_SECRET' ).
    lo_primitive_property->set_edm_name( 'OidcClientSecret' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CLIENT_SECRET_UUID' ).
    lo_primitive_property->set_edm_name( 'OidcClientSecretUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CLIENT_SSL_ID' ).
    lo_primitive_property->set_edm_name( 'OidcClientSslID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_SSL_CLIENT_DEP' ).
    lo_primitive_property->set_edm_name( 'OidcSslClientDep' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_TOKEN_END_POINT_URL' ).
    lo_primitive_property->set_edm_name( 'OidcTokenEndPointUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_AUTH_END_POINT_URL' ).
    lo_primitive_property->set_edm_name( 'OidcAuthEndPointUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_REDIRECT_URL' ).
    lo_primitive_property->set_edm_name( 'OidcRedirectUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_IDTOKEN_MAX_AGE' ).
    lo_primitive_property->set_edm_name( 'OidcIDTokenMaxAge' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Int16' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_AUTH_MECH' ).
    lo_primitive_property->set_edm_name( 'OidcAuthMech' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_MODE_BEARER' ).
    lo_primitive_property->set_edm_name( 'OidcModeBearer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_MODE_INTERACTIVE' ).
    lo_primitive_property->set_edm_name( 'OidcModeInteractive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_USER_MAPPING' ).
    lo_primitive_property->set_edm_name( 'OidcUserMapping' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_USER_MAPPING_CLAIM' ).
    lo_primitive_property->set_edm_name( 'OidcUserMappingClaim' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CUSTOM_CLAIM' ).
    lo_primitive_property->set_edm_name( 'OidcCustomClaim' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_CUSTOM_SCOPE' ).
    lo_primitive_property->set_edm_name( 'OidcCustomScope' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_AUDIENCE_EVAL' ).
    lo_primitive_property->set_edm_name( 'OidcAudienceEval' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_IMPORT_WEB_KEYS' ).
    lo_primitive_property->set_edm_name( 'OidcImportWebKeys' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OIDC_WEB_KEYS_URL' ).
    lo_primitive_property->set_edm_name( 'OidcWebKeysUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1000 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_comm_system_outbound_use_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'COMM_SYSTEM_OUTBOUND_USE_2'
                                    is_structure              = VALUE tys_comm_system_outbound_use_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'CommSystemOutboundUsersType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'COMM_SYSTEM_OUTBOUND_USERS' ).
    lo_entity_set->set_edm_name( 'CommSystemOutboundUsers' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMMUNICATION_SYSTEM_ID' ).
    lo_primitive_property->set_edm_name( 'CommunicationSystemID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OUTBOUND_UUID' ).
    lo_primitive_property->set_edm_name( 'OutboundUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'USER_NAME' ).
    lo_primitive_property->set_edm_name( 'UserName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 254 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OAUTH_2_CLIENT_ID' ).
    lo_primitive_property->set_edm_name( 'OAuth2ClientID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 254 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CERTIFICATE_ID' ).
    lo_primitive_property->set_edm_name( 'CertificateID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'AUTH_METHOD' ).
    lo_primitive_property->set_edm_name( 'AuthMethod' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


ENDCLASS.
