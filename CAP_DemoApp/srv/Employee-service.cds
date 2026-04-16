using {emp.app as EMP} from '../db/employee-dbmodel';
using {V} from '../db/views-model';


@requires: 'authenticatede-user'
service MyService {

    @odata.draft.enabled // For CREATE button - V4 + UI Annotation required
    entity Employees        as select from EMP.Employee;
    entity Departments      as select from EMP.DEPARTMENT;
    entity CentralEmployees as projection on EMP.CentralEmployees;

    @readonly
    entity EmployeeView     as projection on V.EMPLOYEEVIEW;
}
