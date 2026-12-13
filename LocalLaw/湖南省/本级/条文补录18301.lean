import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十条（节选）　提请人提出的人事任免案应以书面形式提出，写明任免理由。
单字义务词与主语或事项与履行记录
-/
def check_6b30b4b9e108_20 : Rule :=
  ⟨"提请人提出的人事任免案", .subject, "应以书面形式提出，写明任免理由"⟩
theorem rule_6b30b4b9e108_20 (e : Evidence) :
    review check_6b30b4b9e108_20 e = .supports ↔ e.scope check_6b30b4b9e108_20.lead = .yes ∧
      e.subject check_6b30b4b9e108_20.lead = .yes ∧ frameMatches check_6b30b4b9e108_20 e = .yes ∧ e.excepted = .no ∧
      found check_6b30b4b9e108_20 e true = true ∧ found check_6b30b4b9e108_20 e false = false :=
  support_iff check_6b30b4b9e108_20 e
example : tests check_6b30b4b9e108_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三条（节选）　凡与崀山风景名胜区保护有关的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_a7a7aa1d3ac1_3 : Rule :=
  ⟨"凡与崀山风景名胜区保护有关的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_a7a7aa1d3ac1_3 (e : Evidence) :
    review check_a7a7aa1d3ac1_3 e = .supports ↔ e.scope check_a7a7aa1d3ac1_3.lead = .yes ∧
      e.subject check_a7a7aa1d3ac1_3.lead = .yes ∧ frameMatches check_a7a7aa1d3ac1_3 e = .yes ∧ e.excepted = .no ∧
      found check_a7a7aa1d3ac1_3 e true = true ∧ found check_a7a7aa1d3ac1_3 e false = false :=
  support_iff check_a7a7aa1d3ac1_3 e
example : tests check_a7a7aa1d3ac1_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二条（节选）　在本省行政区域内从事建筑市场管理和建筑经营活动的单位、个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_67368b9b6757_2 : Rule :=
  ⟨"在本省行政区域内从事建筑市场管理和建筑经营活动的单位、个人，均", .subject, "须遵守本条例"⟩
theorem rule_67368b9b6757_2 (e : Evidence) :
    review check_67368b9b6757_2 e = .supports ↔ e.scope check_67368b9b6757_2.lead = .yes ∧
      e.subject check_67368b9b6757_2.lead = .yes ∧ frameMatches check_67368b9b6757_2 e = .yes ∧ e.excepted = .no ∧
      found check_67368b9b6757_2 e true = true ∧ found check_67368b9b6757_2 e false = false :=
  support_iff check_67368b9b6757_2 e
example : tests check_67368b9b6757_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二条（节选）　在本省行政区域内从事勘察设计及与勘察设计有关的活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_3a45e4edce13_2 : Rule :=
  ⟨"在本省行政区域内从事勘察设计及与勘察设计有关的活动，均", .subject, "须遵守本条例"⟩
theorem rule_3a45e4edce13_2 (e : Evidence) :
    review check_3a45e4edce13_2 e = .supports ↔ e.scope check_3a45e4edce13_2.lead = .yes ∧
      e.subject check_3a45e4edce13_2.lead = .yes ∧ frameMatches check_3a45e4edce13_2 e = .yes ∧ e.excepted = .no ∧
      found check_3a45e4edce13_2 e true = true ∧ found check_3a45e4edce13_2 e false = false :=
  support_iff check_3a45e4edce13_2 e
example : tests check_3a45e4edce13_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第六条（节选）　省和散居少数民族人口较多的设区的市、辖有民族乡和散居少数民族人口较多的县（市、区），应确定管理民族工作的机构或配备民族工作干部。
单字义务词与主语或事项与履行记录
-/
def check_1f3a8252a692_6 : Rule :=
  ⟨"省和散居少数民族人口较多的设区的市、辖有民族乡和散居少数民族人口较多的县（市、区），", .subject, "应确定管理民族工作的机构或配备民族工作干部"⟩
theorem rule_1f3a8252a692_6 (e : Evidence) :
    review check_1f3a8252a692_6 e = .supports ↔ e.scope check_1f3a8252a692_6.lead = .yes ∧
      e.subject check_1f3a8252a692_6.lead = .yes ∧ frameMatches check_1f3a8252a692_6 e = .yes ∧ e.excepted = .no ∧
      found check_1f3a8252a692_6 e true = true ∧ found check_1f3a8252a692_6 e false = false :=
  support_iff check_1f3a8252a692_6 e
example : tests check_1f3a8252a692_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二条（节选）　凡与武陵源世界自然遗产保护有关的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_74947b0dd3d5_2 : Rule :=
  ⟨"凡与武陵源世界自然遗产保护有关的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_74947b0dd3d5_2 (e : Evidence) :
    review check_74947b0dd3d5_2 e = .supports ↔ e.scope check_74947b0dd3d5_2.lead = .yes ∧
      e.subject check_74947b0dd3d5_2.lead = .yes ∧ frameMatches check_74947b0dd3d5_2 e = .yes ∧ e.excepted = .no ∧
      found check_74947b0dd3d5_2 e true = true ∧ found check_74947b0dd3d5_2 e false = false :=
  support_iff check_74947b0dd3d5_2 e
