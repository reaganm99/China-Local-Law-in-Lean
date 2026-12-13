import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第三十条（节选）　水工程经营管理单位和个人应当按照职责负责河道水工程、水库工程管理范围内的保洁工作。
应为事项正反记录核对
-/
def check_72bb4eca39cd_30 : Rule :=
  ⟨"水工程经营管理单位和个人", .duty, "按照职责负责河道水工程、水库工程管理范围内的保洁工作"⟩
theorem rule_72bb4eca39cd_30 (e : Evidence) :
    (review check_72bb4eca39cd_30 e = present check_72bb4eca39cd_30.mode ↔ eligible check_72bb4eca39cd_30 e ∧
      e.confirms check_72bb4eca39cd_30.conduct = .yes ∧ e.refutes check_72bb4eca39cd_30.conduct = .no) ∧
    (review check_72bb4eca39cd_30 e = absent check_72bb4eca39cd_30.mode ↔ eligible check_72bb4eca39cd_30 e ∧
      e.confirms check_72bb4eca39cd_30.conduct = .no ∧ e.refutes check_72bb4eca39cd_30.conduct = .yes) ∧
    (review check_72bb4eca39cd_30 e = .conflict ↔ eligible check_72bb4eca39cd_30 e ∧
      e.confirms check_72bb4eca39cd_30.conduct = .yes ∧ e.refutes check_72bb4eca39cd_30.conduct = .yes) :=
  outcomes check_72bb4eca39cd_30 e
example : tests check_72bb4eca39cd_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十二条（节选）　各代表团审议议案和有关报告的时候，有关机关或者部门应当派负责人员到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_b0c84ee8f95e_52 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关机关或者部门", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_b0c84ee8f95e_52 (e : Evidence) :
    (review check_b0c84ee8f95e_52 e = present check_b0c84ee8f95e_52.mode ↔ eligible check_b0c84ee8f95e_52 e ∧
      e.confirms check_b0c84ee8f95e_52.conduct = .yes ∧ e.refutes check_b0c84ee8f95e_52.conduct = .no) ∧
    (review check_b0c84ee8f95e_52 e = absent check_b0c84ee8f95e_52.mode ↔ eligible check_b0c84ee8f95e_52 e ∧
      e.confirms check_b0c84ee8f95e_52.conduct = .no ∧ e.refutes check_b0c84ee8f95e_52.conduct = .yes) ∧
    (review check_b0c84ee8f95e_52 e = .conflict ↔ eligible check_b0c84ee8f95e_52 e ∧
      e.confirms check_b0c84ee8f95e_52.conduct = .yes ∧ e.refutes check_b0c84ee8f95e_52.conduct = .yes) :=
  outcomes check_b0c84ee8f95e_52 e
example : tests check_b0c84ee8f95e_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_0c4bde179be1_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_0c4bde179be1_7 (e : Evidence) :
    (review check_0c4bde179be1_7 e = present check_0c4bde179be1_7.mode ↔ eligible check_0c4bde179be1_7 e ∧
      e.confirms check_0c4bde179be1_7.conduct = .yes ∧ e.refutes check_0c4bde179be1_7.conduct = .no) ∧
    (review check_0c4bde179be1_7 e = absent check_0c4bde179be1_7.mode ↔ eligible check_0c4bde179be1_7 e ∧
      e.confirms check_0c4bde179be1_7.conduct = .no ∧ e.refutes check_0c4bde179be1_7.conduct = .yes) ∧
    (review check_0c4bde179be1_7 e = .conflict ↔ eligible check_0c4bde179be1_7 e ∧
      e.confirms check_0c4bde179be1_7.conduct = .yes ∧ e.refutes check_0c4bde179be1_7.conduct = .yes) :=
  outcomes check_0c4bde179be1_7 e
example : tests check_0c4bde179be1_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_0c4bde179be1_8 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_0c4bde179be1_8 (e : Evidence) :
    (review check_0c4bde179be1_8 e = present check_0c4bde179be1_8.mode ↔ eligible check_0c4bde179be1_8 e ∧
      e.confirms check_0c4bde179be1_8.conduct = .yes ∧ e.refutes check_0c4bde179be1_8.conduct = .no) ∧
    (review check_0c4bde179be1_8 e = absent check_0c4bde179be1_8.mode ↔ eligible check_0c4bde179be1_8 e ∧
      e.confirms check_0c4bde179be1_8.conduct = .no ∧ e.refutes check_0c4bde179be1_8.conduct = .yes) ∧
    (review check_0c4bde179be1_8 e = .conflict ↔ eligible check_0c4bde179be1_8 e ∧
      e.confirms check_0c4bde179be1_8.conduct = .yes ∧ e.refutes check_0c4bde179be1_8.conduct = .yes) :=
  outcomes check_0c4bde179be1_8 e
