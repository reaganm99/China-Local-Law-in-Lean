import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十七条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_1bd7a1e7e2e0_47 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_1bd7a1e7e2e0_47 (e : Evidence) :
    applyRule check_1bd7a1e7e2e0_47 e = result check_1bd7a1e7e2e0_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1bd7a1e7e2e0_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1bd7a1e7e2e0_47.response = .yes :=
  triggered_iff check_1bd7a1e7e2e0_47 e
example : tests check_1bd7a1e7e2e0_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第四十二条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_331ac3496683_42 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的", "依照其规定", .referral⟩
theorem rule_331ac3496683_42 (e : Evidence) :
    applyRule check_331ac3496683_42 e = result check_331ac3496683_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_331ac3496683_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_331ac3496683_42.response = .yes :=
  triggered_iff check_331ac3496683_42 e
example : tests check_331ac3496683_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十八条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_07aa9b60418a_48 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的", "依照其规定", .referral⟩
theorem rule_07aa9b60418a_48 (e : Evidence) :
    applyRule check_07aa9b60418a_48 e = result check_07aa9b60418a_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07aa9b60418a_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07aa9b60418a_48.response = .yes :=
  triggered_iff check_07aa9b60418a_48 e
example : tests check_07aa9b60418a_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第四十四条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_b4325cb4e769_44 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_b4325cb4e769_44 (e : Evidence) :
    applyRule check_b4325cb4e769_44 e = result check_b4325cb4e769_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4325cb4e769_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4325cb4e769_44.response = .yes :=
  triggered_iff check_b4325cb4e769_44 e
example : tests check_b4325cb4e769_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第三十一条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_3b89890049c7_31 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_3b89890049c7_31 (e : Evidence) :
    applyRule check_3b89890049c7_31 e = result check_3b89890049c7_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b89890049c7_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b89890049c7_31.response = .yes :=
  triggered_iff check_3b89890049c7_31 e
example : tests check_3b89890049c7_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十六条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_6401d47f0ce9_36 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_6401d47f0ce9_36 (e : Evidence) :
    applyRule check_6401d47f0ce9_36 e = result check_6401d47f0ce9_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6401d47f0ce9_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6401d47f0ce9_36.response = .yes :=
  triggered_iff check_6401d47f0ce9_36 e
example : tests check_6401d47f0ce9_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第二十四条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_d9ce413369ea_24 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理（综合行政执法）部门处罚的", "依照其规定", .referral⟩
theorem rule_d9ce413369ea_24 (e : Evidence) :
    applyRule check_d9ce413369ea_24 e = result check_d9ce413369ea_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9ce413369ea_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9ce413369ea_24.response = .yes :=
  triggered_iff check_d9ce413369ea_24 e
example : tests check_d9ce413369ea_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
