// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-brm-mongo.mongodb.js

// Student ID: 35718625
// Student Name: Muhammad Mahad Khan

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// Do not use .pretty() in your code, it is not required
//
// -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
// In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("mkha0214");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


db.brm_customer_quotes.drop();



db.createCollection("brm_customer_quotes");

db.brm_customer_quotes.insertMany([
    {
        "_id": 1,
        "customer_name": "Michael Benjamin",
        "customer_business": "FreshBox",
        "customer_address": "55 Lonsdale Street, Melbourne, 3008",
        "customer_phone": "0478901017",
        "customer_stats": {
            "number_of_quotes": 4,
            "number_of_jobs": 4,
            "total_paid_jobcost": "$3,465.00",
            "total_unpaid_jobcost": "$1,600.00"
        },
        "quotes": [
            {
                "quote_no": 1,
                "quote_prepared_on": "01-May-2026",
                "preferred_start_date": "05-May-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Sydney NSW 2000",
                "quote_cost": "$1,250.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,250.00"
            },
            {
                "quote_no": 9,
                "quote_prepared_on": "09-May-2026",
                "preferred_start_date": "20-May-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Melbourne VIC 3000",
                "quote_cost": "$1,150.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,190.00"
            },
            {
                "quote_no": 17,
                "quote_prepared_on": "17-May-2026",
                "preferred_start_date": "05-Jun-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Adelaide SA 5000",
                "quote_cost": "$1,625.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,600.00"
            },
            {
                "quote_no": 21,
                "quote_prepared_on": "21-May-2026",
                "preferred_start_date": "13-Jun-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Newcastle NSW 2300",
                "quote_cost": "$990.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,025.00"
            }
        ]
    },
    {
        "_id": 2,
        "customer_name": "James",
        "customer_business": "J Wood and Gravel",
        "customer_address": "15 George Street, Sydney, 2000",
        "customer_phone": "0412345001",
        "customer_stats": {
            "number_of_quotes": 4,
            "number_of_jobs": 4,
            "total_paid_jobcost": "$6,680.00",
            "total_unpaid_jobcost": "$1,625.00"
        },
        "quotes": [
            {
                "quote_no": 2,
                "quote_prepared_on": "02-May-2026",
                "preferred_start_date": "06-May-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Brisbane QLD 4000",
                "quote_cost": "$1,580.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,625.00"
            },
            {
                "quote_no": 10,
                "quote_prepared_on": "10-May-2026",
                "preferred_start_date": "22-May-2026",
                "start_location": "Brisbane QLD 4000",
                "end_location": "Adelaide SA 5000",
                "quote_cost": "$1,850.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,850.00"
            },
            {
                "quote_no": 18,
                "quote_prepared_on": "18-May-2026",
                "preferred_start_date": "07-Jun-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Sydney NSW 2000",
                "quote_cost": "$4,050.00",
                "assigned_to_job": "Y",
                "job_cost": "$4,050.00"
            },
            {
                "quote_no": 22,
                "quote_prepared_on": "22-May-2026",
                "preferred_start_date": "15-Jun-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Ballarat VIC 3350",
                "quote_cost": "$780.00",
                "assigned_to_job": "Y",
                "job_cost": "$780.00"
            }
        ]
    },
    {
        "_id": 3,
        "customer_name": "Brook",
        "customer_business": "Western Chocolatery",
        "customer_address": "23 Murray Street, Perth, 6000",
        "customer_phone": "0445678004",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 3,
            "total_paid_jobcost": "$2,050.00",
            "total_unpaid_jobcost": "$4,810.00"
        },
        "quotes": [
            {
                "quote_no": 3,
                "quote_prepared_on": "03-May-2026",
                "preferred_start_date": "08-May-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Adelaide SA 5000",
                "quote_cost": "$2,100.00",
                "assigned_to_job": "Y",
                "job_cost": "$2,050.00"
            },
            {
                "quote_no": 11,
                "quote_prepared_on": "11-May-2026",
                "preferred_start_date": "24-May-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Brisbane QLD 4000",
                "quote_cost": "$4,100.00",
                "assigned_to_job": "Y",
                "job_cost": "$4,050.00"
            },
            {
                "quote_no": 23,
                "quote_prepared_on": "23-May-2026",
                "preferred_start_date": "17-Jun-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Fremantle WA 6160",
                "quote_cost": "$720.00",
                "assigned_to_job": "Y",
                "job_cost": "$760.00"
            }
        ]
    },
    {
        "_id": 4,
        "customer_name": "Alexander Noah",
        "customer_business": "-",
        "customer_address": "56 Bourke Street, Melbourne, 3001",
        "customer_phone": "0478901007",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 3,
            "total_paid_jobcost": "$4,375.00",
            "total_unpaid_jobcost": "-"
        },
        "quotes": [
            {
                "quote_no": 4,
                "quote_prepared_on": "04-May-2026",
                "preferred_start_date": "10-May-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Adelaide SA 5000",
                "quote_cost": "$1,325.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,325.00"
            },
            {
                "quote_no": 12,
                "quote_prepared_on": "12-May-2026",
                "preferred_start_date": "26-May-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Sydney NSW 2000",
                "quote_cost": "$1,650.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,700.00"
            },
            {
                "quote_no": 24,
                "quote_prepared_on": "24-May-2026",
                "preferred_start_date": "19-Jun-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Mount Gambier SA 5290",
                "quote_cost": "$1,350.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,350.00"
            }
        ]
    },
    {
        "_id": 5,
        "customer_name": "Jack Ethan",
        "customer_business": "-",
        "customer_address": "61 Ann Street, Brisbane, 4101",
        "customer_phone": "0434567013",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 3,
            "total_paid_jobcost": "$3,600.00",
            "total_unpaid_jobcost": "$2,350.00"
        },
        "quotes": [
            {
                "quote_no": 5,
                "quote_prepared_on": "05-May-2026",
                "preferred_start_date": "12-May-2026",
                "start_location": "Brisbane QLD 4000",
                "end_location": "Sydney NSW 2000",
                "quote_cost": "$1,475.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,500.00"
            },
            {
                "quote_no": 13,
                "quote_prepared_on": "13-May-2026",
                "preferred_start_date": "28-May-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Perth WA 6000",
                "quote_cost": "$3,600.00",
                "assigned_to_job": "Y",
                "job_cost": "$3,600.00"
            },
            {
                "quote_no": 25,
                "quote_prepared_on": "25-May-2026",
                "preferred_start_date": "21-Jun-2026",
                "start_location": "Brisbane QLD 4000",
                "end_location": "Toowoomba QLD 4350",
                "quote_cost": "$820.00",
                "assigned_to_job": "Y",
                "job_cost": "$850.00"
            }
        ]
    },
    {
        "_id": 6,
        "customer_name": "Sophie Amelia",
        "customer_business": "-",
        "customer_address": "29 Barrack Street, Perth, 6009",
        "customer_phone": "0445678014",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 3,
            "total_paid_jobcost": "$4,375.00",
            "total_unpaid_jobcost": "$3,825.00"
        },
        "quotes": [
            {
                "quote_no": 6,
                "quote_prepared_on": "06-May-2026",
                "preferred_start_date": "14-May-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Melbourne VIC 3000",
                "quote_cost": "$3,250.00",
                "assigned_to_job": "Y",
                "job_cost": "$3,250.00"
            },
            {
                "quote_no": 14,
                "quote_prepared_on": "14-May-2026",
                "preferred_start_date": "30-May-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Perth WA 6000",
                "quote_cost": "$3,900.00",
                "assigned_to_job": "Y",
                "job_cost": "$3,825.00"
            },
            {
                "quote_no": 26,
                "quote_prepared_on": "26-May-2026",
                "preferred_start_date": "23-Jun-2026",
                "start_location": "Sydney NSW 2000",
                "end_location": "Canberra ACT 2600",
                "quote_cost": "$1,125.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,125.00"
            }
        ]
    },
    {
        "_id": 7,
        "customer_name": "Kate Evelyn",
        "customer_business": "Miller Co.",
        "customer_address": "72 Cavill Avenue, Brisbane, 4217",
        "customer_phone": "0489012018",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 2,
            "total_paid_jobcost": "$3,640.00",
            "total_unpaid_jobcost": "-"
        },
        "quotes": [
            {
                "quote_no": 7,
                "quote_prepared_on": "07-May-2026",
                "preferred_start_date": "16-May-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Perth WA 6000",
                "quote_cost": "$1,980.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,940.00"
            },
            {
                "quote_no": 15,
                "quote_prepared_on": "15-May-2026",
                "preferred_start_date": "01-Jun-2026",
                "start_location": "Brisbane QLD 4000",
                "end_location": "Melbourne VIC 3000",
                "quote_cost": "$1,700.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,700.00"
            },
            {
                "quote_no": 27,
                "quote_prepared_on": "27-May-2026",
                "preferred_start_date": "25-Jun-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Canberra ACT 2600",
                "quote_cost": "$1,420.00",
                "assigned_to_job": "N",
                "job_cost": "-"
            }
        ]
    },
    {
        "_id": 8,
        "customer_name": "Emma",
        "customer_business": "Kreate Curtain",
        "customer_address": "42 Collins Street, Melbourne, 3000",
        "customer_phone": "0423456002",
        "customer_stats": {
            "number_of_quotes": 3,
            "number_of_jobs": 2,
            "total_paid_jobcost": "$1,310.00",
            "total_unpaid_jobcost": "$1,760.00"
        },
        "quotes": [
            {
                "quote_no": 8,
                "quote_prepared_on": "08-May-2026",
                "preferred_start_date": "18-May-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Brisbane QLD 4000",
                "quote_cost": "$1,760.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,760.00"
            },
            {
                "quote_no": 16,
                "quote_prepared_on": "16-May-2026",
                "preferred_start_date": "03-Jun-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Melbourne VIC 3000",
                "quote_cost": "$1,280.00",
                "assigned_to_job": "Y",
                "job_cost": "$1,310.00"
            },
            {
                "quote_no": 28,
                "quote_prepared_on": "28-May-2026",
                "preferred_start_date": "27-Jun-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Brisbane QLD 4000",
                "quote_cost": "$2,300.00",
                "assigned_to_job": "N",
                "job_cost": "-"
            }
        ]
    },
    {
        "_id": 9,
        "customer_name": "William",
        "customer_business": "Best Fruit and Veg",
        "customer_address": "67 King William Street, Adelaide, 5000",
        "customer_phone": "0456789005",
        "customer_stats": {
            "number_of_quotes": 2,
            "number_of_jobs": 1,
            "total_paid_jobcost": "$950.00",
            "total_unpaid_jobcost": "-"
        },
        "quotes": [
            {
                "quote_no": 19,
                "quote_prepared_on": "19-May-2026",
                "preferred_start_date": "09-Jun-2026",
                "start_location": "Melbourne VIC 3000",
                "end_location": "Geelong VIC 3220",
                "quote_cost": "$950.00",
                "assigned_to_job": "Y",
                "job_cost": "$950.00"
            },
            {
                "quote_no": 29,
                "quote_prepared_on": "29-May-2026",
                "preferred_start_date": "29-Jun-2026",
                "start_location": "Perth WA 6000",
                "end_location": "Darwin NT 0800",
                "quote_cost": "$4,350.00",
                "assigned_to_job": "N",
                "job_cost": "-"
            }
        ]
    },
    {
        "_id": 10,
        "customer_name": "Grace",
        "customer_business": "-",
        "customer_address": "45 Rundle Mall, Adelaide, 5006",
        "customer_phone": "0401234010",
        "customer_stats": {
            "number_of_quotes": 2,
            "number_of_jobs": 1,
            "total_paid_jobcost": "-",
            "total_unpaid_jobcost": "$900.00"
        },
        "quotes": [
            {
                "quote_no": 20,
                "quote_prepared_on": "20-May-2026",
                "preferred_start_date": "11-Jun-2026",
                "start_location": "Brisbane QLD 4000",
                "end_location": "Gold Coast QLD 4217",
                "quote_cost": "$875.00",
                "assigned_to_job": "Y",
                "job_cost": "$900.00"
            },
            {
                "quote_no": 30,
                "quote_prepared_on": "30-May-2026",
                "preferred_start_date": "01-Jul-2026",
                "start_location": "Darwin NT 0800",
                "end_location": "Perth WA 6000",
                "quote_cost": "$4,200.00",
                "assigned_to_job": "N",
                "job_cost": "-"
            }
        ]
    },
    {
        "_id": 18,
        "customer_name": "Victoria Ella",
        "customer_business": "Flintstone Store",
        "customer_address": "94 Henley Beach Road, Adelaide, 5095",
        "customer_phone": "0401234020",
        "customer_stats": {
            "number_of_quotes": 1,
            "number_of_jobs": 0,
            "total_paid_jobcost": "-",
            "total_unpaid_jobcost": "-"
        },
        "quotes": [
            {
                "quote_no": 300,
                "quote_prepared_on": "17-May-2026",
                "preferred_start_date": "25-May-2026",
                "start_location": "29 Kuranda Road, Adelaide SA 5030",
                "end_location": "9 Albatros Drive, Mount Gambier SA 5270",
                "quote_cost": "$1,000.00",
                "assigned_to_job": "N",
                "job_cost": "-"
            }
        ]
    }
]);



