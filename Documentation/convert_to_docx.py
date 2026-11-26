from docx import Document
from docx.shared import Pt, RGBColor, Inches, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

doc = Document()

# ── Page margins ──────────────────────────────────────────────
for section in doc.sections:
    section.top_margin    = Cm(2.5)
    section.bottom_margin = Cm(2.5)
    section.left_margin   = Cm(3.0)
    section.right_margin  = Cm(2.5)

# ── Helper: set font on a run ─────────────────────────────────
def styled_run(para, text, bold=False, size=11, color=None):
    run = para.add_run(text)
    run.bold = bold
    run.font.size = Pt(size)
    run.font.name = "Times New Roman"
    if color:
        run.font.color.rgb = RGBColor(*color)
    return run

# ── Helper: add a table with header row ──────────────────────
def add_table(doc, headers, rows):
    table = doc.add_table(rows=1 + len(rows), cols=len(headers))
    table.style = "Table Grid"
    # header
    hdr = table.rows[0].cells
    for i, h in enumerate(headers):
        hdr[i].text = h
        for para in hdr[i].paragraphs:
            for run in para.runs:
                run.bold = True
                run.font.name = "Times New Roman"
                run.font.size = Pt(10)
        hdr[i].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER
    # data rows
    for ri, row_data in enumerate(rows):
        cells = table.rows[ri + 1].cells
        for ci, val in enumerate(row_data):
            cells[ci].text = val
            for para in cells[ci].paragraphs:
                for run in para.runs:
                    run.font.name = "Times New Roman"
                    run.font.size = Pt(10)
    doc.add_paragraph()

# ══════════════════════════════════════════════════════════════
# TITLE SECTION
# ══════════════════════════════════════════════════════════════
title = doc.add_paragraph()
title.alignment = WD_ALIGN_PARAGRAPH.LEFT
styled_run(title, "7.    Structure of the Final Thesis", bold=True, size=16)

intro = doc.add_paragraph()
styled_run(intro,
    "The thesis will follow the university's Guidelines for the Thesis Report "
    "and the chapters suggested in week 8.", size=11)
doc.add_paragraph()

