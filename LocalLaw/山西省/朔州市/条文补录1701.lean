import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_65fbfef5b1cd_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_65fbfef5b1cd_28 (e : Evidence) :
    review check_65fbfef5b1cd_28 e = .missing ↔ gap check_65fbfef5b1cd_28 e :=
  gap_iff check_65fbfef5b1cd_28 e
example : tests check_65fbfef5b1cd_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强本行政区域内桑干河流域生态修复与保护工作的组织领导，
加强工作
-/
def check_adbd0f335c7d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "本行政区域内桑干河流域生态修复与保护工作的组织领导"⟩
theorem rule_adbd0f335c7d_4 (e : Evidence) :
    review check_adbd0f335c7d_4 e = .missing ↔ gap check_adbd0f335c7d_4 e :=
  gap_iff check_adbd0f335c7d_4 e
example : tests check_adbd0f335c7d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十五条（节选）　市、县（市、区）人民政府环境保护主管部门应当加强桑干河流域水生生物监测，
加强工作
-/
def check_adbd0f335c7d_25 : Rule := ⟨"市、县（市、区）人民政府环境保护主管部门", .strengthen, "桑干河流域水生生物监测"⟩
theorem rule_adbd0f335c7d_25 (e : Evidence) :
    review check_adbd0f335c7d_25 e = .missing ↔ gap check_adbd0f335c7d_25 e :=
  gap_iff check_adbd0f335c7d_25 e
example : tests check_adbd0f335c7d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十六条（节选）　市、县（市、区）人民政府生态环境主管部门应当加强桑干河流域自然保护区、森林公园、湿地公园、风景名胜区、文物保护单位等生态环境敏感区保护。
加强工作
-/
def check_adbd0f335c7d_26 : Rule := ⟨"市、县（市、区）人民政府生态环境主管部门", .strengthen, "桑干河流域自然保护区、森林公园、湿地公园、风景名胜区、文物保护单位等生态环境敏感区保护"⟩
theorem rule_adbd0f335c7d_26 (e : Evidence) :
    review check_adbd0f335c7d_26 e = .missing ↔ gap check_adbd0f335c7d_26 e :=
  gap_iff check_adbd0f335c7d_26 e
example : tests check_adbd0f335c7d_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十八条（节选）　湿地公园管理机构应当加强湿地公园的自然生态监测，
加强工作
-/
def check_e0fcf0415bfe_18 : Rule := ⟨"湿地公园管理机构", .strengthen, "湿地公园的自然生态监测"⟩
theorem rule_e0fcf0415bfe_18 (e : Evidence) :
    review check_e0fcf0415bfe_18 e = .missing ↔ gap check_e0fcf0415bfe_18 e :=
  gap_iff check_e0fcf0415bfe_18 e
example : tests check_e0fcf0415bfe_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十五条（节选）　市、县（市、区）人民政府以及相关乡（镇）人民政府应当加强对湿地公园外污水排放的管理，
加强工作
-/
def check_e0fcf0415bfe_25 : Rule := ⟨"市、县（市、区）人民政府以及相关乡（镇）人民政府", .strengthen, "对湿地公园外污水排放的管理"⟩
theorem rule_e0fcf0415bfe_25 (e : Evidence) :
    review check_e0fcf0415bfe_25 e = .missing ↔ gap check_e0fcf0415bfe_25 e :=
  gap_iff check_e0fcf0415bfe_25 e
example : tests check_e0fcf0415bfe_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对电动自行车管理工作的领导，
加强工作
-/
def check_1ccf96265737_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电动自行车管理工作的领导"⟩
theorem rule_1ccf96265737_4 (e : Evidence) :
    review check_1ccf96265737_4 e = .missing ↔ gap check_1ccf96265737_4 e :=
  gap_iff check_1ccf96265737_4 e
example : tests check_1ccf96265737_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对神头泉域水资源保护和管理工作的领导，
加强工作
-/
def check_06ea2ab4fc2d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对神头泉域水资源保护和管理工作的领导"⟩
theorem rule_06ea2ab4fc2d_4 (e : Evidence) :
    review check_06ea2ab4fc2d_4 e = .missing ↔ gap check_06ea2ab4fc2d_4 e :=
  gap_iff check_06ea2ab4fc2d_4 e
example : tests check_06ea2ab4fc2d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强神头泉域水环境综合治理，
加强工作
-/
def check_06ea2ab4fc2d_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "神头泉域水环境综合治理"⟩
theorem rule_06ea2ab4fc2d_16 (e : Evidence) :
    review check_06ea2ab4fc2d_16 e = .missing ↔ gap check_06ea2ab4fc2d_16 e :=
  gap_iff check_06ea2ab4fc2d_16 e
example : tests check_06ea2ab4fc2d_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强引黄工程等水源置换工程建设，
加强工作
-/
def check_06ea2ab4fc2d_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "引黄工程等水源置换工程建设"⟩
theorem rule_06ea2ab4fc2d_20 (e : Evidence) :
    review check_06ea2ab4fc2d_20 e = .missing ↔ gap check_06ea2ab4fc2d_20 e :=
  gap_iff check_06ea2ab4fc2d_20 e
example : tests check_06ea2ab4fc2d_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织编制所在地饮用水水源保护区专项规划，
组织活动
-/
def check_98f323d8612d_12 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制所在地饮用水水源保护区专项规划"⟩
theorem rule_98f323d8612d_12 (e : Evidence) :
    review check_98f323d8612d_12 e = .missing ↔ gap check_98f323d8612d_12 e :=
  gap_iff check_98f323d8612d_12 e
example : tests check_98f323d8612d_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
