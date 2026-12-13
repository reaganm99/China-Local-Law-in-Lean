import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十九条（节选）　违反本条例第十四条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾的，由城市管理主管部门依照《中华人民共和国生态环境法典》的规定处罚。
同版引条前件
-/
def check_ff7e433215ed_29 : Rule :=
  ⟨⟨"ff7e433215ed", 14, 0, 0⟩, "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾的，由城市管理主管部门依照《中华人民共和国生态环境法典》的规定处罚"⟩
theorem rule_ff7e433215ed_29 (e : Evidence) :
    review check_ff7e433215ed_29 e = .triggerMatched ↔
      e.basis = check_ff7e433215ed_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ff7e433215ed_29.remainder = .yes :=
  trigger_iff check_ff7e433215ed_29 e
example : tests check_ff7e433215ed_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
