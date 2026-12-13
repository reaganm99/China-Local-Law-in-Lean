import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十四条（节选）　外观设计专利权被授予后，任何单位或者个人未经专利权人许可，不得以生产经营为目的制造、许诺销售、销售、进口其外观设计专利产品。
单项禁止记录核对
-/
def check_7c9c807c1a6a_24 : Rule :=
  ⟨"外观设计专利权被授予后，任何单位或者个人未经专利权人许可，", ["不得以生产经营为目的制造、许诺销售、销售、进口其外观设计专利产品"]⟩
theorem rule_7c9c807c1a6a_24 (e : Evidence) :
    (review check_7c9c807c1a6a_24 e = .noneOccurred ↔
      check_7c9c807c1a6a_24.prohibitions ≠ [] ∧ e.scope check_7c9c807c1a6a_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c9c807c1a6a_24.prohibitions, e.occurred s = .no) ∧
    (review check_7c9c807c1a6a_24 e = .prohibitedSeen ↔
      check_7c9c807c1a6a_24.prohibitions ≠ [] ∧ e.scope check_7c9c807c1a6a_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c9c807c1a6a_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_7c9c807c1a6a_24 e
example : tests check_7c9c807c1a6a_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三十条（节选）　招标人在招标文件中不得对中小微企业实行差别待遇或者歧视待遇，不得以不合理条件限制或者排斥中小微企业。
并列禁止记录核对
-/
def check_5c94361fb9ef_30 : Rule :=
  ⟨"招标人在招标文件中", ["不得对中小微企业实行差别待遇或者歧视待遇", "不得以不合理条件限制或者排斥中小微企业"]⟩
theorem rule_5c94361fb9ef_30 (e : Evidence) :
    (review check_5c94361fb9ef_30 e = .noneOccurred ↔
      check_5c94361fb9ef_30.prohibitions ≠ [] ∧ e.scope check_5c94361fb9ef_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5c94361fb9ef_30.prohibitions, e.occurred s = .no) ∧
    (review check_5c94361fb9ef_30 e = .prohibitedSeen ↔
      check_5c94361fb9ef_30.prohibitions ≠ [] ∧ e.scope check_5c94361fb9ef_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5c94361fb9ef_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_5c94361fb9ef_30 e
example : tests check_5c94361fb9ef_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十九条（节选）　对高新技术产业项目，除国家规定的收费项目外，禁止收取其他行政事业性费用。
单项禁止记录核对
-/
def check_5e5278600723_19 : Rule :=
  ⟨"对高新技术产业项目，除国家规定的收费项目外，", ["禁止收取其他行政事业性费用"]⟩
theorem rule_5e5278600723_19 (e : Evidence) :
    (review check_5e5278600723_19 e = .noneOccurred ↔
      check_5e5278600723_19.prohibitions ≠ [] ∧ e.scope check_5e5278600723_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5e5278600723_19.prohibitions, e.occurred s = .no) ∧
    (review check_5e5278600723_19 e = .prohibitedSeen ↔
      check_5e5278600723_19.prohibitions ≠ [] ∧ e.scope check_5e5278600723_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5e5278600723_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_5e5278600723_19 e
example : tests check_5e5278600723_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十八条（节选）　任何组织和个人不得以任何方式诋毁、贬损其荣誉，不得侮辱、诽谤其名誉，不得故意毁损、玷污其荣誉标识。
并列禁止记录核对
-/
def check_8de74ae6bae2_18 : Rule :=
  ⟨"任何组织和个人", ["不得以任何方式诋毁、贬损其荣誉", "不得侮辱、诽谤其名誉", "不得故意毁损、玷污其荣誉标识"]⟩
theorem rule_8de74ae6bae2_18 (e : Evidence) :
    (review check_8de74ae6bae2_18 e = .noneOccurred ↔
      check_8de74ae6bae2_18.prohibitions ≠ [] ∧ e.scope check_8de74ae6bae2_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8de74ae6bae2_18.prohibitions, e.occurred s = .no) ∧
    (review check_8de74ae6bae2_18 e = .prohibitedSeen ↔
      check_8de74ae6bae2_18.prohibitions ≠ [] ∧ e.scope check_8de74ae6bae2_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8de74ae6bae2_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_8de74ae6bae2_18 e
example : tests check_8de74ae6bae2_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第七条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，或者使用与知名商品近似的名称、包装、装潢，制造使购买者误认为是该知名商品的商品。
单项禁止记录核对
-/
def check_3f887d66067d_7 : Rule :=
  ⟨"经营者", ["不得擅自使用知名商品特有的名称、包装、装潢，或者使用与知名商品近似的名称、包装、装潢，制造使购买者误认为是该知名商品的商品"]⟩
theorem rule_3f887d66067d_7 (e : Evidence) :
    (review check_3f887d66067d_7 e = .noneOccurred ↔
      check_3f887d66067d_7.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f887d66067d_7.prohibitions, e.occurred s = .no) ∧
    (review check_3f887d66067d_7 e = .prohibitedSeen ↔
      check_3f887d66067d_7.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f887d66067d_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f887d66067d_7 e
example : tests check_3f887d66067d_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十三条（节选）　广告的经营者不得在明知或者应知的情况下，代理、设计、制作、发布虚假或引人误解的广告。
单项禁止记录核对
-/
def check_3f887d66067d_13 : Rule :=
  ⟨"广告的经营者", ["不得在明知或者应知的情况下，代理、设计、制作、发布虚假或引人误解的广告"]⟩
theorem rule_3f887d66067d_13 (e : Evidence) :
    (review check_3f887d66067d_13 e = .noneOccurred ↔
      check_3f887d66067d_13.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f887d66067d_13.prohibitions, e.occurred s = .no) ∧
    (review check_3f887d66067d_13 e = .prohibitedSeen ↔
      check_3f887d66067d_13.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f887d66067d_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f887d66067d_13 e
example : tests check_3f887d66067d_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十二条（节选）　投标者不得串通投标，抬高标价或者压低标价。
单项禁止记录核对
-/
def check_3f887d66067d_22 : Rule :=
  ⟨"投标者", ["不得串通投标，抬高标价或者压低标价"]⟩
theorem rule_3f887d66067d_22 (e : Evidence) :
    (review check_3f887d66067d_22 e = .noneOccurred ↔
      check_3f887d66067d_22.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f887d66067d_22.prohibitions, e.occurred s = .no) ∧
    (review check_3f887d66067d_22 e = .prohibitedSeen ↔
      check_3f887d66067d_22.prohibitions ≠ [] ∧ e.scope check_3f887d66067d_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f887d66067d_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f887d66067d_22 e
example : tests check_3f887d66067d_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十八条（节选）　重新鉴定不得由原鉴定人进行。
单项禁止记录核对
-/
def check_d3a4547c00b5_28 : Rule :=
  ⟨"重新鉴定", ["不得由原鉴定人进行"]⟩
theorem rule_d3a4547c00b5_28 (e : Evidence) :
    (review check_d3a4547c00b5_28 e = .noneOccurred ↔
      check_d3a4547c00b5_28.prohibitions ≠ [] ∧ e.scope check_d3a4547c00b5_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d3a4547c00b5_28.prohibitions, e.occurred s = .no) ∧
    (review check_d3a4547c00b5_28 e = .prohibitedSeen ↔
      check_d3a4547c00b5_28.prohibitions ≠ [] ∧ e.scope check_d3a4547c00b5_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d3a4547c00b5_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_d3a4547c00b5_28 e
example : tests check_d3a4547c00b5_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_dfa23be1148e_7 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_dfa23be1148e_7 (e : Evidence) :
    (review check_dfa23be1148e_7 e = .noneOccurred ↔
      check_dfa23be1148e_7.prohibitions ≠ [] ∧ e.scope check_dfa23be1148e_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dfa23be1148e_7.prohibitions, e.occurred s = .no) ∧
    (review check_dfa23be1148e_7 e = .prohibitedSeen ↔
      check_dfa23be1148e_7.prohibitions ≠ [] ∧ e.scope check_dfa23be1148e_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dfa23be1148e_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_dfa23be1148e_7 e
example : tests check_dfa23be1148e_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二条（节选）　公民的民族成份依照国家有关规定确认，未经县级以上人民政府民族工作部门审批，任何单位和个人不得擅自更改。
单项禁止记录核对
-/
def check_07f843d22685_2 : Rule :=
  ⟨"公民的民族成份依照国家有关规定确认，未经县级以上人民政府民族工作部门审批，任何单位和个人", ["不得擅自更改"]⟩
theorem rule_07f843d22685_2 (e : Evidence) :
    (review check_07f843d22685_2 e = .noneOccurred ↔
      check_07f843d22685_2.prohibitions ≠ [] ∧ e.scope check_07f843d22685_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_07f843d22685_2.prohibitions, e.occurred s = .no) ∧
    (review check_07f843d22685_2 e = .prohibitedSeen ↔
      check_07f843d22685_2.prohibitions ≠ [] ∧ e.scope check_07f843d22685_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_07f843d22685_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_07f843d22685_2 e
example : tests check_07f843d22685_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十一条（节选）　在招工、招生、征兵以及招收其他各类工作人员时，除不适合少数民族的工种和岗位外，不得以少数民族生活习惯不同为理由，拒绝招收或录用少数民族公民。
单项禁止记录核对
-/
def check_07f843d22685_41 : Rule :=
  ⟨"在招工、招生、征兵以及招收其他各类工作人员时，除不适合少数民族的工种和岗位外，", ["不得以少数民族生活习惯不同为理由，拒绝招收或录用少数民族公民"]⟩
theorem rule_07f843d22685_41 (e : Evidence) :
    (review check_07f843d22685_41 e = .noneOccurred ↔
      check_07f843d22685_41.prohibitions ≠ [] ∧ e.scope check_07f843d22685_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_07f843d22685_41.prohibitions, e.occurred s = .no) ∧
    (review check_07f843d22685_41 e = .prohibitedSeen ↔
      check_07f843d22685_41.prohibitions ≠ [] ∧ e.scope check_07f843d22685_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_07f843d22685_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_07f843d22685_41 e
example : tests check_07f843d22685_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四条（节选）　任何组织和个人不得以职工户籍、就业期限、就业形式等为由，或者用解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠、限制职工依法参加和组织工会。
单项禁止记录核对
-/
def check_7ed7c9915be5_4 : Rule :=
  ⟨"任何组织和个人", ["不得以职工户籍、就业期限、就业形式等为由，或者用解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠、限制职工依法参加和组织工会"]⟩
theorem rule_7ed7c9915be5_4 (e : Evidence) :
    (review check_7ed7c9915be5_4 e = .noneOccurred ↔
      check_7ed7c9915be5_4.prohibitions ≠ [] ∧ e.scope check_7ed7c9915be5_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ed7c9915be5_4.prohibitions, e.occurred s = .no) ∧
    (review check_7ed7c9915be5_4 e = .prohibitedSeen ↔
      check_7ed7c9915be5_4.prohibitions ≠ [] ∧ e.scope check_7ed7c9915be5_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ed7c9915be5_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_7ed7c9915be5_4 e
example : tests check_7ed7c9915be5_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二十四条（节选）　社会保险行政部门受理工伤认定申请，不得向申请人收取任何费用。
单项禁止记录核对
-/
def check_8c347c7af640_24 : Rule :=
  ⟨"社会保险行政部门受理工伤认定申请，", ["不得向申请人收取任何费用"]⟩
theorem rule_8c347c7af640_24 (e : Evidence) :
    (review check_8c347c7af640_24 e = .noneOccurred ↔
      check_8c347c7af640_24.prohibitions ≠ [] ∧ e.scope check_8c347c7af640_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8c347c7af640_24.prohibitions, e.occurred s = .no) ∧
    (review check_8c347c7af640_24 e = .prohibitedSeen ↔
      check_8c347c7af640_24.prohibitions ≠ [] ∧ e.scope check_8c347c7af640_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8c347c7af640_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_8c347c7af640_24 e
example : tests check_8c347c7af640_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十五条（节选）　广播电台、电视台、有线广播电视站不得转让、出租频率、频道和播出时段，不得擅自变更台名、台标。
并列禁止记录核对
-/
def check_ea0cb3dc4372_15 : Rule :=
  ⟨"广播电台、电视台、有线广播电视站", ["不得转让、出租频率、频道和播出时段", "不得擅自变更台名、台标"]⟩
theorem rule_ea0cb3dc4372_15 (e : Evidence) :
    (review check_ea0cb3dc4372_15 e = .noneOccurred ↔
      check_ea0cb3dc4372_15.prohibitions ≠ [] ∧ e.scope check_ea0cb3dc4372_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ea0cb3dc4372_15.prohibitions, e.occurred s = .no) ∧
    (review check_ea0cb3dc4372_15 e = .prohibitedSeen ↔
      check_ea0cb3dc4372_15.prohibitions ≠ [] ∧ e.scope check_ea0cb3dc4372_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ea0cb3dc4372_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_ea0cb3dc4372_15 e
example : tests check_ea0cb3dc4372_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十七条（节选）　电视台不得播放未取得《广播电视节目制作经营许可证》、《电视剧制作许可证》的电视节目。
单项禁止记录核对
-/
def check_ea0cb3dc4372_37 : Rule :=
  ⟨"电视台", ["不得播放未取得《广播电视节目制作经营许可证》、《电视剧制作许可证》的电视节目"]⟩
theorem rule_ea0cb3dc4372_37 (e : Evidence) :
    (review check_ea0cb3dc4372_37 e = .noneOccurred ↔
      check_ea0cb3dc4372_37.prohibitions ≠ [] ∧ e.scope check_ea0cb3dc4372_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ea0cb3dc4372_37.prohibitions, e.occurred s = .no) ∧
    (review check_ea0cb3dc4372_37 e = .prohibitedSeen ↔
      check_ea0cb3dc4372_37.prohibitions ≠ [] ∧ e.scope check_ea0cb3dc4372_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ea0cb3dc4372_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_ea0cb3dc4372_37 e
example : tests check_ea0cb3dc4372_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十五条（节选）　监理单位不得与建设单位或者施工单位串通，弄虚作假，降低工程质量。
单项禁止记录核对
-/
def check_904001405ac8_35 : Rule :=
  ⟨"监理单位", ["不得与建设单位或者施工单位串通，弄虚作假，降低工程质量"]⟩
theorem rule_904001405ac8_35 (e : Evidence) :
    (review check_904001405ac8_35 e = .noneOccurred ↔
      check_904001405ac8_35.prohibitions ≠ [] ∧ e.scope check_904001405ac8_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_904001405ac8_35.prohibitions, e.occurred s = .no) ∧
    (review check_904001405ac8_35 e = .prohibitedSeen ↔
      check_904001405ac8_35.prohibitions ≠ [] ∧ e.scope check_904001405ac8_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_904001405ac8_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_904001405ac8_35 e
example : tests check_904001405ac8_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十八条（节选）　缴入财政汇缴结算账户的政府非税收入及产生的利息收入由财政部门或者征收单位按照规定解缴国库或者财政专户，财政专户内应缴国库的政府非税收入及产生的利息收入由财政部门按照规定解缴国库，不得拖延和滞留。
单项禁止记录核对
-/
def check_f9862573d194_18 : Rule :=
  ⟨"缴入财政汇缴结算账户的政府非税收入及产生的利息收入由财政部门或者征收单位按照规定解缴国库或者财政专户，财政专户内应缴国库的政府非税收入及产生的利息收入由财政部门按照规定解缴国库，", ["不得拖延和滞留"]⟩
theorem rule_f9862573d194_18 (e : Evidence) :
    (review check_f9862573d194_18 e = .noneOccurred ↔
      check_f9862573d194_18.prohibitions ≠ [] ∧ e.scope check_f9862573d194_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f9862573d194_18.prohibitions, e.occurred s = .no) ∧
    (review check_f9862573d194_18 e = .prohibitedSeen ↔
      check_f9862573d194_18.prohibitions ≠ [] ∧ e.scope check_f9862573d194_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f9862573d194_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_f9862573d194_18 e
example : tests check_f9862573d194_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十二条（节选）　在潞简王墓建设控制地带内禁止安排大、中型建设项目。
单项禁止记录核对
-/
def check_380f58847a3a_12 : Rule :=
  ⟨"在潞简王墓建设控制地带内", ["禁止安排大、中型建设项目"]⟩
theorem rule_380f58847a3a_12 (e : Evidence) :
    (review check_380f58847a3a_12 e = .noneOccurred ↔
      check_380f58847a3a_12.prohibitions ≠ [] ∧ e.scope check_380f58847a3a_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_380f58847a3a_12.prohibitions, e.occurred s = .no) ∧
    (review check_380f58847a3a_12 e = .prohibitedSeen ↔
      check_380f58847a3a_12.prohibitions ≠ [] ∧ e.scope check_380f58847a3a_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_380f58847a3a_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_380f58847a3a_12 e
example : tests check_380f58847a3a_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六十四条（节选）　旅游者在旅游活动中的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_3a12a0ee0679_64 : Rule :=
  ⟨"旅游者在旅游活动中的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_3a12a0ee0679_64 (e : Evidence) :
    (review check_3a12a0ee0679_64 e = .noneOccurred ↔
      check_3a12a0ee0679_64.prohibitions ≠ [] ∧ e.scope check_3a12a0ee0679_64.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3a12a0ee0679_64.prohibitions, e.occurred s = .no) ∧
    (review check_3a12a0ee0679_64 e = .prohibitedSeen ↔
      check_3a12a0ee0679_64.prohibitions ≠ [] ∧ e.scope check_3a12a0ee0679_64.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3a12a0ee0679_64.prohibitions, e.occurred s = .yes) :=
  outcomes check_3a12a0ee0679_64 e
example : tests check_3a12a0ee0679_64 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十四条（节选）　本省行政区域内，禁止生产粘土砖。
单项禁止记录核对
-/
def check_9e22f5844bb1_24 : Rule :=
  ⟨"本省行政区域内，", ["禁止生产粘土砖"]⟩
theorem rule_9e22f5844bb1_24 (e : Evidence) :
    (review check_9e22f5844bb1_24 e = .noneOccurred ↔
      check_9e22f5844bb1_24.prohibitions ≠ [] ∧ e.scope check_9e22f5844bb1_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9e22f5844bb1_24.prohibitions, e.occurred s = .no) ∧
    (review check_9e22f5844bb1_24 e = .prohibitedSeen ↔
      check_9e22f5844bb1_24.prohibitions ≠ [] ∧ e.scope check_9e22f5844bb1_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9e22f5844bb1_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_9e22f5844bb1_24 e
example : tests check_9e22f5844bb1_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十七条（节选）　赡养人不得以放弃继承权、老年人离婚或者再婚以及其他理由，拒绝履行赡养义务。
单项禁止记录核对
-/
def check_74d5716a033c_17 : Rule :=
  ⟨"赡养人", ["不得以放弃继承权、老年人离婚或者再婚以及其他理由，拒绝履行赡养义务"]⟩
theorem rule_74d5716a033c_17 (e : Evidence) :
    (review check_74d5716a033c_17 e = .noneOccurred ↔
      check_74d5716a033c_17.prohibitions ≠ [] ∧ e.scope check_74d5716a033c_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_74d5716a033c_17.prohibitions, e.occurred s = .no) ∧
    (review check_74d5716a033c_17 e = .prohibitedSeen ↔
      check_74d5716a033c_17.prohibitions ≠ [] ∧ e.scope check_74d5716a033c_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_74d5716a033c_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_74d5716a033c_17 e
example : tests check_74d5716a033c_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十九条（节选）　运行十年以上的营运客车或者行驶八十万公里以上的大型客车、行驶五十万公里以上的中型客车，不得从事单程八百公里以上的包车客运。
单项禁止记录核对
-/
def check_aaf8dcfed04b_19 : Rule :=
  ⟨"运行十年以上的营运客车或者行驶八十万公里以上的大型客车、行驶五十万公里以上的中型客车，", ["不得从事单程八百公里以上的包车客运"]⟩
theorem rule_aaf8dcfed04b_19 (e : Evidence) :
    (review check_aaf8dcfed04b_19 e = .noneOccurred ↔
      check_aaf8dcfed04b_19.prohibitions ≠ [] ∧ e.scope check_aaf8dcfed04b_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aaf8dcfed04b_19.prohibitions, e.occurred s = .no) ∧
    (review check_aaf8dcfed04b_19 e = .prohibitedSeen ↔
      check_aaf8dcfed04b_19.prohibitions ≠ [] ∧ e.scope check_aaf8dcfed04b_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aaf8dcfed04b_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_aaf8dcfed04b_19 e
example : tests check_aaf8dcfed04b_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十三条（节选）　寄件人拒绝提供身份信息或者提供身份信息不实的，不得收寄。
单项禁止记录核对
-/
def check_4bce119aadf3_33 : Rule :=
  ⟨"寄件人拒绝提供身份信息或者提供身份信息不实的，", ["不得收寄"]⟩
theorem rule_4bce119aadf3_33 (e : Evidence) :
    (review check_4bce119aadf3_33 e = .noneOccurred ↔
      check_4bce119aadf3_33.prohibitions ≠ [] ∧ e.scope check_4bce119aadf3_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4bce119aadf3_33.prohibitions, e.occurred s = .no) ∧
    (review check_4bce119aadf3_33 e = .prohibitedSeen ↔
      check_4bce119aadf3_33.prohibitions ≠ [] ∧ e.scope check_4bce119aadf3_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4bce119aadf3_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_4bce119aadf3_33 e
example : tests check_4bce119aadf3_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十三条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、建窑、葬坟、取土、违章垦植、堆放物料、开采地下资源、进行考古发掘。
单项禁止记录核对
-/
def check_af5bc69ebd3e_33 : Rule :=
  ⟨"在堤防和护堤地，", ["禁止建房、放牧、开渠、打井、挖窖、建窑、葬坟、取土、违章垦植、堆放物料、开采地下资源、进行考古发掘"]⟩
theorem rule_af5bc69ebd3e_33 (e : Evidence) :
    (review check_af5bc69ebd3e_33 e = .noneOccurred ↔
      check_af5bc69ebd3e_33.prohibitions ≠ [] ∧ e.scope check_af5bc69ebd3e_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af5bc69ebd3e_33.prohibitions, e.occurred s = .no) ∧
    (review check_af5bc69ebd3e_33 e = .prohibitedSeen ↔
      check_af5bc69ebd3e_33.prohibitions ≠ [] ∧ e.scope check_af5bc69ebd3e_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af5bc69ebd3e_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_af5bc69ebd3e_33 e
example : tests check_af5bc69ebd3e_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
