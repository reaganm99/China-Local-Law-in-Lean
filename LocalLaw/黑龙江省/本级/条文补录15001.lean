import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第六条（节选）　生产者、销售者有权拒绝除法律、法规规定以外的任何单位和部门的产品质量监督检查。
权利行使正反记录核对
-/
def check_d5e72f3df432_6 : Rule :=
  ⟨"生产者、销售者", .right, "拒绝除法律、法规规定以外的任何单位和部门的产品质量监督检查"⟩
theorem rule_d5e72f3df432_6 (e : Evidence) :
    (review check_d5e72f3df432_6 e = present check_d5e72f3df432_6.mode ↔ eligible check_d5e72f3df432_6 e ∧
      e.confirms check_d5e72f3df432_6.conduct = .yes ∧ e.refutes check_d5e72f3df432_6.conduct = .no) ∧
    (review check_d5e72f3df432_6 e = absent check_d5e72f3df432_6.mode ↔ eligible check_d5e72f3df432_6 e ∧
      e.confirms check_d5e72f3df432_6.conduct = .no ∧ e.refutes check_d5e72f3df432_6.conduct = .yes) ∧
    (review check_d5e72f3df432_6 e = .conflict ↔ eligible check_d5e72f3df432_6 e ∧
      e.confirms check_d5e72f3df432_6.conduct = .yes ∧ e.refutes check_d5e72f3df432_6.conduct = .yes) :=
  outcomes check_d5e72f3df432_6 e
example : tests check_d5e72f3df432_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
