import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十六条（节选）　鼓励跨国公司在自贸试验区设立地区性总部、研发中心、销售中心、物流中心和结算中心。
鼓励事项
-/
def check_614625c854e5_16 : Rule := ⟨.encourage, "", none, "跨国公司在自贸试验区设立地区性总部、研发中心、销售中心、物流中心和结算中心"⟩
theorem rule_614625c854e5_16 (e : Evidence) (c : Claim) :
    review check_614625c854e5_16 e c = .matchesText ↔ applies check_614625c854e5_16 e c :=
  matches_iff check_614625c854e5_16 e c
example : tests check_614625c854e5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十三条（节选）　支持专业化、国际化的医疗、教育、健康养老等服务机构在自贸试验区开展业务。
支持事项
-/
def check_614625c854e5_23 : Rule := ⟨.support, "", none, "专业化、国际化的医疗、教育、健康养老等服务机构在自贸试验区开展业务"⟩
theorem rule_614625c854e5_23 (e : Evidence) (c : Claim) :
    review check_614625c854e5_23 e c = .matchesText ↔ applies check_614625c854e5_23 e c :=
  matches_iff check_614625c854e5_23 e c
example : tests check_614625c854e5_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十六条（节选）　鼓励企业建设出口产品海外仓和海外运营中心。
鼓励事项
-/
def check_614625c854e5_26 : Rule := ⟨.encourage, "", none, "企业建设出口产品海外仓和海外运营中心"⟩
theorem rule_614625c854e5_26 (e : Evidence) (c : Claim) :
    review check_614625c854e5_26 e c = .matchesText ↔ applies check_614625c854e5_26 e c :=
  matches_iff check_614625c854e5_26 e c
example : tests check_614625c854e5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十条（节选）　鼓励自贸试验区内金融机构和企业在境外发行人民币债券。
鼓励事项
-/
def check_614625c854e5_30 : Rule := ⟨.encourage, "", none, "自贸试验区内金融机构和企业在境外发行人民币债券"⟩
theorem rule_614625c854e5_30 (e : Evidence) (c : Claim) :
    review check_614625c854e5_30 e c = .matchesText ↔ applies check_614625c854e5_30 e c :=
  matches_iff check_614625c854e5_30 e c
example : tests check_614625c854e5_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十三条（节选）　支持建设农业特色综合保税区、农业特色口岸、国际化综合性农产品检测检验中心。
支持事项
-/
def check_614625c854e5_43 : Rule := ⟨.support, "", none, "建设农业特色综合保税区、农业特色口岸、国际化综合性农产品检测检验中心"⟩
theorem rule_614625c854e5_43 (e : Evidence) (c : Claim) :
    review check_614625c854e5_43 e c = .matchesText ↔ applies check_614625c854e5_43 e c :=
  matches_iff check_614625c854e5_43 e c
example : tests check_614625c854e5_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十条（节选）　鼓励外国留学生来陕学习研究中医药学。
鼓励事项
-/
def check_614625c854e5_50 : Rule := ⟨.encourage, "", none, "外国留学生来陕学习研究中医药学"⟩
theorem rule_614625c854e5_50 (e : Evidence) (c : Claim) :
    review check_614625c854e5_50 e c = .matchesText ↔ applies check_614625c854e5_50 e c :=
  matches_iff check_614625c854e5_50 e c
example : tests check_614625c854e5_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十七条（节选）　鼓励境内外法律服务机构依法通过联营、合作方式为自贸试验区的企业、组织和个人提供法律专业服务。
鼓励事项
-/
def check_614625c854e5_67 : Rule := ⟨.encourage, "", none, "境内外法律服务机构依法通过联营、合作方式为自贸试验区的企业、组织和个人提供法律专业服务"⟩
theorem rule_614625c854e5_67 (e : Evidence) (c : Claim) :
    review check_614625c854e5_67 e c = .matchesText ↔ applies check_614625c854e5_67 e c :=
  matches_iff check_614625c854e5_67 e c
example : tests check_614625c854e5_67 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十二条（节选）　鼓励企业、事业单位和其他社会组织举办或联合举办培训机构。
鼓励事项
-/
def check_83f1a18ed8b6_12 : Rule := ⟨.encourage, "", none, "企业、事业单位和其他社会组织举办或联合举办培训机构"⟩
theorem rule_83f1a18ed8b6_12 (e : Evidence) (c : Claim) :
    review check_83f1a18ed8b6_12 e c = .matchesText ↔ applies check_83f1a18ed8b6_12 e c :=
  matches_iff check_83f1a18ed8b6_12 e c
example : tests check_83f1a18ed8b6_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十四条（节选）　支持中医医疗机构设置中医（专长）医师岗位。
支持事项
-/
def check_c552c996af78_14 : Rule := ⟨.support, "", none, "中医医疗机构设置中医（专长）医师岗位"⟩
theorem rule_c552c996af78_14 (e : Evidence) (c : Claim) :
    review check_c552c996af78_14 e c = .matchesText ↔ applies check_c552c996af78_14 e c :=
  matches_iff check_c552c996af78_14 e c
example : tests check_c552c996af78_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十七条（节选）　支持中医医疗机构牵头组建或者参与各类医疗联合体建设。
支持事项
-/
def check_c552c996af78_17 : Rule := ⟨.support, "", none, "中医医疗机构牵头组建或者参与各类医疗联合体建设"⟩
theorem rule_c552c996af78_17 (e : Evidence) (c : Claim) :
    review check_c552c996af78_17 e c = .matchesText ↔ applies check_c552c996af78_17 e c :=
  matches_iff check_c552c996af78_17 e c
example : tests check_c552c996af78_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第二十二条（节选）　支持有条件的中医医院采取融医疗、康复、预防保健、养老服务等于一体的医院发展模式。
支持事项
-/
def check_c552c996af78_22 : Rule := ⟨.support, "", some "有条件的", "中医医院采取融医疗、康复、预防保健、养老服务等于一体的医院发展模式"⟩
theorem rule_c552c996af78_22 (e : Evidence) (c : Claim) :
    review check_c552c996af78_22 e c = .matchesText ↔ applies check_c552c996af78_22 e c :=
  matches_iff check_c552c996af78_22 e c
example : tests check_c552c996af78_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第九条（节选）　鼓励单位、组织和个人采取独资、合伙、股份制和股份合作制等形式建设、经营体育场馆。
鼓励事项
-/
def check_cbecf423e4da_9 : Rule := ⟨.encourage, "", none, "单位、组织和个人采取独资、合伙、股份制和股份合作制等形式建设、经营体育场馆"⟩
theorem rule_cbecf423e4da_9 (e : Evidence) (c : Claim) :
    review check_cbecf423e4da_9 e c = .matchesText ↔ applies check_cbecf423e4da_9 e c :=
  matches_iff check_cbecf423e4da_9 e c
example : tests check_cbecf423e4da_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十七条（节选）　鼓励企业与国家设立的研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才交流机制。
鼓励事项
-/
def check_5ca6a00e416d_37 : Rule := ⟨.encourage, "", none, "企业与国家设立的研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才交流机制"⟩
theorem rule_5ca6a00e416d_37 (e : Evidence) (c : Claim) :
    review check_5ca6a00e416d_37 e c = .matchesText ↔ applies check_5ca6a00e416d_37 e c :=
  matches_iff check_5ca6a00e416d_37 e c
