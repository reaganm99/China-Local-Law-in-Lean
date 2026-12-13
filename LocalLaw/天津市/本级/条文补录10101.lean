import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十七条（节选）　市人大常委会通过人事任免案以前，有关机关不得通知拟任免人员到任或者离职，不得以拟任职务执行公务。
并列禁止记录核对
-/
def check_989fe93b7488_27 : Rule :=
  ⟨"市人大常委会通过人事任免案以前，有关机关", ["不得通知拟任免人员到任或者离职", "不得以拟任职务执行公务"]⟩
theorem rule_989fe93b7488_27 (e : Evidence) :
    (review check_989fe93b7488_27 e = .noneOccurred ↔
      check_989fe93b7488_27.prohibitions ≠ [] ∧ e.scope check_989fe93b7488_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_989fe93b7488_27.prohibitions, e.occurred s = .no) ∧
    (review check_989fe93b7488_27 e = .prohibitedSeen ↔
      check_989fe93b7488_27.prohibitions ≠ [] ∧ e.scope check_989fe93b7488_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_989fe93b7488_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_989fe93b7488_27 e
example : tests check_989fe93b7488_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四十四条（节选）　物业管理服务企业和其他物业管理人除维修和维护电力设施需要停电外，不得以任何理由拉闸断电。
单项禁止记录核对
-/
def check_1932c9dd51bc_44 : Rule :=
  ⟨"物业管理服务企业和其他物业管理人除维修和维护电力设施需要停电外，", ["不得以任何理由拉闸断电"]⟩
theorem rule_1932c9dd51bc_44 (e : Evidence) :
    (review check_1932c9dd51bc_44 e = .noneOccurred ↔
      check_1932c9dd51bc_44.prohibitions ≠ [] ∧ e.scope check_1932c9dd51bc_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1932c9dd51bc_44.prohibitions, e.occurred s = .no) ∧
    (review check_1932c9dd51bc_44 e = .prohibitedSeen ↔
      check_1932c9dd51bc_44.prohibitions ≠ [] ∧ e.scope check_1932c9dd51bc_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1932c9dd51bc_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_1932c9dd51bc_44 e
example : tests check_1932c9dd51bc_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第八条（节选）　华侨在本市依法申请成立的社会组织，依照法律、法规和章程开展活动，合法财产受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_afcb3a1cbe7d_8 : Rule :=
  ⟨"华侨在本市依法申请成立的社会组织，依照法律、法规和章程开展活动，合法财产受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_afcb3a1cbe7d_8 (e : Evidence) :
    (review check_afcb3a1cbe7d_8 e = .noneOccurred ↔
      check_afcb3a1cbe7d_8.prohibitions ≠ [] ∧ e.scope check_afcb3a1cbe7d_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_afcb3a1cbe7d_8.prohibitions, e.occurred s = .no) ∧
    (review check_afcb3a1cbe7d_8 e = .prohibitedSeen ↔
      check_afcb3a1cbe7d_8.prohibitions ≠ [] ∧ e.scope check_afcb3a1cbe7d_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_afcb3a1cbe7d_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_afcb3a1cbe7d_8 e
example : tests check_afcb3a1cbe7d_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十三条（节选）　在高污染燃料禁燃区内，新建、改建、扩建项目禁止使用煤和重油、渣油、石油焦等高污染燃料。
单项禁止记录核对
-/
def check_9a0d228dba15_33 : Rule :=
  ⟨"在高污染燃料禁燃区内，新建、改建、扩建项目", ["禁止使用煤和重油、渣油、石油焦等高污染燃料"]⟩
theorem rule_9a0d228dba15_33 (e : Evidence) :
    (review check_9a0d228dba15_33 e = .noneOccurred ↔
      check_9a0d228dba15_33.prohibitions ≠ [] ∧ e.scope check_9a0d228dba15_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a0d228dba15_33.prohibitions, e.occurred s = .no) ∧
    (review check_9a0d228dba15_33 e = .prohibitedSeen ↔
      check_9a0d228dba15_33.prohibitions ≠ [] ∧ e.scope check_9a0d228dba15_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a0d228dba15_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_9a0d228dba15_33 e
example : tests check_9a0d228dba15_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二条（节选）　本市采取必要措施，促进男女平等，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单项禁止记录核对
-/
def check_a245b9d067f2_2 : Rule :=
  ⟨"本市采取必要措施，促进男女平等，消除对妇女一切形式的歧视，", ["禁止排斥、限制妇女依法享有和行使各项权益"]⟩
theorem rule_a245b9d067f2_2 (e : Evidence) :
    (review check_a245b9d067f2_2 e = .noneOccurred ↔
      check_a245b9d067f2_2.prohibitions ≠ [] ∧ e.scope check_a245b9d067f2_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a245b9d067f2_2.prohibitions, e.occurred s = .no) ∧
    (review check_a245b9d067f2_2 e = .prohibitedSeen ↔
      check_a245b9d067f2_2.prohibitions ≠ [] ∧ e.scope check_a245b9d067f2_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a245b9d067f2_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_a245b9d067f2_2 e
example : tests check_a245b9d067f2_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十条（节选）　宗教团体、宗教院校、宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，不得转让、抵押或者作为实物投资。
单项禁止记录核对
-/
def check_8b3b780d39d7_50 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，", ["不得转让、抵押或者作为实物投资"]⟩
theorem rule_8b3b780d39d7_50 (e : Evidence) :
    (review check_8b3b780d39d7_50 e = .noneOccurred ↔
      check_8b3b780d39d7_50.prohibitions ≠ [] ∧ e.scope check_8b3b780d39d7_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b3b780d39d7_50.prohibitions, e.occurred s = .no) ∧
    (review check_8b3b780d39d7_50 e = .prohibitedSeen ↔
      check_8b3b780d39d7_50.prohibitions ≠ [] ∧ e.scope check_8b3b780d39d7_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b3b780d39d7_50.prohibitions, e.occurred s = .yes) :=
  outcomes check_8b3b780d39d7_50 e
example : tests check_8b3b780d39d7_50 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十五条（节选）　外国人在本市进行宗教活动，不得成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校，不得在中国公民中发展教徒、委任宗教教职人员，不得制作或者销售宗教用品、散发宗教宣传品和进行其他传教活动。
并列禁止记录核对
-/
def check_8b3b780d39d7_55 : Rule :=
  ⟨"外国人在本市进行宗教活动，", ["不得成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校", "不得在中国公民中发展教徒、委任宗教教职人员", "不得制作或者销售宗教用品、散发宗教宣传品和进行其他传教活动"]⟩
theorem rule_8b3b780d39d7_55 (e : Evidence) :
    (review check_8b3b780d39d7_55 e = .noneOccurred ↔
      check_8b3b780d39d7_55.prohibitions ≠ [] ∧ e.scope check_8b3b780d39d7_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b3b780d39d7_55.prohibitions, e.occurred s = .no) ∧
    (review check_8b3b780d39d7_55 e = .prohibitedSeen ↔
      check_8b3b780d39d7_55.prohibitions ≠ [] ∧ e.scope check_8b3b780d39d7_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b3b780d39d7_55.prohibitions, e.occurred s = .yes) :=
  outcomes check_8b3b780d39d7_55 e
example : tests check_8b3b780d39d7_55 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第八条（节选）　经营者不得擅自使用他人企业名称或者姓名以及代表他人企业名称或者姓名的文字、代号、标记、数字、图形等，引人误认为是他人企业的商品。
单项禁止记录核对
-/
def check_c0eb69eaf61a_8 : Rule :=
  ⟨"经营者", ["不得擅自使用他人企业名称或者姓名以及代表他人企业名称或者姓名的文字、代号、标记、数字、图形等，引人误认为是他人企业的商品"]⟩
theorem rule_c0eb69eaf61a_8 (e : Evidence) :
    (review check_c0eb69eaf61a_8 e = .noneOccurred ↔
      check_c0eb69eaf61a_8.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0eb69eaf61a_8.prohibitions, e.occurred s = .no) ∧
    (review check_c0eb69eaf61a_8 e = .prohibitedSeen ↔
      check_c0eb69eaf61a_8.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0eb69eaf61a_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_c0eb69eaf61a_8 e
example : tests check_c0eb69eaf61a_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十条（节选）　经营者不得擅自使用他人的知名商品特有的名称、包装、装潢，不得使用与知名商品近似的名称、包装、装潢，造成和他人的知名商品相混淆，使购买者误认为是该知名商品。
并列禁止记录核对
-/
def check_c0eb69eaf61a_10 : Rule :=
  ⟨"经营者", ["不得擅自使用他人的知名商品特有的名称、包装、装潢", "不得使用与知名商品近似的名称、包装、装潢，造成和他人的知名商品相混淆，使购买者误认为是该知名商品"]⟩
theorem rule_c0eb69eaf61a_10 (e : Evidence) :
    (review check_c0eb69eaf61a_10 e = .noneOccurred ↔
      check_c0eb69eaf61a_10.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0eb69eaf61a_10.prohibitions, e.occurred s = .no) ∧
    (review check_c0eb69eaf61a_10 e = .prohibitedSeen ↔
      check_c0eb69eaf61a_10.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0eb69eaf61a_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_c0eb69eaf61a_10 e
example : tests check_c0eb69eaf61a_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十三条（节选）　经营者不得以赠送财物、报销各种费用或者提供旅游等方式推销商品，不得在帐外暗中以宣传费、劳务费等名义给予购买商品的单位和个人回扣。
并列禁止记录核对
-/
def check_c0eb69eaf61a_13 : Rule :=
  ⟨"经营者", ["不得以赠送财物、报销各种费用或者提供旅游等方式推销商品", "不得在帐外暗中以宣传费、劳务费等名义给予购买商品的单位和个人回扣"]⟩
theorem rule_c0eb69eaf61a_13 (e : Evidence) :
    (review check_c0eb69eaf61a_13 e = .noneOccurred ↔
      check_c0eb69eaf61a_13.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0eb69eaf61a_13.prohibitions, e.occurred s = .no) ∧
    (review check_c0eb69eaf61a_13 e = .prohibitedSeen ↔
      check_c0eb69eaf61a_13.prohibitions ≠ [] ∧ e.scope check_c0eb69eaf61a_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0eb69eaf61a_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_c0eb69eaf61a_13 e
example : tests check_c0eb69eaf61a_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十六条（节选）　殡仪服务人员不得利用工作之便牟取私利，索要或者收受财物，不得刁难死者的单位和家属。
并列禁止记录核对
-/
def check_64835e543afa_26 : Rule :=
  ⟨"殡仪服务人员", ["不得利用工作之便牟取私利，索要或者收受财物", "不得刁难死者的单位和家属"]⟩
theorem rule_64835e543afa_26 (e : Evidence) :
    (review check_64835e543afa_26 e = .noneOccurred ↔
      check_64835e543afa_26.prohibitions ≠ [] ∧ e.scope check_64835e543afa_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_64835e543afa_26.prohibitions, e.occurred s = .no) ∧
    (review check_64835e543afa_26 e = .prohibitedSeen ↔
      check_64835e543afa_26.prohibitions ≠ [] ∧ e.scope check_64835e543afa_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_64835e543afa_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_64835e543afa_26 e
example : tests check_64835e543afa_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十五条（节选）　严格执行国家产业政策和准入标准，实行生态环境准入清单制度，禁止新建、扩建高污染项目。
单项禁止记录核对
-/
def check_bff3b40f8659_35 : Rule :=
  ⟨"严格执行国家产业政策和准入标准，实行生态环境准入清单制度，", ["禁止新建、扩建高污染项目"]⟩
theorem rule_bff3b40f8659_35 (e : Evidence) :
    (review check_bff3b40f8659_35 e = .noneOccurred ↔
      check_bff3b40f8659_35.prohibitions ≠ [] ∧ e.scope check_bff3b40f8659_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bff3b40f8659_35.prohibitions, e.occurred s = .no) ∧
    (review check_bff3b40f8659_35 e = .prohibitedSeen ↔
      check_bff3b40f8659_35.prohibitions ≠ [] ∧ e.scope check_bff3b40f8659_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bff3b40f8659_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_bff3b40f8659_35 e
example : tests check_bff3b40f8659_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第六条（节选）　统计机构和统计人员依法独立行使统计调查、统计报告和统计监督的职权，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_4f213ae6c14b_6 : Rule :=
  ⟨"统计机构和统计人员依法独立行使统计调查、统计报告和统计监督的职权，任何单位和个人", ["不得侵犯"]⟩
theorem rule_4f213ae6c14b_6 (e : Evidence) :
    (review check_4f213ae6c14b_6 e = .noneOccurred ↔
      check_4f213ae6c14b_6.prohibitions ≠ [] ∧ e.scope check_4f213ae6c14b_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4f213ae6c14b_6.prohibitions, e.occurred s = .no) ∧
    (review check_4f213ae6c14b_6 e = .prohibitedSeen ↔
      check_4f213ae6c14b_6.prohibitions ≠ [] ∧ e.scope check_4f213ae6c14b_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4f213ae6c14b_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_4f213ae6c14b_6 e
example : tests check_4f213ae6c14b_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第六十一条（节选）　食品摊贩不得经营食品添加剂。
单项禁止记录核对
-/
def check_19272fb95564_61 : Rule :=
  ⟨"食品摊贩", ["不得经营食品添加剂"]⟩
theorem rule_19272fb95564_61 (e : Evidence) :
    (review check_19272fb95564_61 e = .noneOccurred ↔
      check_19272fb95564_61.prohibitions ≠ [] ∧ e.scope check_19272fb95564_61.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_19272fb95564_61.prohibitions, e.occurred s = .no) ∧
    (review check_19272fb95564_61 e = .prohibitedSeen ↔
      check_19272fb95564_61.prohibitions ≠ [] ∧ e.scope check_19272fb95564_61.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_19272fb95564_61.prohibitions, e.occurred s = .yes) :=
  outcomes check_19272fb95564_61 e
example : tests check_19272fb95564_61 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
