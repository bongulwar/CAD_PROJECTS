namespace emp.app;

// https://cap.cloud.sap/docs/cds/common#aspect-cuid
using {
    cuid, // Used in Entity: Employee
    managed
} from '@sap/cds/common';

//create table
entity Employee : cuid, managed {
    NAME       : String(255) @title: 'Emp Name';
    EMAIL_ID   : String(50);
    DEPARTMENT : String(50);
}

entity DEPARTMENT : cuid, managed {
    NAME : String(255);
};

@cds.persistence.exists
entity CentralEmployees : cuid, managed {
    NAME       : String(255);
    EMAIL_ID   : String(255);
    DEPARTMENT : String(30);
};

annotate emp.app.Employee with @(UI: {
    LineItem             : [
        {
            $Type: 'UI.DataField',
            Value: ID,
        },
        {
            $Type: 'UI.DataField',
            Value: NAME,
        },
        {
            $Type: 'UI.DataField',
            Value: EMAIL_ID,
        },
        {
            $Type: 'UI.DataField',
            Value: DEPARTMENT,
        },
    ],

    // Object Page
    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: ID,
            },
            {
                $Type: 'UI.DataField',
                Value: NAME,
            },
            {
                $Type: 'UI.DataField',
                Value: EMAIL_ID,
            },
            {
                $Type: 'UI.DataField',
                Value: DEPARTMENT,
            },
        ],
    }, //FieldGroup # BasicData
    FieldGroup #AdminData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdBy,
            },
            {
                $Type: 'UI.DataField',
                Value: createdAt,
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy,
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy,
            },
        ],
    }, //FieldGroup #AdminData

    Facets               : [
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#BasicData',
            Label : 'General Information',
            ID    : 'idBasicData',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#AdminData',
            Label : 'Admin Information',
            ID    : 'idAdminData',
        },
    ],

} //UI
)

{ //Prperty/Field level annotations
    EMAIL_ID   @(
        title      : 'Title - Email_Id',
        description: 'Description - Email_Id_Des'
    );
    DEPARTMENT @(
        title      : 'Title - Department',
        description: 'Description- Department'
    );
    ID         @(
        title      : 'Emp-ID',
        description: '{i18n>}'
    );
    createdAt;
    createdBy;
    modifiedAt;
    modifiedBy;
    NAME;
};
