import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第五十二条（节选）　违反本条例第二十七条第二款规定，携带犬只在户外未及时清除犬只粪便的，责令改正，拒不改正的，处以五十元罚款。
同版引款前件
-/
def check_0ed34c737008_52 : Rule :=
  ⟨⟨"0ed34c737008", 27, 2, 0⟩, "携带犬只在户外未及时清除犬只粪便的，责令改正，拒不改正的，处以五十元罚款"⟩
theorem rule_0ed34c737008_52 (e : Evidence) :
    review check_0ed34c737008_52 e = .triggerMatched ↔
      e.basis = check_0ed34c737008_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0ed34c737008_52.remainder = .yes :=
  trigger_iff check_0ed34c737008_52 e
example : tests check_0ed34c737008_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