example : tests check_5ca6a00e416d_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三十八条（节选）　鼓励企业和行业协会研发和推广适合未成年人、老年人健身需求的设施、器材和各类别残疾人专用的康复健身器材。
鼓励事项
-/
def check_754ec10b081f_38 : Rule := ⟨.encourage, "", none, "企业和行业协会研发和推广适合未成年人、老年人健身需求的设施、器材和各类别残疾人专用的康复健身器材"⟩
theorem rule_754ec10b081f_38 (e : Evidence) (c : Claim) :
    review check_754ec10b081f_38 e c = .matchesText ↔ applies check_754ec10b081f_38 e c :=
  matches_iff check_754ec10b081f_38 e c
example : tests check_754ec10b081f_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第五十六条（节选）　鼓励全民健身活动组织者、健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_754ec10b081f_56 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者依法投保有关责任保险"⟩
theorem rule_754ec10b081f_56 (e : Evidence) (c : Claim) :
    review check_754ec10b081f_56 e c = .matchesText ↔ applies check_754ec10b081f_56 e c :=
  matches_iff check_754ec10b081f_56 e c
example : tests check_754ec10b081f_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第五十七条（节选）　鼓励体育场所、体育健身服务组织依法获得国家体育服务认证。
鼓励事项
-/
def check_754ec10b081f_57 : Rule := ⟨.encourage, "", none, "体育场所、体育健身服务组织依法获得国家体育服务认证"⟩
theorem rule_754ec10b081f_57 (e : Evidence) (c : Claim) :
    review check_754ec10b081f_57 e c = .matchesText ↔ applies check_754ec10b081f_57 e c :=
  matches_iff check_754ec10b081f_57 e c
example : tests check_754ec10b081f_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第三十三条（节选）　鼓励和支持公民、法人和其他组织通过投资或者捐助设施设备、兴办实体、资助项目、赞助活动、提供产品和服务等方式参与公共文化服务体系建设。
鼓励与支持事项
-/
def check_4856bd18d1e6_33 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过投资或者捐助设施设备、兴办实体、资助项目、赞助活动、提供产品和服务等方式参与公共文化服务体系建设"⟩
theorem rule_4856bd18d1e6_33 (e : Evidence) (c : Claim) :
    review check_4856bd18d1e6_33 e c = .matchesText ↔ applies check_4856bd18d1e6_33 e c :=
  matches_iff check_4856bd18d1e6_33 e c
example : tests check_4856bd18d1e6_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第十五条（节选）　支持机关、企业事业单位将所属的培训中心、疗养院、招待所等转型为养老服务机构；
支持事项
-/
def check_a2b3d4085241_15 : Rule := ⟨.support, "", none, "机关、企业事业单位将所属的培训中心、疗养院、招待所等转型为养老服务机构"⟩
theorem rule_a2b3d4085241_15 (e : Evidence) (c : Claim) :
    review check_a2b3d4085241_15 e c = .matchesText ↔ applies check_a2b3d4085241_15 e c :=
  matches_iff check_a2b3d4085241_15 e c
example : tests check_a2b3d4085241_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第四十九条（节选）　鼓励符合条件的执业医师、注册护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站。
鼓励事项
-/
def check_a2b3d4085241_49 : Rule := ⟨.encourage, "", some "符合条件的", "执业医师、注册护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站"⟩
theorem rule_a2b3d4085241_49 (e : Evidence) (c : Claim) :
    review check_a2b3d4085241_49 e c = .matchesText ↔ applies check_a2b3d4085241_49 e c :=
  matches_iff check_a2b3d4085241_49 e c
example : tests check_a2b3d4085241_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十二条（节选）　支持金融机构开发满足老年人需求的多样化养老金融产品。
支持事项
-/
def check_a2b3d4085241_72 : Rule := ⟨.support, "", none, "金融机构开发满足老年人需求的多样化养老金融产品"⟩
theorem rule_a2b3d4085241_72 (e : Evidence) (c : Claim) :
    review check_a2b3d4085241_72 e c = .matchesText ↔ applies check_a2b3d4085241_72 e c :=
  matches_iff check_a2b3d4085241_72 e c
example : tests check_a2b3d4085241_72 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十四条（节选）　鼓励养老服务机构制定高于国家、行业和地方标准的团体标准或者企业标准。
鼓励事项
-/
def check_a2b3d4085241_74 : Rule := ⟨.encourage, "", none, "养老服务机构制定高于国家、行业和地方标准的团体标准或者企业标准"⟩
theorem rule_a2b3d4085241_74 (e : Evidence) (c : Claim) :
    review check_a2b3d4085241_74 e c = .matchesText ↔ applies check_a2b3d4085241_74 e c :=
  matches_iff check_a2b3d4085241_74 e c
example : tests check_a2b3d4085241_74 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第七条（节选）　鼓励支持社会力量参与哲学社会科学研究及相关活动。
鼓励与支持事项
-/
def check_e73d1826ba70_7 : Rule := ⟨.both, "", none, "社会力量参与哲学社会科学研究及相关活动"⟩
theorem rule_e73d1826ba70_7 (e : Evidence) (c : Claim) :
    review check_e73d1826ba70_7 e c = .matchesText ↔ applies check_e73d1826ba70_7 e c :=
  matches_iff check_e73d1826ba70_7 e c
example : tests check_e73d1826ba70_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十二条（节选）　鼓励企业利用水泥窑、炼钢炉协同处置危险废物。
鼓励事项
-/
def check_6f3bf14badb0_32 : Rule := ⟨.encourage, "", none, "企业利用水泥窑、炼钢炉协同处置危险废物"⟩
theorem rule_6f3bf14badb0_32 (e : Evidence) (c : Claim) :
    review check_6f3bf14badb0_32 e c = .matchesText ↔ applies check_6f3bf14badb0_32 e c :=
  matches_iff check_6f3bf14badb0_32 e c
example : tests check_6f3bf14badb0_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第八条（节选）　鼓励支持学校、幼儿园、村（居）民委员会、地下水行业协会等社会组织、志愿者开展地下水保护法律法规和相关知识的宣传教育。
鼓励与支持事项
-/
def check_5cbe3c1717c0_8 : Rule := ⟨.both, "", none, "学校、幼儿园、村（居）民委员会、地下水行业协会等社会组织、志愿者开展地下水保护法律法规和相关知识的宣传教育"⟩
theorem rule_5cbe3c1717c0_8 (e : Evidence) (c : Claim) :
    review check_5cbe3c1717c0_8 e c = .matchesText ↔ applies check_5cbe3c1717c0_8 e c :=
  matches_iff check_5cbe3c1717c0_8 e c
example : tests check_5cbe3c1717c0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十八条（节选）　鼓励省内外单位和个人为地方病防治捐资捐物。
鼓励事项
-/
def check_b07df037f05a_18 : Rule := ⟨.encourage, "", none, "省内外单位和个人为地方病防治捐资捐物"⟩
theorem rule_b07df037f05a_18 (e : Evidence) (c : Claim) :
    review check_b07df037f05a_18 e c = .matchesText ↔ applies check_b07df037f05a_18 e c :=
  matches_iff check_b07df037f05a_18 e c
example : tests check_b07df037f05a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十条（节选）　鼓励医务工作者和其他专业人员从事地方病防治工作。
鼓励事项
-/
def check_b07df037f05a_20 : Rule := ⟨.encourage, "", none, "医务工作者和其他专业人员从事地方病防治工作"⟩
theorem rule_b07df037f05a_20 (e : Evidence) (c : Claim) :
    review check_b07df037f05a_20 e c = .matchesText ↔ applies check_b07df037f05a_20 e c :=
  matches_iff check_b07df037f05a_20 e c
