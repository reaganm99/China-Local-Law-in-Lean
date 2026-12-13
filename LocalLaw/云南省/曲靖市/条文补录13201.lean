import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第三十三条（节选）　违反本条例第二十条第七项规定的，由城市综合管理行政执法部门对犬只予以收容。
完整前件与指定办理分支
-/
def check_d9f392250866_33 : Rule :=
  ⟨"违反本条例第二十条第七项规定的", "由城市综合管理行政执法部门对犬只予以收容", .assignment⟩
theorem rule_d9f392250866_33 (e : Evidence) :
    applyRule check_d9f392250866_33 e = result check_d9f392250866_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9f392250866_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9f392250866_33.response = .yes :=
  triggered_iff check_d9f392250866_33 e
example : tests check_d9f392250866_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
