import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十三条（节选）　鼓励、支持居民委员会、村民委员会等，将本条例规定的文明行为规范纳入积分制管理内容，作为给予单位或者个人精神奖励、政策激励、兑换服务、物质奖励的重要依据。
两项措施逐项核对
-/
def check_9d27e3a0d5f8_33 : Rule :=
  ⟨"", ["鼓励", "支持"], "居民委员会、村民委员会等，将本条例规定的文明行为规范纳入积分制管理内容，作为给予单位或者个人精神奖励、政策激励、兑换服务、物质奖励的重要依据"⟩
theorem rule_9d27e3a0d5f8_33 (e : Evidence) (f : String → Fact) :
    ((review check_9d27e3a0d5f8_33 e).1 = .recorded ↔
      check_9d27e3a0d5f8_33.verbs ≠ [] ∧ e.scope check_9d27e3a0d5f8_33.context = .yes ∧
      e.sameSubject check_9d27e3a0d5f8_33.subject = .yes ∧
      ∀ v ∈ check_9d27e3a0d5f8_33.verbs, e.measure v check_9d27e3a0d5f8_33.subject = .yes) ∧
    review check_9d27e3a0d5f8_33 {e with outcome := f} = ((review check_9d27e3a0d5f8_33 e).1, f check_9d27e3a0d5f8_33.subject) :=
  ⟨recorded_iff check_9d27e3a0d5f8_33 e, outcome_independent check_9d27e3a0d5f8_33 e f⟩
example : tests check_9d27e3a0d5f8_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
