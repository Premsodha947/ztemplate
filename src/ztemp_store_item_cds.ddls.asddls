@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item Cds View'
define root view entity ZTEMP_STORE_ITEM_CDS
  as select from ztemp_store_item

 
{
  key formtemplate       as Formtemplate,
  key item               as Item,
      attachment         as Attachment,
      mimetype           as Mimetype,
      filename           as Filename,
      xml                as Xml,
      zschema            as Zschema,
      note               as Note,
      createdby          as Createdby,
      createdat          as Createdat,
      lastchangedby      as Lastchangedby,
      lastchangedat      as Lastchangedat,
      locallastchangedat as Locallastchangedat

}




