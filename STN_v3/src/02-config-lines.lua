assert(is_loading)

F.stn_v3_lines = {}

-- Grape Hills Subway

local GRH1_VFT_NORM = {
    dir = "N",
    reverse = true,
    delay = 10,
    next = "PIA:2:W1",

    depint = "00;00;02;00",
    depoff = "00;00;00;00",

    on_leave_rc = "B-PIA-T2W K-STN-CLEAR-ROUTE",
}

local GRH1_VFT_EXT = {
    dir = "S_EXT",
    delay = 10,
    next = "eOTH:3:e1",

    depint = "00;00;02;00",
    depoff = "00;00;00;00",

    on_leave_rc = "J-SV_N-WL-WL B-eOTH-T3e",

    via_dest = true,
}

local grh1_eta_branchcheck = function(vft_eta)
    local regular_etd = rwt.next_rpt(rwt.add(vft_eta, 10), "00;00;02;00", "00;00;00;00")
    local extended_etd = rwt.next_rpt(rwt.add(vft_eta, 10), "00;00;06;00", "00;00;00;00")

    if rwt.t_sec(regular_etd) == rwt.t_sec(extended_etd) then
        -- Extended service every 6 minutes
        return "S_EXT"
    end

    return "S"
end

local grh1_s_dircheck = function(train)
    local train_id = train:get_id()
    local vft_eta = F.get_train_arrival_time_at(train_id, "VFT:1:E1")
    return vft_eta and grh1_eta_branchcheck(vft_eta) or "S"
end

F.stn_v3_lines["GRH1"] = {
    rc = "L-GRH1",
    code = "GRH1",
    name = {
        "Grape Hills Line 1",
        "Grape Hills 1",
        "GRH Line 1",
        "GRH1",
    },
    termini = {
        N = "SNL",
        S = "VFT",
        S_EXT = "eOTH",
    },

    stations = {
        ["SNL:2:N1"] = {
            dir = grh1_s_dircheck,
            reverse = true,
            delay = 10,
            next = "SHI:4:W1",

            on_leave_rc = "B-SHI-T4W K-STN-CLEAR-ROUTE",
        },
        ["SHI:4:W1"] = {
            dir = grh1_s_dircheck,
            delay = 10,
            next = "GRH:4:W1"
        },
        ["GRH:4:W1"] = {
            dir = grh1_s_dircheck,
            delay = 10,
            next = "CCB:1:S1",

            on_leave_rc = "B-CCB-T1S K-STN-CLEAR-ROUTE",
        },
        ["CCB:1:S1"] = {
            dir = grh1_s_dircheck,
            delay = 10,
            next = "CED:1:E1",

            on_leave_rc = "B-CED-T1E K-STN-CLEAR-ROUTE",
        },
        ["CED:1:E1"] = {
            dir = grh1_s_dircheck,
            delay = 10,
            next = "PIA:1:E1",

            on_leave_rc = "B-PIA-T1E K-STN-CLEAR-ROUTE",
        },
        ["PIA:1:E1"] = {
            dir = grh1_s_dircheck,
            delay = 10,
            next = "VFT:1:E1",

            on_leave_rc = "B-VFT-T1E K-STN-CLEAR-ROUTE",
        },
        ["VFT:1:E1"] = function(train, arrival_time, estimated)
            if not arrival_time then
                if estimated then return end
                return GRH1_VFT_NORM
            end

            if grh1_eta_branchcheck(arrival_time) == "S_EXT" then
                return GRH1_VFT_EXT
            end

            return GRH1_VFT_NORM
        end,
        ["PIA:2:W1"] = {
            dir = "N",
            delay = 10,
            next = "CED:2:W1",

            on_leave_rc = "B-CED-T2W K-STN-CLEAR-ROUTE",
        },
        ["CED:2:W1"] = {
            dir = "N",
            delay = 10,
            next = "CCB:4:N1",

            on_leave_rc = "B-CCB-T4N K-STN-CLEAR-ROUTE",
        },
        ["CCB:4:N1"] = {
            dir = "N",
            delay = 10,
            next = "GRH:1:E1",

            on_leave_rc = "B-GRH-T1E K-STN-CLEAR-ROUTE",
        },
        ["GRH:1:E1"] = {
            dir = "N",
            delay = 10,
            next = "SHI:1:E1",
        },
        ["SHI:1:E1"] = {
            dir = "N",
            delay = 10,
            next = "SNL:2:N1",

            on_leave_rc = "B-SNL-T2N K-STN-CLEAR-ROUTE",
        },

        -- Entry exclusively for branching operations
        ["eOTH:3:e1"] = {
            dir = "N",
            delay = 90,
            reverse = true,
            next = "VFT:2:W1",

            on_leave_rc = "J-SV_N-WL-VFT B-VFT-T2W",
        },
        ["VFT:2:W1"] = {
            dir = "N",
            delay = 10,
            next = "PIA:2:W1",

            depint = "00;00;06;00",
            depoff = "00;00;00;00",

            on_leave_rc = "B-PIA-T2W K-STN-CLEAR-ROUTE",
        },
    },
}

