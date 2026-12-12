import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十三条（节选）　因建设需要必须拆除的，须经市容环境卫生行政管理部门同意。
必经手续要求
-/
def check_c566d4a0ec6d_33 : Rule := ⟨"因建设需要必须拆除的，", .duty, "市容环境卫生行政管理部门同意", .consent, ""⟩
theorem rule_c566d4a0ec6d_33 (e : Evidence) :
    review check_c566d4a0ec6d_33 e = .satisfied ↔ completed check_c566d4a0ec6d_33 e :=
  completed_iff check_c566d4a0ec6d_33 e
example : tests check_c566d4a0ec6d_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十条（节选）　排水单位因特殊情况向城市排水设施加压排水的，须经水务行政主管部门同意。
必经手续要求
-/
def check_50a753d7c8bd_20 : Rule := ⟨"排水单位因特殊情况向城市排水设施加压排水的，", .duty, "水务行政主管部门同意", .consent, ""⟩
theorem rule_50a753d7c8bd_20 (e : Evidence) :
    review check_50a753d7c8bd_20 e = .satisfied ↔ completed check_50a753d7c8bd_20 e :=
  completed_iff check_50a753d7c8bd_20 e
example : tests check_50a753d7c8bd_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十四条（节选）　敷设地下管线需穿越、改建或迁移原有排水设施的，须经水务行政主管部门同意。
必经手续要求
-/
def check_50a753d7c8bd_24 : Rule := ⟨"敷设地下管线需穿越、改建或迁移原有排水设施的，", .duty, "水务行政主管部门同意", .consent, ""⟩
theorem rule_50a753d7c8bd_24 (e : Evidence) :
    review check_50a753d7c8bd_24 e = .satisfied ↔ completed check_50a753d7c8bd_24 e :=
  completed_iff check_50a753d7c8bd_24 e
example : tests check_50a753d7c8bd_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十五条（节选）　因工程施工确需拆除、迁移、改动城市道路照明设施或其他影响城市道路照明设施正常维护和安全运行的，须经城市道路照明设施行政管理部门审查同意，
必经手续要求
-/
def check_8486c41c8afe_15 : Rule := ⟨"因工程施工确需拆除、迁移、改动城市道路照明设施或其他影响城市道路照明设施正常维护和安全运行的，", .duty, "城市道路照明设施行政管理部门审查同意", .examinationConsent, ""⟩
theorem rule_8486c41c8afe_15 (e : Evidence) :
    review check_8486c41c8afe_15 e = .satisfied ↔ completed check_8486c41c8afe_15 e :=
  completed_iff check_8486c41c8afe_15 e
example : tests check_8486c41c8afe_15 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十一条（节选）　依附于城市道路建设各种管线、杆线等设施的，应当经市城市道路行政主管部门批准，方可建设。
事前手续条件分支
-/
def check_5263dfcf94ea_11 : Rule := ⟨"依附于城市道路建设各种管线、杆线等设施的，", .prerequisite, "市城市道路行政主管部门批准", .approval, "建设"⟩
theorem rule_5263dfcf94ea_11 (e : Evidence) :
    review check_5263dfcf94ea_11 e = .satisfied ↔ completed check_5263dfcf94ea_11 e :=
  completed_iff check_5263dfcf94ea_11 e
example : tests check_5263dfcf94ea_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十六条（节选）　在城市道路范围内设置户外广告，应当经市城市道路行政主管部门审核同意，
必经手续要求
-/
def check_5263dfcf94ea_16 : Rule := ⟨"在城市道路范围内设置户外广告，", .duty, "市城市道路行政主管部门审核同意", .reviewConsent, ""⟩
theorem rule_5263dfcf94ea_16 (e : Evidence) :
    review check_5263dfcf94ea_16 e = .satisfied ↔ completed check_5263dfcf94ea_16 e :=
  completed_iff check_5263dfcf94ea_16 e
example : tests check_5263dfcf94ea_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