example : tests check_b07df037f05a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第二十二条（节选）　鼓励金融机构和地方金融组织根据市场需求为科技创新企业、科技成果转化提供高品质、多样化的金融产品和服务。
鼓励事项
-/
def check_7c3dff007c0a_22 : Rule := ⟨.encourage, "", none, "金融机构和地方金融组织根据市场需求为科技创新企业、科技成果转化提供高品质、多样化的金融产品和服务"⟩
theorem rule_7c3dff007c0a_22 (e : Evidence) (c : Claim) :
    review check_7c3dff007c0a_22 e c = .matchesText ↔ applies check_7c3dff007c0a_22 e c :=
  matches_iff check_7c3dff007c0a_22 e c
example : tests check_7c3dff007c0a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十九条（节选）　鼓励单位或者个人向当地人民政府及有关部门提供地质灾害前兆信息。
鼓励事项
-/
def check_370b732889c7_19 : Rule := ⟨.encourage, "", none, "单位或者个人向当地人民政府及有关部门提供地质灾害前兆信息"⟩
theorem rule_370b732889c7_19 (e : Evidence) (c : Claim) :
    review check_370b732889c7_19 e c = .matchesText ↔ applies check_370b732889c7_19 e c :=
  matches_iff check_370b732889c7_19 e c
example : tests check_370b732889c7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第六条（节选）　鼓励研究、开发、应用和推广城乡供水用水的新技术、新工艺、新设备、新材料。
鼓励事项
-/
def check_d676c5667999_6 : Rule := ⟨.encourage, "", none, "研究、开发、应用和推广城乡供水用水的新技术、新工艺、新设备、新材料"⟩
theorem rule_d676c5667999_6 (e : Evidence) (c : Claim) :
    review check_d676c5667999_6 e c = .matchesText ↔ applies check_d676c5667999_6 e c :=
  matches_iff check_d676c5667999_6 e c
example : tests check_d676c5667999_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第九条（节选）　鼓励社会各方投资、捐资兴建乡村集中供水设施。
鼓励事项
-/
def check_d676c5667999_9 : Rule := ⟨.encourage, "", none, "社会各方投资、捐资兴建乡村集中供水设施"⟩
theorem rule_d676c5667999_9 (e : Evidence) (c : Claim) :
    review check_d676c5667999_9 e c = .matchesText ↔ applies check_d676c5667999_9 e c :=
  matches_iff check_d676c5667999_9 e c
example : tests check_d676c5667999_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第九条（节选）　鼓励社会资本投资建设市政公用设施。
鼓励事项
-/
def check_791e915abcf8_9 : Rule := ⟨.encourage, "", none, "社会资本投资建设市政公用设施"⟩
theorem rule_791e915abcf8_9 (e : Evidence) (c : Claim) :
    review check_791e915abcf8_9 e c = .matchesText ↔ applies check_791e915abcf8_9 e c :=
  matches_iff check_791e915abcf8_9 e c
example : tests check_791e915abcf8_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第九条（节选）　鼓励和支持各类市场主体参与数字基础设施投资建设、大数据产业发展、产业数字化转型、治理和服务数字化以及大数据开发利用等。
鼓励与支持事项
-/
def check_81c10b79a073_9 : Rule := ⟨.both, "", none, "各类市场主体参与数字基础设施投资建设、大数据产业发展、产业数字化转型、治理和服务数字化以及大数据开发利用等"⟩
theorem rule_81c10b79a073_9 (e : Evidence) (c : Claim) :
    review check_81c10b79a073_9 e c = .matchesText ↔ applies check_81c10b79a073_9 e c :=
  matches_iff check_81c10b79a073_9 e c
example : tests check_81c10b79a073_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二十七条（节选）　鼓励和支持创业人员以知识产权等无形资产作价出资创办中小企业。
鼓励与支持事项
-/
def check_4bdb5d66fb2b_27 : Rule := ⟨.both, "", none, "创业人员以知识产权等无形资产作价出资创办中小企业"⟩
theorem rule_4bdb5d66fb2b_27 (e : Evidence) (c : Claim) :
    review check_4bdb5d66fb2b_27 e c = .matchesText ↔ applies check_4bdb5d66fb2b_27 e c :=
  matches_iff check_4bdb5d66fb2b_27 e c
example : tests check_4bdb5d66fb2b_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十八条（节选）　鼓励中小企业参与或者承担国际标准、国家标准、行业标准、地方标准和团体标准的制定；
鼓励事项
-/
def check_4bdb5d66fb2b_38 : Rule := ⟨.encourage, "", none, "中小企业参与或者承担国际标准、国家标准、行业标准、地方标准和团体标准的制定"⟩
theorem rule_4bdb5d66fb2b_38 (e : Evidence) (c : Claim) :
    review check_4bdb5d66fb2b_38 e c = .matchesText ↔ applies check_4bdb5d66fb2b_38 e c :=
  matches_iff check_4bdb5d66fb2b_38 e c
example : tests check_4bdb5d66fb2b_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第四十九条（节选）　鼓励中小企业根据生产经营需要向社会化服务机构购买服务。
鼓励事项
-/
def check_4bdb5d66fb2b_49 : Rule := ⟨.encourage, "", none, "中小企业根据生产经营需要向社会化服务机构购买服务"⟩
theorem rule_4bdb5d66fb2b_49 (e : Evidence) (c : Claim) :
    review check_4bdb5d66fb2b_49 e c = .matchesText ↔ applies check_4bdb5d66fb2b_49 e c :=
  matches_iff check_4bdb5d66fb2b_49 e c
example : tests check_4bdb5d66fb2b_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十三条（节选）　鼓励承包方和受让方在土地经营权流转市场或者农村产权交易市场公开交易。
鼓励事项
-/
def check_f9e96bf302b1_23 : Rule := ⟨.encourage, "", none, "承包方和受让方在土地经营权流转市场或者农村产权交易市场公开交易"⟩
theorem rule_f9e96bf302b1_23 (e : Evidence) (c : Claim) :
    review check_f9e96bf302b1_23 e c = .matchesText ↔ applies check_f9e96bf302b1_23 e c :=
  matches_iff check_f9e96bf302b1_23 e c
example : tests check_f9e96bf302b1_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十二条（节选）　鼓励农业科研院所、高等学校、技术推广机构、科学技术协会等单位和组织为农民专业合作社提供技术咨询、科普宣传等服务；
鼓励事项
-/
def check_b9076149f48b_42 : Rule := ⟨.encourage, "", none, "农业科研院所、高等学校、技术推广机构、科学技术协会等单位和组织为农民专业合作社提供技术咨询、科普宣传等服务"⟩
theorem rule_b9076149f48b_42 (e : Evidence) (c : Claim) :
    review check_b9076149f48b_42 e c = .matchesText ↔ applies check_b9076149f48b_42 e c :=
  matches_iff check_b9076149f48b_42 e c
example : tests check_b9076149f48b_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十六条（节选）　鼓励大型养殖场、屠宰企业建设病死动物、病害动物产品无害化处理设施。
鼓励事项
-/
def check_ea4629deffd2_36 : Rule := ⟨.encourage, "", none, "大型养殖场、屠宰企业建设病死动物、病害动物产品无害化处理设施"⟩
theorem rule_ea4629deffd2_36 (e : Evidence) (c : Claim) :
    review check_ea4629deffd2_36 e c = .matchesText ↔ applies check_ea4629deffd2_36 e c :=
  matches_iff check_ea4629deffd2_36 e c
example : tests check_ea4629deffd2_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第八条（节选）　鼓励企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力活动。
鼓励事项
-/
def check_9820746e7b81_8 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力活动"⟩
theorem rule_9820746e7b81_8 (e : Evidence) (c : Claim) :
    review check_9820746e7b81_8 e c = .matchesText ↔ applies check_9820746e7b81_8 e c :=
  matches_iff check_9820746e7b81_8 e c
