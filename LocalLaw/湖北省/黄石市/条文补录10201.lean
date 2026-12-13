import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第三十七条（节选）　违反本条例第九条第一款规定，侵占公共交通设施用地或者擅自改变土地用途的，由自然资源和城乡建设部门依法给予处罚。
同版引款前件
-/
def check_80299e21f8eb_37 : Rule :=
  ⟨⟨"80299e21f8eb", 9, 1, 0⟩, "侵占公共交通设施用地或者擅自改变土地用途的，由自然资源和城乡建设部门依法给予处罚"⟩
theorem rule_80299e21f8eb_37 (e : Evidence) :
    review check_80299e21f8eb_37 e = .triggerMatched ↔
      e.basis = check_80299e21f8eb_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_80299e21f8eb_37.remainder = .yes :=
  trigger_iff check_80299e21f8eb_37 e
example : tests check_80299e21f8eb_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
