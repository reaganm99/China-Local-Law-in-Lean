import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十六条（节选）　同一系统的有关部门已对市场主体实施行政检查的，本年度不得对该市场主体的同一事项再次检查。
单项禁止记录核对
-/
def check_d525f3e32ae3_76 : Rule :=
  ⟨"同一系统的有关部门已对市场主体实施行政检查的，本年度", ["不得对该市场主体的同一事项再次检查"]⟩
theorem rule_d525f3e32ae3_76 (e : Evidence) :
    (review check_d525f3e32ae3_76 e = .noneOccurred ↔
      check_d525f3e32ae3_76.prohibitions ≠ [] ∧ e.scope check_d525f3e32ae3_76.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d525f3e32ae3_76.prohibitions, e.occurred s = .no) ∧
    (review check_d525f3e32ae3_76 e = .prohibitedSeen ↔
      check_d525f3e32ae3_76.prohibitions ≠ [] ∧ e.scope check_d525f3e32ae3_76.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d525f3e32ae3_76.prohibitions, e.occurred s = .yes) :=
  outcomes check_d525f3e32ae3_76 e
example : tests check_d525f3e32ae3_76 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第七条（节选）　中小企业及其出资人的财产权和其他合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_579466a734db_7 : Rule :=
  ⟨"中小企业及其出资人的财产权和其他合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_579466a734db_7 (e : Evidence) :
    (review check_579466a734db_7 e = .noneOccurred ↔
      check_579466a734db_7.prohibitions ≠ [] ∧ e.scope check_579466a734db_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_579466a734db_7.prohibitions, e.occurred s = .no) ∧
    (review check_579466a734db_7 e = .prohibitedSeen ↔
      check_579466a734db_7.prohibitions ≠ [] ∧ e.scope check_579466a734db_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_579466a734db_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_579466a734db_7 e
example : tests check_579466a734db_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十二条（节选）　公路建设资金应专款专用，不得挪用。
单项禁止记录核对
-/
def check_847340ced319_12 : Rule :=
  ⟨"公路建设资金应专款专用，", ["不得挪用"]⟩
theorem rule_847340ced319_12 (e : Evidence) :
    (review check_847340ced319_12 e = .noneOccurred ↔
      check_847340ced319_12.prohibitions ≠ [] ∧ e.scope check_847340ced319_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_847340ced319_12.prohibitions, e.occurred s = .no) ∧
    (review check_847340ced319_12 e = .prohibitedSeen ↔
      check_847340ced319_12.prohibitions ≠ [] ∧ e.scope check_847340ced319_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_847340ced319_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_847340ced319_12 e
example : tests check_847340ced319_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十六条（节选）　农村集体经济组织除因借贷款需要开立一般存款账户和因土地补偿费开立专用存款账户外，不得开设其他专用或者临时存款账户，禁止多头开户，不得出租或者出借银行账户。
并列禁止记录核对
-/
def check_dfdb2f762c2a_36 : Rule :=
  ⟨"农村集体经济组织除因借贷款需要开立一般存款账户和因土地补偿费开立专用存款账户外，", ["不得开设其他专用或者临时存款账户", "禁止多头开户", "不得出租或者出借银行账户"]⟩
theorem rule_dfdb2f762c2a_36 (e : Evidence) :
    (review check_dfdb2f762c2a_36 e = .noneOccurred ↔
      check_dfdb2f762c2a_36.prohibitions ≠ [] ∧ e.scope check_dfdb2f762c2a_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dfdb2f762c2a_36.prohibitions, e.occurred s = .no) ∧
    (review check_dfdb2f762c2a_36 e = .prohibitedSeen ↔
      check_dfdb2f762c2a_36.prohibitions ≠ [] ∧ e.scope check_dfdb2f762c2a_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dfdb2f762c2a_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_dfdb2f762c2a_36 e
example : tests check_dfdb2f762c2a_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十二条（节选）　公用企业或者其他依法具有独占地位的经营者，不得限定、强制他人购买其提供的或者其指定的经营者提供的商品，以排挤其他经营者的公平竞争。
单项禁止记录核对
-/
def check_edfff2d48ad5_12 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，", ["不得限定、强制他人购买其提供的或者其指定的经营者提供的商品，以排挤其他经营者的公平竞争"]⟩
theorem rule_edfff2d48ad5_12 (e : Evidence) :
    (review check_edfff2d48ad5_12 e = .noneOccurred ↔
      check_edfff2d48ad5_12.prohibitions ≠ [] ∧ e.scope check_edfff2d48ad5_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_edfff2d48ad5_12.prohibitions, e.occurred s = .no) ∧
    (review check_edfff2d48ad5_12 e = .prohibitedSeen ↔
      check_edfff2d48ad5_12.prohibitions ≠ [] ∧ e.scope check_edfff2d48ad5_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_edfff2d48ad5_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_edfff2d48ad5_12 e
example : tests check_edfff2d48ad5_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第六条（节选）　人大常委会不得以决定决议或者其他任何形式，违规为政府举借债务担保或者变相担保。
单项禁止记录核对
-/
def check_bfd7338bf585_6 : Rule :=
  ⟨"人大常委会", ["不得以决定决议或者其他任何形式，违规为政府举借债务担保或者变相担保"]⟩
theorem rule_bfd7338bf585_6 (e : Evidence) :
    (review check_bfd7338bf585_6 e = .noneOccurred ↔
      check_bfd7338bf585_6.prohibitions ≠ [] ∧ e.scope check_bfd7338bf585_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bfd7338bf585_6.prohibitions, e.occurred s = .no) ∧
    (review check_bfd7338bf585_6 e = .prohibitedSeen ↔
      check_bfd7338bf585_6.prohibitions ≠ [] ∧ e.scope check_bfd7338bf585_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bfd7338bf585_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_bfd7338bf585_6 e
example : tests check_bfd7338bf585_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十七条（节选）　申请变更的内容不符合控制性详细规划的，城乡规划主管部门不得批准。
单项禁止记录核对
-/
def check_2f5df1a2147b_37 : Rule :=
  ⟨"申请变更的内容不符合控制性详细规划的，城乡规划主管部门", ["不得批准"]⟩
theorem rule_2f5df1a2147b_37 (e : Evidence) :
    (review check_2f5df1a2147b_37 e = .noneOccurred ↔
      check_2f5df1a2147b_37.prohibitions ≠ [] ∧ e.scope check_2f5df1a2147b_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2f5df1a2147b_37.prohibitions, e.occurred s = .no) ∧
    (review check_2f5df1a2147b_37 e = .prohibitedSeen ↔
      check_2f5df1a2147b_37.prohibitions ≠ [] ∧ e.scope check_2f5df1a2147b_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2f5df1a2147b_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_2f5df1a2147b_37 e
example : tests check_2f5df1a2147b_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十四条（节选）　设区城市的旧城区内除基础设施、公益性服务设施、绿地外，不得插建建设用地面积三千平方米以下的零星建设项目。
单项禁止记录核对
-/
def check_2f5df1a2147b_44 : Rule :=
  ⟨"设区城市的旧城区内除基础设施、公益性服务设施、绿地外，", ["不得插建建设用地面积三千平方米以下的零星建设项目"]⟩
theorem rule_2f5df1a2147b_44 (e : Evidence) :
    (review check_2f5df1a2147b_44 e = .noneOccurred ↔
      check_2f5df1a2147b_44.prohibitions ≠ [] ∧ e.scope check_2f5df1a2147b_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2f5df1a2147b_44.prohibitions, e.occurred s = .no) ∧
    (review check_2f5df1a2147b_44 e = .prohibitedSeen ↔
      check_2f5df1a2147b_44.prohibitions ≠ [] ∧ e.scope check_2f5df1a2147b_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2f5df1a2147b_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_2f5df1a2147b_44 e
example : tests check_2f5df1a2147b_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十五条（节选）　任何组织或者个人不得利用公益慈善活动传教，不得发放宗教宣传品，不得在救助物资及其包装上印有宗教标识，不得对被救助人或者其亲属附加宗教条件。
并列禁止记录核对
-/
def check_38e54e2cbd06_35 : Rule :=
  ⟨"任何组织或者个人", ["不得利用公益慈善活动传教", "不得发放宗教宣传品", "不得在救助物资及其包装上印有宗教标识", "不得对被救助人或者其亲属附加宗教条件"]⟩
theorem rule_38e54e2cbd06_35 (e : Evidence) :
    (review check_38e54e2cbd06_35 e = .noneOccurred ↔
      check_38e54e2cbd06_35.prohibitions ≠ [] ∧ e.scope check_38e54e2cbd06_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_38e54e2cbd06_35.prohibitions, e.occurred s = .no) ∧
    (review check_38e54e2cbd06_35 e = .prohibitedSeen ↔
      check_38e54e2cbd06_35.prohibitions ≠ [] ∧ e.scope check_38e54e2cbd06_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_38e54e2cbd06_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_38e54e2cbd06_35 e
example : tests check_38e54e2cbd06_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十四条（节选）　各类学校在录取学生时，除国家和省人民政府明确规定的特殊专业外，不得以性别为由拒绝录取女性学生、提高对女性学生的录取标准或者限制女性学生录取的比例。
单项禁止记录核对
-/
def check_2e9ac0e0265f_14 : Rule :=
  ⟨"各类学校在录取学生时，除国家和省人民政府明确规定的特殊专业外，", ["不得以性别为由拒绝录取女性学生、提高对女性学生的录取标准或者限制女性学生录取的比例"]⟩
theorem rule_2e9ac0e0265f_14 (e : Evidence) :
    (review check_2e9ac0e0265f_14 e = .noneOccurred ↔
      check_2e9ac0e0265f_14.prohibitions ≠ [] ∧ e.scope check_2e9ac0e0265f_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2e9ac0e0265f_14.prohibitions, e.occurred s = .no) ∧
    (review check_2e9ac0e0265f_14 e = .prohibitedSeen ↔
      check_2e9ac0e0265f_14.prohibitions ≠ [] ∧ e.scope check_2e9ac0e0265f_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2e9ac0e0265f_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_2e9ac0e0265f_14 e
example : tests check_2e9ac0e0265f_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十七条（节选）　任何行政机关不得为建筑市场主体指定或者变相指定中介服务机构，除法定行政审批中介服务外，不得强制或者变相强制建筑市场主体接受中介服务。
并列禁止记录核对
-/
def check_ad3088d52116_37 : Rule :=
  ⟨"任何行政机关", ["不得为建筑市场主体指定或者变相指定中介服务机构，除法定行政审批中介服务外", "不得强制或者变相强制建筑市场主体接受中介服务"]⟩
theorem rule_ad3088d52116_37 (e : Evidence) :
    (review check_ad3088d52116_37 e = .noneOccurred ↔
      check_ad3088d52116_37.prohibitions ≠ [] ∧ e.scope check_ad3088d52116_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ad3088d52116_37.prohibitions, e.occurred s = .no) ∧
    (review check_ad3088d52116_37 e = .prohibitedSeen ↔
      check_ad3088d52116_37.prohibitions ≠ [] ∧ e.scope check_ad3088d52116_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ad3088d52116_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_ad3088d52116_37 e
example : tests check_ad3088d52116_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三十三条（节选）　勘察、设计文件除依据合同用于约定的建设项目外，任何单位和个人不得剽窃、抄袭，不得擅自出售、转让或者重复使用。
并列禁止记录核对
-/
def check_c2c080fa5a85_33 : Rule :=
  ⟨"勘察、设计文件除依据合同用于约定的建设项目外，任何单位和个人", ["不得剽窃、抄袭", "不得擅自出售、转让或者重复使用"]⟩
theorem rule_c2c080fa5a85_33 (e : Evidence) :
    (review check_c2c080fa5a85_33 e = .noneOccurred ↔
      check_c2c080fa5a85_33.prohibitions ≠ [] ∧ e.scope check_c2c080fa5a85_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c2c080fa5a85_33.prohibitions, e.occurred s = .no) ∧
    (review check_c2c080fa5a85_33 e = .prohibitedSeen ↔
      check_c2c080fa5a85_33.prohibitions ≠ [] ∧ e.scope check_c2c080fa5a85_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c2c080fa5a85_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_c2c080fa5a85_33 e
example : tests check_c2c080fa5a85_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十八条（节选）　学校和教师不得向未成年学生滥收费用、实物，摊销学习资料或者其他物品。
单项禁止记录核对
-/
def check_8e306630cda0_28 : Rule :=
  ⟨"学校和教师", ["不得向未成年学生滥收费用、实物，摊销学习资料或者其他物品"]⟩
theorem rule_8e306630cda0_28 (e : Evidence) :
    (review check_8e306630cda0_28 e = .noneOccurred ↔
      check_8e306630cda0_28.prohibitions ≠ [] ∧ e.scope check_8e306630cda0_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8e306630cda0_28.prohibitions, e.occurred s = .no) ∧
    (review check_8e306630cda0_28 e = .prohibitedSeen ↔
      check_8e306630cda0_28.prohibitions ≠ [] ∧ e.scope check_8e306630cda0_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8e306630cda0_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_8e306630cda0_28 e
example : tests check_8e306630cda0_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十四条（节选）　专门学校的毕业生或者结业生在升学、就业等方面和普通学校未成年学生享有同等权利，任何学校和就业单位不得歧视。
单项禁止记录核对
-/
def check_8e306630cda0_34 : Rule :=
  ⟨"专门学校的毕业生或者结业生在升学、就业等方面和普通学校未成年学生享有同等权利，任何学校和就业单位", ["不得歧视"]⟩
theorem rule_8e306630cda0_34 (e : Evidence) :
    (review check_8e306630cda0_34 e = .noneOccurred ↔
      check_8e306630cda0_34.prohibitions ≠ [] ∧ e.scope check_8e306630cda0_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8e306630cda0_34.prohibitions, e.occurred s = .no) ∧
    (review check_8e306630cda0_34 e = .prohibitedSeen ↔
      check_8e306630cda0_34.prohibitions ≠ [] ∧ e.scope check_8e306630cda0_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8e306630cda0_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_8e306630cda0_34 e
example : tests check_8e306630cda0_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十条（节选）　矿产储量规模适宜由矿山企业开采的矿产资源、国家规定实行保护性开采的特定矿种，个人不得开采。
单项禁止记录核对
-/
def check_0ec45ceee83f_20 : Rule :=
  ⟨"矿产储量规模适宜由矿山企业开采的矿产资源、国家规定实行保护性开采的特定矿种，个人", ["不得开采"]⟩
theorem rule_0ec45ceee83f_20 (e : Evidence) :
    (review check_0ec45ceee83f_20 e = .noneOccurred ↔
      check_0ec45ceee83f_20.prohibitions ≠ [] ∧ e.scope check_0ec45ceee83f_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ec45ceee83f_20.prohibitions, e.occurred s = .no) ∧
    (review check_0ec45ceee83f_20 e = .prohibitedSeen ↔
      check_0ec45ceee83f_20.prohibitions ≠ [] ∧ e.scope check_0ec45ceee83f_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ec45ceee83f_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ec45ceee83f_20 e
example : tests check_0ec45ceee83f_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十九条（节选）　个人取得的采矿权不得转让。
单项禁止记录核对
-/
def check_0ec45ceee83f_29 : Rule :=
  ⟨"个人取得的采矿权", ["不得转让"]⟩
theorem rule_0ec45ceee83f_29 (e : Evidence) :
    (review check_0ec45ceee83f_29 e = .noneOccurred ↔
      check_0ec45ceee83f_29.prohibitions ≠ [] ∧ e.scope check_0ec45ceee83f_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ec45ceee83f_29.prohibitions, e.occurred s = .no) ∧
    (review check_0ec45ceee83f_29 e = .prohibitedSeen ↔
      check_0ec45ceee83f_29.prohibitions ≠ [] ∧ e.scope check_0ec45ceee83f_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ec45ceee83f_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ec45ceee83f_29 e
example : tests check_0ec45ceee83f_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第五条（节选）　任何组织和个人不得以科普为名传播不健康、不文明的行为方式、进行其他有损社会公共利益的活动，不得将违背科学原则和科学精神的主张和观点，作为科普知识传播和推广。
并列禁止记录核对
-/
def check_5fb3084b58f7_5 : Rule :=
  ⟨"任何组织和个人", ["不得以科普为名传播不健康、不文明的行为方式、进行其他有损社会公共利益的活动", "不得将违背科学原则和科学精神的主张和观点，作为科普知识传播和推广"]⟩
theorem rule_5fb3084b58f7_5 (e : Evidence) :
    (review check_5fb3084b58f7_5 e = .noneOccurred ↔
      check_5fb3084b58f7_5.prohibitions ≠ [] ∧ e.scope check_5fb3084b58f7_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5fb3084b58f7_5.prohibitions, e.occurred s = .no) ∧
    (review check_5fb3084b58f7_5 e = .prohibitedSeen ↔
      check_5fb3084b58f7_5.prohibitions ≠ [] ∧ e.scope check_5fb3084b58f7_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5fb3084b58f7_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_5fb3084b58f7_5 e
example : tests check_5fb3084b58f7_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十一条（节选）　航道养护单位疏浚航道的砂石，未经航务管理机构批准任何单位或者个人不得动用。
单项禁止记录核对
-/
def check_05babb19b552_21 : Rule :=
  ⟨"航道养护单位疏浚航道的砂石，未经航务管理机构批准任何单位或者个人", ["不得动用"]⟩
theorem rule_05babb19b552_21 (e : Evidence) :
    (review check_05babb19b552_21 e = .noneOccurred ↔
      check_05babb19b552_21.prohibitions ≠ [] ∧ e.scope check_05babb19b552_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_05babb19b552_21.prohibitions, e.occurred s = .no) ∧
    (review check_05babb19b552_21 e = .prohibitedSeen ↔
      check_05babb19b552_21.prohibitions ≠ [] ∧ e.scope check_05babb19b552_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_05babb19b552_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_05babb19b552_21 e
example : tests check_05babb19b552_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十条（节选）　任何组织或者个人未经有关主管部门批准不得在陆地国界附近修建永久性建筑物。
单项禁止记录核对
-/
def check_745591c921d2_10 : Rule :=
  ⟨"任何组织或者个人未经有关主管部门批准", ["不得在陆地国界附近修建永久性建筑物"]⟩
theorem rule_745591c921d2_10 (e : Evidence) :
    (review check_745591c921d2_10 e = .noneOccurred ↔
      check_745591c921d2_10.prohibitions ≠ [] ∧ e.scope check_745591c921d2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_745591c921d2_10.prohibitions, e.occurred s = .no) ∧
    (review check_745591c921d2_10 e = .prohibitedSeen ↔
      check_745591c921d2_10.prohibitions ≠ [] ∧ e.scope check_745591c921d2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_745591c921d2_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_745591c921d2_10 e
example : tests check_745591c921d2_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第八十八条（节选）　食品摊贩禁止从事本条例第八十条规定的经营行为。
单项禁止记录核对
-/
def check_0060519ef94d_88 : Rule :=
  ⟨"食品摊贩", ["禁止从事本条例第八十条规定的经营行为"]⟩
theorem rule_0060519ef94d_88 (e : Evidence) :
    (review check_0060519ef94d_88 e = .noneOccurred ↔
      check_0060519ef94d_88.prohibitions ≠ [] ∧ e.scope check_0060519ef94d_88.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0060519ef94d_88.prohibitions, e.occurred s = .no) ∧
    (review check_0060519ef94d_88 e = .prohibitedSeen ↔
      check_0060519ef94d_88.prohibitions ≠ [] ∧ e.scope check_0060519ef94d_88.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0060519ef94d_88.prohibitions, e.occurred s = .yes) :=
  outcomes check_0060519ef94d_88 e
example : tests check_0060519ef94d_88 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
