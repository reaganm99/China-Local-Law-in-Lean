import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第四十四条（节选）　违反本条例第十八条第二款规定，在公共交通站点沿道路前后三十米内堆放物品的，由市容环境卫生主管部门责令其停止违法行为，限期清理，并可处以罚款。
同版引款前件
-/
def check_efc1c5e5ae5d_44 : Rule :=
  ⟨⟨"efc1c5e5ae5d", 18, 2, 0⟩, "在公共交通站点沿道路前后三十米内堆放物品的，由市容环境卫生主管部门责令其停止违法行为，限期清理，并可处以罚款"⟩
theorem rule_efc1c5e5ae5d_44 (e : Evidence) :
    review check_efc1c5e5ae5d_44 e = .triggerMatched ↔
      e.basis = check_efc1c5e5ae5d_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_efc1c5e5ae5d_44.remainder = .yes :=
  trigger_iff check_efc1c5e5ae5d_44 e
example : tests check_efc1c5e5ae5d_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
