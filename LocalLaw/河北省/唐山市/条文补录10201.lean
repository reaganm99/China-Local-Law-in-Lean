import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第四十条（节选）　违反本条例第二十四条规定，擅自占用城市绿地或者临时占用城市绿地不按时退还的，责令限期退还，恢复原貌，并按照《河北省绿化条例》的规定处以罚款。
同版引条前件
-/
def check_5a6112abb562_40 : Rule :=
  ⟨⟨"5a6112abb562", 24, 0, 0⟩, "擅自占用城市绿地或者临时占用城市绿地不按时退还的，责令限期退还，恢复原貌，并按照《河北省绿化条例》的规定处以罚款"⟩
theorem rule_5a6112abb562_40 (e : Evidence) :
    review check_5a6112abb562_40 e = .triggerMatched ↔
      e.basis = check_5a6112abb562_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5a6112abb562_40.remainder = .yes :=
  trigger_iff check_5a6112abb562_40 e
example : tests check_5a6112abb562_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
