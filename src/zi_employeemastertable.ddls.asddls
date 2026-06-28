@EndUserText.label: 'Employee Master Table'
@AccessControl.authorizationCheck: #NOT_ALLOWED
@Metadata.allowExtensions: true
define view entity ZI_EmployeeMasterTable
  as select from zhc_employee
  association to parent ZI_EmployeeMasterTable_S as _EmployeeMasterTaAll on $projection.SingletonID = _EmployeeMasterTaAll.SingletonID
{
  key employee_id as EmployeeId,
  first_name as FirstName,
  last_name as LastName,
  department as Department,
  joining_date as JoiningDate,
  is_active as IsActive,
  changed_by as ChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  changed_at as ChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _EmployeeMasterTaAll
}
