import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十一条（节选）　违反本条例第十六条规定，在特定区域内建设排放环境噪声的工业设施的，由市、县（区）人民政府按照国务院规定的权限，依法责令搬迁或者关闭。
同版引条前件
-/
def check_19822b9404c3_31 : Rule :=
  ⟨⟨"19822b9404c3", 16, 0, 0⟩, "在特定区域内建设排放环境噪声的工业设施的，由市、县（区）人民政府按照国务院规定的权限，依法责令搬迁或者关闭"⟩
theorem rule_19822b9404c3_31 (e : Evidence) :
    review check_19822b9404c3_31 e = .triggerMatched ↔
      e.basis = check_19822b9404c3_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_19822b9404c3_31.remainder = .yes :=
  trigger_iff check_19822b9404c3_31 e
example : tests check_19822b9404c3_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十八条（节选）　违反本条例第十条规定，从事非法拼装、加装、改装电动自行车经营性活动，或者销售非法拼装、加装、改装的电动自行车的，由市场监督管理部门依照《中华人民共和国产品质量法》的规定给予处罚。
同版引条前件
-/
def check_35a80e532b79_38 : Rule :=
  ⟨⟨"35a80e532b79", 10, 0, 0⟩, "从事非法拼装、加装、改装电动自行车经营性活动，或者销售非法拼装、加装、改装的电动自行车的，由市场监督管理部门依照《中华人民共和国产品质量法》的规定给予处罚"⟩
theorem rule_35a80e532b79_38 (e : Evidence) :
    review check_35a80e532b79_38 e = .triggerMatched ↔
      e.basis = check_35a80e532b79_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_35a80e532b79_38.remainder = .yes :=
  trigger_iff check_35a80e532b79_38 e
example : tests check_35a80e532b79_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第五十八条（节选）　违反本条例第三十五条规定，未按规定在城市道路上进行市容保洁、市政维护、绿化养护等作业的，责令改正，处一百元罚款。
同版引条前件
-/
def check_c0ea741b3101_58 : Rule :=
  ⟨⟨"c0ea741b3101", 35, 0, 0⟩, "未按规定在城市道路上进行市容保洁、市政维护、绿化养护等作业的，责令改正，处一百元罚款"⟩
theorem rule_c0ea741b3101_58 (e : Evidence) :
    review check_c0ea741b3101_58 e = .triggerMatched ↔
      e.basis = check_c0ea741b3101_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c0ea741b3101_58.remainder = .yes :=
  trigger_iff check_c0ea741b3101_58 e
example : tests check_c0ea741b3101_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第三十六条（节选）　违反本条例第二十六条规定，被责令限期治理的排污单位治理验收不合格的，报经有批准权的人民政府批准，责令停业、关闭。
同版引条前件
-/
def check_04302eb74247_36 : Rule :=
  ⟨⟨"04302eb74247", 26, 0, 0⟩, "被责令限期治理的排污单位治理验收不合格的，报经有批准权的人民政府批准，责令停业、关闭"⟩
theorem rule_04302eb74247_36 (e : Evidence) :
    review check_04302eb74247_36 e = .triggerMatched ↔
      e.basis = check_04302eb74247_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_04302eb74247_36.remainder = .yes :=
  trigger_iff check_04302eb74247_36 e
example : tests check_04302eb74247_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
