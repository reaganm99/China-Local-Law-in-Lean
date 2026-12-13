import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十六条（节选）　继续教育经费应由政府、单位和个人合理承担。
单字义务词与主语或事项与履行记录
-/
def check_83f1a18ed8b6_16 : Rule :=
  ⟨"继续教育经费", .subject, "应由政府、单位和个人合理承担"⟩
theorem rule_83f1a18ed8b6_16 (e : Evidence) :
    review check_83f1a18ed8b6_16 e = .supports ↔ e.scope check_83f1a18ed8b6_16.lead = .yes ∧
      e.subject check_83f1a18ed8b6_16.lead = .yes ∧ frameMatches check_83f1a18ed8b6_16 e = .yes ∧ e.excepted = .no ∧
      found check_83f1a18ed8b6_16 e true = true ∧ found check_83f1a18ed8b6_16 e false = false :=
  support_iff check_83f1a18ed8b6_16 e
example : tests check_83f1a18ed8b6_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十八条（节选）　专业技术人员对侵害其接受继续教育权利的行为提出申诉，接受申诉的部门或组织应在接到申诉之日起３０日内做出处理决定。
单字义务词与主语或事项与履行记录
-/
def check_83f1a18ed8b6_18 : Rule :=
  ⟨"专业技术人员对侵害其接受继续教育权利的行为提出申诉，接受申诉的部门或组织", .subject, "应在接到申诉之日起３０日内做出处理决定"⟩
theorem rule_83f1a18ed8b6_18 (e : Evidence) :
    review check_83f1a18ed8b6_18 e = .supports ↔ e.scope check_83f1a18ed8b6_18.lead = .yes ∧
      e.subject check_83f1a18ed8b6_18.lead = .yes ∧ frameMatches check_83f1a18ed8b6_18 e = .yes ∧ e.excepted = .no ∧
      found check_83f1a18ed8b6_18 e true = true ∧ found check_83f1a18ed8b6_18 e false = false :=
  support_iff check_83f1a18ed8b6_18 e
example : tests check_83f1a18ed8b6_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十四条（节选）　主席团和代表以法定人数联名提出的候选人，均应列入候选人名单。
单字义务词与主语或事项与履行记录
-/
def check_39dd36ea59f5_34 : Rule :=
  ⟨"主席团和代表以法定人数联名提出的候选人，均", .subject, "应列入候选人名单"⟩
theorem rule_39dd36ea59f5_34 (e : Evidence) :
    review check_39dd36ea59f5_34 e = .supports ↔ e.scope check_39dd36ea59f5_34.lead = .yes ∧
      e.subject check_39dd36ea59f5_34.lead = .yes ∧ frameMatches check_39dd36ea59f5_34 e = .yes ∧ e.excepted = .no ∧
      found check_39dd36ea59f5_34 e true = true ∧ found check_39dd36ea59f5_34 e false = false :=
  support_iff check_39dd36ea59f5_34 e
example : tests check_39dd36ea59f5_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第六条（节选）　土地使用权的出让、转让、出租、抵押均应签订书面合同。
单字义务词与主语或事项与履行记录
-/
def check_550fe6edd2e0_6 : Rule :=
  ⟨"土地使用权的出让、转让、出租、抵押均", .subject, "应签订书面合同"⟩
theorem rule_550fe6edd2e0_6 (e : Evidence) :
    review check_550fe6edd2e0_6 e = .supports ↔ e.scope check_550fe6edd2e0_6.lead = .yes ∧
      e.subject check_550fe6edd2e0_6.lead = .yes ∧ frameMatches check_550fe6edd2e0_6 e = .yes ∧ e.excepted = .no ∧
      found check_550fe6edd2e0_6 e true = true ∧ found check_550fe6edd2e0_6 e false = false :=
  support_iff check_550fe6edd2e0_6 e
example : tests check_550fe6edd2e0_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第八条（节选）　土地使用权出让方案应包括出让地块的面积、位置、界址、用途、出让年限、建设规划要求、出让底价、出让方式等内容。
单字义务词与主语或事项与履行记录
-/
def check_550fe6edd2e0_8 : Rule :=
  ⟨"土地使用权出让方案", .subject, "应包括出让地块的面积、位置、界址、用途、出让年限、建设规划要求、出让底价、出让方式等内容"⟩
theorem rule_550fe6edd2e0_8 (e : Evidence) :
    review check_550fe6edd2e0_8 e = .supports ↔ e.scope check_550fe6edd2e0_8.lead = .yes ∧
      e.subject check_550fe6edd2e0_8.lead = .yes ∧ frameMatches check_550fe6edd2e0_8 e = .yes ∧ e.excepted = .no ∧
      found check_550fe6edd2e0_8 e true = true ∧ found check_550fe6edd2e0_8 e false = false :=
  support_iff check_550fe6edd2e0_8 e
example : tests check_550fe6edd2e0_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十三条（节选）　因交通事故损坏市政公用设施的，公安部门在处理事故的同时应通知市政公用设施主管部门或设施管理机构。
单字义务词与前件与履行记录
-/
def check_791e915abcf8_43 : Rule :=
  ⟨"因交通事故损坏市政公用设施的，公安部门在处理事故的同时", .condition, "应通知市政公用设施主管部门或设施管理机构"⟩