example : tests check_9820746e7b81_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第八条（节选）　支持在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇女组织。
支持事项
-/
def check_14f4b20b85f3_8 : Rule := ⟨.support, "", none, "在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇女组织"⟩
theorem rule_14f4b20b85f3_8 (e : Evidence) (c : Claim) :
    review check_14f4b20b85f3_8 e c = .matchesText ↔ applies check_14f4b20b85f3_8 e c :=
  matches_iff check_14f4b20b85f3_8 e c
example : tests check_14f4b20b85f3_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十三条（节选）　鼓励组织和个人依法开展有助于保障妇女权益的捐资助学、教育培训、困难救助、就业创业、法律援助等方面的活动。
鼓励事项
-/
def check_14f4b20b85f3_13 : Rule := ⟨.encourage, "", none, "组织和个人依法开展有助于保障妇女权益的捐资助学、教育培训、困难救助、就业创业、法律援助等方面的活动"⟩
theorem rule_14f4b20b85f3_13 (e : Evidence) (c : Claim) :
    review check_14f4b20b85f3_13 e c = .matchesText ↔ applies check_14f4b20b85f3_13 e c :=
  matches_iff check_14f4b20b85f3_13 e c
example : tests check_14f4b20b85f3_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十九条（节选）　鼓励和支持社会工作者、志愿者以及相关社会组织参与公益性家庭教育指导服务活动。
鼓励与支持事项
-/
def check_46d9e6c60d7d_19 : Rule := ⟨.both, "", none, "社会工作者、志愿者以及相关社会组织参与公益性家庭教育指导服务活动"⟩
theorem rule_46d9e6c60d7d_19 (e : Evidence) (c : Claim) :
    review check_46d9e6c60d7d_19 e c = .matchesText ↔ applies check_46d9e6c60d7d_19 e c :=
  matches_iff check_46d9e6c60d7d_19 e c
example : tests check_46d9e6c60d7d_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十五条（节选）　鼓励和支持未成年人的父母或者其他监护人积极参加学校和有关国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等开展的公益性家庭教育指导服务和实践活动。
鼓励与支持事项
-/
def check_46d9e6c60d7d_25 : Rule := ⟨.both, "", none, "未成年人的父母或者其他监护人积极参加学校和有关国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等开展的公益性家庭教育指导服务和实践活动"⟩
theorem rule_46d9e6c60d7d_25 (e : Evidence) (c : Claim) :
    review check_46d9e6c60d7d_25 e c = .matchesText ↔ applies check_46d9e6c60d7d_25 e c :=
  matches_iff check_46d9e6c60d7d_25 e c
example : tests check_46d9e6c60d7d_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十七条（节选）　鼓励和支持利用公共交通工具、户外屏幕、广告栏、宣传栏等进行家庭教育公益宣传。
鼓励与支持事项
-/
def check_46d9e6c60d7d_27 : Rule := ⟨.both, "", none, "利用公共交通工具、户外屏幕、广告栏、宣传栏等进行家庭教育公益宣传"⟩
theorem rule_46d9e6c60d7d_27 (e : Evidence) (c : Claim) :
    review check_46d9e6c60d7d_27 e c = .matchesText ↔ applies check_46d9e6c60d7d_27 e c :=
  matches_iff check_46d9e6c60d7d_27 e c
example : tests check_46d9e6c60d7d_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第九条（节选）　鼓励兴办慈善组织。
鼓励事项
-/
def check_ede803ddb212_9 : Rule := ⟨.encourage, "", none, "兴办慈善组织"⟩
theorem rule_ede803ddb212_9 (e : Evidence) (c : Claim) :
    review check_ede803ddb212_9 e c = .matchesText ↔ applies check_ede803ddb212_9 e c :=
  matches_iff check_ede803ddb212_9 e c
example : tests check_ede803ddb212_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十五条（节选）　鼓励社会公众以电子支付等多种形式开展捐赠。
鼓励事项
-/
def check_ede803ddb212_25 : Rule := ⟨.encourage, "", none, "社会公众以电子支付等多种形式开展捐赠"⟩
theorem rule_ede803ddb212_25 (e : Evidence) (c : Claim) :
    review check_ede803ddb212_25 e c = .matchesText ↔ applies check_ede803ddb212_25 e c :=
  matches_iff check_ede803ddb212_25 e c
example : tests check_ede803ddb212_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十八条（节选）　鼓励和支持慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务。
鼓励与支持事项
-/
def check_ede803ddb212_38 : Rule := ⟨.both, "", none, "慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务"⟩
theorem rule_ede803ddb212_38 (e : Evidence) (c : Claim) :
    review check_ede803ddb212_38 e c = .matchesText ↔ applies check_ede803ddb212_38 e c :=
  matches_iff check_ede803ddb212_38 e c
example : tests check_ede803ddb212_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十二条（节选）　鼓励残疾人自学成才。
鼓励事项
-/
def check_bed25dc007e5_22 : Rule := ⟨.encourage, "", none, "残疾人自学成才"⟩
theorem rule_bed25dc007e5_22 (e : Evidence) (c : Claim) :
    review check_bed25dc007e5_22 e c = .matchesText ↔ applies check_bed25dc007e5_22 e c :=
  matches_iff check_bed25dc007e5_22 e c
example : tests check_bed25dc007e5_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十四条（节选）　鼓励和支持利用雨水、洪水和中水资源。
鼓励与支持事项
-/
def check_c8ac1cd755d4_14 : Rule := ⟨.both, "", none, "利用雨水、洪水和中水资源"⟩
theorem rule_c8ac1cd755d4_14 (e : Evidence) (c : Claim) :
    review check_c8ac1cd755d4_14 e c = .matchesText ↔ applies check_c8ac1cd755d4_14 e c :=
  matches_iff check_c8ac1cd755d4_14 e c
example : tests check_c8ac1cd755d4_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三条（节选）　鼓励国家工作人员、现役军人和高等学校学生率先献血。
鼓励事项
-/
def check_ab29e1352fde_3 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人和高等学校学生率先献血"⟩
theorem rule_ab29e1352fde_3 (e : Evidence) (c : Claim) :
    review check_ab29e1352fde_3 e c = .matchesText ↔ applies check_ab29e1352fde_3 e c :=
  matches_iff check_ab29e1352fde_3 e c
example : tests check_ab29e1352fde_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十七条（节选）　鼓励吸毒人员主动接受戒毒治疗。
鼓励事项
-/
def check_22c99d627fbe_47 : Rule := ⟨.encourage, "", none, "吸毒人员主动接受戒毒治疗"⟩
theorem rule_22c99d627fbe_47 (e : Evidence) (c : Claim) :
    review check_22c99d627fbe_47 e c = .matchesText ↔ applies check_22c99d627fbe_47 e c :=
  matches_iff check_22c99d627fbe_47 e c
example : tests check_22c99d627fbe_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第三十一条（节选）　支持有条件的企业配套小型应急加工设备。
支持事项
-/
def check_835ba899f1a9_31 : Rule := ⟨.support, "", some "有条件的", "企业配套小型应急加工设备"⟩
theorem rule_835ba899f1a9_31 (e : Evidence) (c : Claim) :
    review check_835ba899f1a9_31 e c = .matchesText ↔ applies check_835ba899f1a9_31 e c :=
  matches_iff check_835ba899f1a9_31 e c
