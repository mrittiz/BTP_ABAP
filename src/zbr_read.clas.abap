"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>com.sap.gateway.srvd_a2x.aps_iam_api_brole_read.v0001</em>
CLASS zbr_read DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BUSINESS_ROLE_RESTRICTIO_4</p>
      BEGIN OF tys_value_controls_1,
        "! RESTRICTION_VALUES
        restriction_values TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_1.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BUSINESS_ROLES_TYPE</p>
      BEGIN OF tys_value_controls_2,
        "! LAST_CHANGED_DATE_TIME
        last_changed_date_time TYPE /iwbep/v4_value_control,
        "! BUSINESS_CATALOGS
        business_catalogs      TYPE /iwbep/v4_value_control,
        "! BUSINESS_USERS
        business_users         TYPE /iwbep/v4_value_control,
        "! DERIVED_BUSINESS_ROLES
        derived_business_roles TYPE /iwbep/v4_value_control,
        "! IAMAPPS
        iamapps                TYPE /iwbep/v4_value_control,
        "! LAUNCHPAD_SPACES
        launchpad_spaces       TYPE /iwbep/v4_value_control,
        "! RESTRICTIONS
        restrictions           TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_2.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BUSINESS_ROLE_RESTRICTIO_5</p>
      BEGIN OF tys_value_controls_3,
        "! RESTRICTION_FIELDS
        restriction_fields TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_3.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRolesType</p>
      BEGIN OF tys_business_roles_type,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_2,
        "! <em>Key property</em> BusinessRoleID
        business_role_id           TYPE c LENGTH 40,
        "! Description
        description                TYPE c LENGTH 80,
        "! LongText
        long_text                  TYPE c LENGTH 1024,
        "! BusinessRoleTemplateID
        business_role_template_id  TYPE c LENGTH 30,
        "! IsLeading
        is_leading                 TYPE abap_bool,
        "! LeadingBusinessRoleID
        leading_business_role_id   TYPE c LENGTH 40,
        "! IsDerived
        is_derived                 TYPE abap_bool,
        "! BusinessRoleGroup
        business_role_group        TYPE c LENGTH 12,
        "! InheritSpacesInDerivedRole
        inherit_spaces_in_derived  TYPE abap_bool,
        "! ExposedToSAPBTP
        exposed_to_sapbtp          TYPE abap_bool,
        "! PriceCategoryCode
        price_category_code        TYPE c LENGTH 30,
        "! PriceCategory
        price_category             TYPE c LENGTH 80,
        "! WriteAccessRestrictionCode
        write_access_restriction_c TYPE c LENGTH 1,
        "! ReadAccessRestrictionCode
        read_access_restriction_co TYPE c LENGTH 1,
        "! F4AccessRestrictionCode
        f_4_access_restriction_cod TYPE c LENGTH 1,
        "! Imported
        imported                   TYPE abap_bool,
        "! Exported
        exported                   TYPE abap_bool,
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
      END OF tys_business_roles_type,
      "! <p class="shorttext synchronized">List of BusinessRolesType</p>
      tyt_business_roles_type TYPE STANDARD TABLE OF tys_business_roles_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleBusinessCatalogsType</p>
      BEGIN OF tys_business_role_business_c_2,
        "! <em>Key property</em> BusinessRoleID
        business_role_id    TYPE c LENGTH 40,
        "! <em>Key property</em> BusinessCatalogID
        business_catalog_id TYPE c LENGTH 35,
        "! odata.etag
        etag                TYPE string,
      END OF tys_business_role_business_c_2,
      "! <p class="shorttext synchronized">List of BusinessRoleBusinessCatalogsType</p>
      tyt_business_role_business_c_2 TYPE STANDARD TABLE OF tys_business_role_business_c_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleBusinessUsersType</p>
      BEGIN OF tys_business_role_business_u_2,
        "! <em>Key property</em> BusinessRoleID
        business_role_id TYPE c LENGTH 40,
        "! <em>Key property</em> UserID
        user_id          TYPE c LENGTH 12,
        "! odata.etag
        etag             TYPE string,
      END OF tys_business_role_business_u_2,
      "! <p class="shorttext synchronized">List of BusinessRoleBusinessUsersType</p>
      tyt_business_role_business_u_2 TYPE STANDARD TABLE OF tys_business_role_business_u_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleDerivedRolesType</p>
      BEGIN OF tys_business_role_derived_ro_2,
        "! <em>Key property</em> BusinessRoleID
        business_role_id         TYPE c LENGTH 40,
        "! <em>Key property</em> DerivedBusinessRoleID
        derived_business_role_id TYPE c LENGTH 40,
        "! odata.etag
        etag                     TYPE string,
      END OF tys_business_role_derived_ro_2,
      "! <p class="shorttext synchronized">List of BusinessRoleDerivedRolesType</p>
      tyt_business_role_derived_ro_2 TYPE STANDARD TABLE OF tys_business_role_derived_ro_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleIAMAppsType</p>
      BEGIN OF tys_business_role_iamapps_type,
        "! <em>Key property</em> BusinessRoleID
        business_role_id TYPE c LENGTH 40,
        "! <em>Key property</em> AppID
        app_id           TYPE c LENGTH 35,
        "! AppType
        app_type         TYPE c LENGTH 60,
        "! odata.etag
        etag             TYPE string,
      END OF tys_business_role_iamapps_type,
      "! <p class="shorttext synchronized">List of BusinessRoleIAMAppsType</p>
      tyt_business_role_iamapps_type TYPE STANDARD TABLE OF tys_business_role_iamapps_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleLaunchpadSpacesType</p>
      BEGIN OF tys_business_role_launchpad__2,
        "! <em>Key property</em> BusinessRoleID
        business_role_id TYPE c LENGTH 40,
        "! <em>Key property</em> SpaceID
        space_id         TYPE c LENGTH 35,
        "! odata.etag
        etag             TYPE string,
      END OF tys_business_role_launchpad__2,
      "! <p class="shorttext synchronized">List of BusinessRoleLaunchpadSpacesType</p>
      tyt_business_role_launchpad__2 TYPE STANDARD TABLE OF tys_business_role_launchpad__2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleRestrictionValuesType</p>
      BEGIN OF tys_business_role_restrictio_3,
        "! <em>Key property</em> BusinessRoleID
        business_role_id           TYPE c LENGTH 40,
        "! <em>Key property</em> RestrictionTypeAssignmentUUID
        restriction_type_assignmen TYPE sysuuid_x16,
        "! <em>Key property</em> FieldName
        field_name                 TYPE c LENGTH 30,
        "! <em>Key property</em> RestrictionValueAssignmentUUID
        restriction_value_assignme TYPE sysuuid_x16,
        "! LowValue
        low_value                  TYPE c LENGTH 40,
        "! HighValue
        high_value                 TYPE c LENGTH 40,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_business_role_restrictio_3,
      "! <p class="shorttext synchronized">List of BusinessRoleRestrictionValuesType</p>
      tyt_business_role_restrictio_3 TYPE STANDARD TABLE OF tys_business_role_restrictio_3 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleRestrictionFieldsType</p>
      BEGIN OF tys_business_role_restrictio_4,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_1,
        "! <em>Key property</em> BusinessRoleID
        business_role_id           TYPE c LENGTH 40,
        "! <em>Key property</em> RestrictionTypeAssignmentUUID
        restriction_type_assignmen TYPE sysuuid_x16,
        "! <em>Key property</em> FieldName
        field_name                 TYPE c LENGTH 30,
        "! MaintainStatus
        maintain_status            TYPE c LENGTH 13,
        "! IsLeading
        is_leading                 TYPE abap_bool,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_business_role_restrictio_4,
      "! <p class="shorttext synchronized">List of BusinessRoleRestrictionFieldsType</p>
      tyt_business_role_restrictio_4 TYPE STANDARD TABLE OF tys_business_role_restrictio_4 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BusinessRoleRestrictionsType</p>
      BEGIN OF tys_business_role_restrictio_5,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_3,
        "! <em>Key property</em> BusinessRoleID
        business_role_id           TYPE c LENGTH 40,
        "! <em>Key property</em> RestrictionTypeAssignmentUUID
        restriction_type_assignmen TYPE sysuuid_x16,
        "! AccessCategory
        access_category            TYPE c LENGTH 1,
        "! RestrictionType
        restriction_type           TYPE c LENGTH 30,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_business_role_restrictio_5,
      "! <p class="shorttext synchronized">List of BusinessRoleRestrictionsType</p>
      tyt_business_role_restrictio_5 TYPE STANDARD TABLE OF tys_business_role_restrictio_5 WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! BusinessRoles
        "! <br/> Collection of type 'BusinessRolesType'
        business_roles             TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLES',
        "! BusinessRoleBusinessCatalogs
        "! <br/> Collection of type 'BusinessRoleBusinessCatalogsType'
        business_role_business_cat TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_BUSINESS_CAT',
        "! BusinessRoleBusinessUsers
        "! <br/> Collection of type 'BusinessRoleBusinessUsersType'
        business_role_business_use TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_BUSINESS_USE',
        "! BusinessRoleDerivedRoles
        "! <br/> Collection of type 'BusinessRoleDerivedRolesType'
        business_role_derived_role TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_DERIVED_ROLE',
        "! BusinessRoleIAMApps
        "! <br/> Collection of type 'BusinessRoleIAMAppsType'
        business_role_iamapps      TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_IAMAPPS',
        "! BusinessRoleLaunchpadSpaces
        "! <br/> Collection of type 'BusinessRoleLaunchpadSpacesType'
        business_role_launchpad_sp TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_LAUNCHPAD_SP',
        "! BusinessRoleRestrictionFields
        "! <br/> Collection of type 'BusinessRoleRestrictionFieldsType'
        business_role_restriction  TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_RESTRICTION',
        "! BusinessRoleRestrictions
        "! <br/> Collection of type 'BusinessRoleRestrictionsType'
        business_role_restrictions TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_RESTRICTIONS',
        "! BusinessRoleRestrictionValues
        "! <br/> Collection of type 'BusinessRoleRestrictionValuesType'
        business_role_restrictio_2 TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BUSINESS_ROLE_RESTRICTIO_2',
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
        "! <p class="shorttext synchronized">Internal names for BusinessRolesType</p>
        "! See also structure type {@link ..tys_business_roles_type}
        BEGIN OF business_roles_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! BusinessCatalogs
            business_catalogs      TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BUSINESS_CATALOGS',
            "! BusinessUsers
            business_users         TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BUSINESS_USERS',
            "! DerivedBusinessRoles
            derived_business_roles TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'DERIVED_BUSINESS_ROLES',
            "! IAMApps
            iamapps                TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'IAMAPPS',
            "! LaunchpadSpaces
            launchpad_spaces       TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'LAUNCHPAD_SPACES',
            "! Restrictions
            restrictions           TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'RESTRICTIONS',
          END OF navigation,
        END OF business_roles_type,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleBusinessCatalogsType</p>
        "! See also structure type {@link ..tys_business_role_business_c_2}
        BEGIN OF business_role_business_c_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_business_c_2,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleBusinessUsersType</p>
        "! See also structure type {@link ..tys_business_role_business_u_2}
        BEGIN OF business_role_business_u_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_business_u_2,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleDerivedRolesType</p>
        "! See also structure type {@link ..tys_business_role_derived_ro_2}
        BEGIN OF business_role_derived_ro_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_derived_ro_2,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleIAMAppsType</p>
        "! See also structure type {@link ..tys_business_role_iamapps_type}
        BEGIN OF business_role_iamapps_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_iamapps_type,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleLaunchpadSpacesType</p>
        "! See also structure type {@link ..tys_business_role_launchpad__2}
        BEGIN OF business_role_launchpad__2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_launchpad__2,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleRestrictionValuesType</p>
        "! See also structure type {@link ..tys_business_role_restrictio_3}
        BEGIN OF business_role_restrictio_3,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF business_role_restrictio_3,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleRestrictionFieldsType</p>
        "! See also structure type {@link ..tys_business_role_restrictio_4}
        BEGIN OF business_role_restrictio_4,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! RestrictionValues
            restriction_values TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'RESTRICTION_VALUES',
          END OF navigation,
        END OF business_role_restrictio_4,
        "! <p class="shorttext synchronized">Internal names for BusinessRoleRestrictionsType</p>
        "! See also structure type {@link ..tys_business_role_restrictio_5}
        BEGIN OF business_role_restrictio_5,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! RestrictionFields
            restriction_fields TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'RESTRICTION_FIELDS',
          END OF navigation,
        END OF business_role_restrictio_5,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define BusinessRolesType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_roles_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleBusinessCatalogsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_business_c_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleBusinessUsersType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_business_u_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleDerivedRolesType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_derived_ro_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleIAMAppsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_iamapps_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleLaunchpadSpacesType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_launchpad__2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleRestrictionValuesType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_restrictio_3 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleRestrictionFieldsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_restrictio_4 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BusinessRoleRestrictionsType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_business_role_restrictio_5 RAISING /iwbep/cx_gateway.

