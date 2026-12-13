import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十四条（节选）　永久性绿地的确定和变更，由市、县人民政府提出，报同级人民代表大会常务委员会决定，并向社会公布，接受公众监督。
明列事项的承办核对
-/
def check_413eaeab29a8_14 : Rule :=
  ⟨"永久性绿地的确定和变更", .matter, "市、县人民政府提出，报同级人民代表大会常务委员会决定，并向社会公布，接受公众监督"⟩
theorem rule_413eaeab29a8_14 (e : Evidence) :
    review check_413eaeab29a8_14 e = .recorded ↔ e.scope check_413eaeab29a8_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_413eaeab29a8_14 e = .yes ∧ e.office check_413eaeab29a8_14.handling = .yes ∧
      e.action check_413eaeab29a8_14.handling = .yes :=
  recorded_iff check_413eaeab29a8_14 e
example : tests check_413eaeab29a8_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