F.stn_v3_lines["GRH2"] = {
    rc = "L-GRH2",
    code = "GRH2",
    name = {
        "Grape Hills Line 2",
        "Grape Hills 2",
        "GRH Line 2",
        "GRH2",
    },
    termini = {
        W = "DUI",
        E = "KIH",
    },

    stations = {
        ["DUI:1:N1"] = {
            dir = "E",
            delay = 10,
            reverse = true,
            next = "GRO:2:S1",

            on_leave_rc = "B-GRO-T2S K-STN-CLEAR-ROUTE",
        },
        ["GRO:2:S1"] = {
            dir = "E",
            delay = 10,
            next = "GRH:3:E1",

            depint = "00;00;02;00",
            depoff = "00;00;01;00",

            on_leave_rc = "B-GRH-T3E K-STN-CLEAR-ROUTE",
        },
        ["GRH:3:E1"] = {
            dir = "E",
            delay = 10,
            next = "SHI:2:E1",

            on_leave_rc = "B-SHI-T2E K-STN-CLEAR-ROUTE",
        },
        ["SHI:2:E1"] = {
            dir = "E",
            delay = 10,
            next = "KIH:2:E1",

            on_leave_rc = "B-KIH-T2E K-STN-CLEAR-ROUTE",
        },
        ["KIH:2:E1"] = {
            dir = "W",
            delay = 10,
            reverse = true,
            next = "SHI:3:W1",

            on_leave_rc = "B-SHI-T3W K-STN-CLEAR-ROUTE",
        },
        ["SHI:3:W1"] = {
            dir = "W",
            delay = 10,
            next = "GRH:2:W1",

            on_leave_rc = "B-GRH-T2W K-STN-CLEAR-ROUTE",
        },
        ["GRH:2:W1"] = {
            dir = "W",
            delay = 30,
            next = "GRO:1:N1",

            on_leave_rc = "B-GRO-T1N K-STN-CLEAR-ROUTE",
        },
        ["GRO:1:N1"] = {
            dir = "W",
            delay = 10,
            next = "DUI:1:N1",

            on_leave_rc = "B-DUI-T1N K-STN-CLEAR-ROUTE",
        },
    },
}

F.stn_v3_lines["GRH4"] = {
    rc = "L-GRH4",
    code = "GRH4",
    name = {
        "Grape Hills Line 4",
        "Grape Hills 4",
        "GRH Line 4",
        "GRH4",
    },
    termini = {
        N = "WEW",
        S = "GRO",
    },

    stations = {
        ["WEW:1:W1"] = {
            delay = 10,
            reverse = true,
            next = "GRO:4:S1",
            dir = "S",

            on_leave_rc = "B-GRO-T4S K-STN-CLEAR-ROUTE",
        },
        ["GRO:4:S1"] = {
            delay = 10,
            reverse = true,
            next = "WEW:1:W1",
            dir = "N",

            on_leave_rc = "B-WEW-T1W K-STN-CLEAR-ROUTE",
        },
    },
}

-- Origin and Acacia Plains Metro

