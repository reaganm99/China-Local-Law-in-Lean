import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十五条（节选）　永久性绿地的确定、变更，由市、县（市、区）人民政府提出，报本级人民代表大会常务委员会决定，并向社会公布。
明列事项的承办核对
-/
def check_4dd4e4997210_25 : Rule :=
  ⟨"永久性绿地的确定、变更", .matter, "市、县（市、区）人民政府提出，报本级人民代表大会常务委员会决定，并向社会公布"⟩
theorem rule_4dd4e4997210_25 (e : Evidence) :
    review check_4dd4e4997210_25 e = .recorded ↔ e.scope check_4dd4e4997210_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4dd4e4997210_25 e = .yes ∧ e.office check_4dd4e4997210_25.handling = .yes ∧
      e.action check_4dd4e4997210_25.handling = .yes :=
  recorded_iff check_4dd4e4997210_25 e
example : tests check_4dd4e4997210_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
