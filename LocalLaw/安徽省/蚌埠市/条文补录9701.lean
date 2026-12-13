import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第六条（节选）　市场主体应当依法合规经营，恪守社会公德和商业道德，弘扬企业家精神，诚实守信、公平竞争、履约践诺。
应为事项正反记录核对
-/
def check_5888c4d61225_6 : Rule :=
  ⟨"市场主体", .duty, "依法合规经营，恪守社会公德和商业道德，弘扬企业家精神，诚实守信、公平竞争、履约践诺"⟩
theorem rule_5888c4d61225_6 (e : Evidence) :
    (review check_5888c4d61225_6 e = present check_5888c4d61225_6.mode ↔ eligible check_5888c4d61225_6 e ∧
      e.confirms check_5888c4d61225_6.conduct = .yes ∧ e.refutes check_5888c4d61225_6.conduct = .no) ∧
    (review check_5888c4d61225_6 e = absent check_5888c4d61225_6.mode ↔ eligible check_5888c4d61225_6 e ∧
      e.confirms check_5888c4d61225_6.conduct = .no ∧ e.refutes check_5888c4d61225_6.conduct = .yes) ∧
    (review check_5888c4d61225_6 e = .conflict ↔ eligible check_5888c4d61225_6 e ∧
      e.confirms check_5888c4d61225_6.conduct = .yes ∧ e.refutes check_5888c4d61225_6.conduct = .yes) :=
  outcomes check_5888c4d61225_6 e
example : tests check_5888c4d61225_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十九条（节选）　有关部门应当深化政务数据共享应用，逐步实现部门间政务数据共享收集。
应为事项正反记录核对
-/
def check_5888c4d61225_19 : Rule :=
  ⟨"有关部门", .duty, "深化政务数据共享应用，逐步实现部门间政务数据共享收集"⟩
theorem rule_5888c4d61225_19 (e : Evidence) :
    (review check_5888c4d61225_19 e = present check_5888c4d61225_19.mode ↔ eligible check_5888c4d61225_19 e ∧
      e.confirms check_5888c4d61225_19.conduct = .yes ∧ e.refutes check_5888c4d61225_19.conduct = .no) ∧
    (review check_5888c4d61225_19 e = absent check_5888c4d61225_19.mode ↔ eligible check_5888c4d61225_19 e ∧
      e.confirms check_5888c4d61225_19.conduct = .no ∧ e.refutes check_5888c4d61225_19.conduct = .yes) ∧
    (review check_5888c4d61225_19 e = .conflict ↔ eligible check_5888c4d61225_19 e ∧
      e.confirms check_5888c4d61225_19.conduct = .yes ∧ e.refutes check_5888c4d61225_19.conduct = .yes) :=
  outcomes check_5888c4d61225_19 e
example : tests check_5888c4d61225_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十四条（节选）　从事生活垃圾经营性收集、运输和处置的企业，应当取得所在地城市管理行政执法部门的许可。
应为事项正反记录核对
-/
def check_d3ef94b8b963_24 : Rule :=
  ⟨"从事生活垃圾经营性收集、运输和处置的企业，", .duty, "取得所在地城市管理行政执法部门的许可"⟩
theorem rule_d3ef94b8b963_24 (e : Evidence) :
    (review check_d3ef94b8b963_24 e = present check_d3ef94b8b963_24.mode ↔ eligible check_d3ef94b8b963_24 e ∧
      e.confirms check_d3ef94b8b963_24.conduct = .yes ∧ e.refutes check_d3ef94b8b963_24.conduct = .no) ∧
    (review check_d3ef94b8b963_24 e = absent check_d3ef94b8b963_24.mode ↔ eligible check_d3ef94b8b963_24 e ∧
      e.confirms check_d3ef94b8b963_24.conduct = .no ∧ e.refutes check_d3ef94b8b963_24.conduct = .yes) ∧
    (review check_d3ef94b8b963_24 e = .conflict ↔ eligible check_d3ef94b8b963_24 e ∧
      e.confirms check_d3ef94b8b963_24.conduct = .yes ∧ e.refutes check_d3ef94b8b963_24.conduct = .yes) :=
  outcomes check_d3ef94b8b963_24 e
example : tests check_d3ef94b8b963_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第五条（节选）　执法人员从事城市管理执法活动，公民、法人和其他组织应当予以配合。
应为事项正反记录核对
-/
def check_4f39c0c07268_5 : Rule :=
  ⟨"执法人员从事城市管理执法活动，公民、法人和其他组织", .duty, "予以配合"⟩
theorem rule_4f39c0c07268_5 (e : Evidence) :
    (review check_4f39c0c07268_5 e = present check_4f39c0c07268_5.mode ↔ eligible check_4f39c0c07268_5 e ∧
      e.confirms check_4f39c0c07268_5.conduct = .yes ∧ e.refutes check_4f39c0c07268_5.conduct = .no) ∧
    (review check_4f39c0c07268_5 e = absent check_4f39c0c07268_5.mode ↔ eligible check_4f39c0c07268_5 e ∧
      e.confirms check_4f39c0c07268_5.conduct = .no ∧ e.refutes check_4f39c0c07268_5.conduct = .yes) ∧
    (review check_4f39c0c07268_5 e = .conflict ↔ eligible check_4f39c0c07268_5 e ∧
      e.confirms check_4f39c0c07268_5.conduct = .yes ∧ e.refutes check_4f39c0c07268_5.conduct = .yes) :=
  outcomes check_4f39c0c07268_5 e
example : tests check_4f39c0c07268_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第七条（节选）　景区详细规划应当符合龙子湖风景名胜区规划，科学合理确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件。
应为事项正反记录核对
-/
def check_71a5902281b4_7 : Rule :=
  ⟨"景区详细规划", .duty, "符合龙子湖风景名胜区规划，科学合理确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件"⟩
theorem rule_71a5902281b4_7 (e : Evidence) :
    (review check_71a5902281b4_7 e = present check_71a5902281b4_7.mode ↔ eligible check_71a5902281b4_7 e ∧
      e.confirms check_71a5902281b4_7.conduct = .yes ∧ e.refutes check_71a5902281b4_7.conduct = .no) ∧
    (review check_71a5902281b4_7 e = absent check_71a5902281b4_7.mode ↔ eligible check_71a5902281b4_7 e ∧
      e.confirms check_71a5902281b4_7.conduct = .no ∧ e.refutes check_71a5902281b4_7.conduct = .yes) ∧
    (review check_71a5902281b4_7 e = .conflict ↔ eligible check_71a5902281b4_7 e ∧
      e.confirms check_71a5902281b4_7.conduct = .yes ∧ e.refutes check_71a5902281b4_7.conduct = .yes) :=
  outcomes check_71a5902281b4_7 e
example : tests check_71a5902281b4_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
