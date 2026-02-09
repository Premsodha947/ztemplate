@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: 'Projection View for ZR_TEMP_STORE_TAB'
@ObjectModel.semanticKey: [ 'Formtemplate' ]
define root view entity ZC_TEMP_STORE_TAB
  provider contract transactional_query
  as projection on ZR_TEMP_STORE_TAB
{
  key Formtemplate,
      Attachment,
      Mimetype,
      Filename,
      Xml,
      Zschema,
      Note,
      Lastchangedat

}


