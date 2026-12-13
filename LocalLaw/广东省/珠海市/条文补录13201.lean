import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第十一条（节选）　选址不符合条例第七条、第八条、第九条、第十条规定的，生态环境主管部门不予批准环境影响报告书、报告表，或者确认环境影响登记表备案无效。
完整前件与排除分支
-/
def check_6fe909cd165b_11 : Rule :=
  ⟨"选址不符合条例第七条、第八条、第九条、第十条规定的", "生态环境主管部门不予批准环境影响报告书、报告表，或者确认环境影响登记表备案无效", .exclusion⟩
theorem rule_6fe909cd165b_11 (e : Evidence) :
    applyRule check_6fe909cd165b_11 e = result check_6fe909cd165b_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6fe909cd165b_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6fe909cd165b_11.response = .yes :=
  triggered_iff check_6fe909cd165b_11 e
example : tests check_6fe909cd165b_11 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第四十八条（节选）　未经依法登记从事档案中介服务活动的，由工商或者民政管理部门依法予以处理。
完整前件与指定办理分支
-/
def check_fe9a5c343e04_48 : Rule :=
  ⟨"未经依法登记从事档案中介服务活动的", "由工商或者民政管理部门依法予以处理", .assignment⟩
theorem rule_fe9a5c343e04_48 (e : Evidence) :
    applyRule check_fe9a5c343e04_48 e = result check_fe9a5c343e04_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe9a5c343e04_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe9a5c343e04_48.response = .yes :=
  triggered_iff check_fe9a5c343e04_48 e
example : tests check_fe9a5c343e04_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
