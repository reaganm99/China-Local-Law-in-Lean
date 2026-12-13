import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第二十三条（节选）　确因传统建筑的保护需要，无法按照标准和规范设置的，由市、县级人民政府消防救援部门会同同级住房城乡建设、自然资源和规划部门制定相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_4c5890a747ac_23 : Rule :=
  ⟨"确因传统建筑的保护需要，无法按照标准和规范设置的", "由市、县级人民政府消防救援部门会同同级住房城乡建设、自然资源和规划部门制定相应的防火安全保障方案", .assignment⟩
theorem rule_4c5890a747ac_23 (e : Evidence) :
    applyRule check_4c5890a747ac_23 e = result check_4c5890a747ac_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c5890a747ac_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c5890a747ac_23.response = .yes :=
  triggered_iff check_4c5890a747ac_23 e
example : tests check_4c5890a747ac_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第三十一条（节选）　本条例未明确的内容，有关法律、法规已作规定的，按其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f451e0e16617_31 : Rule :=
  ⟨"本条例未明确的内容，有关法律、法规已作规定的", "按其规定执行", .referral⟩
theorem rule_f451e0e16617_31 (e : Evidence) :
    applyRule check_f451e0e16617_31 e = result check_f451e0e16617_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f451e0e16617_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f451e0e16617_31.response = .yes :=
  triggered_iff check_f451e0e16617_31 e
example : tests check_f451e0e16617_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三十五条（节选）　在百泉泉域水资源保护范围内开采矿产资源或者建设地下工程需要疏干排水的，采矿单位或者建设单位应当进行地下水评价预测，加强地下水资源动态监测并采取预防和保护措施，保护地下水资源不受污染和破坏。
分句明示条件·完整前件与应办分支
-/
def check_256c269c871b_35 : Rule :=
  ⟨"在百泉泉域水资源保护范围内开采矿产资源或者建设地下工程需要疏干排水的", "采矿单位或者建设单位应当进行地下水评价预测，加强地下水资源动态监测并采取预防和保护措施，保护地下水资源不受污染和破坏", .duty⟩
theorem rule_256c269c871b_35 (e : Evidence) :
    applyRule check_256c269c871b_35 e = result check_256c269c871b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_256c269c871b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_256c269c871b_35.response = .yes :=
  triggered_iff check_256c269c871b_35 e
example : tests check_256c269c871b_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
