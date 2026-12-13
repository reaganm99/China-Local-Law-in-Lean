import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第四条（节选）　城市建设管理应当以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以人为本、科学规划、建管并重、公众参与、持续发展、社会监督的原则。
应为事项正反记录核对
-/
def check_45e070625b82_4 : Rule :=
  ⟨"城市建设管理", .duty, "以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以人为本、科学规划、建管并重、公众参与、持续发展、社会监督的原则"⟩
theorem rule_45e070625b82_4 (e : Evidence) :
    (review check_45e070625b82_4 e = present check_45e070625b82_4.mode ↔ eligible check_45e070625b82_4 e ∧
      e.confirms check_45e070625b82_4.conduct = .yes ∧ e.refutes check_45e070625b82_4.conduct = .no) ∧
    (review check_45e070625b82_4 e = absent check_45e070625b82_4.mode ↔ eligible check_45e070625b82_4 e ∧
      e.confirms check_45e070625b82_4.conduct = .no ∧ e.refutes check_45e070625b82_4.conduct = .yes) ∧
    (review check_45e070625b82_4 e = .conflict ↔ eligible check_45e070625b82_4 e ∧
      e.confirms check_45e070625b82_4.conduct = .yes ∧ e.refutes check_45e070625b82_4.conduct = .yes) :=
  outcomes check_45e070625b82_4 e
example : tests check_45e070625b82_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十四条（节选）　各类文化和旅游行业协会、组织应当在文化和旅游主管部门指导下发挥宣传、引导、服务和协调作用，依法制定行业经营规范和服务标准，加强行业自律，推动行业公平竞争和诚信建设，促进行业健康发展。
应为事项正反记录核对
-/
def check_1e7beb315855_34 : Rule :=
  ⟨"各类文化和旅游行业协会、组织", .duty, "在文化和旅游主管部门指导下发挥宣传、引导、服务和协调作用，依法制定行业经营规范和服务标准，加强行业自律，推动行业公平竞争和诚信建设，促进行业健康发展"⟩
theorem rule_1e7beb315855_34 (e : Evidence) :
    (review check_1e7beb315855_34 e = present check_1e7beb315855_34.mode ↔ eligible check_1e7beb315855_34 e ∧
      e.confirms check_1e7beb315855_34.conduct = .yes ∧ e.refutes check_1e7beb315855_34.conduct = .no) ∧
    (review check_1e7beb315855_34 e = absent check_1e7beb315855_34.mode ↔ eligible check_1e7beb315855_34 e ∧
      e.confirms check_1e7beb315855_34.conduct = .no ∧ e.refutes check_1e7beb315855_34.conduct = .yes) ∧
    (review check_1e7beb315855_34 e = .conflict ↔ eligible check_1e7beb315855_34 e ∧
      e.confirms check_1e7beb315855_34.conduct = .yes ∧ e.refutes check_1e7beb315855_34.conduct = .yes) :=
  outcomes check_1e7beb315855_34 e
example : tests check_1e7beb315855_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体和户外广告经营管理单位应当刊登、播出公益广告，开办文明行为宣传节目。
应为事项正反记录核对
-/
def check_7e072be06668_8 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体和户外广告经营管理单位", .duty, "刊登、播出公益广告，开办文明行为宣传节目"⟩
theorem rule_7e072be06668_8 (e : Evidence) :
    (review check_7e072be06668_8 e = present check_7e072be06668_8.mode ↔ eligible check_7e072be06668_8 e ∧
      e.confirms check_7e072be06668_8.conduct = .yes ∧ e.refutes check_7e072be06668_8.conduct = .no) ∧
    (review check_7e072be06668_8 e = absent check_7e072be06668_8.mode ↔ eligible check_7e072be06668_8 e ∧
      e.confirms check_7e072be06668_8.conduct = .no ∧ e.refutes check_7e072be06668_8.conduct = .yes) ∧
    (review check_7e072be06668_8 e = .conflict ↔ eligible check_7e072be06668_8 e ∧
      e.confirms check_7e072be06668_8.conduct = .yes ∧ e.refutes check_7e072be06668_8.conduct = .yes) :=
  outcomes check_7e072be06668_8 e
example : tests check_7e072be06668_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三条（节选）　地方立法应当坚持科学立法、民主立法、依法立法，突出地方特色，具有针对性和可执行性。
应为事项正反记录核对
-/
def check_c9885e79679d_3 : Rule :=
  ⟨"地方立法", .duty, "坚持科学立法、民主立法、依法立法，突出地方特色，具有针对性和可执行性"⟩
theorem rule_c9885e79679d_3 (e : Evidence) :
    (review check_c9885e79679d_3 e = present check_c9885e79679d_3.mode ↔ eligible check_c9885e79679d_3 e ∧
      e.confirms check_c9885e79679d_3.conduct = .yes ∧ e.refutes check_c9885e79679d_3.conduct = .no) ∧
    (review check_c9885e79679d_3 e = absent check_c9885e79679d_3.mode ↔ eligible check_c9885e79679d_3 e ∧
      e.confirms check_c9885e79679d_3.conduct = .no ∧ e.refutes check_c9885e79679d_3.conduct = .yes) ∧
    (review check_c9885e79679d_3 e = .conflict ↔ eligible check_c9885e79679d_3 e ∧
      e.confirms check_c9885e79679d_3.conduct = .yes ∧ e.refutes check_c9885e79679d_3.conduct = .yes) :=
  outcomes check_c9885e79679d_3 e
example : tests check_c9885e79679d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
