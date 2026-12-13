import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四十八条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_f74f5f7998ea_48 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_f74f5f7998ea_48 (e : Evidence) :
    (review check_f74f5f7998ea_48 e = present check_f74f5f7998ea_48.mode ↔ eligible check_f74f5f7998ea_48 e ∧
      e.confirms check_f74f5f7998ea_48.conduct = .yes ∧ e.refutes check_f74f5f7998ea_48.conduct = .no) ∧
    (review check_f74f5f7998ea_48 e = absent check_f74f5f7998ea_48.mode ↔ eligible check_f74f5f7998ea_48 e ∧
      e.confirms check_f74f5f7998ea_48.conduct = .no ∧ e.refutes check_f74f5f7998ea_48.conduct = .yes) ∧
    (review check_f74f5f7998ea_48 e = .conflict ↔ eligible check_f74f5f7998ea_48 e ∧
      e.confirms check_f74f5f7998ea_48.conduct = .yes ∧ e.refutes check_f74f5f7998ea_48.conduct = .yes) :=
  outcomes check_f74f5f7998ea_48 e
example : tests check_f74f5f7998ea_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第八条（节选）　森林公园开发、建设、管理、经营应当依照森林公园总体规划。
应为事项正反记录核对
-/
def check_cc1afb0255c4_8 : Rule :=
  ⟨"森林公园开发、建设、管理、经营", .duty, "依照森林公园总体规划"⟩
theorem rule_cc1afb0255c4_8 (e : Evidence) :
    (review check_cc1afb0255c4_8 e = present check_cc1afb0255c4_8.mode ↔ eligible check_cc1afb0255c4_8 e ∧
      e.confirms check_cc1afb0255c4_8.conduct = .yes ∧ e.refutes check_cc1afb0255c4_8.conduct = .no) ∧
    (review check_cc1afb0255c4_8 e = absent check_cc1afb0255c4_8.mode ↔ eligible check_cc1afb0255c4_8 e ∧
      e.confirms check_cc1afb0255c4_8.conduct = .no ∧ e.refutes check_cc1afb0255c4_8.conduct = .yes) ∧
    (review check_cc1afb0255c4_8 e = .conflict ↔ eligible check_cc1afb0255c4_8 e ∧
      e.confirms check_cc1afb0255c4_8.conduct = .yes ∧ e.refutes check_cc1afb0255c4_8.conduct = .yes) :=
  outcomes check_cc1afb0255c4_8 e
example : tests check_cc1afb0255c4_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