example : tests check_835ba899f1a9_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四十五条（节选）　鼓励慈善组织、志愿者义务为老年人提供服务。
鼓励事项
-/
def check_d8db80da7842_45 : Rule := ⟨.encourage, "", none, "慈善组织、志愿者义务为老年人提供服务"⟩
theorem rule_d8db80da7842_45 (e : Evidence) (c : Claim) :
    review check_d8db80da7842_45 e c = .matchesText ↔ applies check_d8db80da7842_45 e c :=
  matches_iff check_d8db80da7842_45 e c
example : tests check_d8db80da7842_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第九条（节选）　鼓励职业教育领域的对外交流与合作。
鼓励事项
-/
def check_732fcf0854bd_9 : Rule := ⟨.encourage, "", none, "职业教育领域的对外交流与合作"⟩
theorem rule_732fcf0854bd_9 (e : Evidence) (c : Claim) :
    review check_732fcf0854bd_9 e c = .matchesText ↔ applies check_732fcf0854bd_9 e c :=
  matches_iff check_732fcf0854bd_9 e c
example : tests check_732fcf0854bd_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第十四条（节选）　鼓励支持企业发挥重要办学主体作用。
鼓励与支持事项
-/
def check_732fcf0854bd_14 : Rule := ⟨.both, "", none, "企业发挥重要办学主体作用"⟩
theorem rule_732fcf0854bd_14 (e : Evidence) (c : Claim) :
    review check_732fcf0854bd_14 e c = .matchesText ↔ applies check_732fcf0854bd_14 e c :=
  matches_iff check_732fcf0854bd_14 e c
example : tests check_732fcf0854bd_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第五条（节选）　鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护宣传活动。
鼓励与支持事项
-/
def check_0c9f6a7a60d7_5 : Rule := ⟨.both, "", none, "基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护宣传活动"⟩
theorem rule_0c9f6a7a60d7_5 (e : Evidence) (c : Claim) :
    review check_0c9f6a7a60d7_5 e c = .matchesText ↔ applies check_0c9f6a7a60d7_5 e c :=
  matches_iff check_0c9f6a7a60d7_5 e c
example : tests check_0c9f6a7a60d7_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十九条（节选）　鼓励单位和个人自愿捐资或者以其他形式开展公益性治沙活动。
鼓励事项
-/
def check_b330a62c6896_19 : Rule := ⟨.encourage, "", none, "单位和个人自愿捐资或者以其他形式开展公益性治沙活动"⟩
theorem rule_b330a62c6896_19 (e : Evidence) (c : Claim) :
    review check_b330a62c6896_19 e c = .matchesText ↔ applies check_b330a62c6896_19 e c :=
  matches_iff check_b330a62c6896_19 e c
example : tests check_b330a62c6896_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十一条（节选）　鼓励企业事业单位、社会团体和个人以捐赠、志愿服务等方式参与延安革命旧址的保护。
鼓励事项
-/
def check_d3a5f625d69f_11 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体和个人以捐赠、志愿服务等方式参与延安革命旧址的保护"⟩
theorem rule_d3a5f625d69f_11 (e : Evidence) (c : Claim) :
    review check_d3a5f625d69f_11 e c = .matchesText ↔ applies check_d3a5f625d69f_11 e c :=
  matches_iff check_d3a5f625d69f_11 e c
example : tests check_d3a5f625d69f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十二条（节选）　鼓励国家机关、企业事业单位和社会组织依托延安革命旧址开展爱国主义教育和革命传统教育。
鼓励事项
-/
def check_d3a5f625d69f_32 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织依托延安革命旧址开展爱国主义教育和革命传统教育"⟩
theorem rule_d3a5f625d69f_32 (e : Evidence) (c : Claim) :
    review check_d3a5f625d69f_32 e c = .matchesText ↔ applies check_d3a5f625d69f_32 e c :=
  matches_iff check_d3a5f625d69f_32 e c
example : tests check_d3a5f625d69f_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第八条（节选）　鼓励推广应用科学的管理方法和符合建设工程安全、环保、节能要求的新材料、新工艺、新设备、新技术。
鼓励事项
-/
def check_942a65b11222_8 : Rule := ⟨.encourage, "", none, "推广应用科学的管理方法和符合建设工程安全、环保、节能要求的新材料、新工艺、新设备、新技术"⟩
theorem rule_942a65b11222_8 (e : Evidence) (c : Claim) :
    review check_942a65b11222_8 e c = .matchesText ↔ applies check_942a65b11222_8 e c :=
  matches_iff check_942a65b11222_8 e c
example : tests check_942a65b11222_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第九条（节选）　鼓励和支持企业、科研机构和大专院校开展循环经济科学研究、技术开发、技术推广应用和国际合作。
鼓励与支持事项
-/
def check_3d8e0b707c23_9 : Rule := ⟨.both, "", none, "企业、科研机构和大专院校开展循环经济科学研究、技术开发、技术推广应用和国际合作"⟩
theorem rule_3d8e0b707c23_9 (e : Evidence) (c : Claim) :
    review check_3d8e0b707c23_9 e c = .matchesText ↔ applies check_3d8e0b707c23_9 e c :=
  matches_iff check_3d8e0b707c23_9 e c
example : tests check_3d8e0b707c23_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十九条（节选）　鼓励和支持兴办废水无害化处理企业。
鼓励与支持事项
-/
def check_3d8e0b707c23_29 : Rule := ⟨.both, "", none, "兴办废水无害化处理企业"⟩
theorem rule_3d8e0b707c23_29 (e : Evidence) (c : Claim) :
    review check_3d8e0b707c23_29 e c = .matchesText ↔ applies check_3d8e0b707c23_29 e c :=
  matches_iff check_3d8e0b707c23_29 e c
example : tests check_3d8e0b707c23_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十四条（节选）　鼓励居民使用节能灯具。
鼓励事项
-/
def check_3d8e0b707c23_34 : Rule := ⟨.encourage, "", none, "居民使用节能灯具"⟩
theorem rule_3d8e0b707c23_34 (e : Evidence) (c : Claim) :
    review check_3d8e0b707c23_34 e c = .matchesText ↔ applies check_3d8e0b707c23_34 e c :=
  matches_iff check_3d8e0b707c23_34 e c
example : tests check_3d8e0b707c23_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第五十三条（节选）　鼓励担保机构为资源循环利用的企业提供信用担保。
鼓励事项
-/
def check_3d8e0b707c23_53 : Rule := ⟨.encourage, "", none, "担保机构为资源循环利用的企业提供信用担保"⟩
theorem rule_3d8e0b707c23_53 (e : Evidence) (c : Claim) :
    review check_3d8e0b707c23_53 e c = .matchesText ↔ applies check_3d8e0b707c23_53 e c :=
  matches_iff check_3d8e0b707c23_53 e c
example : tests check_3d8e0b707c23_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十五条（节选）　鼓励和支持废旧放射源回收再利用。
鼓励与支持事项
-/
def check_66410aa3f088_25 : Rule := ⟨.both, "", none, "废旧放射源回收再利用"⟩
theorem rule_66410aa3f088_25 (e : Evidence) (c : Claim) :
    review check_66410aa3f088_25 e c = .matchesText ↔ applies check_66410aa3f088_25 e c :=
  matches_iff check_66410aa3f088_25 e c
example : tests check_66410aa3f088_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十六条（节选）　鼓励依托民间艺术活动、手工艺产品、建筑、婚俗、传统节日等资源开展民俗旅游。
鼓励事项
-/
def check_115f71d614de_16 : Rule := ⟨.encourage, "", none, "依托民间艺术活动、手工艺产品、建筑、婚俗、传统节日等资源开展民俗旅游"⟩
theorem rule_115f71d614de_16 (e : Evidence) (c : Claim) :
    review check_115f71d614de_16 e c = .matchesText ↔ applies check_115f71d614de_16 e c :=
  matches_iff check_115f71d614de_16 e c
