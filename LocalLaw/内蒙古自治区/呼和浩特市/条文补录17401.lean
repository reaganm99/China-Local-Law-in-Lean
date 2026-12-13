import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第二十条（节选）　法律法规对中医药管理，中医医疗保健，中医药科研，中医药历史文化保护、传承与发展，以及中药材种植、养殖等方面已经作出规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_12f800b63261_20 : Rule :=
  ⟨"法律法规对中医药管理，中医医疗保健，中医药科研，中医药历史文化保护、传承与发展，以及中药材种植、养殖等方面已经作出规定的", "从其规定", .referral⟩
theorem rule_12f800b63261_20 (e : Evidence) :
    applyRule check_12f800b63261_20 e = result check_12f800b63261_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12f800b63261_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12f800b63261_20.response = .yes :=
  triggered_iff check_12f800b63261_20 e
example : tests check_12f800b63261_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十九条（节选）　违反本条例规定，占用基本菜田建窑、建坟或者擅自建房、挖砂、采石、采矿、取土的，或者从事破坏基本菜田的其他活动的，由国土资源行政主管部门依法给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e87c20c9ba9e_29 : Rule :=
  ⟨"违反本条例规定，占用基本菜田建窑、建坟或者擅自建房、挖砂、采石、采矿、取土的，或者从事破坏基本菜田的其他活动的", "由国土资源行政主管部门依法给予处罚", .assignment⟩
theorem rule_e87c20c9ba9e_29 (e : Evidence) :
    applyRule check_e87c20c9ba9e_29 e = result check_e87c20c9ba9e_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e87c20c9ba9e_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e87c20c9ba9e_29.response = .yes :=
  triggered_iff check_e87c20c9ba9e_29 e
example : tests check_e87c20c9ba9e_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