F.stn_v3_lines["ISL"] = {
    rc = "L-ISL",

    code = "ISL",
    name = {
        "Origin Metro: Islands Line",
        "Islands Line",
        "Islands",
    },
    termini = {
        E = "ACP",
        W = "SPN",
    },

    stations = {
        ["SPN:3:W1"] = {
            depint = "00;00;02;00",
            depoff = "00;00;00;00",
            delay = 5,
            reverse = true,

            next = "ISN:1:E1",
            dir = "E",

            on_leave_rc = "B-ISN-T1E K-STN-CLEAR-ROUTE",
        },
        ["ISN:1:E1"] = {
            delay = 10,

            next = "FRI:1:E1",
            dir = "E",

            on_leave_rc = "B-FRI-T1E K-STN-CLEAR-ROUTE",
        },
        ["FRI:1:E1"] = {
            delay = 10,

            next = "SCL:1:E1",
            dir = "E",

            on_leave_rc = "B-SCL-T1E K-STN-CLEAR-ROUTE",
        },
        ["SCL:1:E1"] = {
            delay = 10,

            next = "ACP:1:E1",
            dir = "E",

            through_run_to = "CEN",
            on_leave_rc = "B-ACP-T1E K-STN-CLEAR-ROUTE",
        },
        -- ["ACP:1:E1"] = CEN,
        ["SCL:2:W1"] = {
            delay = 10,

            next = "FRI:2:W1",
            dir = "W",

            on_leave_rc = "B-FRI-T2W K-STN-CLEAR-ROUTE",
        },
        ["FRI:2:W1"] = {
            delay = 10,

            next = "ISN:2:W1",
            dir = "W",

            on_leave_rc = "B-ISN-T2W K-STN-CLEAR-ROUTE",
        },
        ["ISN:2:W1"] = {
            delay = 10,

            next = "SPN:3:W1",
            dir = "W",

            on_leave_rc = "B-SPN-T3W K-STN-CLEAR-ROUTE",
        },
    }
}

F.stn_v3_lines["CEN"] = {
    rc = "L-CEN",

    code = "CEN",
    name = {
        "Acacia Plains Railway: Central Line",
        "Central Line",
        "Central",
    },
    termini = {
        E = "ACP",
        W = "SPN",
    },

    stations = {
        ["ACP:1:E1"] = {
            delay = 10,
            reverse = true,

            next = "SCL:2:W1",
            dir = "W",

            through_run_to = "ISL",
            on_leave_rc = "B-SCL-T2W K-STN-CLEAR-ROUTE",
        },
    }
}

F.stn_v3_lines["SPN-ACW"] = {
    rc = "L-SPN-ACW",
    code = "SPN",
    name = {
        "Origin Metro: Origin Line",
        "Origin Line",
        "Origin",
    },
    termini = { ACW = F.pseudo_station_names.ACW },
    no_to_prefix = true,

    stations = {
        ["NLU:2:E1"] = {
            delay = 10,

            next = "ALF:2:E1",
            dir = "ACW",

            on_leave_rc = "B-ALF-T2E K-STN-CLEAR-ROUTE",
        },
        ["ALF:2:E1"] = {
            delay = 10,

            next = "SPS:2:N1",
            dir = "ACW",

            on_leave_rc = "B-SPS-T2N K-STN-CLEAR-ROUTE",
        },
        ["SPS:2:N1"] = {
            delay = 10,

            next = "SPN:2:W1",
            dir = "ACW",

            on_leave_rc = "J-SPN_S-SPS-SPN B-SPN-T2W K-STN-CLEAR-ROUTE",
        },
        ["SPN:2:W1"] = {
            delay = 10,

            next = "HLY:2:W1",
            dir = "ACW",

            on_leave_rc = "B-HLY-T2W K-STN-CLEAR-ROUTE",
        },
        ["HLY:2:W1"] = {
            delay = 10,

            next = "YTP:2:W1",
            dir = "ACW",

            on_leave_rc = "B-YTP-T2W K-STN-CLEAR-ROUTE",
        },
        ["YTP:2:W1"] = {
            delay = 5,
            depint = "00;00;02;00",
            depoff = "00;00;00;00",

            next = "MOF:2:S1",
            dir = "ACW",

            on_leave_rc = "B-MOF-T2S K-STN-CLEAR-ROUTE",
        },
        ["MOF:2:S1"] = {
            delay = 10,

            next = "NLU:2:E1",
            dir = "ACW",

            on_leave_rc = "B-NLU-T2E K-STN-CLEAR-ROUTE",
        },
    }
}

