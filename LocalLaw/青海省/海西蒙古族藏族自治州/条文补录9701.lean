import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十二条（节选）　常务委员会应当在每届自治州人民代表大会第一次会议召开后的三个月内编制完成本届五年立法规划。
应为事项正反记录核对
-/
def check_8d757626c2e2_12 : Rule :=
  ⟨"常务委员会", .duty, "在每届自治州人民代表大会第一次会议召开后的三个月内编制完成本届五年立法规划"⟩
theorem rule_8d757626c2e2_12 (e : Evidence) :
    (review check_8d757626c2e2_12 e = present check_8d757626c2e2_12.mode ↔ eligible check_8d757626c2e2_12 e ∧
      e.confirms check_8d757626c2e2_12.conduct = .yes ∧ e.refutes check_8d757626c2e2_12.conduct = .no) ∧
    (review check_8d757626c2e2_12 e = absent check_8d757626c2e2_12.mode ↔ eligible check_8d757626c2e2_12 e ∧
      e.confirms check_8d757626c2e2_12.conduct = .no ∧ e.refutes check_8d757626c2e2_12.conduct = .yes) ∧
    (review check_8d757626c2e2_12 e = .conflict ↔ eligible check_8d757626c2e2_12 e ∧
      e.confirms check_8d757626c2e2_12.conduct = .yes ∧ e.refutes check_8d757626c2e2_12.conduct = .yes) :=
  outcomes check_8d757626c2e2_12 e
example : tests check_8d757626c2e2_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第三条（节选）　移风易俗促进工作应当区分公序良俗与陈规陋习，保护优秀传统文化。
应为事项正反记录核对
-/
def check_23e49bfa13ee_3 : Rule :=
  ⟨"移风易俗促进工作", .duty, "区分公序良俗与陈规陋习，保护优秀传统文化"⟩
theorem rule_23e49bfa13ee_3 (e : Evidence) :
    (review check_23e49bfa13ee_3 e = present check_23e49bfa13ee_3.mode ↔ eligible check_23e49bfa13ee_3 e ∧
      e.confirms check_23e49bfa13ee_3.conduct = .yes ∧ e.refutes check_23e49bfa13ee_3.conduct = .no) ∧
    (review check_23e49bfa13ee_3 e = absent check_23e49bfa13ee_3.mode ↔ eligible check_23e49bfa13ee_3 e ∧
      e.confirms check_23e49bfa13ee_3.conduct = .no ∧ e.refutes check_23e49bfa13ee_3.conduct = .yes) ∧
    (review check_23e49bfa13ee_3 e = .conflict ↔ eligible check_23e49bfa13ee_3 e ∧
      e.confirms check_23e49bfa13ee_3.conduct = .yes ∧ e.refutes check_23e49bfa13ee_3.conduct = .yes) :=
  outcomes check_23e49bfa13ee_3 e
example : tests check_23e49bfa13ee_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
