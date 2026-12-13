import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十九条（节选）　接受委托的机构和人员，应当在家庭教育指导结束后十个工作日内，向委托单位报告家庭教育指导情况。
应为事项正反记录核对
-/
def check_fc88c3d63b66_29 : Rule :=
  ⟨"接受委托的机构和人员，", .duty, "在家庭教育指导结束后十个工作日内，向委托单位报告家庭教育指导情况"⟩
theorem rule_fc88c3d63b66_29 (e : Evidence) :
    (review check_fc88c3d63b66_29 e = present check_fc88c3d63b66_29.mode ↔ eligible check_fc88c3d63b66_29 e ∧
      e.confirms check_fc88c3d63b66_29.conduct = .yes ∧ e.refutes check_fc88c3d63b66_29.conduct = .no) ∧
    (review check_fc88c3d63b66_29 e = absent check_fc88c3d63b66_29.mode ↔ eligible check_fc88c3d63b66_29 e ∧
      e.confirms check_fc88c3d63b66_29.conduct = .no ∧ e.refutes check_fc88c3d63b66_29.conduct = .yes) ∧
    (review check_fc88c3d63b66_29 e = .conflict ↔ eligible check_fc88c3d63b66_29 e ∧
      e.confirms check_fc88c3d63b66_29.conduct = .yes ∧ e.refutes check_fc88c3d63b66_29.conduct = .yes) :=
  outcomes check_fc88c3d63b66_29 e
example : tests check_fc88c3d63b66_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
