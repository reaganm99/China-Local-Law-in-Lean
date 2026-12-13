import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第三十一条（节选）　经市热线工作机构协调督办仍不能解决或者服务对象集中反复反映的热线事项，由市人民政府办公室组织相关部门研究解决；
事项与原文指定办理方
-/
def check_7cec47f9997d_31 : Rule :=
  ⟨"经市热线工作机构协调督办仍不能解决或者服务对象集中反复反映的热线事项，", "由市人民政府办公室组织相关部门研究解决", .assignment⟩
theorem rule_7cec47f9997d_31 (e : Evidence) :
    applyRule check_7cec47f9997d_31 e = result check_7cec47f9997d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cec47f9997d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cec47f9997d_31.response = .yes :=
  triggered_iff check_7cec47f9997d_31 e
example : tests check_7cec47f9997d_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
