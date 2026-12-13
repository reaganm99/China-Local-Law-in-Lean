import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十四条（节选）　本单元同意加装电梯的业主，应当就加装电梯相关事项达成书面协议。
应为事项正反记录核对
-/
def check_39a349172ede_14 : Rule :=
  ⟨"本单元同意加装电梯的业主，", .duty, "就加装电梯相关事项达成书面协议"⟩
theorem rule_39a349172ede_14 (e : Evidence) :
    (review check_39a349172ede_14 e = present check_39a349172ede_14.mode ↔ eligible check_39a349172ede_14 e ∧
      e.confirms check_39a349172ede_14.conduct = .yes ∧ e.refutes check_39a349172ede_14.conduct = .no) ∧
    (review check_39a349172ede_14 e = absent check_39a349172ede_14.mode ↔ eligible check_39a349172ede_14 e ∧
      e.confirms check_39a349172ede_14.conduct = .no ∧ e.refutes check_39a349172ede_14.conduct = .yes) ∧
    (review check_39a349172ede_14 e = .conflict ↔ eligible check_39a349172ede_14 e ∧
      e.confirms check_39a349172ede_14.conduct = .yes ∧ e.refutes check_39a349172ede_14.conduct = .yes) :=
  outcomes check_39a349172ede_14 e
example : tests check_39a349172ede_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
