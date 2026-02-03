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





//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Item Cds View'
//define root view entity ZTEMP_STORE_ITEM_CDS
//  as select from ztemp_store_item
//
// 
//{
//  key formtemplate       as Formtemplate,
//  key item               as Item,
//      attachment         as Attachment,
//      mimetype           as Mimetype,
//      filename           as Filename,
//      xml                as Xml,
//      zschema            as Zschema,
//      note               as Note,
//       note_char   as   note_char,
//      createdby          as Createdby,
//      createdat          as Createdat,
//      lastchangedby      as Lastchangedby,
//      lastchangedat      as Lastchangedat,
//      locallastchangedat as Locallastchangedat
//
//}

//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Item CDS View'
//define root view entity ZTEMP_STORE_ITEM_CDS
//  as select from ztemp_store_item as main
//  left outer join ztempstore_long1 as long
//    on 
//   main.formtemplate = long.formtemplate
//   and main.item = long.item
//{
//  key main.formtemplate       as Formtemplate,
//  key main.item               as Item,
//      main.attachment         as Attachment,
//      main.mimetype           as Mimetype,
//      main.filename           as Filename,
//      long.xml                as Xml,
//      long.zschema            as Zschema,
//      long.note               as Note,
//      main.note_char          as Note_char,
//      main.createdby          as Createdby,
//      main.createdat          as Createdat,
//      main.lastchangedby      as Lastchangedby,
//      main.lastchangedat      as Lastchangedat,
//      main.locallastchangedat as Locallastchangedat
//}











