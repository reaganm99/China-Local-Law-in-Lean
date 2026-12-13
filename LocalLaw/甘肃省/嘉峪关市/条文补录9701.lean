import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三条（节选）　绿化工作应当坚持以人为本、以水定绿，科学规划、因地制宜，政府主导、全民参与，生态优先、共建共享的原则。
应为事项正反记录核对
-/
def check_8abb29f24d27_3 : Rule :=
  ⟨"绿化工作", .duty, "坚持以人为本、以水定绿，科学规划、因地制宜，政府主导、全民参与，生态优先、共建共享的原则"⟩
theorem rule_8abb29f24d27_3 (e : Evidence) :
    (review check_8abb29f24d27_3 e = present check_8abb29f24d27_3.mode ↔ eligible check_8abb29f24d27_3 e ∧
      e.confirms check_8abb29f24d27_3.conduct = .yes ∧ e.refutes check_8abb29f24d27_3.conduct = .no) ∧
    (review check_8abb29f24d27_3 e = absent check_8abb29f24d27_3.mode ↔ eligible check_8abb29f24d27_3 e ∧
      e.confirms check_8abb29f24d27_3.conduct = .no ∧ e.refutes check_8abb29f24d27_3.conduct = .yes) ∧
    (review check_8abb29f24d27_3 e = .conflict ↔ eligible check_8abb29f24d27_3 e ∧
      e.confirms check_8abb29f24d27_3.conduct = .yes ∧ e.refutes check_8abb29f24d27_3.conduct = .yes) :=
  outcomes check_8abb29f24d27_3 e
example : tests check_8abb29f24d27_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