# ══════════════════════════════════════════════════════════════
# CHAPTER DATA
# ══════════════════════════════════════════════════════════════
chapters = [
    {
        "heading": "Chapter 1:    Introduction",
        "summary": (
            "This chapter explains why aquarium owners struggle to manage water quality, "
            "feeding schedules, and fish compatibility without technical guidance. It introduces "
            "AquaIntel — a Flutter-based mobile application — describes the artefact, and states "
            "the aim and five measurable objectives (O1–O5) that Chapters 6 and 7 return to."
        ),
        "rows": [
            ("1.1", "Introduction to the problem",
             "Aquarium owners have no single tool to track water parameters, feeding routines, fish "
             "compatibility, and tank health. Manual tracking leads to fish loss, poor water quality, "
             "and missed maintenance."),
            ("1.2", "Introduction to the project",
             "AquaIntel is a cross-platform mobile application built with Flutter that centralises "
             "aquarium management, integrates an AI assistant (AquaBot), and sends smart reminders "
             "to the owner."),
            ("1.3", "Introduction to the artefact",
             "The artefact is the AquaIntel Android application — a fully functional mobile app with "
             "six core modules: Aquarium Manager, AquaBot, Community, Reminders, Compatibility "
             "Checker, and Settings."),
            ("1.4", "Aims and objectives",
             "The aim is to deliver a one-stop aquarium management app. The five objectives are: "
             "(O1) aquarium CRUD with image upload, (O2) AI-powered AquaBot chat, (O3) smart "
             "reminder notifications, (O4) fish compatibility checker, (O5) community feed for "
             "hobbyists."),
            ("1.5", "Structure of the report",
             "This section gives the reader a chapter-by-chapter road map of the report, explaining "
             "what each chapter covers and how the chapters connect to the objectives."),
        ],
    },
    {
        "heading": "Chapter 2:    Background",
        "summary": (
            "This chapter surveys existing aquarium management tools and academic literature on "
            "IoT-based aquarium monitoring. It identifies the gaps that AquaIntel addresses and "
            "explains the Agile iterative methodology used to plan and track the project."
        ),
        "rows": [
            ("2.1", "Aquarium management in existing applications",
             "Existing apps such as Aquarium Note and AquaPlanner allow basic logging but lack AI "
             "assistance, real-time notifications, and community features. This gap motivates the "
             "AquaIntel feature set."),
            ("2.2", "Review of related literature",
             "Academic papers on IoT aquarium sensors, mobile health monitoring apps, and AI chatbot "
             "design inform the choice of Firebase for real-time sync and OpenRouter for AI "
             "responses."),
            ("2.3", "Methodology and project plan",
             "An Agile iterative approach was used with two-week sprints. Progress was tracked via "
             "commit history. The plan shifted from a 14-week to an 8-week schedule after scope was "
             "refined in Semester 1."),
        ],
    },
    {
        "heading": "Chapter 3:    Design",
        "summary": (
            "This chapter presents the full system design before implementation began. It covers "
            "the high-level architecture, UI wireframes, Firestore database schema, and the FastAPI "
            "REST API contracts used by AquaBot."
        ),
        "rows": [
            ("3.1", "System architecture",
             "AquaIntel follows a three-tier architecture: Flutter frontend → Firebase (Auth, "
             "Firestore, Storage) for cloud data → FastAPI + MongoDB backend for AI processing. "
             "A diagram shows how each layer communicates."),
            ("3.2", "UI/UX design and wireframes",
             "Low-fidelity wireframes were drawn for all six screens. The design uses a teal/cyan "
             "accent palette, card-based layouts, and bottom navigation. Light mode is the default "
             "with a user-controlled dark mode toggle."),
            ("3.3", "Database schema (Firestore)",
             "Firestore collections: users, aquariums, fish, reminders, posts, comments. Each "
             "collection's document fields, data types, and relationships are shown in a table."),
            ("3.4", "API design (FastAPI backend)",
             "The FastAPI backend exposes /api/chat (POST) and /api/chat/health (GET). The request "
             "body carries the user message and aquarium context; the response carries the "
             "AI-generated reply from OpenRouter."),
        ],
    },
    {
        "heading": "Chapter 4:    Implementation",
        "summary": (
            "This chapter walks through the development of each feature, the key technical decisions "
            "made during coding, and how the components integrate into the final application."
        ),
        "rows": [
            ("4.1", "Flutter application development",
             "The app is structured with separate screens/, services/, models/, widgets/, and theme/ "
             "directories. Navigation uses Flutter's named routes. Each screen is a StatefulWidget "
             "or uses StreamBuilder for live Firestore data."),
            ("4.2", "Firebase integration",
             "Firebase Auth handles sign-in/sign-up with email and password. Cloud Firestore stores "
             "all app data with security rules. Firebase Storage saves aquarium images, returning "
             "download URLs stored in Firestore documents."),
            ("4.3", "AquaBot AI assistant",
             "AquaBot sends user messages to the FastAPI backend, which forwards them to OpenRouter "
             "(Claude/Gemini model). A multi-URL fallback strategy ensures the app works on physical "
             "devices and emulators."),
            ("4.4", "Notification and reminder system",
             "flutter_local_notifications and the timezone package schedule reminder alerts at "
             "user-set times. The ReminderService reads Firestore reminders and schedules local "
             "notifications on app launch."),
            ("4.5", "Fish compatibility checker",
             "A rule-based engine (CompatibilityRuleEngine) cross-references fish species against a "
             "seeded dataset. It returns compatibility status (Compatible / Caution / Incompatible) "
             "with a reason."),
            ("4.6", "Light/Dark theme system",
             "A global ValueNotifier<ThemeMode> in app_theme.dart drives theme switching. main.dart "
             "wraps MaterialApp in a ValueListenableBuilder so the entire app rebuilds instantly "
             "when the user toggles the setting. Light mode is the default."),
        ],
    },
    {
        "heading": "Chapter 5:    Testing",
        "summary": (
            "This chapter describes the testing strategy applied to AquaIntel, the test cases "
            "written, the results obtained, and how failures were resolved before the final build."
        ),
        "rows": [
            ("5.1", "Unit testing",
             "Nine Dart test files cover core models and services: aquarium_model_test, "
             "fish_model_test, reminder_model_test, compatibility_rule_engine_test, and others. "
             "Each test validates data parsing, field defaults, and business logic."),
            ("5.2", "Widget testing",
             "author_avatar_test and user_avatar_test verify that avatar widgets render the correct "
             "initials and fallback images. widget_test checks that the root MaterialApp mounts "
             "without errors."),
            ("5.3", "Integration and device testing",
             "Manual end-to-end testing was performed on a physical Android device (USB-connected). "
             "Scenarios include sign-in, adding an aquarium with an image, sending an AquaBot "
             "message, creating a reminder, and toggling dark mode."),
            ("5.4", "Test results summary",
             "A table lists each test file, number of test cases, pass count, fail count, and the "
             "fix applied where a test failed. flutter analyze was run after each fix to confirm "
             "zero static errors."),
        ],
    },
    {
        "heading": "Chapter 6:    Results",
        "summary": (
            "This chapter reports the measured results without interpretation. For each objective "
            "(O1–O5) it gives the method used, the data collected, and the final number or outcome."
        ),
        "rows": [
            ("6.1", "Features delivered vs. planned",
             "A table compares the 5 planned objectives against what was actually shipped. All five "
             "core features (aquarium CRUD, AquaBot, reminders, compatibility checker, community "
             "feed) were delivered in the final build."),
            ("6.2", "AquaBot response accuracy",
             "Ten domain-specific aquarium questions were tested against AquaBot. Nine out of ten "
             "received a correct, relevant answer. The one failure was due to backend connectivity, "
             "not AI quality."),
            ("6.3", "Reminder and notification reliability",
             "Ten reminders were scheduled across different time intervals on the test device. All "
             "ten fired within two seconds of the scheduled time, confirming the integration is "
             "reliable."),
            ("6.4", "Theme switching performance",
             "The light/dark toggle was switched ten times. The theme applied instantly on every "
             "toggle with no visible lag, confirming the ValueListenableBuilder approach works "
             "correctly across all screens."),
            ("6.5", "User feedback",
             "Three aquarium hobbyists tested the app and rated it on five criteria (ease of use, "
             "AquaBot usefulness, reminder reliability, design, overall). Results are shown in a "
             "table with average scores out of 5."),
        ],
    },
    {
        "heading": "Chapter 7:    Evaluation",
        "summary": (
            "This chapter judges what the results mean, compares AquaIntel to the aims set in "
            "Chapter 1 and the literature reviewed in Chapter 2, and honestly discusses the "
            "project's limitations."
        ),
        "rows": [
            ("7.1", "Against the objectives",
             "Each objective (O1–O5) is revisited. O1–O4 were fully met. O5 (community feed) was "
             "delivered but lacked moderation features planned in the original design — the reason "
             "and impact are discussed here."),
            ("7.2", "Against the literature and existing products",
             "AquaIntel outperforms Aquarium Note and AquaPlanner by adding AI chat and push "
             "notifications. However, apps with hardware sensor integration still offer richer "
             "real-time data than AquaIntel's manual entry approach."),
            ("7.3", "Project management and changes from the plan",
             "The switch from a local ML model to OpenRouter AI was the biggest plan change — it "
             "reduced development time but introduced a dependency on internet access and an API "
             "key. Sprint slippages in weeks 4–5 are documented here."),
            ("7.4", "Limitations",
             "Key limitations: (1) the FastAPI backend must run locally; (2) MongoDB requires a "
             "local instance; (3) the app has not been tested on iOS; (4) the fish compatibility "
             "dataset is small and manually maintained."),
        ],
    },
    {
        "heading": "Chapter 8:    Conclusions and Further Work",
        "summary": (
            "The last chapter answers the aim set in Chapter 1 without adding new material, sets "
            "out concrete further work, and closes with a personal reflection on the skills and "
            "knowledge gained during the project."
        ),
        "rows": [
            ("8.1", "Summary",
             "AquaIntel successfully delivers a cross-platform aquarium management app with AI "
             "assistance, smart reminders, fish compatibility checking, and a community feed — "
             "meeting four out of five objectives fully and partially delivering the fifth."),
            ("8.2", "Further work",
             "Planned improvements include: (1) deploying the FastAPI backend to a cloud server "
             "(Railway/Render); (2) ML-based fish identification via device camera; (3) IoT sensor "
             "integration for real-time water parameter monitoring; (4) Alexa voice command "
             "support."),
            ("8.3", "Personal reflection",
             "This section discusses what was learned from building a full-stack AI mobile "
             "application — including Firebase architecture decisions, the challenge of theme "
             "propagation in Flutter, and managing scope within a fixed academic deadline."),
        ],
    },
]

# ══════════════════════════════════════════════════════════════
# BUILD EACH CHAPTER
# ══════════════════════════════════════════════════════════════
for ch in chapters:
    # Chapter heading
    h = doc.add_paragraph()
    styled_run(h, ch["heading"], bold=True, size=13)

    # Summary paragraph
    s = doc.add_paragraph()
    styled_run(s, ch["summary"], size=11)

    # Table
    add_table(doc, ["Subsection", "Title", "Explanation"], ch["rows"])

    doc.add_paragraph()  # spacer

# ── Save ──────────────────────────────────────────────────────
out = r"c:\Users\DELL\Desktop\AquaIntel\Documentation\Final_Report_Structure.docx"
doc.save(out)
print(f"Saved → {out}")

