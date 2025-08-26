using {car.company as db} from '../db/schema';
service CarCatalog @(path:'CatalogService'){
// service CarCatalog @(path: 'CatalogService')@(requires: [
//     'Admin',
//     'Viewer',
//     'system-user'
// ]) {

    // @restrict: [
    //     {
    //         grant: 'READ',
    //         to   : [
    //             'Viewer',
    //             'Admin',
    //             'system-user'
    //         ]
    //     },
    //     {
    //         grant: 'WRITE',
    //         to   : ['Admin',
    //             'system-user'
    //         ]
    //     }
    // ]
    // @requires: ['Admin','authenticated-user']
    // @cds.redirection.target
    entity Company as projection on db.Company;

    // @restrict: [
    //     {
    //         grant: 'READ',
    //         to   : [
    //             'Viewer',
    //             'Admin',
    //             'system-user'
    //         ]
    //     },
    //     {
    //         grant: 'WRITE',
    //         to   : ['Admin',
    //             'system-user'
    //         ]
    //     }
    // ]
   
    entity Cars    as projection on db.Cars;


    // @restrict: [{
    //     grant: 'READ',
    //     to   : [
    //             'Viewer',
    //             'Admin',
    //             'system-user'
    //         ]
    // }]
    
    entity Country as projection on db.Country;
}


// annotate CarCatalog.Company with @(
//     UI.FieldGroup #GeneratedGroup : {
//         $Type : 'UI.FieldGroupType',
//         Data : [
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'name',
//                 Value : name,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'country_code',
//                 Value : country_code,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'address',
//                 Value : address,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'contactEmail',
//                 Value : contactEmail,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'contactPhone',
//                 Value : contactPhone,
//             },
//         ],
//     },
//     UI.Facets : [
//         {
//             $Type : 'UI.ReferenceFacet',
//             ID : 'GeneratedFacet1',
//             Label : 'General Information',
//             Target : '@UI.FieldGroup#GeneratedGroup',
//         },
//     ],
//     UI.LineItem : [
//         {
//             $Type : 'UI.DataField',
//             Label : 'name',
//             Value : name,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'country_code',
//             Value : country_code,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'address',
//             Value : address,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'contactEmail',
//             Value : contactEmail,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'contactPhone',
//             Value : contactPhone,
//         },
//     ],
// );

// annotate CarCatalog.Company with {
//     country @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Country',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : country_code,
//                 ValueListProperty : 'code',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'name',
//             },
//         ],
//     }
// };

// annotate CarCatalog.Company with {
//     car @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Cars',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : car_ID,
//                 ValueListProperty : 'ID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'model',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'type',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'year',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'price',
//             },
//         ],
//     }
// };