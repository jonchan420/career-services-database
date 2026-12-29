# Career Services Database

A MySQL database that links what a college career center does (events, advising, employer visits) to what happens next (applications, interviews, offers). Designed around Baruch College's Graduate Career Management Center.

**Download:** [career_services.sql](https://github.com/jonchan420/career-services-database/releases/latest/download/career_services.sql) (one file: tables, constraints, sample data and queries) · [Full report (PDF)](report.pdf)

All people and records are fictional. Employer names are real companies, but their data here is made up.

![Entity relationship diagram: students, programs, advisors, events, employers, recruiters, job postings, applications, interviews, offers and decisions](erd.png)

## Questions it answers

The file ends with queries for six scenarios. On the sample data:

1. **Who signs up, and who shows up?** 80 check-ins from 110 registrations across 16 events.
2. **How many students interviewed after attending an event?** 16. This shows order, not cause.
3. **Which employers come to the most events?** Deloitte and Microsoft, with four each.
4. **Which industries draw the most applications?** Financial Services and Technology, with 20 each across 10 postings.
5. **How far do students in each program get?** Applicants, interviews, offers and acceptances, by program.
6. **Which postings lead to interviews?** Several rounds for one application count once.

## Design

- 17 tables, normalized to BCNF.
- Registration and attendance are separate tables, so a no-show is still on record.
- Recruiters link to events and to postings through their own tables, because both relationships are many-to-many.
- Unique constraints allow at most one offer per application and one decision per offer.

One rule isn't enforced by the schema: every posting should have at least one recruiter. Foreign keys can't require that, so it depends on how data is entered.

## Run it

You need MySQL. The script **drops and recreates** a database called `BaruchCareerServices`, then prints the results of every query.

```bash
mysql -u root -p -t < career_services.sql
```

Tested on MySQL 26.7.

## Team

Group project for CIS 9340 (Database Management Systems), Baruch College, Fall 2026, Group 9:

- **Jonathan Chan**: logical model and normalization write-up, meeting logs, final report review
- **Kyal Sin Lin Lei**: coordination, report, scenarios 3 and 4
- **Max Khomiakov**: table definitions
- **Theidy Avella**: key constraints and sample data
- **Brian Lee**: scenarios 1 and 2
- **Peter Botoros**: scenarios 5 and 6
