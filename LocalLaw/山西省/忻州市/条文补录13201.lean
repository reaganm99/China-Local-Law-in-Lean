import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十一条（节选）　因搬迁、变更、歇业、解散、被注销等原因不再需要招牌的，设置人应当及时拆除，恢复附着物原状。
完整前件与应办分支
-/
def check_67704c2485db_31 : Rule :=
  ⟨"因搬迁、变更、歇业、解散、被注销等原因不再需要招牌的", "设置人应当及时拆除，恢复附着物原状", .duty⟩
theorem rule_67704c2485db_31 (e : Evidence) :
    applyRule check_67704c2485db_31 e = result check_67704c2485db_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67704c2485db_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67704c2485db_31.response = .yes :=
  triggered_iff check_67704c2485db_31 e
example : tests check_67704c2485db_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
