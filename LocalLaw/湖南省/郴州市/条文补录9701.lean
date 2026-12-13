import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举，发挥公民主体作用，形成共建共治共享的长效机制。
应为事项正反记录核对
-/
def check_d2315485ce1c_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委领导、政府实施、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举，发挥公民主体作用，形成共建共治共享的长效机制"⟩
theorem rule_d2315485ce1c_3 (e : Evidence) :
    (review check_d2315485ce1c_3 e = present check_d2315485ce1c_3.mode ↔ eligible check_d2315485ce1c_3 e ∧
      e.confirms check_d2315485ce1c_3.conduct = .yes ∧ e.refutes check_d2315485ce1c_3.conduct = .no) ∧
    (review check_d2315485ce1c_3 e = absent check_d2315485ce1c_3.mode ↔ eligible check_d2315485ce1c_3 e ∧
      e.confirms check_d2315485ce1c_3.conduct = .no ∧ e.refutes check_d2315485ce1c_3.conduct = .yes) ∧
    (review check_d2315485ce1c_3 e = .conflict ↔ eligible check_d2315485ce1c_3 e ∧
      e.confirms check_d2315485ce1c_3.conduct = .yes ∧ e.refutes check_d2315485ce1c_3.conduct = .yes) :=
  outcomes check_d2315485ce1c_3 e
example : tests check_d2315485ce1c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
