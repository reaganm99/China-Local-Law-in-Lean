import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第四十条（节选）　违反本条例第十六条规定，危害苹果生产环境的，依照《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》、《中华人民共和国环境保护法》有关规定处罚。
同版引条前件
-/
def check_3cef652fa6bf_40 : Rule :=
  ⟨⟨"3cef652fa6bf", 16, 0, 0⟩, "危害苹果生产环境的，依照《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》、《中华人民共和国环境保护法》有关规定处罚"⟩
theorem rule_3cef652fa6bf_40 (e : Evidence) :
    review check_3cef652fa6bf_40 e = .triggerMatched ↔
      e.basis = check_3cef652fa6bf_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3cef652fa6bf_40.remainder = .yes :=
  trigger_iff check_3cef652fa6bf_40 e
example : tests check_3cef652fa6bf_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第四十二条（节选）　违反本条例第二十七条第二款规定，违法使用苹果注册商标的，依照《中华人民共和国商标法》、《中华人民共和国反不正当竞争法》等有关规定处罚。
同版引款前件
-/
def check_3cef652fa6bf_42 : Rule :=
  ⟨⟨"3cef652fa6bf", 27, 2, 0⟩, "违法使用苹果注册商标的，依照《中华人民共和国商标法》、《中华人民共和国反不正当竞争法》等有关规定处罚"⟩
theorem rule_3cef652fa6bf_42 (e : Evidence) :
    review check_3cef652fa6bf_42 e = .triggerMatched ↔
      e.basis = check_3cef652fa6bf_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3cef652fa6bf_42.remainder = .yes :=
  trigger_iff check_3cef652fa6bf_42 e
example : tests check_3cef652fa6bf_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
