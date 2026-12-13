import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十四条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_fa6f03e0910b_34 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_fa6f03e0910b_34 (e : Evidence) :
    review check_fa6f03e0910b_34 e = .recorded ↔ e.scope check_fa6f03e0910b_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fa6f03e0910b_34 e = .yes ∧ e.office check_fa6f03e0910b_34.handling = .yes ∧
      e.action check_fa6f03e0910b_34.handling = .yes :=
  recorded_iff check_fa6f03e0910b_34 e
example : tests check_fa6f03e0910b_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十八条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_fa6f03e0910b_38 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_fa6f03e0910b_38 (e : Evidence) :
    review check_fa6f03e0910b_38 e = .recorded ↔ e.scope check_fa6f03e0910b_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fa6f03e0910b_38 e = .yes ∧ e.office check_fa6f03e0910b_38.handling = .yes ∧
      e.action check_fa6f03e0910b_38.handling = .yes :=
  recorded_iff check_fa6f03e0910b_38 e
example : tests check_fa6f03e0910b_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