-- GingerVille LRT

F.stn_v3_lines["GVL1"] = {
    rc = "L-GVL1",
    code = "GVL1",
    name = {
        "GingerVille LRT Line 1",
        "GingerVille LRT 1",
        "GingerVille 1",
        "GVL1",
    },
    termini = {
        E = "SVP",
        W = "G41-GV",
    },

    stations = {
        ["G41-GV:1:e1"] = {
            delay = 15,
            reverse = true,

            next = "SOL:1:E1",
            dir = "E",

            on_leave_rc = "B-SOL-T1E K-STN-CLEAR-ROUTE",
        },
        ["SOL:1:E1"] = {
            delay = 5,
            depint = "00;00;03;00",
            depoff = "00;00;00;00",

            next = "BAJ:3:E1",
            dir = "E",

            on_leave_rc = "B-BAJ-T3E K-STN-CLEAR-ROUTE",
        },
        ["BAJ:3:E1"] = {
            delay = 10,

            next = "SVP:2:E1",
            dir = "E",

            on_leave_rc = "B-SVP-T2E K-STN-CLEAR-ROUTE",
        },
        ["SVP:2:E1"] = {
            delay = 15,
            reverse = true,

            next = "BAJ:4:W1",
            dir = "W",

            on_leave_rc = "B-BAJ-T4W K-STN-CLEAR-ROUTE",
        },
        ["BAJ:4:W1"] = {
            delay = 5,
            depint = "00;00;03;00",
            depoff = "00;00;00;00",

            next = "SOL:2:W1",
            dir = "W",

            on_leave_rc = "B-SOL-T2W K-STN-CLEAR-ROUTE",
        },
        ["SOL:2:W1"] = {
            delay = 10,

            next = "G41-GV:1:e1",
            dir = "W",

            on_leave_rc = "B-G41-GV-T1e K-STN-CLEAR-ROUTE",
        },
    }
}

--[[
eGRO-related lines:
NX: 3 trains, interval 6 minutes, offset 1 minute
S21: 6 trains, interval 3 minutes for double the time of NX, offset 0 minutes
OEX: 2 trains, interval 6 minutes, offset 0 minutes
BLE-GRO: 1 train, interval 6 minutes, offset 2 minutes
]]

F.stn_v3_lines["NX"] = {
    -- Train matching
    rc = "L-NX",

    -- PIS display parameters
    code = "NX",
    name = {
        "Newcomers Express",
        "Newcomers",
    },
    termini = {
        W = "eEAN",
        E = "MAP",
    },

    -- Linked list of current station -> next station
    stations = {
        -- stn_id:track_id:point_id
        ["MAP:2:W1"] = {
            depint = "00;00;06;00",
            depoff = "00;00;02;00",

            delay = 10,
            reverse = true,

            next = "eGRO:6:S1",
            dir = "W",
        },

        ["eGRO:6:S1"] = {

            delay = 30,

            next = "BAJ:2B:W1",
            dir = "W",
        },

        ["BAJ:2B:W1"] = {
            delay = 30,

            next = "eEAN:3:W1",
            dir = "W",
        },

        ["eEAN:3:W1"] = {
            delay = 30,
            reverse = true,

            next = "BAJ:1A:E1",
            dir = "E",
        },

        ["BAJ:1A:E1"] = {
            delay = 30,

            next = "eGRO:7:N1",
            dir = "E",
        },

        ["eGRO:7:N1"] = {
            delay = 30,

            next = "MAP:2:W1",
            dir = "E",
        },
    },

    --[[
    Experiment results:
    M27-SOL -> GRO: 03;30 (leave some more room to tolerate M27-QUO delays)
    eGRO -> BAJ: 01;38 (may race with LIB-BAJ, so leave at least 30s room)
    BAJ -> eEAN: 01;25

    full trip: 15;19
    ]]
}

