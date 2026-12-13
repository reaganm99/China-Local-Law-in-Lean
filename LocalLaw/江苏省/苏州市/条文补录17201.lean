import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十条（节选）　发生自然灾害、公共卫生以及其他突发公共事件需要应急运输的，道路运输经营者应当服从县级以上人民政府和道路运输管理机构的统一调度、指挥，因此产生的费用由人民政府给予合理补偿。
明确要求的前件与履行记录
-/
def check_03489d847355_10 : Rule :=
  ⟨"发生自然灾害、公共卫生以及其他突发公共事件需要应急运输的，道路运输经营者", .condition, "应当服从县级以上人民政府和道路运输管理机构的统一调度、指挥，因此产生的费用由人民政府给予合理补偿"⟩
theorem rule_03489d847355_10 (e : Evidence) :
    review check_03489d847355_10 e = .supports ↔ e.scope check_03489d847355_10.lead = .yes ∧
      e.subject check_03489d847355_10.lead = .yes ∧ frameMatches check_03489d847355_10 e = .yes ∧ e.excepted = .no ∧
      found check_03489d847355_10 e true = true ∧ found check_03489d847355_10 e false = false :=
  support_iff check_03489d847355_10 e
example : tests check_03489d847355_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
