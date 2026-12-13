import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十六条（节选）　严格规范政府采购和招标投标活动，依法平等对待各类所有制和不同地区的市场主体，不得以违规设置备选库、名录库、资格库或者限定、指定特定供应商等方式限制、排斥潜在投标人或者供应商。
禁止事项正反记录核对
-/
def check_2def7840c361_16 : Rule :=
  ⟨"严格规范政府采购和招标投标活动，依法平等对待各类所有制和不同地区的市场主体，", .ban, "以违规设置备选库、名录库、资格库或者限定、指定特定供应商等方式限制、排斥潜在投标人或者供应商"⟩
theorem rule_2def7840c361_16 (e : Evidence) :
    (review check_2def7840c361_16 e = present check_2def7840c361_16.mode ↔ eligible check_2def7840c361_16 e ∧
      e.confirms check_2def7840c361_16.conduct = .yes ∧ e.refutes check_2def7840c361_16.conduct = .no) ∧
    (review check_2def7840c361_16 e = absent check_2def7840c361_16.mode ↔ eligible check_2def7840c361_16 e ∧
      e.confirms check_2def7840c361_16.conduct = .no ∧ e.refutes check_2def7840c361_16.conduct = .yes) ∧
    (review check_2def7840c361_16 e = .conflict ↔ eligible check_2def7840c361_16 e ∧
      e.confirms check_2def7840c361_16.conduct = .yes ∧ e.refutes check_2def7840c361_16.conduct = .yes) :=
  outcomes check_2def7840c361_16 e
example : tests check_2def7840c361_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十五条（节选）　有关部门应当合理制定、及时公布年度行政检查工作计划。
应为事项正反记录核对
-/
def check_2def7840c361_55 : Rule :=
  ⟨"有关部门", .duty, "合理制定、及时公布年度行政检查工作计划"⟩
theorem rule_2def7840c361_55 (e : Evidence) :
    (review check_2def7840c361_55 e = present check_2def7840c361_55.mode ↔ eligible check_2def7840c361_55 e ∧
      e.confirms check_2def7840c361_55.conduct = .yes ∧ e.refutes check_2def7840c361_55.conduct = .no) ∧
    (review check_2def7840c361_55 e = absent check_2def7840c361_55.mode ↔ eligible check_2def7840c361_55 e ∧
      e.confirms check_2def7840c361_55.conduct = .no ∧ e.refutes check_2def7840c361_55.conduct = .yes) ∧
    (review check_2def7840c361_55 e = .conflict ↔ eligible check_2def7840c361_55 e ∧
      e.confirms check_2def7840c361_55.conduct = .yes ∧ e.refutes check_2def7840c361_55.conduct = .yes) :=
  outcomes check_2def7840c361_55 e
example : tests check_2def7840c361_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十七条（节选）　物业管理区域可以设立维修资金统筹分账。
可选事项正反记录核对
-/
def check_2af68e9d832a_37 : Rule :=
  ⟨"物业管理区域", .choice, "设立维修资金统筹分账"⟩
theorem rule_2af68e9d832a_37 (e : Evidence) :
    (review check_2af68e9d832a_37 e = present check_2af68e9d832a_37.mode ↔ eligible check_2af68e9d832a_37 e ∧
      e.confirms check_2af68e9d832a_37.conduct = .yes ∧ e.refutes check_2af68e9d832a_37.conduct = .no) ∧
    (review check_2af68e9d832a_37 e = absent check_2af68e9d832a_37.mode ↔ eligible check_2af68e9d832a_37 e ∧
      e.confirms check_2af68e9d832a_37.conduct = .no ∧ e.refutes check_2af68e9d832a_37.conduct = .yes) ∧
    (review check_2af68e9d832a_37 e = .conflict ↔ eligible check_2af68e9d832a_37 e ∧
      e.confirms check_2af68e9d832a_37.conduct = .yes ∧ e.refutes check_2af68e9d832a_37.conduct = .yes) :=
  outcomes check_2af68e9d832a_37 e
example : tests check_2af68e9d832a_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三条（节选）　促进全域旅游发展应当完整准确全面贯彻新发展理念，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一。
应为事项正反记录核对
-/
def check_b5ae21e98051_3 : Rule :=
  ⟨"促进全域旅游发展", .duty, "完整准确全面贯彻新发展理念，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一"⟩
theorem rule_b5ae21e98051_3 (e : Evidence) :
    (review check_b5ae21e98051_3 e = present check_b5ae21e98051_3.mode ↔ eligible check_b5ae21e98051_3 e ∧
      e.confirms check_b5ae21e98051_3.conduct = .yes ∧ e.refutes check_b5ae21e98051_3.conduct = .no) ∧
    (review check_b5ae21e98051_3 e = absent check_b5ae21e98051_3.mode ↔ eligible check_b5ae21e98051_3 e ∧
      e.confirms check_b5ae21e98051_3.conduct = .no ∧ e.refutes check_b5ae21e98051_3.conduct = .yes) ∧
    (review check_b5ae21e98051_3 e = .conflict ↔ eligible check_b5ae21e98051_3 e ∧
      e.confirms check_b5ae21e98051_3.conduct = .yes ∧ e.refutes check_b5ae21e98051_3.conduct = .yes) :=
  outcomes check_b5ae21e98051_3 e
example : tests check_b5ae21e98051_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
