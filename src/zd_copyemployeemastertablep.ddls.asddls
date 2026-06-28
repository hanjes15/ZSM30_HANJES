@EndUserText.label: 'Copy Employee Master Table'
define abstract entity ZD_CopyEmployeeMasterTableP
{
  @EndUserText.label: 'New EmployeeID'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: EmployeeId' )
  EmployeeId : ZHC_EMPLOYEEID;
}
