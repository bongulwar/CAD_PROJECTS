// const cds = require('@sap/cds')
// module.exports = cds.service.impl(srv => {
//     srv.on('READ', 'Output_Data', (Req, next) => { // Data operation (On) 
//         if (1 === 1) {
//             console.log('On Handler');
//             return [];
//         } else {
//             return next(); // Default execution path will continue
//         }
//     });

//     srv.before('READ', 'Output_Data', (Req) => { // Create -- Validation (before) // Read - Authorization ( before).
//         console.log('Before Handler');
//     });
//     srv.after('READ', 'Output_Data', (Req) => { // Create/Update/Delete -- (After - post update activities)// Read onlz columns.
//         console.log('After Handler');
//     });
//     srv.before('READ', 'Output_Data', (Req) => { // Create -- Validation (before) // Read - Authorization ( before).
//         console.log('Before Handler 2');
//     });

//     // Custom Validation

//     srv.before('CREATE', 'Assesments', (data, req) => {
//         if (req.data.Startdate > req.data.EndDate) {
//             req.error({
//                 code: 501,
//                 message: 'End date can\'t be earlier then Start date..',
//                 target: 'in/EndDate'
//             });
//         }
//         if (req.data.DueDate < req.data.Startdate) {
//             req.error({
//                 conde: 501,
//                 message: 'Due Date can not be ealier than Start Date',
//                 target: 'in/DueDate'
//             })
//         }
//         // Now add the correct ID to AugenID
//         req.data.AgendaId = 'Agenda-2';
//     });
//     srv.before('READ', 'Assesments', (req) => {
//         console.log('GET Assesments triigered..!');
//     });
// });

const cds = require('@sap/cds')
class CatalogService extends cds.ApplicationService {
    init() {
        const { Assesments } = require(); //this.entities
        // After READ handler on Books to add discount info
        this.after('READ', 'Assesments', (data, req) => {
            console.log(data);
            data.array.forEach(element => {
                element.OverallStatus = 'On Stack';
                element.OverallStatusCriticallity = 3;
            });
        });
        return super.init()
    }
}
module.exports = { CatalogService }