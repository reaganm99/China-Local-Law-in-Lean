import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十五条（节选）　常务委员会对属于职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_53f650789672_35 : Rule :=
  ⟨"常务委员会对属于职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_53f650789672_35 (e : Evidence) :
    applyRule check_53f650789672_35 e = result check_53f650789672_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53f650789672_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53f650789672_35.response = .yes :=
  triggered_iff check_53f650789672_35 e
example : tests check_53f650789672_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十六条（节选）　确无荒地的，由当地政府采取搬迁等其他途径予以解决；
分句明示条件·完整前件与指定办理分支
-/
def check_b75d8a82e50c_16 : Rule :=
  ⟨"确无荒地的", "由当地政府采取搬迁等其他途径予以解决", .assignment⟩
theorem rule_b75d8a82e50c_16 (e : Evidence) :
    applyRule check_b75d8a82e50c_16 e = result check_b75d8a82e50c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b75d8a82e50c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b75d8a82e50c_16.response = .yes :=
  triggered_iff check_b75d8a82e50c_16 e
example : tests check_b75d8a82e50c_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
