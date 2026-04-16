namespace btp.c;

using {cuid} from '@sap/cds/common';

entity Assesments : cuid {
    AgendaId                          : String(30);
    Agenda                            : String(50) @mandatory;
    StartDate                         : Date       @mandatory;
    EndDate                           : Date       @mandatory;
    DueDate                           : Date       @mandatory;
    DaysPlanned                       : Integer    @assert.range: [
        7,
        21
    ];
    virtual OverallStatus             : String(50);
    virtual OverallStatusCriticallity : Integer;
    IsObsolete                        : Boolean;
    ResasonComment                    : String(50);
}

@cds.persistence.skip
entity OUTPUT_DATA {
    key ID   : String(36);
        Col1 : String(36);
        Col2 : String(36);
        Col3 : String(36);
}
