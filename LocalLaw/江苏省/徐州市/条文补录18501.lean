import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七十六条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_80715d826da0_76 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_80715d826da0_76 (e : Evidence) :
    applyRule check_80715d826da0_76 e = result check_80715d826da0_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80715d826da0_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80715d826da0_76.response = .yes :=
  triggered_iff check_80715d826da0_76 e
example : tests check_80715d826da0_76 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十二条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城管执法部门行使的，依照相关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_8d4a2f4ec2d1_42 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城管执法部门行使的", "依照相关规定执行", .referral⟩
theorem rule_8d4a2f4ec2d1_42 (e : Evidence) :
    applyRule check_8d4a2f4ec2d1_42 e = result check_8d4a2f4ec2d1_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d4a2f4ec2d1_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d4a2f4ec2d1_42.response = .yes :=
  triggered_iff check_8d4a2f4ec2d1_42 e
example : tests check_8d4a2f4ec2d1_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第十九条（节选）　对房屋进行改建、扩建或者改变外立面，依法需要办理规划和施工许可手续的，适用《中华人民共和国建筑法》等有关法律、法规的规定，不适用本条例第十五条、第十六条的规定。
按条内指引核对完整前件与适用依据分支
-/
def check_63d14417e4a3_19 : Rule :=
  ⟨"对房屋进行改建、扩建或者改变外立面，依法需要办理规划和施工许可手续的", "适用《中华人民共和国建筑法》等有关法律、法规的规定，不适用本条例第十五条、第十六条的规定", .referral⟩
theorem rule_63d14417e4a3_19 (e : Evidence) :
    applyRule check_63d14417e4a3_19 e = result check_63d14417e4a3_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63d14417e4a3_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63d14417e4a3_19.response = .yes :=
  triggered_iff check_63d14417e4a3_19 e
example : tests check_63d14417e4a3_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