example : tests check_74947b0dd3d5_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十八条（节选）　本省行政区域内的重要自然和人文地理实体的位置、高程、深度、面积和长度等重要地理信息数据，除国家公布的外，须经省人民政府自然资源主管部门审核，并与有关部门会商后，报省人民政府批准公布。
单字义务词与主语或事项与履行记录
-/
def check_9f50402cc913_18 : Rule :=
  ⟨"本省行政区域内的重要自然和人文地理实体的位置、高程、深度、面积和长度等重要地理信息数据，除国家公布的外，", .subject, "须经省人民政府自然资源主管部门审核，并与有关部门会商后，报省人民政府批准公布"⟩
theorem rule_9f50402cc913_18 (e : Evidence) :
    review check_9f50402cc913_18 e = .supports ↔ e.scope check_9f50402cc913_18.lead = .yes ∧
      e.subject check_9f50402cc913_18.lead = .yes ∧ frameMatches check_9f50402cc913_18 e = .yes ∧ e.excepted = .no ∧
      found check_9f50402cc913_18 e true = true ∧ found check_9f50402cc913_18 e false = false :=
  support_iff check_9f50402cc913_18 e
example : tests check_9f50402cc913_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二条（节选）　在我省境内从事养殖和捕捞水生动物以及其他渔业活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_120c656d809b_2 : Rule :=
  ⟨"在我省境内从事养殖和捕捞水生动物以及其他渔业活动，均", .subject, "须遵守本条例"⟩
theorem rule_120c656d809b_2 (e : Evidence) :
    review check_120c656d809b_2 e = .supports ↔ e.scope check_120c656d809b_2.lead = .yes ∧
      e.subject check_120c656d809b_2.lead = .yes ∧ frameMatches check_120c656d809b_2 e = .yes ∧ e.excepted = .no ∧
      found check_120c656d809b_2 e true = true ∧ found check_120c656d809b_2 e false = false :=
  support_iff check_120c656d809b_2 e
example : tests check_120c656d809b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位和其他组织以及个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e37cac71110d_2 : Rule :=
  ⟨"本省行政区域内的机关、团体、企业事业单位和其他组织以及个人，均", .subject, "须遵守本条例"⟩
theorem rule_e37cac71110d_2 (e : Evidence) :
    review check_e37cac71110d_2 e = .supports ↔ e.scope check_e37cac71110d_2.lead = .yes ∧
      e.subject check_e37cac71110d_2.lead = .yes ∧ frameMatches check_e37cac71110d_2 e = .yes ∧ e.excepted = .no ∧
      found check_e37cac71110d_2 e true = true ∧ found check_e37cac71110d_2 e false = false :=
  support_iff check_e37cac71110d_2 e
example : tests check_e37cac71110d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位及其他组织和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_786122e6c2d3_2 : Rule :=
  ⟨"本省行政区域内的机关、团体、企业事业单位及其他组织和个人，均", .subject, "须遵守本条例"⟩
theorem rule_786122e6c2d3_2 (e : Evidence) :
    review check_786122e6c2d3_2 e = .supports ↔ e.scope check_786122e6c2d3_2.lead = .yes ∧
      e.subject check_786122e6c2d3_2.lead = .yes ∧ frameMatches check_786122e6c2d3_2 e = .yes ∧ e.excepted = .no ∧
      found check_786122e6c2d3_2 e true = true ∧ found check_786122e6c2d3_2 e false = false :=
  support_iff check_786122e6c2d3_2 e
example : tests check_786122e6c2d3_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第九条（节选）　其中重要的收费项目及其收费标准须报省人民政府批准。
单字义务词与主语或事项与履行记录
-/
def check_0e36a742b807_9 : Rule :=
  ⟨"其中重要的收费项目及其收费标准", .subject, "须报省人民政府批准"⟩
theorem rule_0e36a742b807_9 (e : Evidence) :
    review check_0e36a742b807_9 e = .supports ↔ e.scope check_0e36a742b807_9.lead = .yes ∧
      e.subject check_0e36a742b807_9.lead = .yes ∧ frameMatches check_0e36a742b807_9 e = .yes ∧ e.excepted = .no ∧
      found check_0e36a742b807_9 e true = true ∧ found check_0e36a742b807_9 e false = false :=
  support_iff check_0e36a742b807_9 e
example : tests check_0e36a742b807_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十二条（节选）　进出口野生动植物及其产品，须按国家规定办理报批手续。
单字义务词与主语或事项与履行记录
-/
def check_34c58cabc6c3_22 : Rule :=
  ⟨"进出口野生动植物及其产品，", .subject, "须按国家规定办理报批手续"⟩
theorem rule_34c58cabc6c3_22 (e : Evidence) :
    review check_34c58cabc6c3_22 e = .supports ↔ e.scope check_34c58cabc6c3_22.lead = .yes ∧
      e.subject check_34c58cabc6c3_22.lead = .yes ∧ frameMatches check_34c58cabc6c3_22 e = .yes ∧ e.excepted = .no ∧
      found check_34c58cabc6c3_22 e true = true ∧ found check_34c58cabc6c3_22 e false = false :=
  support_iff check_34c58cabc6c3_22 e
example : tests check_34c58cabc6c3_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
