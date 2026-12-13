import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十二条（节选）　调解组织、仲裁机构等纠纷化解主体应当防范虚假调解、和解。
应为事项正反记录核对
-/
def check_4a84919ae7a7_42 : Rule :=
  ⟨"调解组织、仲裁机构等纠纷化解主体", .duty, "防范虚假调解、和解"⟩
theorem rule_4a84919ae7a7_42 (e : Evidence) :
    (review check_4a84919ae7a7_42 e = present check_4a84919ae7a7_42.mode ↔ eligible check_4a84919ae7a7_42 e ∧
      e.confirms check_4a84919ae7a7_42.conduct = .yes ∧ e.refutes check_4a84919ae7a7_42.conduct = .no) ∧
    (review check_4a84919ae7a7_42 e = absent check_4a84919ae7a7_42.mode ↔ eligible check_4a84919ae7a7_42 e ∧
      e.confirms check_4a84919ae7a7_42.conduct = .no ∧ e.refutes check_4a84919ae7a7_42.conduct = .yes) ∧
    (review check_4a84919ae7a7_42 e = .conflict ↔ eligible check_4a84919ae7a7_42 e ∧
      e.confirms check_4a84919ae7a7_42.conduct = .yes ∧ e.refutes check_4a84919ae7a7_42.conduct = .yes) :=
  outcomes check_4a84919ae7a7_42 e
example : tests check_4a84919ae7a7_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
