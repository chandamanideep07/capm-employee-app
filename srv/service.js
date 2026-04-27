module.exports = (srv) => {

    srv.before('CREATE', 'Employees', (req) => {
        if (!req.data.salary) {
            req.data.salary = 30000;
        }
    });

    srv.after('READ', 'Employees', (data) => {

        const applyBonus = (emp) => {
            if (emp.salary > 55000) {
                emp.bonus = emp.salary * 0.10;
            } else {
                emp.bonus = emp.salary * 0.05;
            }
        };

        if (Array.isArray(data)) {
            data.forEach(applyBonus);
        } else {
            applyBonus(data);
        }
    });

};