ENDCLASS.


CLASS zbr_read IMPLEMENTATION.

  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'com.sap.gateway.srvd_a2x.aps_iam_api_brole_read.v0001' ) ##NO_TEXT.

    def_business_roles_type( ).
    def_business_role_business_c_2( ).
    def_business_role_business_u_2( ).
    def_business_role_derived_ro_2( ).
    def_business_role_iamapps_type( ).
    def_business_role_launchpad__2( ).
    def_business_role_restrictio_3( ).
    def_business_role_restrictio_4( ).
    def_business_role_restrictio_5( ).

  ENDMETHOD.


  METHOD def_business_roles_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLES_TYPE'
                                    is_structure              = VALUE tys_business_roles_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRolesType' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLES' ).
    lo_entity_set->set_edm_name( 'BusinessRoles' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONG_TEXT' ).
    lo_primitive_property->set_edm_name( 'LongText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1024 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_TEMPLATE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleTemplateID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_LEADING' ).
    lo_primitive_property->set_edm_name( 'IsLeading' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LEADING_BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'LeadingBusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_DERIVED' ).
    lo_primitive_property->set_edm_name( 'IsDerived' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_GROUP' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INHERIT_SPACES_IN_DERIVED' ).
    lo_primitive_property->set_edm_name( 'InheritSpacesInDerivedRole' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EXPOSED_TO_SAPBTP' ).
    lo_primitive_property->set_edm_name( 'ExposedToSAPBTP' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICE_CATEGORY_CODE' ).
    lo_primitive_property->set_edm_name( 'PriceCategoryCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICE_CATEGORY' ).
    lo_primitive_property->set_edm_name( 'PriceCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WRITE_ACCESS_RESTRICTION_C' ).
    lo_primitive_property->set_edm_name( 'WriteAccessRestrictionCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'READ_ACCESS_RESTRICTION_CO' ).
    lo_primitive_property->set_edm_name( 'ReadAccessRestrictionCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'F_4_ACCESS_RESTRICTION_COD' ).
    lo_primitive_property->set_edm_name( 'F4AccessRestrictionCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IMPORTED' ).
    lo_primitive_property->set_edm_name( 'Imported' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EXPORTED' ).
    lo_primitive_property->set_edm_name( 'Exported' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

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

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BUSINESS_CATALOGS' ).
    lo_navigation_property->set_edm_name( 'BusinessCatalogs' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_BUSINESS_C_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BUSINESS_USERS' ).
    lo_navigation_property->set_edm_name( 'BusinessUsers' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_BUSINESS_U_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'DERIVED_BUSINESS_ROLES' ).
    lo_navigation_property->set_edm_name( 'DerivedBusinessRoles' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_DERIVED_RO_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'IAMAPPS' ).
    lo_navigation_property->set_edm_name( 'IAMApps' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_IAMAPPS_TYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'LAUNCHPAD_SPACES' ).
    lo_navigation_property->set_edm_name( 'LaunchpadSpaces' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_LAUNCHPAD__2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'RESTRICTIONS' ).
    lo_navigation_property->set_edm_name( 'Restrictions' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_RESTRICTIO_5' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_business_role_business_c_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_BUSINESS_C_2'
                                    is_structure              = VALUE tys_business_role_business_c_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleBusinessCatalogsType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_BUSINESS_CAT' ).
    lo_entity_set->set_edm_name( 'BusinessRoleBusinessCatalogs' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_CATALOG_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessCatalogID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_business_u_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_BUSINESS_U_2'
                                    is_structure              = VALUE tys_business_role_business_u_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleBusinessUsersType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_BUSINESS_USE' ).
    lo_entity_set->set_edm_name( 'BusinessRoleBusinessUsers' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'USER_ID' ).
    lo_primitive_property->set_edm_name( 'UserID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_derived_ro_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_DERIVED_RO_2'
                                    is_structure              = VALUE tys_business_role_derived_ro_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleDerivedRolesType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_DERIVED_ROLE' ).
    lo_entity_set->set_edm_name( 'BusinessRoleDerivedRoles' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DERIVED_BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'DerivedBusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_iamapps_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_IAMAPPS_TYPE'
                                    is_structure              = VALUE tys_business_role_iamapps_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleIAMAppsType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_IAMAPPS' ).
    lo_entity_set->set_edm_name( 'BusinessRoleIAMApps' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'APP_ID' ).
    lo_primitive_property->set_edm_name( 'AppID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'APP_TYPE' ).
    lo_primitive_property->set_edm_name( 'AppType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_launchpad__2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_LAUNCHPAD__2'
                                    is_structure              = VALUE tys_business_role_launchpad__2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleLaunchpadSpacesType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_LAUNCHPAD_SP' ).
    lo_entity_set->set_edm_name( 'BusinessRoleLaunchpadSpaces' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPACE_ID' ).
    lo_primitive_property->set_edm_name( 'SpaceID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_restrictio_3.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_RESTRICTIO_3'
                                    is_structure              = VALUE tys_business_role_restrictio_3( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleRestrictionValuesType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_RESTRICTIO_2' ).
    lo_entity_set->set_edm_name( 'BusinessRoleRestrictionValues' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESTRICTION_TYPE_ASSIGNMEN' ).
    lo_primitive_property->set_edm_name( 'RestrictionTypeAssignmentUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FIELD_NAME' ).
    lo_primitive_property->set_edm_name( 'FieldName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESTRICTION_VALUE_ASSIGNME' ).
    lo_primitive_property->set_edm_name( 'RestrictionValueAssignmentUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LOW_VALUE' ).
    lo_primitive_property->set_edm_name( 'LowValue' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HIGH_VALUE' ).
    lo_primitive_property->set_edm_name( 'HighValue' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_business_role_restrictio_4.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_RESTRICTIO_4'
                                    is_structure              = VALUE tys_business_role_restrictio_4( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleRestrictionFieldsType' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_RESTRICTION' ).
    lo_entity_set->set_edm_name( 'BusinessRoleRestrictionFields' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESTRICTION_TYPE_ASSIGNMEN' ).
    lo_primitive_property->set_edm_name( 'RestrictionTypeAssignmentUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FIELD_NAME' ).
    lo_primitive_property->set_edm_name( 'FieldName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MAINTAIN_STATUS' ).
    lo_primitive_property->set_edm_name( 'MaintainStatus' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 13 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_LEADING' ).
    lo_primitive_property->set_edm_name( 'IsLeading' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'RESTRICTION_VALUES' ).
    lo_navigation_property->set_edm_name( 'RestrictionValues' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_RESTRICTIO_3' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_business_role_restrictio_5.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BUSINESS_ROLE_RESTRICTIO_5'
                                    is_structure              = VALUE tys_business_role_restrictio_5( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BusinessRoleRestrictionsType' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BUSINESS_ROLE_RESTRICTIONS' ).
    lo_entity_set->set_edm_name( 'BusinessRoleRestrictions' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ROLE_ID' ).
    lo_primitive_property->set_edm_name( 'BusinessRoleID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESTRICTION_TYPE_ASSIGNMEN' ).
    lo_primitive_property->set_edm_name( 'RestrictionTypeAssignmentUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ACCESS_CATEGORY' ).
    lo_primitive_property->set_edm_name( 'AccessCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESTRICTION_TYPE' ).
    lo_primitive_property->set_edm_name( 'RestrictionType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'RESTRICTION_FIELDS' ).
    lo_navigation_property->set_edm_name( 'RestrictionFields' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BUSINESS_ROLE_RESTRICTIO_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


ENDCLASS.
