using EmployeeService from '../../srv/service';

annotate EmployeeService.Employees with @UI: {

    HeaderInfo: {
        TypeName: 'Employee',
        TypeNamePlural: 'Employees',
        Title: { Value: name },
        Description: { Value: email }
    },

    Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Employee Details',
            Target: '@UI.FieldGroup#EmployeeDetails'
        }
    ],

    FieldGroup #EmployeeDetails: {
        Data: [
            { Value: ID, Label: 'Employee ID' },
            { Value: name, Label: 'Employee Name' },
            { Value: email, Label: 'Employee Email' },
            { Value: salary, Label: 'Salary' },
            { Value: department_ID, Label: 'Department' }
        ]
    },

    LineItem: [
        { Value: ID },
        { Value: name },
        { Value: email },
        { Value: salary },
        { Value: department.name }
    ]
};