F.stn_v3_lines["OEX"] = {
    rc = "L-OEX",
    code = "OEX",
    name = {
        "Origin Express",
        "Origin Exp.",
        "Origin",
    },

    termini = {
        W = "eGRO",
        E = "HR-NEN",
    },

    stations = {
        ["eGRO:3:N1"] = {
            depint = "00;00;06;00",
            depoff = "00;00;01;00",

            delay = 10,
            reverse = true,
            kick = true,

            next = "eYTP:3:S1",
            dir = "E",
        },
        ["eYTP:3:S1"] = {
            delay = 30,
            next = "HR-NEN:2:S1",
            dir = "E",

            via_dest = true,
        },
        ["HR-NEN:2:S1"] = {
            delay = 30,
            next = "eYTP:4:N1",
            reverse = true,
            dir = "W",
        },
        ["eYTP:4:N1"] = {
            delay = 30,
            next = "eGRO:3:N1",
            dir = "W",

            via_dest = true,
        },
    },
}

F.stn_v3_lines["BLE"] = {
    rc = "L-BLE",

    code = "BLE",
    name = {
        "Bledarhood Shuttle",
        "Bleadrhood",
    },
    termini = {
        N = "eGRO",
        S = "BLE",
    },

    stations = {
        ["eGRO:1:N1"] = {
            delay = 30,
            reverse = true,

            next = "BLE:2:S1",
            dir = "S",
        },
        ["BLE:2:S1"] = {
            depint = "00;00;06;00",
            depoff = "00;00;04;30",

            delay = 10,
            reverse = true,

            next = "eGRO:1:N1",
            dir = "N",
        },
    }
}

F.stn_v3_lines["LIB-BAJ"] = {
    rc = "L-LIB-BAJ",
    code = "LIB",

    name = {
        "Libreland Line",
        "Libreland",
    },
    termini = {
        W = "SMV",
        E = "BAJ",
    },

    stations = {
        ["BAJ:2B:E1"] = {
            delay = 30,
            reverse = true,
            next = "eLIB:2:N1",
            dir = "W",
            on_leave_rc = "J-SV_N-LIB-LIB B-eLIB-T2N K-STN-CLEAR-ROUTE",
        },
        ["eLIB:2:N1"] = {
            delay = 30,
            next = "SMV:2:N1",
            dir = "W",
            on_leave_rc = "B-SMV-T2N K-STN-CLEAR-ROUTE",
        },
        ["SMV:2:N1"] = {
            -- depint = "00;00;06;00",
            -- depoff = "00;00;01;00",
            delay = 30,
            next = "eLIB:1:S1",
            reverse = true,
            dir = "E",
            on_leave_rc = "B-eLIB-T1S K-STN-CLEAR-ROUTE",
        },
        ["eLIB:1:S1"] = {
            delay = 30,
            next = "BAJ:2B:E1",
            dir = "E",
            on_leave_rc = "B-BAJ-T2BE K-STN-CLEAR-ROUTE",
        },
    }
}

F.stn_v3_lines["CCP-CCB"] = {
    rc = "L-CCP-CCB",
    code = "CCP",
    name = {
        "Coco Beach Pier Shuttle",
        "Coco Pier Shuttle",
        "Coco Beach Pier",
        "Coco Pier",
    },
    termini = {
        N = "CCB",
        S = "CCP",
    },

    stations = {
        ["CCB:2:N1"] = {
            delay = 10,
            reverse = true,
            next = "CCP:1:S1",
            dir = "S",
        },
        ["CCP:1:S1"] = {
            depint = "00;00;06;00",
            depoff = "00;00;00;00",
            delay = 10,
            reverse = true,
            next = "CCB:2:N1",
            dir = "N",
        },
    },
}

-- Originsphere S-Bahn

