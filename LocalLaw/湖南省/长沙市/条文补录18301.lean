import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第五条（节选）　公安、国土、规划、城建、工商、农业、林业、水利等部门应按各自职责，配合做好公路管理工作。
单字义务词与主语或事项与履行记录
-/
def check_6a80de6dc6a8_5 : Rule :=
  ⟨"公安、国土、规划、城建、工商、农业、林业、水利等部门", .subject, "应按各自职责，配合做好公路管理工作"⟩
theorem rule_6a80de6dc6a8_5 (e : Evidence) :
    review check_6a80de6dc6a8_5 e = .supports ↔ e.scope check_6a80de6dc6a8_5.lead = .yes ∧
      e.subject check_6a80de6dc6a8_5.lead = .yes ∧ frameMatches check_6a80de6dc6a8_5 e = .yes ∧ e.excepted = .no ∧
      found check_6a80de6dc6a8_5 e true = true ∧ found check_6a80de6dc6a8_5 e false = false :=
  support_iff check_6a80de6dc6a8_5 e
example : tests check_6a80de6dc6a8_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十八条（节选）　凡与公路接壤的建筑物、构筑物和其他设施的出入口，建设单位应按公路管理规定和公路技术标准，修建边沟或其他排水设施。
单字义务词与主语或事项与履行记录
-/
def check_6a80de6dc6a8_18 : Rule :=
  ⟨"凡与公路接壤的建筑物、构筑物和其他设施的出入口，建设单位", .subject, "应按公路管理规定和公路技术标准，修建边沟或其他排水设施"⟩
theorem rule_6a80de6dc6a8_18 (e : Evidence) :
    review check_6a80de6dc6a8_18 e = .supports ↔ e.scope check_6a80de6dc6a8_18.lead = .yes ∧
      e.subject check_6a80de6dc6a8_18.lead = .yes ∧ frameMatches check_6a80de6dc6a8_18 e = .yes ∧ e.excepted = .no ∧
      found check_6a80de6dc6a8_18 e true = true ∧ found check_6a80de6dc6a8_18 e false = false :=
  support_iff check_6a80de6dc6a8_18 e
example : tests check_6a80de6dc6a8_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
