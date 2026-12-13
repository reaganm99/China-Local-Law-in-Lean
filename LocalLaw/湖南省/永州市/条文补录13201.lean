import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二十条（节选）　未经核实或者经核实不符合的，不动产登记机构不得办理权属登记手续。
完整前件与禁止分支
-/
def check_60a7b5b6846c_20 : Rule :=
  ⟨"未经核实或者经核实不符合的", "不动产登记机构不得办理权属登记手续", .ban⟩
theorem rule_60a7b5b6846c_20 (e : Evidence) :
    applyRule check_60a7b5b6846c_20 e = result check_60a7b5b6846c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60a7b5b6846c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60a7b5b6846c_20.response = .yes :=
  triggered_iff check_60a7b5b6846c_20 e
example : tests check_60a7b5b6846c_20 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定，本条例未依法作新规定的，从其规定。
完整前件与适用依据分支
-/
def check_d0707bcd21d7_26 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定，本条例未依法作新规定的", "从其规定", .referral⟩
theorem rule_d0707bcd21d7_26 (e : Evidence) :
    applyRule check_d0707bcd21d7_26 e = result check_d0707bcd21d7_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d0707bcd21d7_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d0707bcd21d7_26.response = .yes :=
  triggered_iff check_d0707bcd21d7_26 e
example : tests check_d0707bcd21d7_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第四十条（节选）　相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由相应主管机关按照相关规定处理。
完整前件与指定办理分支
-/
def check_3ac8cd2d41a5_40 : Rule :=
  ⟨"相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由相应主管机关按照相关规定处理", .assignment⟩
theorem rule_3ac8cd2d41a5_40 (e : Evidence) :
    applyRule check_3ac8cd2d41a5_40 e = result check_3ac8cd2d41a5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ac8cd2d41a5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ac8cd2d41a5_40.response = .yes :=
  triggered_iff check_3ac8cd2d41a5_40 e
example : tests check_3ac8cd2d41a5_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