F.stn_v3_lines["SPN-S2"] = {
    rc = "L-SPN-S2",
    code = "S2",
    name = {
        "Originsphere S-Bahn: Line 2",
        "Origin S-Bahn: Line 2",
        "S-Bahn Line 2",
        "S2",
    },
    termini = {
        N = "DEP",
        S = "HR-NEN",
    },

    stations = {
        ["DEP:2:N1"] ={
            depint = "00;00;02;30",
            depoff = "00;00;00;00",
            delay = 5,
            reverse = true,
            next = "eYTP:5:S2",
            dir = "S",
            on_leave_rc = "J-YTP-NO-YTP B-eYTP-T5S K-STN-CLEAR-ROUTE",
        },
        ["eYTP:5:S2"] = {
            delay = 15,
            next = "HR-LUC:1:S1",
            dir = "S",
            on_leave_rc = "B-HR-LUC-T1S K-STN-CLEAR-ROUTE",
        },
        ["HR-LUC:1:S1"] = {
            delay = 15,
            next = "HR-NEN:1:S1",
            dir = "S",
            on_leave_rc = "B-HR-NEN-T1S K-STN-CLEAR-ROUTE"
        },
        ["HR-NEN:1:S1"] = {
            delay = 15,
            reverse = true,
            next = "HR-LUC:6:N1",
            dir = "N",
            on_leave_rc = "B-HR-LUC-T6N K-STN-CLEAR-ROUTE",
        },
        ["HR-LUC:6:N1"] = {
            delay = 15,
            next = "eYTP:6:N1",
            dir = "N",
            on_leave_rc = "B-eYTP-T6N K-STN-CLEAR-ROUTE",
        },
        ["eYTP:6:N1"] = {
            delay = 15,
            next = "DEP:2:N1",
            dir = "N",
            on_leave_rc = "J-YTP-NO-DEP B-DEP-T2N K-STN-CLEAR-ROUTE",
        },
    }
}

F.stn_v3_lines["SVL-CW"] = {
    rc = "L-SVL-CW",
    code = "SVL",
    name = {
        "SmushyVille Loop",
        "SmushyVille Lp.",
        "SmushyVille Lp",
        "SmushyVille",
    },
    termini = { CW = F.pseudo_station_names.CW },
    no_to_prefix = true,

    stations = {
        ["eYTP:1:S1"] = {
            delay = 12,
            next = "eSVE:1:W1",
            dir = "CW",

            depint = "00;00;03;00",
            depoff = "00;00;00;00",
        },
        ["eSVE:1:W1"] = {
            delay = 12,
            next = "SAG:4:W1",
            dir = "CW",
        },
        ["SAG:4:W1"] = {
            delay = 12,
            next = "eOTH:1:N2",
            dir = "CW",
        },
        ["eOTH:1:N2"] = {
            delay = 12,
            next = "eSPH:1:E1",
            dir = "CW",
        },
        ["eSPH:1:E1"] = {
            delay = 12,
            next = "eYTP:1:S1",
            dir = "CW",
        },
    }
}

F.stn_v3_lines["SVL-ACW"] = {
    rc = "L-SVL-ACW",
    code = "SVL",
    name = {
        "SmushyVille Loop",
        "SmushyVille Lp.",
        "SmushyVille Lp",
        "SmushyVille",
    },
    termini = { ACW = F.pseudo_station_names.ACW },
    no_to_prefix = true,

    stations = {
        ["eSPH:2:W1"] = {
            delay = 12,
            next = "eOTH:2:S1",
            dir = "ACW",
        },
        ["eOTH:2:S1"] = {
            delay = 12,
            next = "SAG:6:E1",
            dir = "ACW",
        },
        ["SAG:6:E1"] = {
            delay = 12,
            next = "eSVE:2:E1",
            dir = "ACW",
        },
        ["eSVE:2:E1"] = {
            delay = 12,
            next = "eYTP:2:N1",
            dir = "ACW",
        },
        ["eYTP:2:N1"] = {
            delay = 12,
            next = "eSPH:2:W1",
            dir = "ACW",

            depint = "00;00;03;00",
            depoff = "00;00;00;00",
        },
    }
}

