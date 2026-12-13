import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十四条（节选）　补偿人按照上述标准补偿后，被补偿人需要迁建的，由被补偿人自行解决。
按条内指引核对完整前件与指定办理分支
-/
def check_ba0a3112b7a6_24 : Rule :=
  ⟨"补偿人按照上述标准补偿后，被补偿人需要迁建的", "由被补偿人自行解决", .assignment⟩
theorem rule_ba0a3112b7a6_24 (e : Evidence) :
    applyRule check_ba0a3112b7a6_24 e = result check_ba0a3112b7a6_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba0a3112b7a6_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba0a3112b7a6_24.response = .yes :=
  triggered_iff check_ba0a3112b7a6_24 e
example : tests check_ba0a3112b7a6_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第十六条（节选）　城市河道保护管理范围依据前款无法确定的，由市城市管理主管部门会同市水行政主管部门、市规划和自然资源主管部门具体划定。
按条内指引核对完整前件与指定办理分支
-/
def check_71edcb100373_16 : Rule :=
  ⟨"城市河道保护管理范围依据前款无法确定的", "由市城市管理主管部门会同市水行政主管部门、市规划和自然资源主管部门具体划定", .assignment⟩
theorem rule_71edcb100373_16 (e : Evidence) :
    applyRule check_71edcb100373_16 e = result check_71edcb100373_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71edcb100373_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71edcb100373_16.response = .yes :=
  triggered_iff check_71edcb100373_16 e
example : tests check_71edcb100373_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
