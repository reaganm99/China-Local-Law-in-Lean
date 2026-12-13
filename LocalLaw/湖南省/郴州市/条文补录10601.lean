import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十条（节选）　立法规划和立法计划在执行过程中需要作适当调整的，由常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定。
明示前提的承办核对
-/
def check_a4f0c10d137c_40 : Rule :=
  ⟨"立法规划和立法计划在执行过程中需要作适当调整的", .ifCase, "常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定"⟩
theorem rule_a4f0c10d137c_40 (e : Evidence) :
    review check_a4f0c10d137c_40 e = .recorded ↔ e.scope check_a4f0c10d137c_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a4f0c10d137c_40 e = .yes ∧ e.office check_a4f0c10d137c_40.handling = .yes ∧
      e.action check_a4f0c10d137c_40.handling = .yes :=
  recorded_iff check_a4f0c10d137c_40 e
example : tests check_a4f0c10d137c_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十一条（节选）　对房屋共有部分采取本条例第十条规定的安全措施所需费用，由房屋安全责任人按照法律、法规的规定共同承担。
明列事项的承办核对
-/
def check_f75dcba1fc6f_11 : Rule :=
  ⟨"对房屋共有部分采取本条例第十条规定的安全措施所需费用", .matter, "房屋安全责任人按照法律、法规的规定共同承担"⟩
theorem rule_f75dcba1fc6f_11 (e : Evidence) :
    review check_f75dcba1fc6f_11 e = .recorded ↔ e.scope check_f75dcba1fc6f_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f75dcba1fc6f_11 e = .yes ∧ e.office check_f75dcba1fc6f_11.handling = .yes ∧
      e.action check_f75dcba1fc6f_11.handling = .yes :=
  recorded_iff check_f75dcba1fc6f_11 e
example : tests check_f75dcba1fc6f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