example : tests check_0c4bde179be1_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十条（节选）　立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
应为事项正反记录核对
-/
def check_0c4bde179be1_10 : Rule :=
  ⟨"立法", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_0c4bde179be1_10 (e : Evidence) :
    (review check_0c4bde179be1_10 e = present check_0c4bde179be1_10.mode ↔ eligible check_0c4bde179be1_10 e ∧
      e.confirms check_0c4bde179be1_10.conduct = .yes ∧ e.refutes check_0c4bde179be1_10.conduct = .no) ∧
    (review check_0c4bde179be1_10 e = absent check_0c4bde179be1_10.mode ↔ eligible check_0c4bde179be1_10 e ∧
      e.confirms check_0c4bde179be1_10.conduct = .no ∧ e.refutes check_0c4bde179be1_10.conduct = .yes) ∧
    (review check_0c4bde179be1_10 e = .conflict ↔ eligible check_0c4bde179be1_10 e ∧
      e.confirms check_0c4bde179be1_10.conduct = .yes ∧ e.refutes check_0c4bde179be1_10.conduct = .yes) :=
  outcomes check_0c4bde179be1_10 e
example : tests check_0c4bde179be1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十七条（节选）　自治区、设区的市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。
应为事项正反记录核对
-/
def check_0c4bde179be1_87 : Rule :=
  ⟨"自治区、设区的市人民代表大会及其常务委员会", .duty, "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议"⟩
theorem rule_0c4bde179be1_87 (e : Evidence) :
    (review check_0c4bde179be1_87 e = present check_0c4bde179be1_87.mode ↔ eligible check_0c4bde179be1_87 e ∧
      e.confirms check_0c4bde179be1_87.conduct = .yes ∧ e.refutes check_0c4bde179be1_87.conduct = .no) ∧
    (review check_0c4bde179be1_87 e = absent check_0c4bde179be1_87.mode ↔ eligible check_0c4bde179be1_87 e ∧
      e.confirms check_0c4bde179be1_87.conduct = .no ∧ e.refutes check_0c4bde179be1_87.conduct = .yes) ∧
    (review check_0c4bde179be1_87 e = .conflict ↔ eligible check_0c4bde179be1_87 e ∧
      e.confirms check_0c4bde179be1_87.conduct = .yes ∧ e.refutes check_0c4bde179be1_87.conduct = .yes) :=
  outcomes check_0c4bde179be1_87 e
example : tests check_0c4bde179be1_87 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二十条（节选）　食品生产经营者应当建立临近保质期食品管理制度。
应为事项正反记录核对
-/
def check_17b6ffb4d880_20 : Rule :=
  ⟨"食品生产经营者", .duty, "建立临近保质期食品管理制度"⟩
theorem rule_17b6ffb4d880_20 (e : Evidence) :
    (review check_17b6ffb4d880_20 e = present check_17b6ffb4d880_20.mode ↔ eligible check_17b6ffb4d880_20 e ∧
      e.confirms check_17b6ffb4d880_20.conduct = .yes ∧ e.refutes check_17b6ffb4d880_20.conduct = .no) ∧
    (review check_17b6ffb4d880_20 e = absent check_17b6ffb4d880_20.mode ↔ eligible check_17b6ffb4d880_20 e ∧
      e.confirms check_17b6ffb4d880_20.conduct = .no ∧ e.refutes check_17b6ffb4d880_20.conduct = .yes) ∧
    (review check_17b6ffb4d880_20 e = .conflict ↔ eligible check_17b6ffb4d880_20 e ∧
      e.confirms check_17b6ffb4d880_20.conduct = .yes ∧ e.refutes check_17b6ffb4d880_20.conduct = .yes) :=
  outcomes check_17b6ffb4d880_20 e
example : tests check_17b6ffb4d880_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
