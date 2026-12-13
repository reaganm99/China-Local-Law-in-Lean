import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第四十条（节选）　阻碍城市管理及有关行政执法机关工作人员依法执行职务的，由公安机关依据相关法律、法规的规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_c5a06f06bd49_40 : Rule :=
  ⟨"阻碍城市管理及有关行政执法机关工作人员依法执行职务的", "由公安机关依据相关法律、法规的规定处理", .assignment⟩
theorem rule_c5a06f06bd49_40 (e : Evidence) :
    applyRule check_c5a06f06bd49_40 e = result check_c5a06f06bd49_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c5a06f06bd49_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c5a06f06bd49_40.response = .yes :=
  triggered_iff check_c5a06f06bd49_40 e
example : tests check_c5a06f06bd49_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
