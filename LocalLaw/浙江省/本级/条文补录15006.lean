import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十五条（节选）　可再生能源发展专项资金的使用和监督管理办法，由县级以上人民政府财政和可再生能源综合管理部门会同有关部门制定。
明列事项的承办核对
-/
def check_b1a3141355f3_35 : Rule :=
  ⟨"可再生能源发展专项资金的使用和监督管理办法", .matter, "县级以上人民政府财政和可再生能源综合管理部门会同有关部门制定"⟩
theorem rule_b1a3141355f3_35 (e : Evidence) :
    review check_b1a3141355f3_35 e = .recorded ↔ e.scope check_b1a3141355f3_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b1a3141355f3_35 e = .yes ∧ e.office check_b1a3141355f3_35.handling = .yes ∧
      e.action check_b1a3141355f3_35.handling = .yes :=
  recorded_iff check_b1a3141355f3_35 e
example : tests check_b1a3141355f3_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
