{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 0,
      "revision": 7,
      "architecture": "arm64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      80.0,
      90.0,
      909.0,
      650.0
    ],
    "openinpresentation": 1,
    "default_fontname": "Arial",
    "default_fontsize": 12.0,
    "bgcolor": [
      0.105,
      0.128,
      0.159,
      1.0
    ],
    "editing_bgcolor": [
      0.12,
      0.15,
      0.18,
      1.0
    ],
    "boxes": [
      {
        "box": {
          "id": "title",
          "maxclass": "comment",
          "patching_rect": [
            28,
            19,
            470,
            39
          ],
          "text": "ML Percussion",
          "fontname": "Arial",
          "fontsize": 30,
          "fontface": 1,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            27,
            19,
            450,
            39
          ]
        }
      },
      {
        "box": {
          "id": "subtitle",
          "maxclass": "comment",
          "patching_rect": [
            28,
            60,
            695,
            22
          ],
          "text": "Uses the existing Wekinator shh classifier and learns the time between hits.",
          "fontname": "Arial",
          "fontsize": 15,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            29,
            60,
            742,
            22
          ]
        }
      },
      {
        "box": {
          "id": "requirements",
          "maxclass": "comment",
          "patching_rect": [
            28,
            86,
            760,
            22
          ],
          "text": "Open beside EUS_ECO in the same Max app. Start the voice model in Wekinator and turn Max audio on.",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            29,
            86,
            844,
            22
          ]
        }
      },
      {
        "box": {
          "id": "controls-title",
          "maxclass": "comment",
          "patching_rect": [
            28,
            122,
            380,
            22
          ],
          "text": "Run and mode",
          "fontname": "Arial",
          "fontsize": 15,
          "fontface": 1,
          "textcolor": [
            0.42,
            0.87,
            0.78,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            120,
            380,
            22
          ]
        }
      },
      {
        "box": {
          "id": "run-label",
          "maxclass": "comment",
          "patching_rect": [
            28,
            152,
            44,
            20
          ],
          "text": "Run",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            150,
            44,
            20
          ]
        }
      },
      {
        "box": {
          "id": "run",
          "maxclass": "toggle",
          "patching_rect": [
            78,
            150,
            24,
            24
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "hint": "Start or stop rhythm capture and playback. Stop keeps completed takes.",
          "presentation": 1,
          "presentation_rect": [
            71,
            147,
            25,
            25
          ]
        }
      },
      {
        "box": {
          "id": "follow-label",
          "maxclass": "comment",
          "patching_rect": [
            206,
            152,
            116,
            20
          ],
          "text": "Follow controller",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            119,
            150,
            126,
            20
          ]
        }
      },
      {
        "box": {
          "id": "follow",
          "maxclass": "toggle",
          "patching_rect": [
            329,
            150,
            24,
            24
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "hint": "Use the physical slider. A manual menu choice turns Follow off.",
          "presentation": 1,
          "presentation_rect": [
            246,
            147,
            25,
            25
          ]
        }
      },
      {
        "box": {
          "id": "mode-label",
          "maxclass": "comment",
          "patching_rect": [
            446,
            152,
            48,
            20
          ],
          "text": "Mode",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            296,
            150,
            48,
            20
          ]
        }
      },
      {
        "box": {
          "id": "mode",
          "maxclass": "umenu",
          "patching_rect": [
            501,
            149,
            235,
            24
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "int",
            "",
            ""
          ],
          "items": [
            "1 | Listen and learn",
            ",",
            "2 | Latest rhythm",
            ",",
            "3 | Session memory"
          ],
          "parameter_enable": 0,
          "hint": "Choose a mode manually or use Follow controller.",
          "presentation": 1,
          "presentation_rect": [
            343,
            147,
            237,
            26
          ]
        }
      },
      {
        "box": {
          "id": "run-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            78,
            184,
            80,
            22
          ],
          "text": "prepend run",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "follow-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            329,
            184,
            101,
            22
          ],
          "text": "prepend follow",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "mode-index",
          "maxclass": "newobj",
          "patching_rect": [
            501,
            183,
            37,
            22
          ],
          "text": "+ 1",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "mode-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            501,
            216,
            93,
            22
          ],
          "text": "prepend mode",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "follow-hint",
          "maxclass": "comment",
          "patching_rect": [
            767,
            150,
            280,
            22
          ],
          "text": "A manual mode choice turns Follow off.",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            602,
            150,
            270,
            21
          ]
        }
      },
      {
        "box": {
          "id": "input-title",
          "maxclass": "comment",
          "patching_rect": [
            28,
            250,
            380,
            22
          ],
          "text": "1  Mic and shh detection",
          "fontname": "Arial",
          "fontsize": 15,
          "fontface": 1,
          "textcolor": [
            0.42,
            0.87,
            0.78,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            202,
            380,
            22
          ]
        }
      },
      {
        "box": {
          "id": "mic",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            282,
            58,
            22
          ],
          "text": "adc~ 1",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "hint": "Reads microphone input 1 from Max Audio Status, just like the EUS pitch tracker."
        }
      },
      {
        "box": {
          "id": "peak",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            313,
            85,
            22
          ],
          "text": "peakamp~ 10",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "hint": "Reports peak microphone amplitude every 10 ms."
        }
      },
      {
        "box": {
          "id": "peak-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            345,
            93,
            22
          ],
          "text": "prepend level",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "weka",
          "maxclass": "newobj",
          "patching_rect": [
            158,
            282,
            109,
            22
          ],
          "text": "udpreceive 12001",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Same Max app receives a copy of the existing Wekinator voice predictions."
        }
      },
      {
        "box": {
          "id": "weka-route",
          "maxclass": "newobj",
          "patching_rect": [
            158,
            313,
            123,
            22
          ],
          "text": "route /wek/outputs",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "weka-route-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            158,
            345,
            133,
            22
          ],
          "text": "prepend voiceclass",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "dsp-state",
          "maxclass": "newobj",
          "patching_rect": [
            312,
            282,
            68,
            22
          ],
          "text": "dspstate~",
          "numinlets": 1,
          "numoutlets": 4,
          "outlettype": [
            "int",
            "float",
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "dsp-state-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            312,
            345,
            80,
            22
          ],
          "text": "prepend dsp",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "slider",
          "maxclass": "newobj",
          "patching_rect": [
            427,
            282,
            86,
            22
          ],
          "text": "r meta_slider",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "slider-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            427,
            345,
            101,
            22
          ],
          "text": "prepend slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "kill",
          "maxclass": "newobj",
          "patching_rect": [
            558,
            282,
            66,
            22
          ],
          "text": "r kill_all",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "kill-message",
          "maxclass": "message",
          "patching_rect": [
            558,
            345,
            46,
            22
          ],
          "text": "kill",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "threshold-label",
          "maxclass": "comment",
          "patching_rect": [
            28,
            386,
            92,
            20
          ],
          "text": "Mic threshold",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            236,
            96,
            20
          ]
        }
      },
      {
        "box": {
          "id": "threshold",
          "maxclass": "flonum",
          "patching_rect": [
            28,
            410,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 0,
          "minimum": 0.001,
          "maximum": 1.0,
          "hint": "Increase this above the quiet-room peak. A shh must rise above it to start a gesture.",
          "presentation": 1,
          "presentation_rect": [
            28,
            260,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "threshold-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            445,
            157,
            22
          ],
          "text": "prepend mic_threshold",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "rearm-label",
          "maxclass": "comment",
          "patching_rect": [
            185,
            386,
            135,
            20
          ],
          "text": "Quiet to re-arm (ms)",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            133,
            236,
            135,
            20
          ]
        }
      },
      {
        "box": {
          "id": "rearm",
          "maxclass": "number",
          "patching_rect": [
            185,
            410,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 0,
          "minimum": 20,
          "maximum": 500,
          "hint": "Required quiet between gestures. Lower values allow closer hits.",
          "presentation": 1,
          "presentation_rect": [
            133,
            260,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "rearm-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            185,
            445,
            93,
            22
          ],
          "text": "prepend rearm",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "level-label",
          "maxclass": "comment",
          "patching_rect": [
            313,
            386,
            90,
            20
          ],
          "text": "Mic peak",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            275,
            236,
            90,
            20
          ]
        }
      },
      {
        "box": {
          "id": "level",
          "maxclass": "flonum",
          "patching_rect": [
            313,
            409,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "Peak mic level before the shh detector.",
          "presentation": 1,
          "presentation_rect": [
            275,
            259,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "class-label",
          "maxclass": "comment",
          "patching_rect": [
            428,
            386,
            120,
            20
          ],
          "text": "Wekinator class",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            378,
            236,
            120,
            20
          ]
        }
      },
      {
        "box": {
          "id": "class",
          "maxclass": "number",
          "patching_rect": [
            428,
            409,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "0 = waiting, 1 = hum, 2 = shh.",
          "presentation": 1,
          "presentation_rect": [
            378,
            259,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "input-hint",
          "maxclass": "comment",
          "patching_rect": [
            638,
            296,
            368,
            48
          ],
          "text": "Class 2 is shh. The mic must go quiet before another gesture can count.",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            29,
            292,
            740,
            22
          ]
        }
      },
      {
        "box": {
          "id": "memory-title",
          "maxclass": "comment",
          "patching_rect": [
            28,
            487,
            380,
            22
          ],
          "text": "2  Capture and learn the gaps",
          "fontname": "Arial",
          "fontsize": 15,
          "fontface": 1,
          "textcolor": [
            0.42,
            0.87,
            0.78,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            329,
            380,
            22
          ]
        }
      },
      {
        "box": {
          "id": "engine-label",
          "maxclass": "comment",
          "patching_rect": [
            28,
            513,
            728,
            22
          ],
          "text": "Open the code below to follow gesture detection, 12 s capture, order-1 Markov learning, and the playback clock.",
          "fontname": "Arial",
          "fontsize": 14,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "rhythm-engine",
          "maxclass": "v8.codebox",
          "patching_rect": [
            28,
            542,
            698,
            274
          ],
          "code": "inlets = 1;\r\noutlets = 2;\r\n\r\n// Voice input gives us an onset time. Wekinator supplies the sound label.\r\nconst captureMs = 12000;\r\nconst confirmMs = 180;\r\nconst gapStepMs = 50;\r\nconst betweenPhrasesMs = 900;\r\nlet threshold = 0.01;\r\nlet rearmMs = 65;\r\nlet selectedKeys = [24, 25, 26];\r\nlet keyIndex = 0;\r\nlet currentMode = 1;\r\nlet followController = true;\r\nlet controllerMode = null;\r\nlet enabled = false;\r\nlet audioOn = false;\r\nlet gesture = null;\r\nlet quietSince = null;\r\nlet lastClassAt = null;\r\nlet displayedClass = 0;\r\nlet lastMeterAt = null;\r\n\r\n// The current take has absolute timestamps. The models learn relative gaps.\r\nlet captureEnd = null;\r\nlet pendingHits = [];\r\nlet latest = null;\r\nlet latestNumber = 0;\r\nlet playedLatest = -1;\r\nlet session = makeModel();\r\nlet phraseGaps = null;\r\nlet gapIndex = 0;\r\nlet resting = false;\r\n\r\nconst captureTask = new Task(closeCapture, this);\r\nconst playbackTask = new Task(playbackStep, this);\r\n\r\nfunction ui(name, value) {\r\n    outlet(1, [name, value]);\r\n}\r\n\r\nfunction status(text) {\r\n    ui(\"status\", text);\r\n}\r\n\r\nfunction loadbang() {\r\n    ui(\"run\", 0);\r\n    ui(\"follow\", 1);\r\n    ui(\"mode\", 0);\r\n    ui(\"threshold\", threshold);\r\n    ui(\"rearm\", rearmMs);\r\n    ui(\"class\", 0);\r\n    ui(\"level\", 0);\r\n    ui(\"gap\", 0);\r\n    ui(\"key\", -1);\r\n    updateMemoryDisplay();\r\n    status(\"Turn Run on when Max audio and the voice model are running.\");\r\n}\r\n\r\nfunction updateMemoryDisplay() {\r\n    ui(\"hits\", pendingHits.length);\r\n    ui(\"latest\", latest === null ? 0 : latest.length + 1);\r\n    ui(\"phrases\", session.phrases.length);\r\n}\r\n\r\nfunction run(value) {\r\n    const next = Number(value) !== 0;\r\n    ui(\"run\", next ? 1 : 0);\r\n    if (enabled === next) return;\r\n    enabled = next;\r\n    if (enabled && audioOn) {\r\n        beginCapture();\r\n        playIfReady();\r\n    } else {\r\n        stopCapture();\r\n        stopPlayback();\r\n        status(enabled ? \"Turn Max audio on to start capturing.\" : \"Stopped. Completed phrases are still in memory.\");\r\n    }\r\n}\r\n\r\nfunction kill() {\r\n    run(0);\r\n}\r\n\r\nfunction dsp(value) {\r\n    const next = Number(value) !== 0;\r\n    if (audioOn === next) return;\r\n    audioOn = next;\r\n    if (!audioOn) {\r\n        ui(\"level\", 0);\r\n        stopCapture();\r\n        stopPlayback();\r\n        if (enabled) status(\"Max audio is off. Capture and playback are paused.\");\r\n    } else if (enabled) {\r\n        beginCapture();\r\n        playIfReady();\r\n    }\r\n}\r\n\r\nfunction follow(value) {\r\n    followController = Number(value) !== 0;\r\n    ui(\"follow\", followController ? 1 : 0);\r\n    if (followController && controllerMode !== null) chooseMode(controllerMode);\r\n}\r\n\r\nfunction slider(value) {\r\n    const raw = Number(value);\r\n    if (!Number.isFinite(raw) || raw < 0 || raw > 1023) return;\r\n    controllerMode = raw <= 340 ? 3 : (raw <= 682 ? 2 : 1);\r\n    if (followController) chooseMode(controllerMode);\r\n}\r\n\r\nfunction mode(value) {\r\n    follow(0); // A manual choice takes precedence until Follow is turned back on.\r\n    chooseMode(Number(value));\r\n}\r\n\r\nfunction chooseMode(next) {\r\n    if (next !== 1 && next !== 2 && next !== 3) return;\r\n    if (next === currentMode) return;\r\n    currentMode = next;\r\n    ui(\"mode\", currentMode - 1);\r\n    playedLatest = -1;\r\n    stopPlayback();\r\n    if (enabled && audioOn) playIfReady();\r\n}\r\n\r\nfunction mic_threshold(value) {\r\n    if (!Number.isFinite(Number(value))) return;\r\n    threshold = Math.min(1, Math.max(0.001, Number(value)));\r\n    ui(\"threshold\", threshold);\r\n}\r\n\r\nfunction rearm(value) {\r\n    if (!Number.isFinite(Number(value))) return;\r\n    rearmMs = Math.min(500, Math.max(20, Math.round(Number(value))));\r\n    ui(\"rearm\", rearmMs);\r\n}\r\n\r\nfunction keys(...values) {\r\n    const text = values.join(\" \").trim();\r\n    const tokens = text ? text.split(/\\s+/) : [];\r\n    if (!tokens.length || tokens.some(token => !/^\\d+$/.test(token) || Number(token) > 127)) {\r\n        status(\"Enter space-separated MIDI keys from 0 to 127, then click Apply keys.\");\r\n        return;\r\n    }\r\n    selectedKeys = [...new Set(tokens.map(Number))];\r\n    keyIndex = 0;\r\n    if (enabled) status(\"Sample keys set to \" + selectedKeys.join(\", \") + \".\");\r\n}\r\n\r\n// The mic gate owns gesture boundaries; repeated raw OSC values cannot retrigger.\r\nfunction level(value) {\r\n    const amplitude = Number(value);\r\n    if (!Number.isFinite(amplitude)) return;\r\n    const time = Date.now();\r\n    if (lastMeterAt === null || time - lastMeterAt >= 80) {\r\n        lastMeterAt = time;\r\n        ui(\"level\", amplitude);\r\n        if (displayedClass && time - lastClassAt > 1000) setClassDisplay(0);\r\n    }\r\n    if (!enabled || !audioOn) return;\r\n    if (gesture === null) {\r\n        if (amplitude >= threshold) gesture = { onset: time, accepted: false };\r\n        return;\r\n    }\r\n    if (amplitude >= threshold * 0.6) {\r\n        quietSince = null;\r\n    } else if (quietSince === null) {\r\n        quietSince = time;\r\n    } else if (time - quietSince >= rearmMs) {\r\n        gesture = null;\r\n        quietSince = null;\r\n    }\r\n}\r\n\r\nfunction setClassDisplay(label) {\r\n    if (displayedClass === label) return;\r\n    displayedClass = label;\r\n    ui(\"class\", label);\r\n}\r\n\r\nfunction voiceclass(value) {\r\n    const label = Number(value);\r\n    if (!Number.isInteger(label) || label < 1 || label > 3) return;\r\n    const time = Date.now();\r\n    lastClassAt = time;\r\n    setClassDisplay(label);\r\n    if (label !== 2 || !enabled || !audioOn || gesture === null || gesture.accepted) return;\r\n    if (time - gesture.onset > confirmMs) return;\r\n    gesture.accepted = true;\r\n    const previous = pendingHits[pendingHits.length - 1];\r\n    if (previous !== undefined) ui(\"gap\", gesture.onset - previous);\r\n    pendingHits.push(gesture.onset);\r\n    ui(\"hits\", pendingHits.length);\r\n}\r\n\r\nfunction beginCapture() {\r\n    captureTask.cancel();\r\n    pendingHits = [];\r\n    gesture = null;\r\n    quietSince = null;\r\n    captureEnd = Date.now() + captureMs;\r\n    captureTask.schedule(captureMs + confirmMs);\r\n    updateMemoryDisplay();\r\n}\r\n\r\nfunction stopCapture() {\r\n    captureTask.cancel();\r\n    captureEnd = null;\r\n    pendingHits = [];\r\n    gesture = null;\r\n    quietSince = null;\r\n    updateMemoryDisplay();\r\n}\r\n\r\nfunction closeCapture() {\r\n    if (!enabled || !audioOn || captureEnd === null) return;\r\n    // Give a hit near the end time to receive its Wekinator label.\r\n    const boundary = captureEnd;\r\n    const hits = pendingHits.filter(time => time < boundary);\r\n    pendingHits = pendingHits.filter(time => time >= boundary);\r\n    captureEnd += captureMs;\r\n    latest = hits.length ? measureGaps(hits) : null;\r\n    latestNumber++;\r\n    if (latest !== null) addToModel(session, latest);\r\n    captureTask.schedule(Math.max(1, captureEnd + confirmMs - Date.now()));\r\n    updateMemoryDisplay();\r\n    playIfReady();\r\n}\r\n\r\nfunction measureGaps(hits) {\r\n    return hits.slice(1).map((time, index) => {\r\n        const gap = time - hits[index];\r\n        return Math.max(gapStepMs, Math.round(gap / gapStepMs) * gapStepMs);\r\n    });\r\n}\r\n\r\n// An order-1 Markov chain uses the last gap to choose the next. Repeated\r\n// observed transitions are more likely. We never join two captured phrases.\r\nfunction makeModel() {\r\n    return { phrases: [], nextByGap: new Map(), observedGaps: [] };\r\n}\r\n\r\nfunction addToModel(model, gaps) {\r\n    model.phrases.push(gaps);\r\n    gaps.forEach((gap, index) => {\r\n        model.observedGaps.push(gap);\r\n        if (index === gaps.length - 1) return;\r\n        if (!model.nextByGap.has(gap)) model.nextByGap.set(gap, []);\r\n        model.nextByGap.get(gap).push(gaps[index + 1]);\r\n    });\r\n}\r\n\r\nfunction pick(values) {\r\n    return values[Math.floor(Math.random() * values.length)];\r\n}\r\n\r\nfunction generateGaps(model) {\r\n    const seed = pick(model.phrases);\r\n    if (seed.length < 2) return seed.slice();\r\n    const sequence = [seed[0]];\r\n    while (sequence.length < seed.length) {\r\n        const successors = model.nextByGap.get(sequence[sequence.length - 1]);\r\n        sequence.push(pick(successors || model.observedGaps));\r\n    }\r\n    return sequence;\r\n}\r\n\r\nfunction playIfReady() {\r\n    if (!enabled || !audioOn || phraseGaps !== null || resting) return;\r\n    if (currentMode === 1) {\r\n        status(\"Mode 1 is capturing shh rhythms. Playback is muted.\");\r\n        return;\r\n    }\r\n    if (currentMode === 2) {\r\n        if (latest === null || latestNumber === playedLatest) {\r\n            status(\"Mode 2 is waiting for a new completed take with hits.\");\r\n            return;\r\n        }\r\n        const recent = makeModel();\r\n        addToModel(recent, latest);\r\n        playedLatest = latestNumber;\r\n        startPhrase(recent, \"Mode 2 is playing the latest completed rhythm.\");\r\n    } else if (session.phrases.length) {\r\n        startPhrase(session, \"Mode 3 is playing from the session's rhythm memory.\");\r\n    } else {\r\n        status(\"Mode 3 is waiting for the first completed take with hits.\");\r\n    }\r\n}\r\n\r\nfunction startPhrase(model, message) {\r\n    phraseGaps = generateGaps(model);\r\n    gapIndex = 0;\r\n    status(message);\r\n    playbackStep();\r\n}\r\n\r\nfunction playbackStep() {\r\n    if (!enabled || !audioOn || currentMode === 1) return;\r\n    if (resting) {\r\n        resting = false;\r\n        playIfReady();\r\n        return;\r\n    }\r\n    if (phraseGaps === null) return;\r\n    const key = selectedKeys[keyIndex];\r\n    keyIndex = (keyIndex + 1) % selectedKeys.length;\r\n    outlet(0, key);\r\n    ui(\"key\", key);\r\n    if (gapIndex < phraseGaps.length) {\r\n        playbackTask.schedule(phraseGaps[gapIndex++]);\r\n    } else {\r\n        phraseGaps = null;\r\n        resting = true;\r\n        playbackTask.schedule(betweenPhrasesMs);\r\n    }\r\n}\r\n\r\nfunction stopPlayback() {\r\n    playbackTask.cancel();\r\n    phraseGaps = null;\r\n    resting = false;\r\n    outlet(0, \"stop\"); // Flush held notes through makenote before changing modes.\r\n}\r\n\r\nfunction clear() {\r\n    latest = null;\r\n    latestNumber = 0;\r\n    playedLatest = -1;\r\n    session = makeModel();\r\n    keyIndex = 0;\r\n    stopPlayback();\r\n    stopCapture();\r\n    ui(\"gap\", 0);\r\n    ui(\"key\", -1);\r\n    if (enabled && audioOn) {\r\n        beginCapture();\r\n        playIfReady();\r\n    } else {\r\n        status(\"Rhythm memory cleared.\");\r\n    }\r\n}\r\n\r\nfunction notifydeleted() {\r\n    captureTask.cancel();\r\n    playbackTask.cancel();\r\n}\r\n",
          "filename": "none",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "fontname": "Menlo",
          "fontsize": 12.0,
          "saved_object_attributes": {
            "parameter_enable": 0
          },
          "hint": "Left outlet sends MIDI pitches and note-off flush. Right outlet updates the display."
        }
      },
      {
        "box": {
          "id": "hits-label",
          "maxclass": "comment",
          "patching_rect": [
            742,
            546,
            125,
            20
          ],
          "text": "Hits in this take",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            362,
            125,
            20
          ]
        }
      },
      {
        "box": {
          "id": "hits",
          "maxclass": "number",
          "patching_rect": [
            742,
            569,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "",
          "presentation": 1,
          "presentation_rect": [
            28,
            385,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "latest-label",
          "maxclass": "comment",
          "patching_rect": [
            878,
            546,
            125,
            20
          ],
          "text": "Hits in latest take",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            168,
            362,
            125,
            20
          ]
        }
      },
      {
        "box": {
          "id": "latest",
          "maxclass": "number",
          "patching_rect": [
            878,
            569,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "",
          "presentation": 1,
          "presentation_rect": [
            168,
            385,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "phrases-label",
          "maxclass": "comment",
          "patching_rect": [
            742,
            608,
            125,
            20
          ],
          "text": "Session takes",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            311,
            362,
            125,
            20
          ]
        }
      },
      {
        "box": {
          "id": "phrases",
          "maxclass": "number",
          "patching_rect": [
            742,
            631,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "",
          "presentation": 1,
          "presentation_rect": [
            311,
            385,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "gap-label",
          "maxclass": "comment",
          "patching_rect": [
            878,
            608,
            125,
            20
          ],
          "text": "Last gap (ms)",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            443,
            362,
            125,
            20
          ]
        }
      },
      {
        "box": {
          "id": "gap",
          "maxclass": "number",
          "patching_rect": [
            878,
            631,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "",
          "presentation": 1,
          "presentation_rect": [
            443,
            385,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "memory-hint",
          "maxclass": "comment",
          "patching_rect": [
            742,
            745,
            312,
            63
          ],
          "text": "12-second takes. The model learns rounded gaps. Mode 2 plays the newest take once. Mode 3 draws from the session.",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            420,
            865,
            22
          ]
        }
      },
      {
        "box": {
          "id": "out-title",
          "maxclass": "comment",
          "patching_rect": [
            28,
            841,
            380,
            22
          ],
          "text": "3  Choose samples and send MIDI",
          "fontname": "Arial",
          "fontsize": 15,
          "fontface": 1,
          "textcolor": [
            0.42,
            0.87,
            0.78,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            457,
            380,
            22
          ]
        }
      },
      {
        "box": {
          "id": "keys-label",
          "maxclass": "comment",
          "patching_rect": [
            28,
            869,
            120,
            20
          ],
          "text": "Sampler MIDI keys",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            491,
            120,
            20
          ]
        }
      },
      {
        "box": {
          "id": "keys",
          "maxclass": "textedit",
          "patching_rect": [
            151,
            866,
            211,
            25
          ],
          "text": "24 25 26",
          "numinlets": 1,
          "numoutlets": 4,
          "outlettype": [
            "",
            "int",
            "",
            ""
          ],
          "outputmode": 1,
          "parameter_enable": 0,
          "hint": "Enter the MIDI numbers already mapped in your Logic percussion rack, separated by spaces.",
          "presentation": 1,
          "presentation_rect": [
            151,
            487,
            211,
            27
          ]
        }
      },
      {
        "box": {
          "id": "apply-keys",
          "maxclass": "textbutton",
          "patching_rect": [
            377,
            866,
            98,
            25
          ],
          "text": "Apply keys",
          "mode": 0,
          "rounded": 6.0,
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            "int"
          ],
          "parameter_enable": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "bgcolor": [
            0.21,
            0.29,
            0.34,
            1.0
          ],
          "hint": "Use the keys in this field for round-robin playback.",
          "presentation": 1,
          "presentation_rect": [
            373,
            487,
            98,
            27
          ]
        }
      },
      {
        "box": {
          "id": "key-text",
          "maxclass": "newobj",
          "patching_rect": [
            151,
            902,
            68,
            22
          ],
          "text": "route text",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "key-text-prefix",
          "maxclass": "newobj",
          "patching_rect": [
            151,
            932,
            85,
            22
          ],
          "text": "prepend keys",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "keys-load",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            902,
            61,
            22
          ],
          "text": "loadbang",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "keys-defer",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            932,
            61,
            22
          ],
          "text": "deferlow",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "key-label",
          "maxclass": "comment",
          "patching_rect": [
            742,
            670,
            125,
            20
          ],
          "text": "Last MIDI key",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            508,
            486,
            125,
            20
          ]
        }
      },
      {
        "box": {
          "id": "key",
          "maxclass": "number",
          "patching_rect": [
            742,
            693,
            82,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "bang"
          ],
          "parameter_enable": 0,
          "cantchange": 1,
          "hint": "",
          "presentation": 1,
          "presentation_rect": [
            508,
            509,
            82,
            25
          ]
        }
      },
      {
        "box": {
          "id": "port-hint",
          "maxclass": "comment",
          "patching_rect": [
            322,
            961,
            511,
            23
          ],
          "text": "Logic percussion track  ·  from Max 2  ·  channel 10  ·  red R enabled",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.76,
            0.82,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            547,
            805,
            24
          ]
        }
      },
      {
        "box": {
          "id": "note-length",
          "maxclass": "newobj",
          "patching_rect": [
            322,
            1023,
            209,
            22
          ],
          "text": "makenote 90 120 @repeatmode 1",
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "int"
          ],
          "hint": "Converts each chosen sample key to note-on and a matching note-off after 120 ms."
        }
      },
      {
        "box": {
          "id": "port-on-load",
          "maxclass": "newobj",
          "patching_rect": [
            28,
            1060,
            178,
            22
          ],
          "text": "loadmess port \"from Max 2\"",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Selects the dedicated percussion MIDI port when this patch opens."
        }
      },
      {
        "box": {
          "id": "channel-on-load",
          "maxclass": "newobj",
          "patching_rect": [
            424,
            1060,
            84,
            22
          ],
          "text": "loadmess 10",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Sets the MIDI channel explicitly, independently of the melodic modes."
        }
      },
      {
        "box": {
          "id": "percussion-out",
          "maxclass": "newobj",
          "patching_rect": [
            322,
            1100,
            78,
            22
          ],
          "text": "noteout 10",
          "numinlets": 3,
          "numoutlets": 0,
          "outlettype": [],
          "hint": "Percussion only. Logic MIDI Input from Max 2, MIDI In Channel 10."
        }
      },
      {
        "box": {
          "id": "clear-button",
          "maxclass": "textbutton",
          "patching_rect": [
            765,
            869,
            111,
            25
          ],
          "text": "Clear memory",
          "mode": 0,
          "rounded": 6.0,
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            "int"
          ],
          "parameter_enable": 0,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "bgcolor": [
            0.21,
            0.29,
            0.34,
            1.0
          ],
          "hint": "Erase this patch’s captured percussion takes for a fresh session.",
          "presentation": 1,
          "presentation_rect": [
            755,
            487,
            114,
            27
          ]
        }
      },
      {
        "box": {
          "id": "clear-message",
          "maxclass": "message",
          "patching_rect": [
            765,
            905,
            51,
            22
          ],
          "text": "clear",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "status-label",
          "maxclass": "comment",
          "patching_rect": [
            28,
            1150,
            57,
            22
          ],
          "text": "Status",
          "fontname": "Arial",
          "fontsize": 13,
          "fontface": 1,
          "textcolor": [
            0.91,
            0.94,
            0.97,
            1.0
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "presentation": 1,
          "presentation_rect": [
            28,
            591,
            61,
            23
          ]
        }
      },
      {
        "box": {
          "id": "status",
          "maxclass": "message",
          "patching_rect": [
            94,
            1150,
            650,
            25
          ],
          "text": "Open alongside EUS_ECO and the Wekinator voice model.",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            94,
            587,
            777,
            30
          ]
        }
      },
      {
        "box": {
          "id": "ui-route",
          "maxclass": "newobj",
          "patching_rect": [
            742,
            836,
            680,
            22
          ],
          "text": "route run follow mode threshold rearm level class hits latest phrases gap key status",
          "numinlets": 14,
          "numoutlets": 14,
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "hint": "Routes the rhythm engine’s display values. The set messages update the UI without feeding back into the engine."
        }
      },
      {
        "box": {
          "id": "update-run",
          "maxclass": "newobj",
          "patching_rect": [
            764,
            976,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update run display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-follow",
          "maxclass": "newobj",
          "patching_rect": [
            862,
            976,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update follow display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-mode",
          "maxclass": "newobj",
          "patching_rect": [
            960,
            976,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update mode display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-threshold",
          "maxclass": "newobj",
          "patching_rect": [
            1058,
            976,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update threshold display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-rearm",
          "maxclass": "newobj",
          "patching_rect": [
            1156,
            976,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update rearm display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-level",
          "maxclass": "newobj",
          "patching_rect": [
            764,
            1010,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update level display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-class",
          "maxclass": "newobj",
          "patching_rect": [
            862,
            1010,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update class display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-hits",
          "maxclass": "newobj",
          "patching_rect": [
            960,
            1010,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update hits display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-latest",
          "maxclass": "newobj",
          "patching_rect": [
            1058,
            1010,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update latest display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-phrases",
          "maxclass": "newobj",
          "patching_rect": [
            1156,
            1010,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update phrases display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-gap",
          "maxclass": "newobj",
          "patching_rect": [
            764,
            1044,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update gap display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-key",
          "maxclass": "newobj",
          "patching_rect": [
            862,
            1044,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update key display without generating an input event."
        }
      },
      {
        "box": {
          "id": "update-status",
          "maxclass": "newobj",
          "patching_rect": [
            960,
            1044,
            82,
            22
          ],
          "text": "prepend set",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "hint": "Update status display without generating an input event."
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "run",
            0
          ],
          "destination": [
            "run-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "run-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "follow",
            0
          ],
          "destination": [
            "follow-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "follow-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mode",
            0
          ],
          "destination": [
            "mode-index",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mode-index",
            0
          ],
          "destination": [
            "mode-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mode-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mic",
            0
          ],
          "destination": [
            "peak",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "peak",
            0
          ],
          "destination": [
            "peak-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "peak-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "weka",
            0
          ],
          "destination": [
            "weka-route",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "weka-route",
            0
          ],
          "destination": [
            "weka-route-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "weka-route-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dsp-state",
            0
          ],
          "destination": [
            "dsp-state-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dsp-state-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "slider",
            0
          ],
          "destination": [
            "slider-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "slider-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "kill",
            0
          ],
          "destination": [
            "kill-message",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "kill-message",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "threshold",
            0
          ],
          "destination": [
            "threshold-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "threshold-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "rearm",
            0
          ],
          "destination": [
            "rearm-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "rearm-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "keys",
            0
          ],
          "destination": [
            "key-text",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "key-text",
            0
          ],
          "destination": [
            "key-text-prefix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "key-text-prefix",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "apply-keys",
            0
          ],
          "destination": [
            "keys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "keys-load",
            0
          ],
          "destination": [
            "keys-defer",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "keys-defer",
            0
          ],
          "destination": [
            "keys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "keys-defer",
            0
          ],
          "destination": [
            "dsp-state",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "rhythm-engine",
            0
          ],
          "destination": [
            "note-length",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "note-length",
            0
          ],
          "destination": [
            "percussion-out",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "note-length",
            1
          ],
          "destination": [
            "percussion-out",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "port-on-load",
            0
          ],
          "destination": [
            "percussion-out",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "channel-on-load",
            0
          ],
          "destination": [
            "percussion-out",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clear-button",
            0
          ],
          "destination": [
            "clear-message",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clear-message",
            0
          ],
          "destination": [
            "rhythm-engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "rhythm-engine",
            1
          ],
          "destination": [
            "ui-route",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            0
          ],
          "destination": [
            "update-run",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-run",
            0
          ],
          "destination": [
            "run",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            1
          ],
          "destination": [
            "update-follow",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-follow",
            0
          ],
          "destination": [
            "follow",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            2
          ],
          "destination": [
            "update-mode",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-mode",
            0
          ],
          "destination": [
            "mode",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            3
          ],
          "destination": [
            "update-threshold",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-threshold",
            0
          ],
          "destination": [
            "threshold",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            4
          ],
          "destination": [
            "update-rearm",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-rearm",
            0
          ],
          "destination": [
            "rearm",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            5
          ],
          "destination": [
            "update-level",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-level",
            0
          ],
          "destination": [
            "level",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            6
          ],
          "destination": [
            "update-class",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-class",
            0
          ],
          "destination": [
            "class",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            7
          ],
          "destination": [
            "update-hits",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-hits",
            0
          ],
          "destination": [
            "hits",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            8
          ],
          "destination": [
            "update-latest",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-latest",
            0
          ],
          "destination": [
            "latest",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            9
          ],
          "destination": [
            "update-phrases",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-phrases",
            0
          ],
          "destination": [
            "phrases",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            10
          ],
          "destination": [
            "update-gap",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-gap",
            0
          ],
          "destination": [
            "gap",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            11
          ],
          "destination": [
            "update-key",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-key",
            0
          ],
          "destination": [
            "key",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ui-route",
            12
          ],
          "destination": [
            "update-status",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "update-status",
            0
          ],
          "destination": [
            "status",
            0
          ]
        }
      }
    ]
  }
}
