import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_41f2a22450c3_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_41f2a22450c3_61 (e : Evidence) :
    (review check_41f2a22450c3_61 e = present check_41f2a22450c3_61.mode ↔ eligible check_41f2a22450c3_61 e ∧
      e.confirms check_41f2a22450c3_61.conduct = .yes ∧ e.refutes check_41f2a22450c3_61.conduct = .no) ∧
    (review check_41f2a22450c3_61 e = absent check_41f2a22450c3_61.mode ↔ eligible check_41f2a22450c3_61 e ∧
      e.confirms check_41f2a22450c3_61.conduct = .no ∧ e.refutes check_41f2a22450c3_61.conduct = .yes) ∧
    (review check_41f2a22450c3_61 e = .conflict ↔ eligible check_41f2a22450c3_61 e ∧
      e.confirms check_41f2a22450c3_61.conduct = .yes ∧ e.refutes check_41f2a22450c3_61.conduct = .yes) :=
  outcomes check_41f2a22450c3_61 e
example : tests check_41f2a22450c3_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
