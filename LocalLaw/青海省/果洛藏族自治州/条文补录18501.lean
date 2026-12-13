import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十五条（节选）　违反本条例规定，妨碍、阻挠生活垃圾管理监督检查工作的，妨碍环卫工人正常保洁作业的，或者围堵生活垃圾收集、处置设施和运输车辆，阻碍生活垃圾处理设施建设和正常运行的，构成违反治安管理行为的，由县级以上公安机关依照《中华人民共和国治安管理处罚法》处理；
按条内指引核对完整前件与指定办理分支
-/
def check_1710a407b6c0_35 : Rule :=
  ⟨"违反本条例规定，妨碍、阻挠生活垃圾管理监督检查工作的，妨碍环卫工人正常保洁作业的，或者围堵生活垃圾收集、处置设施和运输车辆，阻碍生活垃圾处理设施建设和正常运行的，构成违反治安管理行为的", "由县级以上公安机关依照《中华人民共和国治安管理处罚法》处理", .assignment⟩
theorem rule_1710a407b6c0_35 (e : Evidence) :
    applyRule check_1710a407b6c0_35 e = result check_1710a407b6c0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1710a407b6c0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1710a407b6c0_35.response = .yes :=
  triggered_iff check_1710a407b6c0_35 e
example : tests check_1710a407b6c0_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
