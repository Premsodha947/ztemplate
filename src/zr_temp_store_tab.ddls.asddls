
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







