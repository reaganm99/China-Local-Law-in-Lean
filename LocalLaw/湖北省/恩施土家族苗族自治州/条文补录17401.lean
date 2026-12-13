import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十三条（节选）　违反本条例第二十四条第二款规定，未经批准在穿越饮用水水源保护区的道路上运输剧毒化学品的，由公安机关责令改正，并处五万元以上十万元以下的罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7d43e321c21c_33 : Rule :=
  ⟨"违反本条例第二十四条第二款规定，未经批准在穿越饮用水水源保护区的道路上运输剧毒化学品的", "由公安机关责令改正，并处五万元以上十万元以下的罚款", .assignment⟩
theorem rule_7d43e321c21c_33 (e : Evidence) :
    applyRule check_7d43e321c21c_33 e = result check_7d43e321c21c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d43e321c21c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d43e321c21c_33.response = .yes :=
  triggered_iff check_7d43e321c21c_33 e
example : tests check_7d43e321c21c_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
