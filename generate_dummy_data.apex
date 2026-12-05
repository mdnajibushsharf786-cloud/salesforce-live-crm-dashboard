List<String> industries = new List<String>{'Technology', 'Finance', 'Healthcare', 'Manufacturing', 'Retail'};
List<String> countries = new List<String>{'India', 'United States', 'United Kingdom', 'Germany', 'United Arab Emirates'};
List<String> cities = new List<String>{'Bengaluru', 'New York', 'London', 'Berlin', 'Dubai'};
List<String> stages = new List<String>{'Prospecting', 'Qualification', 'Proposal/Price Quote', 'Negotiation/Review', 'Closed Won', 'Closed Lost'};
List<String> sources = new List<String>{'Web', 'Phone Inquiry', 'Partner Referral', 'Purchased List', 'Other'};
List<String> ratings = new List<String>{'Hot', 'Warm', 'Cold'};

// 1. Insert 15 Accounts
List<Account> accs = new List<Account>();
for (Integer i = 1; i <= 15; i++) {
    Integer idx = Math.mod(i - 1, 5);
    accs.add(new Account(
        Name = 'Acme Global Corp ' + i,
        Industry = industries[idx],
        Type = (Math.mod(i, 2) == 0) ? 'Customer - Direct' : 'Customer - Channel',
        BillingCountry = countries[idx],
        BillingCity = cities[idx],
        AnnualRevenue = 500000 + (i * 125000),
        NumberOfEmployees = 50 + (i * 25),
        Rating = ratings[Math.mod(i, 3)]
    ));
}
insert accs;

// 2. Insert 30 Contacts linked to Accounts
List<Contact> cons = new List<Contact>();
for (Integer i = 0; i < accs.size(); i++) {
    for (Integer j = 1; j <= 2; j++) {
        cons.add(new Contact(
            FirstName = (j == 1) ? 'Aarav' : 'Priya',
            LastName = 'Contact' + (i + 1) + '_' + j,
            Title = (j == 1) ? 'VP of Operations' : 'Procurement Manager',
            Email = 'contact' + (i + 1) + '_' + j + '@example.com',
            AccountId = accs[i].Id
        ));
    }
}
insert cons;

// 3. Insert 60 Opportunities linked to Accounts
List<Opportunity> opps = new List<Opportunity>();
for (Integer i = 0; i < 60; i++) {
    Account a = accs[Math.mod(i, accs.size())];
    opps.add(new Opportunity(
        Name = a.Name + ' - Deal #' + (i + 1),
        AccountId = a.Id,
        StageName = stages[Math.mod(i, stages.size())],
        CloseDate = Date.today().addDays(-240 + (i * 5)),
        Amount = 15000 + (Math.mod(i * 7, 20) * 5000),
        LeadSource = sources[Math.mod(i, sources.size())],
        Type = (Math.mod(i, 2) == 0) ? 'New Customer' : 'Existing Customer - Upgrade'
    ));
}
insert opps;

// 4. Insert 30 Leads
List<Lead> leads = new List<Lead>();
for (Integer i = 1; i <= 30; i++) {
    Integer idx = Math.mod(i - 1, 5);
    leads.add(new Lead(
        FirstName = 'LeadFirst' + i,
        LastName = 'LeadLast' + i,
        Company = 'Prospect Ventures ' + i,
        Industry = industries[idx],
        LeadSource = sources[idx],
        Status = (Math.mod(i, 2) == 0) ? 'Working - Contacted' : 'Open - Not Contacted',
        Rating = ratings[Math.mod(i, 3)],
        AnnualRevenue = 250000 + (i * 30000),
        Email = 'lead' + i + '@prospect.example.com'
    ));
}
insert leads;
