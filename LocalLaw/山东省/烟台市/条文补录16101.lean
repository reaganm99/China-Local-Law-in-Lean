import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第二十一条（节选）　市场主体违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚；
分句明示条件·完整前件与排除分支
-/
def check_8fb5e13079f6_21 : Rule :=
  ⟨"市场主体违法行为轻微并及时改正，没有造成危害后果的", "不予行政处罚", .exclusion⟩
theorem rule_8fb5e13079f6_21 (e : Evidence) :
    applyRule check_8fb5e13079f6_21 e = result check_8fb5e13079f6_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fb5e13079f6_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fb5e13079f6_21.response = .yes :=
  triggered_iff check_8fb5e13079f6_21 e
example : tests check_8fb5e13079f6_21 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十九条（节选）　本条例规定的行政处罚，未明确实施机关的，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责实施。
分句明示条件·完整前件与指定办理分支
-/
def check_a3518b1c0700_39 : Rule :=
  ⟨"本条例规定的行政处罚，未明确实施机关的", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责实施", .assignment⟩
theorem rule_a3518b1c0700_39 (e : Evidence) :
    applyRule check_a3518b1c0700_39 e = result check_a3518b1c0700_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3518b1c0700_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3518b1c0700_39.response = .yes :=
  triggered_iff check_a3518b1c0700_39 e
example : tests check_a3518b1c0700_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第四十一条（节选）　发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的，不予追究相关责任。
分句明示条件·完整前件与排除分支
-/
def check_a3518b1c0700_41 : Rule :=
  ⟨"发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的", "不予追究相关责任", .exclusion⟩
theorem rule_a3518b1c0700_41 (e : Evidence) :
    applyRule check_a3518b1c0700_41 e = result check_a3518b1c0700_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3518b1c0700_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3518b1c0700_41.response = .yes :=
  triggered_iff check_a3518b1c0700_41 e
example : tests check_a3518b1c0700_41 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十一条（节选）　因历史原因形成海绵城市设施不完善的，由市、区（市）人民政府结合城市更新、道路改扩建、河道治理以及地下空间开发等，以解决城市内涝、雨水收集利用、黑臭水体治理为重点，推进区域整体治理。
分句明示条件·完整前件与指定办理分支
-/
def check_dc5d019adc77_11 : Rule :=
  ⟨"因历史原因形成海绵城市设施不完善的", "由市、区（市）人民政府结合城市更新、道路改扩建、河道治理以及地下空间开发等，以解决城市内涝、雨水收集利用、黑臭水体治理为重点，推进区域整体治理", .assignment⟩
theorem rule_dc5d019adc77_11 (e : Evidence) :
    applyRule check_dc5d019adc77_11 e = result check_dc5d019adc77_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5d019adc77_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5d019adc77_11.response = .yes :=
  triggered_iff check_dc5d019adc77_11 e
example : tests check_dc5d019adc77_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第二十四条（节选）　建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位有违反本条例规定行为的，由住房城乡建设部门依照国家有关规定记入建筑市场信用监管系统。
分句明示条件·完整前件与指定办理分支
-/
def check_dc5d019adc77_24 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位有违反本条例规定行为的", "由住房城乡建设部门依照国家有关规定记入建筑市场信用监管系统", .assignment⟩
theorem rule_dc5d019adc77_24 (e : Evidence) :
    applyRule check_dc5d019adc77_24 e = result check_dc5d019adc77_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5d019adc77_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5d019adc77_24.response = .yes :=
  triggered_iff check_dc5d019adc77_24 e
example : tests check_dc5d019adc77_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
