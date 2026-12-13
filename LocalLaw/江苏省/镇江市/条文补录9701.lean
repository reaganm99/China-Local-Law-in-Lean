import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十九条（节选）　任何单位和个人不得挪用、侵占公共收益。
禁止事项正反记录核对
-/
def check_d7f796a17a9e_59 : Rule :=
  ⟨"任何单位和个人", .ban, "挪用、侵占公共收益"⟩
theorem rule_d7f796a17a9e_59 (e : Evidence) :
    (review check_d7f796a17a9e_59 e = present check_d7f796a17a9e_59.mode ↔ eligible check_d7f796a17a9e_59 e ∧
      e.confirms check_d7f796a17a9e_59.conduct = .yes ∧ e.refutes check_d7f796a17a9e_59.conduct = .no) ∧
    (review check_d7f796a17a9e_59 e = absent check_d7f796a17a9e_59.mode ↔ eligible check_d7f796a17a9e_59 e ∧
      e.confirms check_d7f796a17a9e_59.conduct = .no ∧ e.refutes check_d7f796a17a9e_59.conduct = .yes) ∧
    (review check_d7f796a17a9e_59 e = .conflict ↔ eligible check_d7f796a17a9e_59 e ∧
      e.confirms check_d7f796a17a9e_59.conduct = .yes ∧ e.refutes check_d7f796a17a9e_59.conduct = .yes) :=
  outcomes check_d7f796a17a9e_59 e
example : tests check_d7f796a17a9e_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十二条（节选）　农村公路建设应当充分利用现有道路改建或者扩建，合理应用环保工艺和适于筑路的废旧材料、低碳材料。
应为事项正反记录核对
-/
def check_55469f52a95f_12 : Rule :=
  ⟨"农村公路建设", .duty, "充分利用现有道路改建或者扩建，合理应用环保工艺和适于筑路的废旧材料、低碳材料"⟩
theorem rule_55469f52a95f_12 (e : Evidence) :
    (review check_55469f52a95f_12 e = present check_55469f52a95f_12.mode ↔ eligible check_55469f52a95f_12 e ∧
      e.confirms check_55469f52a95f_12.conduct = .yes ∧ e.refutes check_55469f52a95f_12.conduct = .no) ∧
    (review check_55469f52a95f_12 e = absent check_55469f52a95f_12.mode ↔ eligible check_55469f52a95f_12 e ∧
      e.confirms check_55469f52a95f_12.conduct = .no ∧ e.refutes check_55469f52a95f_12.conduct = .yes) ∧
    (review check_55469f52a95f_12 e = .conflict ↔ eligible check_55469f52a95f_12 e ∧
      e.confirms check_55469f52a95f_12.conduct = .yes ∧ e.refutes check_55469f52a95f_12.conduct = .yes) :=
  outcomes check_55469f52a95f_12 e
example : tests check_55469f52a95f_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十九条（节选）　农村公路建设应当服务农村产业和全域旅游发展。
应为事项正反记录核对
-/
def check_55469f52a95f_39 : Rule :=
  ⟨"农村公路建设", .duty, "服务农村产业和全域旅游发展"⟩
theorem rule_55469f52a95f_39 (e : Evidence) :
    (review check_55469f52a95f_39 e = present check_55469f52a95f_39.mode ↔ eligible check_55469f52a95f_39 e ∧
      e.confirms check_55469f52a95f_39.conduct = .yes ∧ e.refutes check_55469f52a95f_39.conduct = .no) ∧
    (review check_55469f52a95f_39 e = absent check_55469f52a95f_39.mode ↔ eligible check_55469f52a95f_39 e ∧
      e.confirms check_55469f52a95f_39.conduct = .no ∧ e.refutes check_55469f52a95f_39.conduct = .yes) ∧
    (review check_55469f52a95f_39 e = .conflict ↔ eligible check_55469f52a95f_39 e ∧
      e.confirms check_55469f52a95f_39.conduct = .yes ∧ e.refutes check_55469f52a95f_39.conduct = .yes) :=
  outcomes check_55469f52a95f_39 e
example : tests check_55469f52a95f_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
