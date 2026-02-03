
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: '##GENERATED ZTEMP_STORE_TAB'
define root view entity ZR_TEMP_STORE_TAB


  as select from ztemp_store_tab
      
{
  key formtemplate       as Formtemplate,
      @Semantics.largeObject:{
           mimeType: 'Mimetype',
           fileName: 'Filename',
           contentDispositionPreference: #ATTACHMENT
         }
      @EndUserText.label: 'Adobe Attachment (.XDP)'
      attachment         as Attachment,
      mimetype           as Mimetype,
      @Semantics.mimeType: true
      filename           as Filename,
      @EndUserText.label: 'XML Attachment (.XML)'
      xml                as Xml,
      @EndUserText.label: 'Schema'
      zschema            as Zschema,
      note               as Note,
      @Semantics.user.createdBy: true
      createdby          as Createdby,
      @Semantics.systemDateTime.createdAt: true
      createdat          as Createdat,
      @Semantics.user.localInstanceLastChangedBy: true
      lastchangedby      as Lastchangedby,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      lastchangedat      as Lastchangedat,
      @Semantics.systemDateTime.lastChangedAt: true
      locallastchangedat as Locallastchangedat


}








//as select from ztemp_store_tab as main
//  left outer join ztempst_tab_long as long
//    on main.formtemplate = long.formtemplate
//{
//  key main.formtemplate       as Formtemplate,
//
//  @Semantics.largeObject:{
//       mimeType: 'Mimetype',
//       fileName: 'Filename',
//       contentDispositionPreference: #ATTACHMENT
//     }
//  @EndUserText.label: 'Adobe Attachment (.XDP)'
//  main.attachment             as Attachment,
//
//  main.mimetype               as Mimetype,
//
//  @Semantics.mimeType: true
//  main.filename               as Filename,
//
//  @EndUserText.label: 'XML Attachment (.XML)'
//  long.xml                    as Xml,
//
//  @EndUserText.label: 'Schema'
//  long.zschema                as Zschema,
//
//  long.note                   as Note,
//
//  @Semantics.user.createdBy: true
//  main.createdby              as Createdby,
//
//  @Semantics.systemDateTime.createdAt: true
//  main.createdat              as Createdat,
//
//  @Semantics.user.localInstanceLastChangedBy: true
//  main.lastchangedby          as Lastchangedby,
//
//  @Semantics.systemDateTime.localInstanceLastChangedAt: true
//  main.lastchangedat          as Lastchangedat,
//
//  @Semantics.systemDateTime.lastChangedAt: true
//  main.locallastchangedat     as Locallastchangedat
//}



