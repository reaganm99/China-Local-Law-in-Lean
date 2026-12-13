import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十条（节选）　（三）商场、门店、农贸市场、专业市场、会展场馆、宾馆、餐饮、加油站等场所，由经营管理单位和个人负责。
明列事项的承办核对
-/
def check_8c7b31f3f7b5_10 : Rule :=
  ⟨"（三）商场、门店、农贸市场、专业市场、会展场馆、宾馆、餐饮、加油站等场所", .matter, "经营管理单位和个人负责"⟩
theorem rule_8c7b31f3f7b5_10 (e : Evidence) :
    review check_8c7b31f3f7b5_10 e = .recorded ↔ e.scope check_8c7b31f3f7b5_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c7b31f3f7b5_10 e = .yes ∧ e.office check_8c7b31f3f7b5_10.handling = .yes ∧
      e.action check_8c7b31f3f7b5_10.handling = .yes :=
  recorded_iff check_8c7b31f3f7b5_10 e
example : tests check_8c7b31f3f7b5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十条（节选）　市人民代表大会及其常务委员会表决通过地方性法规案后，由市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准的报告和地方性法规文本，并附有关说明及参阅资料。
所列节点之后的承办核对
-/
def check_66c67b599b06_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过地方性法规案后", .later, "市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准的报告和地方性法规文本，并附有关说明及参阅资料"⟩
theorem rule_66c67b599b06_50 (e : Evidence) :
    review check_66c67b599b06_50 e = .recorded ↔ e.scope check_66c67b599b06_50.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_66c67b599b06_50 e = .yes ∧ e.office check_66c67b599b06_50.handling = .yes ∧
      e.action check_66c67b599b06_50.handling = .yes :=
  recorded_iff check_66c67b599b06_50 e
example : tests check_66c67b599b06_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
