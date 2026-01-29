
@feature_create_job_opening
Feature: CreateJobOpening

  Background: 
    Given the user is on the Dashboard

  @navigate-job-opening
  Scenario Outline: Create Job Opening
    When the user clicks on the "Job Opening" option in the side navigation
    Then the Job Opening screen should be displayed
    And the "Add Job Opening" button should be visible

    Examples:
      |   |

  @open_job_opening_form
  Scenario Outline: Create Job Opening
    When the recruiter clicks the Add Job Opening button
    Then the Create New Job Opening form should be opened
    And the Save and Cancel buttons should be displayed

    Examples:
      | title                  |
      | Create Job Opening     |

  @valid-job-opening
  Scenario Outline: Create Job Opening
    When I select "<job_role>"
    And I select "<location>"
    And I enter "<min_experience>" as Minimum Experience
    And I enter "<max_experience>" as Maximum Experience
    And I enter "<qualification>" as Qualification
    And I enter "<short_job_description>" as Short Job Description
    And I enter "<responsibilities>" as Responsibilities
    And I click on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list

    Examples:
      | job_role          | location   | min_experience | max_experience | qualification       | short_job_description             | responsibilities                               |
      | Software Engineer  | New York   | 2              | 5              | Bachelor's Degree    | This is a short job description. | 1. Develop software solutions. 2. Collaborate with team members. |

  @create-job-opening
  Scenario Outline: Create Job Opening with Optional Fields Left Blank
    Given the recruiter selects "<job_role>"
    And the recruiter selects "<location>"
    And the recruiter enters "<min_experience>"
    And the recruiter leaves Maximum Experience blank
    And the recruiter enters "<qualification>"
    And the recruiter leaves Responsibilities blank
    When the recruiter clicks on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list

    Examples:
      | job_role          | location   | min_experience | qualification        |
      | Software Engineer  | New York   | 3              | Bachelor's Degree     |

  @valid-job-opening
  Scenario Outline: Create Job Opening
    When the recruiter selects a Job Role "<job_role>"
    And the recruiter selects a Location "<location>"
    And the recruiter enters Minimum Experience "<min_experience>"
    And the recruiter enters Maximum Experience "<max_experience>"
    And the recruiter enters Qualification "<qualification>"
    And the recruiter enters Tags "<tags>"
    And the recruiter clicks on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list with the correct tags

    Examples:
      | job_role         | location   | min_experience | max_experience | qualification      | tags                     |
      | Software Engineer | New York   | 2              | 5              | Bachelor's Degree   | Java, Python, SQL       |

  @valid-job-opening
  Scenario Outline: Create Job Opening
    When the recruiter selects "<job_role>"
    And the recruiter selects "<location>"
    And the recruiter enters "<minimum_experience>"
    And the recruiter enters "<maximum_experience>"
    And the recruiter enters "<qualification>"
    And the recruiter selects "<vendor>"
    And the recruiter clicks on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list with the correct vendor

    Examples:
      | job_role          | location    | minimum_experience | maximum_experience | qualification      | vendor    |
      | Software Engineer  | New York    | 2                  | 5                  | Bachelor's Degree   | Vendor A  |

@valid-job-opening
Scenario Outline: Create Job Opening
  When I select the job role "<job_role>"
  And I select the location "<location>"
  And I enter the minimum experience "<min_experience>"
  And I enter the maximum experience "<max_experience>"
  And I enter the qualification "<qualification>"
  And I select the work mode "<work_mode>"
  And I click on "Save"
  Then the job opening should be saved successfully
  And the job opening should be available in the Job Opening list with the correct work mode

  Examples:
    | job_role          | location    | min_experience | max_experience | qualification      | work_mode |
    | Software Engineer  | New York    | 2              | 5              | Bachelor's Degree   | Remote    |

@valid-job-opening
Scenario Outline: Create Job Opening
  When the recruiter selects a Job Role "<job_role>"
  And the recruiter selects a Location "<location>"
  And the recruiter enters Minimum Experience "<min_experience>"
  And the recruiter enters Maximum Experience "<max_experience>"
  And the recruiter enters Qualification "<qualification>"
  And the recruiter enters a valid Department "<department>"
  And the recruiter clicks on "Save"
  Then the job opening should be saved successfully
  And the job opening should be available in the Job Opening list with the correct department

  Examples:
    | job_role        | location   | min_experience | max_experience | qualification     | department   |
    | Software Engineer| New York  | 2              | 5              | Bachelor's Degree | Engineering   |

  @valid_job_opening
  Scenario Outline: Create Job Opening
    When the recruiter selects the job role "<job_role>"
    And the recruiter selects the location "<location>"
    And the recruiter enters minimum experience "<min_experience>"
    And the recruiter enters maximum experience "<max_experience>"
    And the recruiter enters qualification "<qualification>"
    And the recruiter enters a valid industry type "<industry_type>"
    And the recruiter clicks on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list with the correct industry type

    Examples:
      | job_role          | location   | min_experience | max_experience | qualification      | industry_type         |
      | Software Engineer  | New York   | 2              | 5              | Bachelor's Degree   | Information Technology |

  @valid_job_opening
  Scenario Outline: Create Job Opening
    When the user selects a Job Role
    And the user selects a Location
    And the user enters Minimum Experience
    And the user enters Maximum Experience
    And the user enters Qualification
    And the user enters valid Primary Skills
    And the user enters valid Secondary Skills
    And the user clicks on "Save"
    Then the job opening should be saved successfully
    And the job opening should be available in the Job Opening list with the correct skills

    Examples:
      | Job Role      | Location      | Minimum Experience | Maximum Experience | Qualification | Primary Skills | Secondary Skills |
      | Software Engineer | New York | 2 years           | 5 years           | Bachelor's     | Java           | Python           |
