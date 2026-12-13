import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十六条（节选）　经决定停止行使选举权利的人员名单，由作出决定的机关送区或者乡、民族乡、镇选举委员会备案。
明列事项的承办核对
-/
def check_6c08b68ed8d9_26 : Rule :=
  ⟨"经决定停止行使选举权利的人员名单", .matter, "作出决定的机关送区或者乡、民族乡、镇选举委员会备案"⟩
theorem rule_6c08b68ed8d9_26 (e : Evidence) :
    review check_6c08b68ed8d9_26 e = .recorded ↔ e.scope check_6c08b68ed8d9_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6c08b68ed8d9_26 e = .yes ∧ e.office check_6c08b68ed8d9_26.handling = .yes ∧
      e.action check_6c08b68ed8d9_26.handling = .yes :=
  recorded_iff check_6c08b68ed8d9_26 e
example : tests check_6c08b68ed8d9_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