example : tests check_115f71d614de_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十一条（节选）　鼓励和支持无线电频率共享。
鼓励与支持事项
-/
def check_7b73e7fdc556_11 : Rule := ⟨.both, "", none, "无线电频率共享"⟩
theorem rule_7b73e7fdc556_11 (e : Evidence) (c : Claim) :
    review check_7b73e7fdc556_11 e c = .matchesText ↔ applies check_7b73e7fdc556_11 e c :=
  matches_iff check_7b73e7fdc556_11 e c
example : tests check_7b73e7fdc556_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十二条（节选）　鼓励和支持利用物联网、人工智能、航空作业、地面远程施药等防治技术的研发、引进和推广使用。
鼓励与支持事项
-/
def check_c71534bd0c83_42 : Rule := ⟨.both, "", none, "利用物联网、人工智能、航空作业、地面远程施药等防治技术的研发、引进和推广使用"⟩
theorem rule_c71534bd0c83_42 (e : Evidence) (c : Claim) :
    review check_c71534bd0c83_42 e c = .matchesText ↔ applies check_c71534bd0c83_42 e c :=
  matches_iff check_c71534bd0c83_42 e c
example : tests check_c71534bd0c83_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十二条（节选）　支持单位和个人按照国家有关规定从事果品收购、批发、零售和中介活动。
支持事项
-/
def check_b0d0a0fc89a5_42 : Rule := ⟨.support, "", none, "单位和个人按照国家有关规定从事果品收购、批发、零售和中介活动"⟩
theorem rule_b0d0a0fc89a5_42 (e : Evidence) (c : Claim) :
    review check_b0d0a0fc89a5_42 e c = .matchesText ↔ applies check_b0d0a0fc89a5_42 e c :=
  matches_iff check_b0d0a0fc89a5_42 e c
example : tests check_b0d0a0fc89a5_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十四条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_68fd06760ad0_24 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_68fd06760ad0_24 (e : Evidence) (c : Claim) :
    review check_68fd06760ad0_24 e c = .matchesText ↔ applies check_68fd06760ad0_24 e c :=
  matches_iff check_68fd06760ad0_24 e c
example : tests check_68fd06760ad0_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第八条（节选）　鼓励高等学校、科研机构和企业等开展民用建筑节能与绿色发展的科学研究和应用示范。
鼓励事项
-/
def check_60dc079f50f2_8 : Rule := ⟨.encourage, "", none, "高等学校、科研机构和企业等开展民用建筑节能与绿色发展的科学研究和应用示范"⟩
theorem rule_60dc079f50f2_8 (e : Evidence) (c : Claim) :
    review check_60dc079f50f2_8 e c = .matchesText ↔ applies check_60dc079f50f2_8 e c :=
  matches_iff check_60dc079f50f2_8 e c
example : tests check_60dc079f50f2_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十八条（节选）　鼓励国家机关既有办公建筑和高耗能的大型既有公共建筑节能改造采用合同能源管理方式。
鼓励事项
-/
def check_60dc079f50f2_38 : Rule := ⟨.encourage, "", none, "国家机关既有办公建筑和高耗能的大型既有公共建筑节能改造采用合同能源管理方式"⟩
theorem rule_60dc079f50f2_38 (e : Evidence) (c : Claim) :
    review check_60dc079f50f2_38 e c = .matchesText ↔ applies check_60dc079f50f2_38 e c :=
  matches_iff check_60dc079f50f2_38 e c
example : tests check_60dc079f50f2_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十七条（节选）　支持相关行业协会提供建筑节能和绿色建筑发展的技术推广、信息咨询、宣传培训、市场拓展、权益保护、运行维护评估等方面服务。
支持事项
-/
def check_60dc079f50f2_47 : Rule := ⟨.support, "", none, "相关行业协会提供建筑节能和绿色建筑发展的技术推广、信息咨询、宣传培训、市场拓展、权益保护、运行维护评估等方面服务"⟩
theorem rule_60dc079f50f2_47 (e : Evidence) (c : Claim) :
    review check_60dc079f50f2_47 e c = .matchesText ↔ applies check_60dc079f50f2_47 e c :=
  matches_iff check_60dc079f50f2_47 e c
example : tests check_60dc079f50f2_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十五条（节选）　鼓励社会应急救援力量有序参与气象灾害抢险救援工作。
鼓励事项
-/
def check_12e4d23439a2_15 : Rule := ⟨.encourage, "", none, "社会应急救援力量有序参与气象灾害抢险救援工作"⟩
theorem rule_12e4d23439a2_15 (e : Evidence) (c : Claim) :
    review check_12e4d23439a2_15 e c = .matchesText ↔ applies check_12e4d23439a2_15 e c :=
  matches_iff check_12e4d23439a2_15 e c
example : tests check_12e4d23439a2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第八条（节选）　鼓励货物运输经营者利用货物运输网络平台提高货物运输车辆实载率和运输效能。
鼓励事项
-/
def check_11747e6df200_8 : Rule := ⟨.encourage, "", none, "货物运输经营者利用货物运输网络平台提高货物运输车辆实载率和运输效能"⟩
theorem rule_11747e6df200_8 (e : Evidence) (c : Claim) :
    review check_11747e6df200_8 e c = .matchesText ↔ applies check_11747e6df200_8 e c :=
  matches_iff check_11747e6df200_8 e c
example : tests check_11747e6df200_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第八条（节选）　支持符合条件的志愿者参与法律援助工作。
支持事项
-/
def check_2567c2f6331b_8 : Rule := ⟨.support, "", some "符合条件的", "志愿者参与法律援助工作"⟩
theorem rule_2567c2f6331b_8 (e : Evidence) (c : Claim) :
    review check_2567c2f6331b_8 e c = .matchesText ↔ applies check_2567c2f6331b_8 e c :=
  matches_iff check_2567c2f6331b_8 e c
example : tests check_2567c2f6331b_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十条（节选）　鼓励为消防救援人员、消防志愿者购买人身意外伤害保险。
鼓励事项
-/
def check_a983eb2c3aed_10 : Rule := ⟨.encourage, "", none, "为消防救援人员、消防志愿者购买人身意外伤害保险"⟩
theorem rule_a983eb2c3aed_10 (e : Evidence) (c : Claim) :
    review check_a983eb2c3aed_10 e c = .matchesText ↔ applies check_a983eb2c3aed_10 e c :=
  matches_iff check_a983eb2c3aed_10 e c
example : tests check_a983eb2c3aed_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十三条（节选）　鼓励和支持消防安全重点单位聘用注册消防工程师担任消防安全管理人。
鼓励与支持事项
-/
def check_a983eb2c3aed_33 : Rule := ⟨.both, "", none, "消防安全重点单位聘用注册消防工程师担任消防安全管理人"⟩
theorem rule_a983eb2c3aed_33 (e : Evidence) (c : Claim) :
    review check_a983eb2c3aed_33 e c = .matchesText ↔ applies check_a983eb2c3aed_33 e c :=
  matches_iff check_a983eb2c3aed_33 e c
example : tests check_a983eb2c3aed_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十七条（节选）　鼓励和支持志愿服务组织和志愿者依法开展消防科普宣传、消防安全培训、灭火疏散演练等志愿活动。
鼓励与支持事项
-/
def check_a983eb2c3aed_47 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者依法开展消防科普宣传、消防安全培训、灭火疏散演练等志愿活动"⟩
theorem rule_a983eb2c3aed_47 (e : Evidence) (c : Claim) :
    review check_a983eb2c3aed_47 e c = .matchesText ↔ applies check_a983eb2c3aed_47 e c :=
  matches_iff check_a983eb2c3aed_47 e c