-- Grape Hills S-Bahn
F.stn_v3_lines["S22"] = {
    rc = "L-S22",
    code = "S22",
    name = {
        "S-Bahn Line 22",
        "S22",
    },
    termini = {
        N = "SUG",
        S = "SNE",
    },

    stations = {
        ["SNE:1:W1"] = {
            delay = 15,
            reverse = true,
            next = "eOTH:1:N2",
            dir = "N",
            on_leave_rc = "J-SV_S-WL-WL B-eOTH-T1N K-STN-CLEAR-ROUTE",
        },
        ["eOTH:1:N2"] = {
            delay = 15,
            next = "eGRO:8:N2",
            dir = "N",
            on_leave_rc = "J-SV_N-WL-GRH J-SV_N-GRO-GRO B-eGRO-T8N K-STN-CLEAR-ROUTE",
        },
        ["eGRO:8:N2"] = {
            delay = 15,
            next = "LIV:2:W1",
            dir = "N",
            on_leave_rc = "J-GRO-LIV-LIV B-LIV-T2W K-STN-CLEAR-ROUTE",
        },
        ["LIV:2:W1"] = {
            delay = 15,
            next = "MAP:4:W1",
            dir = "N",
            on_leave_rc = "B-MAP-T4W K-STN-CLEAR-ROUTE",
        },
        ["MAP:4:W1"] = {
            delay = 15,
            next = "SUG:4:W1",
            dir = "N",
            on_leave_rc = "B-SUG-T4W K-STN-CLEAR-ROUTE",
        },
        ["SUG:4:W1"] = {
            delay = 15,
            next = "MAP:3:E1",
            reverse = true,
            dir = "S",
            on_leave_rc = "B-MAP-T3E K-STN-CLEAR-ROUTE",
        },
        ["MAP:3:E1"] = {
            delay = 15,
            next = "LIV:1:E1",
            dir = "S",
            on_leave_rc = "B-LIV-T1E K-STN-CLEAR-ROUTE",
        },
        ["LIV:1:E1"] = {
            delay = 15,
            next = "eGRO:5:N2",
            dir = "S",
            on_leave_rc = "J-LIV-GRO-GRO B-eGRO-T5S K-STN-CLEAR-ROUTE",
        },
        ["eGRO:5:N2"] = {
            delay = 15,
            next = "eOTH:2:S1",
            dir = "S",
            on_leave_rc = "J-SV_N-GRO-GRH J-SV_N-WL-WL B-eOTH-T2S K-STN-CLEAR-ROUTE",
        },
        ["eOTH:2:S1"] = {
            delay = 15,
            next = "SNE:1:W1",
            dir = "S",
            on_leave_rc = "J-SV_S-WL-WOM B-SNE-T1W K-STN-CLEAR-ROUTE",
        },
    }
}

-- Maverick2797 Railway
F.stn_v3_lines["M27-XSS"] = {
    rc = "L-XSS",
    code = "XSS",
    name = {
        "Cross-Server Sleeper",
        "X-Server Sleeper",
        "XS Sleeper",
        "XSS",
    },
    termini = {
        ACW = "M27-VER",
        CW = "M27-SOL",
    },

    stations = {
        ["M27-VER:1:N2"] = {
            depint = "00;00;15;00",
            depoff = "00;00;00;00",
            delay = 60,
            reverse = true,
            next = "eYTP:3:S2",
            dir = "CW",
            on_leave_rc = "J-YTP-NO-YTP J-YTP-YTP_N-YTP B-eYTP-T3S K-STN-CLEAR-ROUTE",
        },
        ["eYTP:3:S2"] = {
            delay = 10,
            next = "SAG:3:W2",
            dir = "CW",
            on_leave_rc = "J-YTP-YTP_S-SV_S B-SAG-T3W K-STN-CLEAR-ROUTE",
        },
        ["SAG:3:W2"] = {
            delay = 10,
            next = "eGRO:7:N2",
            dir = "CW",
            on_leave_rc = "J-SV_S-WL-WL J-SV_N-WL-GRH J-SV_N-GRO-GRO B-eGRO-T7N K-STN-CLEAR-ROUTE",
        },
        ["eGRO:7:N2"] = {
            delay = 10,
            next = "M27-SOL:2:E2",
            dir = "CW",
            on_leave_rc = "B-M27-SOL-T2E K-STN-CLEAR-ROUTE",
        },
        ["M27-SOL:2:E2"] = {
            depint = "00;00;15;00",
            depoff = "00;00;00;00",
            delay = 60,
            reverse = false, -- marked as false explicitly to show train doesn't reverse at terminus unlike most other stations
            next = "eGRO:6:S2",
            dir = "ACW",
            on_leave_rc = "B-eGRO-T6S K-STN-CLEAR-ROUTE",
        },
        ["eGRO:6:S2"] = {
            delay = 10,
            next = "SAG:5:E2",
            dir = "ACW",
            on_leave_rc = "J-SV_N-GRO-GRH J-SV_N-WL-WL J-SV_S-WL-SAG B-SAG-T5E K-STN-CLEAR-ROUTE",
        },
        ["SAG:5:E2"] = {
            delay = 10,
            next = "eYTP:4:N2",
            dir = "ACW",
            on_leave_rc = "J-YTP-YTP_S-YTP B-eYTP-T4N K-STN-CLEAR-ROUTE",
        },
        ["eYTP:4:N2"] = {
            delay = 10,
            next = "M27-VER:1:N2",
            dir = "ACW",
            on_leave_rc = "J-YTP-YTP_N-NO J-YTP-NO-DEP B-M27-VER-T1N K-STN-CLEAR-ROUTE",
        },
    }
}

