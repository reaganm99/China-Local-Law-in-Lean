import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第二条（节选）　凡本省行政区域内机关、团体、企业、事业单位（以下统称用人单位）均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_5979f53dbc01_2 : Rule :=
  ⟨"凡本省行政区域内机关、团体、企业、事业单位（以下统称用人单位）均", .subject, "应遵守本条例"⟩
theorem rule_5979f53dbc01_2 (e : Evidence) :
    review check_5979f53dbc01_2 e = .supports ↔ e.scope check_5979f53dbc01_2.lead = .yes ∧
      e.subject check_5979f53dbc01_2.lead = .yes ∧ frameMatches check_5979f53dbc01_2 e = .yes ∧ e.excepted = .no ∧
      found check_5979f53dbc01_2 e true = true ∧ found check_5979f53dbc01_2 e false = false :=
  support_iff check_5979f53dbc01_2 e
example : tests check_5979f53dbc01_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第五条（节选）　凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位以及其他组织和公民，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_78aeaaba71f9_5 : Rule :=
  ⟨"凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位以及其他组织和公民，均", .subject, "应遵守本条例"⟩
theorem rule_78aeaaba71f9_5 (e : Evidence) :
    review check_78aeaaba71f9_5 e = .supports ↔ e.scope check_78aeaaba71f9_5.lead = .yes ∧
      e.subject check_78aeaaba71f9_5.lead = .yes ∧ frameMatches check_78aeaaba71f9_5 e = .yes ∧ e.excepted = .no ∧
      found check_78aeaaba71f9_5 e true = true ∧ found check_78aeaaba71f9_5 e false = false :=
  support_iff check_78aeaaba71f9_5 e
example : tests check_78aeaaba71f9_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位及其他组织和公民，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_a84fe293e96d_2 : Rule :=
  ⟨"本省行政区域内的机关、团体、企业事业单位及其他组织和公民，均", .subject, "应遵守本条例"⟩
theorem rule_a84fe293e96d_2 (e : Evidence) :
    review check_a84fe293e96d_2 e = .supports ↔ e.scope check_a84fe293e96d_2.lead = .yes ∧
      e.subject check_a84fe293e96d_2.lead = .yes ∧ frameMatches check_a84fe293e96d_2 e = .yes ∧ e.excepted = .no ∧
      found check_a84fe293e96d_2 e true = true ∧ found check_a84fe293e96d_2 e false = false :=
  support_iff check_a84fe293e96d_2 e
example : tests check_a84fe293e96d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
