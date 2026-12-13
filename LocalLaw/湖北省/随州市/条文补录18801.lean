import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十八条（节选）　电动自行车登记管理的具体办法由市公安机关交通管理部门另行制定，并报经市人民政府批准后实施，同时向社会公布。
事项与原文指定办理方
-/
def check_fb02ac69ccf7_18 : Rule :=
  ⟨"电动自行车登记管理的具体办法", "由市公安机关交通管理部门另行制定，并报经市人民政府批准后实施，同时向社会公布", .assignment⟩
theorem rule_fb02ac69ccf7_18 (e : Evidence) :
    applyRule check_fb02ac69ccf7_18 e = result check_fb02ac69ccf7_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fb02ac69ccf7_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fb02ac69ccf7_18.response = .yes :=
  triggered_iff check_fb02ac69ccf7_18 e
example : tests check_fb02ac69ccf7_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
