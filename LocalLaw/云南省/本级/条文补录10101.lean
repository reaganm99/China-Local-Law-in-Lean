import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二条（节选）　个体工商户和私营企业的合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_0ba4a75d5e8c_2 : Rule :=
  ⟨"个体工商户和私营企业的合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_0ba4a75d5e8c_2 (e : Evidence) :
    (review check_0ba4a75d5e8c_2 e = .noneOccurred ↔
      check_0ba4a75d5e8c_2.prohibitions ≠ [] ∧ e.scope check_0ba4a75d5e8c_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ba4a75d5e8c_2.prohibitions, e.occurred s = .no) ∧
    (review check_0ba4a75d5e8c_2 e = .prohibitedSeen ↔
      check_0ba4a75d5e8c_2.prohibitions ≠ [] ∧ e.scope check_0ba4a75d5e8c_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ba4a75d5e8c_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ba4a75d5e8c_2 e
example : tests check_0ba4a75d5e8c_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十一条（节选）　企业经营者3年内不得参评劳动模范、优秀企业家。
单项禁止记录核对
-/
def check_0cffaca70271_41 : Rule :=
  ⟨"企业经营者3年内", ["不得参评劳动模范、优秀企业家"]⟩
theorem rule_0cffaca70271_41 (e : Evidence) :
    (review check_0cffaca70271_41 e = .noneOccurred ↔
      check_0cffaca70271_41.prohibitions ≠ [] ∧ e.scope check_0cffaca70271_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0cffaca70271_41.prohibitions, e.occurred s = .no) ∧
    (review check_0cffaca70271_41 e = .prohibitedSeen ↔
      check_0cffaca70271_41.prohibitions ≠ [] ∧ e.scope check_0cffaca70271_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0cffaca70271_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_0cffaca70271_41 e
example : tests check_0cffaca70271_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三十一条（节选）　严格执行口岸收费目录清单公示制度，清单之外不得收取任何费用。
单项禁止记录核对
-/
def check_dbcf27b4b922_31 : Rule :=
  ⟨"严格执行口岸收费目录清单公示制度，清单之外", ["不得收取任何费用"]⟩
theorem rule_dbcf27b4b922_31 (e : Evidence) :
    (review check_dbcf27b4b922_31 e = .noneOccurred ↔
      check_dbcf27b4b922_31.prohibitions ≠ [] ∧ e.scope check_dbcf27b4b922_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dbcf27b4b922_31.prohibitions, e.occurred s = .no) ∧
    (review check_dbcf27b4b922_31 e = .prohibitedSeen ↔
      check_dbcf27b4b922_31.prohibitions ≠ [] ∧ e.scope check_dbcf27b4b922_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dbcf27b4b922_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_dbcf27b4b922_31 e
example : tests check_dbcf27b4b922_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十条（节选）　注册建筑师、勘察设计注册工程师和其他专业技术人员，只能受聘于1个勘察、设计单位从事勘察、设计活动，不得挂靠承接勘察设计业务，不得出借、转让执业资格证书和执业印章、职称证书。
并列禁止记录核对
-/
def check_15849bb47fa9_10 : Rule :=
  ⟨"注册建筑师、勘察设计注册工程师和其他专业技术人员，只能受聘于1个勘察、设计单位从事勘察、设计活动，", ["不得挂靠承接勘察设计业务", "不得出借、转让执业资格证书和执业印章、职称证书"]⟩
theorem rule_15849bb47fa9_10 (e : Evidence) :
    (review check_15849bb47fa9_10 e = .noneOccurred ↔
      check_15849bb47fa9_10.prohibitions ≠ [] ∧ e.scope check_15849bb47fa9_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_15849bb47fa9_10.prohibitions, e.occurred s = .no) ∧
    (review check_15849bb47fa9_10 e = .prohibitedSeen ↔
      check_15849bb47fa9_10.prohibitions ≠ [] ∧ e.scope check_15849bb47fa9_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_15849bb47fa9_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_15849bb47fa9_10 e
example : tests check_15849bb47fa9_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十六条（节选）　投标单位之间不得串通投标，故意抬高或者压低标价。
单项禁止记录核对
-/
def check_573adf6dec53_16 : Rule :=
  ⟨"投标单位之间", ["不得串通投标，故意抬高或者压低标价"]⟩
theorem rule_573adf6dec53_16 (e : Evidence) :
    (review check_573adf6dec53_16 e = .noneOccurred ↔
      check_573adf6dec53_16.prohibitions ≠ [] ∧ e.scope check_573adf6dec53_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_573adf6dec53_16.prohibitions, e.occurred s = .no) ∧
    (review check_573adf6dec53_16 e = .prohibitedSeen ↔
      check_573adf6dec53_16.prohibitions ≠ [] ∧ e.scope check_573adf6dec53_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_573adf6dec53_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_573adf6dec53_16 e
example : tests check_573adf6dec53_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十一条（节选）　依法经批准开展必要的乡村振兴、美丽乡村设施建设和民房修缮建设等，不得突破村庄规划确定的边界以及管控要求。
单项禁止记录核对
-/
def check_ca9129c41251_21 : Rule :=
  ⟨"依法经批准开展必要的乡村振兴、美丽乡村设施建设和民房修缮建设等，", ["不得突破村庄规划确定的边界以及管控要求"]⟩
theorem rule_ca9129c41251_21 (e : Evidence) :
    (review check_ca9129c41251_21 e = .noneOccurred ↔
      check_ca9129c41251_21.prohibitions ≠ [] ∧ e.scope check_ca9129c41251_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca9129c41251_21.prohibitions, e.occurred s = .no) ∧
    (review check_ca9129c41251_21 e = .prohibitedSeen ↔
      check_ca9129c41251_21.prohibitions ≠ [] ∧ e.scope check_ca9129c41251_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca9129c41251_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_ca9129c41251_21 e
example : tests check_ca9129c41251_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第三条（节选）　民族乡一经建立，未经省人民政府批准不得撤销。
单项禁止记录核对
-/
def check_31b103bfedbe_3 : Rule :=
  ⟨"民族乡一经建立，未经省人民政府批准", ["不得撤销"]⟩
theorem rule_31b103bfedbe_3 (e : Evidence) :
    (review check_31b103bfedbe_3 e = .noneOccurred ↔
      check_31b103bfedbe_3.prohibitions ≠ [] ∧ e.scope check_31b103bfedbe_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_31b103bfedbe_3.prohibitions, e.occurred s = .no) ∧
    (review check_31b103bfedbe_3 e = .prohibitedSeen ↔
      check_31b103bfedbe_3.prohibitions ≠ [] ∧ e.scope check_31b103bfedbe_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_31b103bfedbe_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_31b103bfedbe_3 e
example : tests check_31b103bfedbe_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十二条（节选）　矿产储量报告未经矿产储量管理机构审批，任何部门不得作为矿山或者水源地新建、改建、扩建设计的依据。
单项禁止记录核对
-/
def check_6f9021159113_32 : Rule :=
  ⟨"矿产储量报告未经矿产储量管理机构审批，任何部门", ["不得作为矿山或者水源地新建、改建、扩建设计的依据"]⟩
theorem rule_6f9021159113_32 (e : Evidence) :
    (review check_6f9021159113_32 e = .noneOccurred ↔
      check_6f9021159113_32.prohibitions ≠ [] ∧ e.scope check_6f9021159113_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6f9021159113_32.prohibitions, e.occurred s = .no) ∧
    (review check_6f9021159113_32 e = .prohibitedSeen ↔
      check_6f9021159113_32.prohibitions ≠ [] ∧ e.scope check_6f9021159113_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6f9021159113_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_6f9021159113_32 e
example : tests check_6f9021159113_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第三十六条（节选）　地方税务机关和社会保险经办机构在征缴社会保险费工作中所需经费，列入财政预算予以保障，不得从社会保险基金中提取。
单项禁止记录核对
-/
def check_86cf78450574_36 : Rule :=
  ⟨"地方税务机关和社会保险经办机构在征缴社会保险费工作中所需经费，列入财政预算予以保障，", ["不得从社会保险基金中提取"]⟩
theorem rule_86cf78450574_36 (e : Evidence) :
    (review check_86cf78450574_36 e = .noneOccurred ↔
      check_86cf78450574_36.prohibitions ≠ [] ∧ e.scope check_86cf78450574_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_86cf78450574_36.prohibitions, e.occurred s = .no) ∧
    (review check_86cf78450574_36 e = .prohibitedSeen ↔
      check_86cf78450574_36.prohibitions ≠ [] ∧ e.scope check_86cf78450574_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_86cf78450574_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_86cf78450574_36 e
example : tests check_86cf78450574_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十条（节选）　子女或者其他亲属不得以索取、隐匿、扣押老年人的合法财产、有关证件，或者限制老年人的合法居住权等方式干涉老年人的离婚、再婚及婚后的生活。
单项禁止记录核对
-/
def check_7f478852bd49_10 : Rule :=
  ⟨"子女或者其他亲属", ["不得以索取、隐匿、扣押老年人的合法财产、有关证件，或者限制老年人的合法居住权等方式干涉老年人的离婚、再婚及婚后的生活"]⟩
theorem rule_7f478852bd49_10 (e : Evidence) :
    (review check_7f478852bd49_10 e = .noneOccurred ↔
      check_7f478852bd49_10.prohibitions ≠ [] ∧ e.scope check_7f478852bd49_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7f478852bd49_10.prohibitions, e.occurred s = .no) ∧
    (review check_7f478852bd49_10 e = .prohibitedSeen ↔
      check_7f478852bd49_10.prohibitions ≠ [] ∧ e.scope check_7f478852bd49_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7f478852bd49_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_7f478852bd49_10 e
example : tests check_7f478852bd49_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十六条（节选）　职工代表大会依法通过的决议、决定对本单位及其负责人和全体职工具有约束力，非经职工代表大会同意不得变更。
单项禁止记录核对
-/
def check_70e25de10976_26 : Rule :=
  ⟨"职工代表大会依法通过的决议、决定对本单位及其负责人和全体职工具有约束力，非经职工代表大会同意", ["不得变更"]⟩
theorem rule_70e25de10976_26 (e : Evidence) :
    (review check_70e25de10976_26 e = .noneOccurred ↔
      check_70e25de10976_26.prohibitions ≠ [] ∧ e.scope check_70e25de10976_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_70e25de10976_26.prohibitions, e.occurred s = .no) ∧
    (review check_70e25de10976_26 e = .prohibitedSeen ↔
      check_70e25de10976_26.prohibitions ≠ [] ∧ e.scope check_70e25de10976_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_70e25de10976_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_70e25de10976_26 e
example : tests check_70e25de10976_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四条（节选）　职工的劳动权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_64f566872831_4 : Rule :=
  ⟨"职工的劳动权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_64f566872831_4 (e : Evidence) :
    (review check_64f566872831_4 e = .noneOccurred ↔
      check_64f566872831_4.prohibitions ≠ [] ∧ e.scope check_64f566872831_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_64f566872831_4.prohibitions, e.occurred s = .no) ∧
    (review check_64f566872831_4 e = .prohibitedSeen ↔
      check_64f566872831_4.prohibitions ≠ [] ∧ e.scope check_64f566872831_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_64f566872831_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_64f566872831_4 e
example : tests check_64f566872831_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十七条（节选）　文化行政主管部门和非物质文化遗产保护机构的工作人员，从事非物质文化遗产资料收集、整理、研究的人员，以及不直接参与非物质文化遗产传承活动的其他人员，不得认定为代表性传承人。
单项禁止记录核对
-/
def check_f5ea3bef7e3b_17 : Rule :=
  ⟨"文化行政主管部门和非物质文化遗产保护机构的工作人员，从事非物质文化遗产资料收集、整理、研究的人员，以及不直接参与非物质文化遗产传承活动的其他人员，", ["不得认定为代表性传承人"]⟩
theorem rule_f5ea3bef7e3b_17 (e : Evidence) :
    (review check_f5ea3bef7e3b_17 e = .noneOccurred ↔
      check_f5ea3bef7e3b_17.prohibitions ≠ [] ∧ e.scope check_f5ea3bef7e3b_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5ea3bef7e3b_17.prohibitions, e.occurred s = .no) ∧
    (review check_f5ea3bef7e3b_17 e = .prohibitedSeen ↔
      check_f5ea3bef7e3b_17.prohibitions ≠ [] ∧ e.scope check_f5ea3bef7e3b_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5ea3bef7e3b_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_f5ea3bef7e3b_17 e
example : tests check_f5ea3bef7e3b_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
