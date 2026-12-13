import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第二十四条（节选）　互联网信息平台经营者知道或者应当知道房源信息发布者存在提供虚假材料、发布虚假信息等违法行为的，应当及时采取删除、屏蔽相关信息等必要措施，并向市人民政府住房城乡建设主管部门报告。
按条内指引核对完整前件与应办分支
-/
def check_ced654bb83db_24 : Rule :=
  ⟨"互联网信息平台经营者知道或者应当知道房源信息发布者存在提供虚假材料、发布虚假信息等违法行为的", "应当及时采取删除、屏蔽相关信息等必要措施，并向市人民政府住房城乡建设主管部门报告", .duty⟩
theorem rule_ced654bb83db_24 (e : Evidence) :
    applyRule check_ced654bb83db_24 e = result check_ced654bb83db_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ced654bb83db_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ced654bb83db_24.response = .yes :=
  triggered_iff check_ced654bb83db_24 e
example : tests check_ced654bb83db_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十六条（节选）　县级以上人民政府民政部门和乡（镇）人民政府，应当对一户多残、老残一体、重度残疾等特殊困难家庭和低收入家庭，因重大疾病、人身意外伤害等出现突发性、临时性生活困难的，按照有关规定给予临时救助。
按条内指引核对完整前件与适用依据分支
-/
def check_064d3b7bbd89_16 : Rule :=
  ⟨"县级以上人民政府民政部门和乡（镇）人民政府，应当对一户多残、老残一体、重度残疾等特殊困难家庭和低收入家庭，因重大疾病、人身意外伤害等出现突发性、临时性生活困难的", "按照有关规定给予临时救助", .referral⟩
theorem rule_064d3b7bbd89_16 (e : Evidence) :
    applyRule check_064d3b7bbd89_16 e = result check_064d3b7bbd89_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_064d3b7bbd89_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_064d3b7bbd89_16.response = .yes :=
  triggered_iff check_064d3b7bbd89_16 e
example : tests check_064d3b7bbd89_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十六条（节选）　燃气用户使用国家明令淘汰或者不符合气源适配性要求的燃气器具、委托不符合国家规定的单位及人员安装维修燃气器具或者依据本条例应当安装燃气泄漏保护装置未安装的，燃气企业应当提出改正意见，用户拒不改正，危及使用安全的，燃气企业可以中止供气。
按条内指引核对完整前件与可选分支
-/
def check_2daf069caf0e_26 : Rule :=
  ⟨"燃气用户使用国家明令淘汰或者不符合气源适配性要求的燃气器具、委托不符合国家规定的单位及人员安装维修燃气器具或者依据本条例应当安装燃气泄漏保护装置未安装的，燃气企业应当提出改正意见，用户拒不改正，危及使用安全的", "燃气企业可以中止供气", .option⟩
theorem rule_2daf069caf0e_26 (e : Evidence) :
    applyRule check_2daf069caf0e_26 e = result check_2daf069caf0e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2daf069caf0e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2daf069caf0e_26.response = .yes :=
  triggered_iff check_2daf069caf0e_26 e
example : tests check_2daf069caf0e_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