-- Ferry lines
F.stn_v3_lines["FR-PLL-SNE"] = {
    rc = "L-FR-PLL-SNE",
    code = "PLL",
    name = {
        "Snezhnaya-PL Land Ferry",
        "PL Land Ferry",
        "PL Land",
    },
    termini = {
        N = "FR-SNE",
        S = "FR-PLL",
    },

    stations = {
        ["FR-SNE:1:e1"] = {
            delay = 60,
            reverse = true,
            next = "FR-PLL:1:S1",
            dir = "S",
        },
        ["FR-PLL:1:S1"] = {
            delay = 60,
            next = "FR-SNE:1:e1",
            dir = "N",
        },
    }
}

F.stn_v3_lines["FR-SLV-LIB"] = {
    rc = "L-FR-SLV-LIB",
    code = "SLV",
    name = {
        "Smallville-Libreland Ferry",
        "Smallville Ferry",
        "Smallville",
    },
    termini = {
        N = "FR-SLV",
        S = "FR-LIB",
    },

    stations = {
        ["FR-LIB:1:e1"] = {
            delay = 60,
            next = "FR-SLV:1:E1",
            dir = "N",
            reverse = true,
        },
        ["FR-SLV:1:E1"] = {
            delay = 60,
            next = "FR-LIB:1:e1",
            dir = "S",
        },
    },
}

F.stn_v3_lines["FR-GIV-LIB"] = {
    rc = "L-FR-GIV-LIB",
    code = "GIV",
    name = {
        "GingerVille-Libreland Ferry",
        "GingerVille Ferry",
        "GingerVille",
    },
    termini = {
        N = "FR-LIB",
        S = "FR-GIV",
    },

    stations = {
        ["FR-LIB:2:e1"] = {
            delay = 60,
            next = "FR-GIV:1:e1",
            dir = "S",
            reverse = true,
        },
        ["FR-GIV:1:e1"] = {
            delay = 60,
            next = "FR-LIB:2:e1",
            dir = "N",
            reverse = true,
        },
    },
}

-- (As of now) display only
F.stn_v3_lines["SPN"] = {
    code = "SPN",
    name = {
        "Origin Subway: Origin Line",
        "Origin Line",
        "Origin",
    },
}

F.stn_v3_lines["SPN-S1"] = {
    code = "S1",
    name = {
        "Originsphere S-Bahn: Line 1",
        "Origin S-Bahn: Line 1",
        "S-Bahn Line 1",
        "S1",
    },
}

F.stn_v3_lines["SVL"] = {
    code = "SVL",
    name = {
        "Originsphere S-Bahn: SmushyVille Loop",
        "Origin S-Bahn: SmushyVille Loop",
        "SmushyVille Loop",
        "SmushyVille",
    },
}
