import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第十七条（节选）　有关单位和个人应当予以配合。
应为事项正反记录核对
-/
def check_7613adcc27f1_17 : Rule :=
  ⟨"有关单位和个人", .duty, "予以配合"⟩
theorem rule_7613adcc27f1_17 (e : Evidence) :
    (review check_7613adcc27f1_17 e = present check_7613adcc27f1_17.mode ↔ eligible check_7613adcc27f1_17 e ∧
      e.confirms check_7613adcc27f1_17.conduct = .yes ∧ e.refutes check_7613adcc27f1_17.conduct = .no) ∧
    (review check_7613adcc27f1_17 e = absent check_7613adcc27f1_17.mode ↔ eligible check_7613adcc27f1_17 e ∧
      e.confirms check_7613adcc27f1_17.conduct = .no ∧ e.refutes check_7613adcc27f1_17.conduct = .yes) ∧
    (review check_7613adcc27f1_17 e = .conflict ↔ eligible check_7613adcc27f1_17 e ∧
      e.confirms check_7613adcc27f1_17.conduct = .yes ∧ e.refutes check_7613adcc27f1_17.conduct = .yes) :=
  outcomes check_7613adcc27f1_17 e
example : tests check_7613adcc27f1_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十九条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_4fa823215d34_39 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_4fa823215d34_39 (e : Evidence) :
    (review check_4fa823215d34_39 e = present check_4fa823215d34_39.mode ↔ eligible check_4fa823215d34_39 e ∧
      e.confirms check_4fa823215d34_39.conduct = .yes ∧ e.refutes check_4fa823215d34_39.conduct = .no) ∧
    (review check_4fa823215d34_39 e = absent check_4fa823215d34_39.mode ↔ eligible check_4fa823215d34_39 e ∧
      e.confirms check_4fa823215d34_39.conduct = .no ∧ e.refutes check_4fa823215d34_39.conduct = .yes) ∧
    (review check_4fa823215d34_39 e = .conflict ↔ eligible check_4fa823215d34_39 e ∧
      e.confirms check_4fa823215d34_39.conduct = .yes ∧ e.refutes check_4fa823215d34_39.conduct = .yes) :=
  outcomes check_4fa823215d34_39 e
example : tests check_4fa823215d34_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十六条（节选）　工业集聚区以外的企业，应当依法建设废水处理设施，保证设施正常运行，并按排污许可证要求排放。
应为事项正反记录核对
-/
def check_2abe3c5e78cf_16 : Rule :=
  ⟨"工业集聚区以外的企业，", .duty, "依法建设废水处理设施，保证设施正常运行，并按排污许可证要求排放"⟩
theorem rule_2abe3c5e78cf_16 (e : Evidence) :
    (review check_2abe3c5e78cf_16 e = present check_2abe3c5e78cf_16.mode ↔ eligible check_2abe3c5e78cf_16 e ∧
      e.confirms check_2abe3c5e78cf_16.conduct = .yes ∧ e.refutes check_2abe3c5e78cf_16.conduct = .no) ∧
    (review check_2abe3c5e78cf_16 e = absent check_2abe3c5e78cf_16.mode ↔ eligible check_2abe3c5e78cf_16 e ∧
      e.confirms check_2abe3c5e78cf_16.conduct = .no ∧ e.refutes check_2abe3c5e78cf_16.conduct = .yes) ∧
    (review check_2abe3c5e78cf_16 e = .conflict ↔ eligible check_2abe3c5e78cf_16 e ∧
      e.confirms check_2abe3c5e78cf_16.conduct = .yes ∧ e.refutes check_2abe3c5e78cf_16.conduct = .yes) :=
  outcomes check_2abe3c5e78cf_16 e
example : tests check_2abe3c5e78cf_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十二条（节选）　自然资源和城乡建设部门在供应城市建设用地时，应当根据海绵城市专项规划指标管控要求，在规划条件中明确雨水年径流总量控制率等指标。
应为事项正反记录核对
-/
def check_bc82e1c760da_12 : Rule :=
  ⟨"自然资源和城乡建设部门在供应城市建设用地时，", .duty, "根据海绵城市专项规划指标管控要求，在规划条件中明确雨水年径流总量控制率等指标"⟩
theorem rule_bc82e1c760da_12 (e : Evidence) :
    (review check_bc82e1c760da_12 e = present check_bc82e1c760da_12.mode ↔ eligible check_bc82e1c760da_12 e ∧
      e.confirms check_bc82e1c760da_12.conduct = .yes ∧ e.refutes check_bc82e1c760da_12.conduct = .no) ∧
    (review check_bc82e1c760da_12 e = absent check_bc82e1c760da_12.mode ↔ eligible check_bc82e1c760da_12 e ∧
      e.confirms check_bc82e1c760da_12.conduct = .no ∧ e.refutes check_bc82e1c760da_12.conduct = .yes) ∧
    (review check_bc82e1c760da_12 e = .conflict ↔ eligible check_bc82e1c760da_12 e ∧
      e.confirms check_bc82e1c760da_12.conduct = .yes ∧ e.refutes check_bc82e1c760da_12.conduct = .yes) :=
  outcomes check_bc82e1c760da_12 e
example : tests check_bc82e1c760da_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
