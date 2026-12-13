import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第五十一条（节选）　学校教育教学行为应当接受学生、家长、教育行政部门和社会各界的监督。
应为事项正反记录核对
-/
def check_a8eb9c3d8121_51 : Rule :=
  ⟨"学校教育教学行为", .duty, "接受学生、家长、教育行政部门和社会各界的监督"⟩
theorem rule_a8eb9c3d8121_51 (e : Evidence) :
    (review check_a8eb9c3d8121_51 e = present check_a8eb9c3d8121_51.mode ↔ eligible check_a8eb9c3d8121_51 e ∧
      e.confirms check_a8eb9c3d8121_51.conduct = .yes ∧ e.refutes check_a8eb9c3d8121_51.conduct = .no) ∧
    (review check_a8eb9c3d8121_51 e = absent check_a8eb9c3d8121_51.mode ↔ eligible check_a8eb9c3d8121_51 e ∧
      e.confirms check_a8eb9c3d8121_51.conduct = .no ∧ e.refutes check_a8eb9c3d8121_51.conduct = .yes) ∧
    (review check_a8eb9c3d8121_51 e = .conflict ↔ eligible check_a8eb9c3d8121_51 e ∧
      e.confirms check_a8eb9c3d8121_51.conduct = .yes ∧ e.refutes check_a8eb9c3d8121_51.conduct = .yes) :=
  outcomes check_a8eb9c3d8121_51 e
example : tests check_a8eb9c3d8121_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