theorem rule_791e915abcf8_43 (e : Evidence) :
    review check_791e915abcf8_43 e = .supports ↔ e.scope check_791e915abcf8_43.lead = .yes ∧
      e.subject check_791e915abcf8_43.lead = .yes ∧ frameMatches check_791e915abcf8_43 e = .yes ∧ e.excepted = .no ∧
      found check_791e915abcf8_43 e true = true ∧ found check_791e915abcf8_43 e false = false :=
  support_iff check_791e915abcf8_43 e
example : tests check_791e915abcf8_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十六条（节选）　农业技术推广机构的基本建设项目应列入国家和地方的基本建设计划。
单字义务词与主语或事项与履行记录
-/
def check_62363bf19671_26 : Rule :=
  ⟨"农业技术推广机构的基本建设项目", .subject, "应列入国家和地方的基本建设计划"⟩
theorem rule_62363bf19671_26 (e : Evidence) :
    review check_62363bf19671_26 e = .supports ↔ e.scope check_62363bf19671_26.lead = .yes ∧
      e.subject check_62363bf19671_26.lead = .yes ∧ frameMatches check_62363bf19671_26 e = .yes ∧ e.excepted = .no ∧
      found check_62363bf19671_26 e true = true ∧ found check_62363bf19671_26 e false = false :=
  support_iff check_62363bf19671_26 e
example : tests check_62363bf19671_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十五条（节选）　建设工程竣工验收后三个月内，建设单位应按规定向工程档案管理部门移交档案。
单字义务词与主语或事项与履行记录
-/
def check_7e62a9b07b49_35 : Rule :=
  ⟨"建设工程竣工验收后三个月内，建设单位", .subject, "应按规定向工程档案管理部门移交档案"⟩
theorem rule_7e62a9b07b49_35 (e : Evidence) :
    review check_7e62a9b07b49_35 e = .supports ↔ e.scope check_7e62a9b07b49_35.lead = .yes ∧
      e.subject check_7e62a9b07b49_35.lead = .yes ∧ frameMatches check_7e62a9b07b49_35 e = .yes ∧ e.excepted = .no ∧
      found check_7e62a9b07b49_35 e true = true ∧ found check_7e62a9b07b49_35 e false = false :=
  support_iff check_7e62a9b07b49_35 e
example : tests check_7e62a9b07b49_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、部队、企业事业单位及其他组织（以下统称单位）和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_ac633ebc2004_2 : Rule :=
  ⟨"本省行政区域内的国家机关、社会团体、部队、企业事业单位及其他组织（以下统称单位）和个人，均", .subject, "应遵守本条例"⟩
theorem rule_ac633ebc2004_2 (e : Evidence) :
    review check_ac633ebc2004_2 e = .supports ↔ e.scope check_ac633ebc2004_2.lead = .yes ∧
      e.subject check_ac633ebc2004_2.lead = .yes ∧ frameMatches check_ac633ebc2004_2 e = .yes ∧ e.excepted = .no ∧
      found check_ac633ebc2004_2 e true = true ∧ found check_ac633ebc2004_2 e false = false :=
  support_iff check_ac633ebc2004_2 e
example : tests check_ac633ebc2004_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第七条（节选）　本省境内的一切国家机关、社会团体、企业事业单位及其他组织和公民均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_ef23a25d815c_7 : Rule :=
  ⟨"本省境内的一切国家机关、社会团体、企业事业单位及其他组织和公民均", .subject, "应遵守本条例"⟩
theorem rule_ef23a25d815c_7 (e : Evidence) :
    review check_ef23a25d815c_7 e = .supports ↔ e.scope check_ef23a25d815c_7.lead = .yes ∧
      e.subject check_ef23a25d815c_7.lead = .yes ∧ frameMatches check_ef23a25d815c_7 e = .yes ∧ e.excepted = .no ∧
      found check_ef23a25d815c_7 e true = true ∧ found check_ef23a25d815c_7 e false = false :=
  support_iff check_ef23a25d815c_7 e
example : tests check_ef23a25d815c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十三条（节选）　依据本条例规定实施行政事业性收费的单位，应建立健全收费台账，并按规定时间向价格、财政部门报送年度收费情况报告表。
单字义务词与主语或事项与履行记录
-/
def check_3a6329e2eed0_23 : Rule :=
  ⟨"依据本条例规定实施行政事业性收费的单位，", .subject, "应建立健全收费台账，并按规定时间向价格、财政部门报送年度收费情况报告表"⟩
theorem rule_3a6329e2eed0_23 (e : Evidence) :
    review check_3a6329e2eed0_23 e = .supports ↔ e.scope check_3a6329e2eed0_23.lead = .yes ∧
      e.subject check_3a6329e2eed0_23.lead = .yes ∧ frameMatches check_3a6329e2eed0_23 e = .yes ∧ e.excepted = .no ∧
      found check_3a6329e2eed0_23 e true = true ∧ found check_3a6329e2eed0_23 e false = false :=
  support_iff check_3a6329e2eed0_23 e
example : tests check_3a6329e2eed0_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
