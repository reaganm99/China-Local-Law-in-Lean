import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第三十二条（节选）　违反本条例第二十二条的规定，未经有关主管部门批准，在工业遗产保护范围内擅自新建、改建、扩建建（构）筑物的，由有关主管部门依照相关法律、法规的规定予以查处；
分句明示条件·完整前件与指定办理分支
-/
def check_0e2179c0ff4c_32 : Rule :=
  ⟨"违反本条例第二十二条的规定，未经有关主管部门批准，在工业遗产保护范围内擅自新建、改建、扩建建（构）筑物的", "由有关主管部门依照相关法律、法规的规定予以查处", .assignment⟩
theorem rule_0e2179c0ff4c_32 (e : Evidence) :
    applyRule check_0e2179c0ff4c_32 e = result check_0e2179c0ff4c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e2179c0ff4c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e2179c0ff4c_32.response = .yes :=
  triggered_iff check_0e2179c0ff4c_32 e
example : tests check_0e2179c0ff4c_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