example : tests check_a983eb2c3aed_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法通过宣传、捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励事项
-/
def check_ec8e9484c4d5_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法通过宣传、捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_ec8e9484c4d5_7 (e : Evidence) (c : Claim) :
    review check_ec8e9484c4d5_7 e c = .matchesText ↔ applies check_ec8e9484c4d5_7 e c :=
  matches_iff check_ec8e9484c4d5_7 e c
example : tests check_ec8e9484c4d5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十九条（节选）　鼓励石油、天然气开发单位对同类企业产生的工业固体废物协同处置。
鼓励事项
-/
def check_92a292533651_29 : Rule := ⟨.encourage, "", none, "石油、天然气开发单位对同类企业产生的工业固体废物协同处置"⟩
theorem rule_92a292533651_29 (e : Evidence) (c : Claim) :
    review check_92a292533651_29 e c = .matchesText ↔ applies check_92a292533651_29 e c :=
  matches_iff check_92a292533651_29 e c
example : tests check_92a292533651_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第四十四条（节选）　鼓励燃气经营企业和燃气用户参加燃气事故责任保险。
鼓励事项
-/
def check_5a07a741cbbe_44 : Rule := ⟨.encourage, "", none, "燃气经营企业和燃气用户参加燃气事故责任保险"⟩
theorem rule_5a07a741cbbe_44 (e : Evidence) (c : Claim) :
    review check_5a07a741cbbe_44 e c = .matchesText ↔ applies check_5a07a741cbbe_44 e c :=
  matches_iff check_5a07a741cbbe_44 e c
example : tests check_5a07a741cbbe_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第八条（节选）　鼓励工商资本投资建设现代种养业、农产品加工流通、农业社会化服务、五荒资源治理开发等适合企业化经营的现代农业园区；
鼓励事项
-/
def check_959e08de7261_8 : Rule := ⟨.encourage, "", none, "工商资本投资建设现代种养业、农产品加工流通、农业社会化服务、五荒资源治理开发等适合企业化经营的现代农业园区"⟩
theorem rule_959e08de7261_8 (e : Evidence) (c : Claim) :
    review check_959e08de7261_8 e c = .matchesText ↔ applies check_959e08de7261_8 e c :=
  matches_iff check_959e08de7261_8 e c
example : tests check_959e08de7261_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十九条（节选）　鼓励生产者、销售者通过自主回收、联合回收或者委托回收等方式对可回收物进行回收、再利用。
鼓励事项
-/
def check_8c4495325ef9_39 : Rule := ⟨.encourage, "", none, "生产者、销售者通过自主回收、联合回收或者委托回收等方式对可回收物进行回收、再利用"⟩
theorem rule_8c4495325ef9_39 (e : Evidence) (c : Claim) :
    review check_8c4495325ef9_39 e c = .matchesText ↔ applies check_8c4495325ef9_39 e c :=
  matches_iff check_8c4495325ef9_39 e c
example : tests check_8c4495325ef9_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十一条（节选）　鼓励各地区、各部门探索支撑创新发展的知识产权运行机制；
鼓励事项
-/
def check_4c67cd539f8b_11 : Rule := ⟨.encourage, "", none, "各地区、各部门探索支撑创新发展的知识产权运行机制"⟩
theorem rule_4c67cd539f8b_11 (e : Evidence) (c : Claim) :
    review check_4c67cd539f8b_11 e c = .matchesText ↔ applies check_4c67cd539f8b_11 e c :=
  matches_iff check_4c67cd539f8b_11 e c
example : tests check_4c67cd539f8b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十条（节选）　支持金融机构在知识产权金融产品、金融服务、风险管理等方面进行创新。
支持事项
-/
def check_4c67cd539f8b_20 : Rule := ⟨.support, "", none, "金融机构在知识产权金融产品、金融服务、风险管理等方面进行创新"⟩
theorem rule_4c67cd539f8b_20 (e : Evidence) (c : Claim) :
    review check_4c67cd539f8b_20 e c = .matchesText ↔ applies check_4c67cd539f8b_20 e c :=
  matches_iff check_4c67cd539f8b_20 e c
example : tests check_4c67cd539f8b_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十七条（节选）　鼓励当事人采用时间戳、区块链等电子存证技术获取、固定知识产权保护相关证据。
鼓励事项
-/
def check_4c67cd539f8b_37 : Rule := ⟨.encourage, "", none, "当事人采用时间戳、区块链等电子存证技术获取、固定知识产权保护相关证据"⟩
theorem rule_4c67cd539f8b_37 (e : Evidence) (c : Claim) :
    review check_4c67cd539f8b_37 e c = .matchesText ↔ applies check_4c67cd539f8b_37 e c :=
  matches_iff check_4c67cd539f8b_37 e c
example : tests check_4c67cd539f8b_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十六条（节选）　支持知识产权服务机构向社会提供知识产权公益性服务。
支持事项
-/
def check_4c67cd539f8b_46 : Rule := ⟨.support, "", none, "知识产权服务机构向社会提供知识产权公益性服务"⟩
theorem rule_4c67cd539f8b_46 (e : Evidence) (c : Claim) :
    review check_4c67cd539f8b_46 e c = .matchesText ↔ applies check_4c67cd539f8b_46 e c :=
  matches_iff check_4c67cd539f8b_46 e c
example : tests check_4c67cd539f8b_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十一条（节选）　鼓励组织和个人将其收藏的与石峁遗址有关的文物和资料捐赠或者出借给石峁遗址管理机构展示和研究。
鼓励事项
-/
def check_e26d9d33de57_11 : Rule := ⟨.encourage, "", none, "组织和个人将其收藏的与石峁遗址有关的文物和资料捐赠或者出借给石峁遗址管理机构展示和研究"⟩
theorem rule_e26d9d33de57_11 (e : Evidence) (c : Claim) :
    review check_e26d9d33de57_11 e c = .matchesText ↔ applies check_e26d9d33de57_11 e c :=
  matches_iff check_e26d9d33de57_11 e c
example : tests check_e26d9d33de57_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十六条（节选）　鼓励协会商会类社会组织对信用状况良好的会员采取重点推荐、表扬奖励、提高评价等激励措施。
鼓励事项
-/
def check_4f2315f8572f_46 : Rule := ⟨.encourage, "", none, "协会商会类社会组织对信用状况良好的会员采取重点推荐、表扬奖励、提高评价等激励措施"⟩
theorem rule_4f2315f8572f_46 (e : Evidence) (c : Claim) :
    review check_4f2315f8572f_46 e c = .matchesText ↔ applies check_4f2315f8572f_46 e c :=
  matches_iff check_4f2315f8572f_46 e c
example : tests check_4f2315f8572f_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十八条（节选）　鼓励开展信用理论研究和学术交流。
鼓励事项
-/
def check_4f2315f8572f_48 : Rule := ⟨.encourage, "", none, "开展信用理论研究和学术交流"⟩
theorem rule_4f2315f8572f_48 (e : Evidence) (c : Claim) :
    review check_4f2315f8572f_48 e c = .matchesText ↔ applies check_4f2315f8572f_48 e c :=
  matches_iff check_4f2315f8572f_48 e c
