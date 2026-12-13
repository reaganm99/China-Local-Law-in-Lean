import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第三十八条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止，或者向有关行政执法部门投诉、举报。
权利行使正反记录核对
-/
def check_3f5cbf1f075b_38 : Rule :=
  ⟨"任何单位和个人", .right, "对不文明行为进行劝阻、制止，或者向有关行政执法部门投诉、举报"⟩
theorem rule_3f5cbf1f075b_38 (e : Evidence) :
    (review check_3f5cbf1f075b_38 e = present check_3f5cbf1f075b_38.mode ↔ eligible check_3f5cbf1f075b_38 e ∧
      e.confirms check_3f5cbf1f075b_38.conduct = .yes ∧ e.refutes check_3f5cbf1f075b_38.conduct = .no) ∧
    (review check_3f5cbf1f075b_38 e = absent check_3f5cbf1f075b_38.mode ↔ eligible check_3f5cbf1f075b_38 e ∧
      e.confirms check_3f5cbf1f075b_38.conduct = .no ∧ e.refutes check_3f5cbf1f075b_38.conduct = .yes) ∧
    (review check_3f5cbf1f075b_38 e = .conflict ↔ eligible check_3f5cbf1f075b_38 e ∧
      e.confirms check_3f5cbf1f075b_38.conduct = .yes ∧ e.refutes check_3f5cbf1f075b_38.conduct = .yes) :=
  outcomes check_3f5cbf1f075b_38 e
example : tests check_3f5cbf1f075b_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
