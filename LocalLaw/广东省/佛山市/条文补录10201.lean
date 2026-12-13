import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第七十五条（节选）　违反本条例第六十四条的规定，物业服务人擅自调整收费的，由市、区人民政府市场监督管理主管部门根据有关法律法规的规定予以处罚。
同版引条前件
-/
def check_d79d5dd38fd4_75 : Rule :=
  ⟨⟨"d79d5dd38fd4", 64, 0, 0⟩, "物业服务人擅自调整收费的，由市、区人民政府市场监督管理主管部门根据有关法律法规的规定予以处罚"⟩
theorem rule_d79d5dd38fd4_75 (e : Evidence) :
    review check_d79d5dd38fd4_75 e = .triggerMatched ↔
      e.basis = check_d79d5dd38fd4_75.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d79d5dd38fd4_75.remainder = .yes :=
  trigger_iff check_d79d5dd38fd4_75 e
example : tests check_d79d5dd38fd4_75 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
