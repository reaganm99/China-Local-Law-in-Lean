import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十七条（节选）　违反本条例第二十五条规定，
同一地方版本的明示违条条件
-/
def check_9a527fc6e3f4_57 : Rule :=
  ⟨⟨"9a527fc6e3f4", 25, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_9a527fc6e3f4_57 (e : Evidence) :
    review check_9a527fc6e3f4_57 e = .triggerMatched ↔
      e.basis = check_9a527fc6e3f4_57.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9a527fc6e3f4_57.remainder = .yes :=
  trigger_iff check_9a527fc6e3f4_57 e
example : tests check_9a527fc6e3f4_57 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十二条（节选）　违反本条例第十八条规定，
同一地方版本的明示违条条件
-/
def check_60ca16bfb4cf_42 : Rule :=
  ⟨⟨"60ca16bfb4cf", 18, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_60ca16bfb4cf_42 (e : Evidence) :
    review check_60ca16bfb4cf_42 e = .triggerMatched ↔
      e.basis = check_60ca16bfb4cf_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_60ca16bfb4cf_42.remainder = .yes :=
  trigger_iff check_60ca16bfb4cf_42 e
example : tests check_60ca16bfb4cf_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十八条（节选）　违反本条例第二十六条规定，
同一地方版本的明示违条条件
-/
def check_282842e0aa2d_38 : Rule :=
  ⟨⟨"282842e0aa2d", 26, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_282842e0aa2d_38 (e : Evidence) :
    review check_282842e0aa2d_38 e = .triggerMatched ↔
      e.basis = check_282842e0aa2d_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_282842e0aa2d_38.remainder = .yes :=
  trigger_iff check_282842e0aa2d_38 e
example : tests check_282842e0aa2d_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十四条（节选）　违反本条例第二十一条规定，
同一地方版本的明示违条条件
-/
def check_e0da50bc38ba_44 : Rule :=
  ⟨⟨"e0da50bc38ba", 21, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_e0da50bc38ba_44 (e : Evidence) :
    review check_e0da50bc38ba_44 e = .triggerMatched ↔
      e.basis = check_e0da50bc38ba_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e0da50bc38ba_44.remainder = .yes :=
  trigger_iff check_e0da50bc38ba_44 e
example : tests check_e0da50bc38ba_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
