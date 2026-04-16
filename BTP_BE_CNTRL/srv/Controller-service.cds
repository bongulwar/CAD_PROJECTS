using {btp.c as b} from '../db/db-model';

//@impl: 'srv/cat-service2.js'
service MyControllerService 
@(impl: './Controller-service2.js')
{
    @odata.draft.enabled
    entity Assesments  as projection on b.Assesments;

    @readonly
    entity Output_Data as projection on b.OUTPUT_DATA;
}

annotate MyControllerService.Assesments with @(UI: {
    //List Page
    LineItem             : [
        {
            $Type: 'UI.DataField',
            Value: AgendaId,
        },
        {
            $Type: 'UI.DataField',
            Value: Agenda,
        },
        {
            $Type: 'UI.DataField',
            Value: StartDate,
        },
        {
            $Type: 'UI.DataField',
            Value: EndDate,
        },
        {
            $Type: 'UI.DataField',
            Value: DueDate,
        },
        {
            $Type: 'UI.DataField',
            Value: DaysPlanned,
        },
        {
            $Type: 'UI.DataField',
            Value: OverallStatus,
            Criticality : OverallStatusCriticallity,
        },
        {
            $Type: 'UI.DataField',
            Value: ResasonComment,
        },
    ],
    //Object Page
    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: Agenda,
            },
            {
                $Type: 'UI.DataField',
                Value: StartDate,
            },
            {
                $Type: 'UI.DataField',
                Value: EndDate,
            },
            {
                $Type: 'UI.DataField',
                Value: DueDate,
            },
            {
                $Type: 'UI.DataField',
                Value: DaysPlanned,
            },
            {
                $Type: 'UI.DataField',
                Value: ResasonComment,
            },
        ],
    },
    Facets               : [{
        $Type : 'UI.ReferenceFacet',
        Target: '@UI.FieldGroup#BasicData',
    }, ],
}, ) {
    AgendaId                  @title: 'Agenda ID';
    Agenda                    @title: 'Agenda';
    StartDate                 @title: 'Start Date';
    EndDate                   @title: 'End Date';
    DueDate                   @title: 'DueDate';
    DaysPlanned               @title: 'Days Planned';
    OverallStatus             @title: 'OverallStaus';
    OverallStatusCriticallity @title: 'OverAllStatus';
    IsObsolete                @title: 'Is Obsolete';
    ResasonComment            @title: 'Reason Comment';
};
