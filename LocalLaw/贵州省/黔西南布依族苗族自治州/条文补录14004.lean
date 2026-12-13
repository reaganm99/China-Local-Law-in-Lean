import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第九条（节选）　救助服务申请事项涉及两个以上部门、单位的，由最先受理的部门、单位会同相关部门、单位办理。
完整前件与指定办理分支
-/
def check_f4e25d1c64d6_9 : Rule :=
  ⟨"救助服务申请事项涉及两个以上部门、单位的", "由最先受理的部门、单位会同相关部门、单位办理", .assignment⟩
theorem rule_f4e25d1c64d6_9 (e : Evidence) :
    applyRule check_f4e25d1c64d6_9 e = result check_f4e25d1c64d6_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4e25d1c64d6_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4e25d1c64d6_9.response = .yes :=
  triggered_iff check_f4e25d1c64d6_9 e
example : tests check_f4e25d1c64d6_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十九条（节选）　经依法设立的调解组织调解达成的调解协议，双方当事人认为有必要的，可以依法申请人民法院进行司法确认。
完整前件与可选分支
-/
def check_f4e25d1c64d6_19 : Rule :=
  ⟨"经依法设立的调解组织调解达成的调解协议，双方当事人认为有必要的", "可以依法申请人民法院进行司法确认", .option⟩
theorem rule_f4e25d1c64d6_19 (e : Evidence) :
    applyRule check_f4e25d1c64d6_19 e = result check_f4e25d1c64d6_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4e25d1c64d6_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4e25d1c64d6_19.response = .yes :=
  triggered_iff check_f4e25d1c64d6_19 e
example : tests check_f4e25d1c64d6_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第九条（节选）　餐饮服务经营者通过网络服务平台提供外卖服务的，应当在网络平台页面提供餐品主要原料、分量、价位、规格或者建议消费人数等信息，提示消费者适量点餐、及时食用。
完整前件与应办分支
-/
def check_5ecfb808a05d_9 : Rule :=
  ⟨"餐饮服务经营者通过网络服务平台提供外卖服务的", "应当在网络平台页面提供餐品主要原料、分量、价位、规格或者建议消费人数等信息，提示消费者适量点餐、及时食用", .duty⟩
theorem rule_5ecfb808a05d_9 (e : Evidence) :
    applyRule check_5ecfb808a05d_9 e = result check_5ecfb808a05d_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ecfb808a05d_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ecfb808a05d_9.response = .yes :=
  triggered_iff check_5ecfb808a05d_9 e
example : tests check_5ecfb808a05d_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
