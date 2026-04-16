namespace V;

using {cuid} from '@sap/cds/common';

@cds.persistence.exists
entity EMPLOYEEVIEW : cuid {
    NAME       : String(255);
    EMAIL_IDL  : String(255);
    DEPARTMENT : String(255)
}
