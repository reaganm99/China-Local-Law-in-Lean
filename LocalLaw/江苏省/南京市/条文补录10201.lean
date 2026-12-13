import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第四十八条（节选）　违反本条例第二十四条第（三）项规定，养犬污染环境或者携犬人不立即清除犬只粪便的，由城市管理行政执法部门依照城市市容和环境卫生管理法律法规的有关规定处罚。
同版引项前件
-/
def check_7856588b0f28_48 : Rule :=
  ⟨⟨"7856588b0f28", 24, 0, 3⟩, "养犬污染环境或者携犬人不立即清除犬只粪便的，由城市管理行政执法部门依照城市市容和环境卫生管理法律法规的有关规定处罚"⟩
theorem rule_7856588b0f28_48 (e : Evidence) :
    review check_7856588b0f28_48 e = .triggerMatched ↔
      e.basis = check_7856588b0f28_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7856588b0f28_48.remainder = .yes :=
  trigger_iff check_7856588b0f28_48 e
example : tests check_7856588b0f28_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三十八条（节选）　违反本条例第十八条规定，未经批准擅自大修剪、移植或者砍伐雨花台烈士陵园保护范围内树木的，由陵园管理机构依照城市绿化法律、法规规定予以处罚。
同版引条前件
-/
def check_3cadbf8f573a_38 : Rule :=
  ⟨⟨"3cadbf8f573a", 18, 0, 0⟩, "未经批准擅自大修剪、移植或者砍伐雨花台烈士陵园保护范围内树木的，由陵园管理机构依照城市绿化法律、法规规定予以处罚"⟩
theorem rule_3cadbf8f573a_38 (e : Evidence) :
    review check_3cadbf8f573a_38 e = .triggerMatched ↔
      e.basis = check_3cadbf8f573a_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3cadbf8f573a_38.remainder = .yes :=
  trigger_iff check_3cadbf8f573a_38 e
example : tests check_3cadbf8f573a_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
