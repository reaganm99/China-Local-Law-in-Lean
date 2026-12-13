import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十九条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_2af68e9d832a_59 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_2af68e9d832a_59 (e : Evidence) :
    applyRule check_2af68e9d832a_59 e = result check_2af68e9d832a_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2af68e9d832a_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2af68e9d832a_59.response = .yes :=
  triggered_iff check_2af68e9d832a_59 e
example : tests check_2af68e9d832a_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第三十条（节选）　本条例规定的行政执法事项，按照相对集中行政许可权、行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_e2a012d66b7d_30 : Rule :=
  ⟨"本条例规定的行政执法事项，按照相对集中行政许可权、行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_e2a012d66b7d_30 (e : Evidence) :
    applyRule check_e2a012d66b7d_30 e = result check_e2a012d66b7d_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2a012d66b7d_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2a012d66b7d_30.response = .yes :=
  triggered_iff check_e2a012d66b7d_30 e
example : tests check_e2a012d66b7d_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第六十六条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_ce0b4a0c23b1_66 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_ce0b4a0c23b1_66 (e : Evidence) :
    applyRule check_ce0b4a0c23b1_66 e = result check_ce0b4a0c23b1_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce0b4a0c23b1_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce0b4a0c23b1_66.response = .yes :=
  triggered_iff check_ce0b4a0c23b1_66 e
example : tests check_ce0b4a0c23b1_66 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第六十条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_512384e65fdf_60 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_512384e65fdf_60 (e : Evidence) :
    applyRule check_512384e65fdf_60 e = result check_512384e65fdf_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_512384e65fdf_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_512384e65fdf_60.response = .yes :=
  triggered_iff check_512384e65fdf_60 e
example : tests check_512384e65fdf_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
