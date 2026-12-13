import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十八条（节选）　任何单位和个人不得擅自拆除历史建筑以外的建筑物、构筑物或者其他设施。
禁止事项正反记录核对
-/
def check_2523b0ec3d4b_28 : Rule :=
  ⟨"任何单位和个人", .ban, "擅自拆除历史建筑以外的建筑物、构筑物或者其他设施"⟩
theorem rule_2523b0ec3d4b_28 (e : Evidence) :
    (review check_2523b0ec3d4b_28 e = present check_2523b0ec3d4b_28.mode ↔ eligible check_2523b0ec3d4b_28 e ∧
      e.confirms check_2523b0ec3d4b_28.conduct = .yes ∧ e.refutes check_2523b0ec3d4b_28.conduct = .no) ∧
    (review check_2523b0ec3d4b_28 e = absent check_2523b0ec3d4b_28.mode ↔ eligible check_2523b0ec3d4b_28 e ∧
      e.confirms check_2523b0ec3d4b_28.conduct = .no ∧ e.refutes check_2523b0ec3d4b_28.conduct = .yes) ∧
    (review check_2523b0ec3d4b_28 e = .conflict ↔ eligible check_2523b0ec3d4b_28 e ∧
      e.confirms check_2523b0ec3d4b_28.conduct = .yes ∧ e.refutes check_2523b0ec3d4b_28.conduct = .yes) :=
  outcomes check_2523b0ec3d4b_28 e
example : tests check_2523b0ec3d4b_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
