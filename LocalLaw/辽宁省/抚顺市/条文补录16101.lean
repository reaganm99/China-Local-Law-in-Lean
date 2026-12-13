import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第四十二条（节选）　被扣押的车辆属报废车辆的，由道路运输管理机构移交公安部门处理。
分句明示条件·完整前件与指定办理分支
-/
def check_b84f5c8a54a7_42 : Rule :=
  ⟨"被扣押的车辆属报废车辆的", "由道路运输管理机构移交公安部门处理", .assignment⟩
theorem rule_b84f5c8a54a7_42 (e : Evidence) :
    applyRule check_b84f5c8a54a7_42 e = result check_b84f5c8a54a7_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b84f5c8a54a7_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b84f5c8a54a7_42.response = .yes :=
  triggered_iff check_b84f5c8a54a7_42 e
example : tests check_b84f5c8a54a7_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十七条（节选）　火葬区域内死者的遗体不实行火化的，由民政部门令其家属改正；
分句明示条件·完整前件与指定办理分支
-/
def check_7540a8dd8169_27 : Rule :=
  ⟨"火葬区域内死者的遗体不实行火化的", "由民政部门令其家属改正", .assignment⟩
theorem rule_7540a8dd8169_27 (e : Evidence) :
    applyRule check_7540a8dd8169_27 e = result check_7540a8dd8169_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7540a8dd8169_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7540a8dd8169_27.response = .yes :=
  triggered_iff check_7540a8dd8169_27 e
example : tests check_7540a8dd8169_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十五条（节选）　违反本条例第十三条规定，因保护不力，使红色资源历史文化价值受到严重影响的，公布红色资源名录的人民政府应当将其列入警示名单，予以公布，责成保护责任人限期采取补救措施，并完善保护制度，加强保护工作。
分句明示条件·完整前件与应办分支
-/
def check_b828ce1a951d_35 : Rule :=
  ⟨"违反本条例第十三条规定，因保护不力，使红色资源历史文化价值受到严重影响的", "公布红色资源名录的人民政府应当将其列入警示名单，予以公布，责成保护责任人限期采取补救措施，并完善保护制度，加强保护工作", .duty⟩
theorem rule_b828ce1a951d_35 (e : Evidence) :
    applyRule check_b828ce1a951d_35 e = result check_b828ce1a951d_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b828ce1a951d_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b828ce1a951d_35.response = .yes :=
  triggered_iff check_b828ce1a951d_35 e
example : tests check_b828ce1a951d_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