db.brm_customer_quotes.find({});


// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

db.brm_customer_quotes.find(
    {
        "customer_address": /Melbourne/,
        "customer_stats.number_of_quotes": { $gte: 2 }
    },
    {
        "_id": 1,
        "customer_name": 1,
        "customer_address": 1,
        "customer_phone": 1,
        "customer_stats.number_of_quotes": 1,
        "customer_stats.number_of_jobs": 1,
        "customer_stats.total_paid_jobcost": 1,
        "customer_stats.total_unpaid_jobcost": 1
    }
);



// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


db.brm_customer_quotes.insertOne({
    "_id": 1001,
    "customer_name": "Patrick Bosse",
    "customer_business": "-",
    "customer_address": "12 King Street, Adelaide, 5000",
    "customer_phone": "0411100101",
    "customer_stats": {
        "number_of_quotes": 0,
        "number_of_jobs": 0,
        "total_paid_jobcost": "-",
        "total_unpaid_jobcost": "-"
    },
    "quotes": []
});



db.brm_customer_quotes.find({ "_id": 1001 });



db.brm_customer_quotes.updateOne(
    { "_id": 1001 },
    {
        $set: {
            "customer_stats.number_of_quotes": 1,
            "customer_stats.number_of_jobs": 1,
            "customer_stats.total_paid_jobcost": "$3,200.00",
            "customer_stats.total_unpaid_jobcost": "-"
        },
        $push: {
            "quotes": {
                "quote_no": 2002,
                "quote_prepared_on": "01-Jul-2026",
                "preferred_start_date": "05-Jul-2026",
                "start_location": "Adelaide SA 5000",
                "end_location": "Melbourne VIC 3000",
                "quote_cost": "$3,200.00",
                "assigned_to_job": "Y",
                "job_cost": "$3,200.00"
            }
        }
    }
);



db.brm_customer_quotes.find({ "_id": 1001 });


// End of file - do not remove
