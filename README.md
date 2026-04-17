# Saucedemo_UI_Automation
UI tests for the Saucedemo site

## Prerequisites
Make sure you have these on your machine before proceeding
- Python 3.x
- Node.js (required by Browser library)

## Installation
Run the following commands after installing the prerequisites
```pip install robotframework robotframework-browser```

```rfbrowser init```

## Running the project itself
To run the project, run the following command from project:

```robot tests/```

To run the project with different accounts than the default one (standard_user), run the following:

```robot -v DEFAULT_USERNAME:[USERNAME_HERE] tests/```

As an example you can run:

```robot -v DEFAULT_USERNAME:problem_user tests/```

Where the value for [USERNAME_HERE] is one of the following:
- standard_user     <----- **default**
- locked_out_user
- problem_user
- performance_glitch_user
- error_user
- visual_user