example : tests check_4f2315f8572f_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十六条（节选）　鼓励公民同违法犯罪行为作斗争。
鼓励事项
-/
def check_ef23a25d815c_26 : Rule := ⟨.encourage, "", none, "公民同违法犯罪行为作斗争"⟩
theorem rule_ef23a25d815c_26 (e : Evidence) (c : Claim) :
    review check_ef23a25d815c_26 e c = .matchesText ↔ applies check_ef23a25d815c_26 e c :=
  matches_iff check_ef23a25d815c_26 e c
example : tests check_ef23a25d815c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第八条（节选）　鼓励社会力量依法设立科学技术奖项。
鼓励事项
-/
def check_44af9bd304ee_8 : Rule := ⟨.encourage, "", none, "社会力量依法设立科学技术奖项"⟩
theorem rule_44af9bd304ee_8 (e : Evidence) (c : Claim) :
    review check_44af9bd304ee_8 e c = .matchesText ↔ applies check_44af9bd304ee_8 e c :=
  matches_iff check_44af9bd304ee_8 e c
example : tests check_44af9bd304ee_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十七条（节选）　支持利用财政性资金设立的科学技术研究开发机构、高等学校等开展基于绩效、诚信和能力的科研管理改革试点。
支持事项
-/
def check_44af9bd304ee_27 : Rule := ⟨.support, "", none, "利用财政性资金设立的科学技术研究开发机构、高等学校等开展基于绩效、诚信和能力的科研管理改革试点"⟩
theorem rule_44af9bd304ee_27 (e : Evidence) (c : Claim) :
    review check_44af9bd304ee_27 e c = .matchesText ↔ applies check_44af9bd304ee_27 e c :=
  matches_iff check_44af9bd304ee_27 e c
example : tests check_44af9bd304ee_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第三十五条（节选）　鼓励有条件的地方探索高层次紧缺人才的财政补贴政策。
鼓励事项
-/
def check_44af9bd304ee_35 : Rule := ⟨.encourage, "", some "有条件的", "地方探索高层次紧缺人才的财政补贴政策"⟩
theorem rule_44af9bd304ee_35 (e : Evidence) (c : Claim) :
    review check_44af9bd304ee_35 e c = .matchesText ↔ applies check_44af9bd304ee_35 e c :=
  matches_iff check_44af9bd304ee_35 e c
example : tests check_44af9bd304ee_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十六条（节选）　鼓励本省科学技术研究开发机构、高等学校、科技型企业在国内外设立科学技术研究开发机构、分支机构；
鼓励事项
-/
def check_44af9bd304ee_46 : Rule := ⟨.encourage, "", none, "本省科学技术研究开发机构、高等学校、科技型企业在国内外设立科学技术研究开发机构、分支机构"⟩
theorem rule_44af9bd304ee_46 (e : Evidence) (c : Claim) :
    review check_44af9bd304ee_46 e c = .matchesText ↔ applies check_44af9bd304ee_46 e c :=
  matches_iff check_44af9bd304ee_46 e c
example : tests check_44af9bd304ee_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十九条（节选）　鼓励秦腔院团为从业人员购买商业保险。
鼓励事项
-/
def check_e4bf013a2fbe_39 : Rule := ⟨.encourage, "", none, "秦腔院团为从业人员购买商业保险"⟩
theorem rule_e4bf013a2fbe_39 (e : Evidence) (c : Claim) :
    review check_e4bf013a2fbe_39 e c = .matchesText ↔ applies check_e4bf013a2fbe_39 e c :=
  matches_iff check_e4bf013a2fbe_39 e c
example : tests check_e4bf013a2fbe_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十二条（节选）　鼓励采用国际标准和先进技术标准进行计量器具新产品开发。
鼓励事项
-/
def check_8f2b8b2069c3_12 : Rule := ⟨.encourage, "", none, "采用国际标准和先进技术标准进行计量器具新产品开发"⟩
theorem rule_8f2b8b2069c3_12 (e : Evidence) (c : Claim) :
    review check_8f2b8b2069c3_12 e c = .matchesText ↔ applies check_8f2b8b2069c3_12 e c :=
  matches_iff check_8f2b8b2069c3_12 e c
example : tests check_8f2b8b2069c3_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十七条（节选）　鼓励企业和社会各界援建地震应急避难场所。
鼓励事项
-/
def check_0e4ea36d8450_47 : Rule := ⟨.encourage, "", none, "企业和社会各界援建地震应急避难场所"⟩
theorem rule_0e4ea36d8450_47 (e : Evidence) (c : Claim) :
    review check_0e4ea36d8450_47 e c = .matchesText ↔ applies check_0e4ea36d8450_47 e c :=
  matches_iff check_0e4ea36d8450_47 e c
example : tests check_0e4ea36d8450_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第八条（节选）　鼓励公民、法人和其他组织捐赠属于非物质文化遗产组成部分的实物和相关资料。
鼓励事项
-/
def check_cd97ca87bbe7_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐赠属于非物质文化遗产组成部分的实物和相关资料"⟩
theorem rule_cd97ca87bbe7_8 (e : Evidence) (c : Claim) :
    review check_cd97ca87bbe7_8 e c = .matchesText ↔ applies check_cd97ca87bbe7_8 e c :=
  matches_iff check_cd97ca87bbe7_8 e c
example : tests check_cd97ca87bbe7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十八条（节选）　鼓励省级高新技术产业开发区、高技术产业基地申报国家级高新技术产业开发区、高技术产业基地。
鼓励事项
-/
def check_28b65dc24aef_28 : Rule := ⟨.encourage, "", none, "省级高新技术产业开发区、高技术产业基地申报国家级高新技术产业开发区、高技术产业基地"⟩
theorem rule_28b65dc24aef_28 (e : Evidence) (c : Claim) :
    review check_28b65dc24aef_28 e c = .matchesText ↔ applies check_28b65dc24aef_28 e c :=
  matches_iff check_28b65dc24aef_28 e c
example : tests check_28b65dc24aef_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第九条（节选）　鼓励社会组织和个人通过捐赠、志愿服务等方式参与黄帝陵的保护和文化传承利用。
鼓励事项
-/
def check_8a1329c7f4f4_9 : Rule := ⟨.encourage, "", none, "社会组织和个人通过捐赠、志愿服务等方式参与黄帝陵的保护和文化传承利用"⟩
theorem rule_8a1329c7f4f4_9 (e : Evidence) (c : Claim) :
    review check_8a1329c7f4f4_9 e c = .matchesText ↔ applies check_8a1329c7f4f4_9 e c :=
  matches_iff check_8a1329c7f4f4_9 e c
example : tests check_8a1329c7f4f4_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十条（节选）　鼓励支持重阳节民祭等其他祭祀活动。
鼓励与支持事项
-/
def check_8a1329c7f4f4_20 : Rule := ⟨.both, "", none, "重阳节民祭等其他祭祀活动"⟩
theorem rule_8a1329c7f4f4_20 (e : Evidence) (c : Claim) :
    review check_8a1329c7f4f4_20 e c = .matchesText ↔ applies check_8a1329c7f4f4_20 e c :=
  matches_iff check_8a1329c7f4f4_20 e c
example : tests check_8a1329c7f4f4_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十六条（节选）　支持中小学校、培训机构将黄帝陵文化纳入研学活动、特色培训。
支持事项
-/
def check_8a1329c7f4f4_26 : Rule := ⟨.support, "", none, "中小学校、培训机构将黄帝陵文化纳入研学活动、特色培训"⟩
theorem rule_8a1329c7f4f4_26 (e : Evidence) (c : Claim) :
    review check_8a1329c7f4f4_26 e c = .matchesText ↔ applies check_8a1329c7f4f4_26 e c :=
  matches_iff check_8a1329c7f4f4_26 e c
example : tests check_8a1329c7f4f4_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
