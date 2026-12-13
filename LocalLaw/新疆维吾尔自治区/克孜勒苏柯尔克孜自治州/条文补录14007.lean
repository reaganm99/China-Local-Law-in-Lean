import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十二条（节选）　州、县（市）人民政府自然资源主管部门会同生态环境等部门，对绿色矿山实行动态监管，发现绿色矿山不符合国家规定情形的，按程序移出绿色矿山名录。
完整前件与适用依据分支
-/
def check_fd538ac1607f_22 : Rule :=
  ⟨"州、县（市）人民政府自然资源主管部门会同生态环境等部门，对绿色矿山实行动态监管，发现绿色矿山不符合国家规定情形的", "按程序移出绿色矿山名录", .referral⟩
theorem rule_fd538ac1607f_22 (e : Evidence) :
    applyRule check_fd538ac1607f_22 e = result check_fd538ac1607f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd538ac1607f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd538ac1607f_22.response = .yes :=
  triggered_iff check_fd538ac1607f_22 e
example : tests check_fd538ac1607f_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十条（节选）　分包单位拖欠农民工工资的，由施工总承包单位先行清偿，再依法进行追偿。
完整前件与指定办理分支
-/
def check_dc6cc4a09377_10 : Rule :=
  ⟨"分包单位拖欠农民工工资的", "由施工总承包单位先行清偿，再依法进行追偿", .assignment⟩
theorem rule_dc6cc4a09377_10 (e : Evidence) :
    applyRule check_dc6cc4a09377_10 e = result check_dc6cc4a09377_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc6cc4a09377_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc6cc4a09377_10.response = .yes :=
  triggered_iff check_dc6cc4a09377_10 e
example : tests check_dc6cc4a09377_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第五条（节选）　既有餐饮服务项目所在建筑物在结构上无专用烟道的，应当逐步予以改造。
完整前件与应办分支
-/
def check_fe5cde4812da_5 : Rule :=
  ⟨"既有餐饮服务项目所在建筑物在结构上无专用烟道的", "应当逐步予以改造", .duty⟩
theorem rule_fe5cde4812da_5 (e : Evidence) :
    applyRule check_fe5cde4812da_5 e = result check_fe5cde4812da_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe5cde4812da_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe5cde4812da_5.response = .yes :=
  triggered_iff check_fe5cde4812da_5 e
example : tests check_fe5cde4812da_5 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
