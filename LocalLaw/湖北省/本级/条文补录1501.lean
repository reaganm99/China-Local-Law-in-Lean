import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十条（节选）　支持企业联合高等院校、科研院所和其他创新主体组建产业技术创新联盟。
支持事项
-/
def check_db4bbb9103b7_20 : Rule := ⟨.support, "", none, "企业联合高等院校、科研院所和其他创新主体组建产业技术创新联盟"⟩
theorem rule_db4bbb9103b7_20 (e : Evidence) (c : Claim) :
    review check_db4bbb9103b7_20 e c = .matchesText ↔ applies check_db4bbb9103b7_20 e c :=
  matches_iff check_db4bbb9103b7_20 e c
example : tests check_db4bbb9103b7_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十九条（节选）　支持示范区内企业在国内外证券市场公开发行股票、债券。
支持事项
-/
def check_db4bbb9103b7_29 : Rule := ⟨.support, "", none, "示范区内企业在国内外证券市场公开发行股票、债券"⟩
theorem rule_db4bbb9103b7_29 (e : Evidence) (c : Claim) :
    review check_db4bbb9103b7_29 e c = .matchesText ↔ applies check_db4bbb9103b7_29 e c :=
  matches_iff check_db4bbb9103b7_29 e c
example : tests check_db4bbb9103b7_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十三条（节选）　鼓励用人单位采取委托项目、合作研究、兼职等方式引进和使用科研人员。
鼓励事项
-/
def check_db4bbb9103b7_33 : Rule := ⟨.encourage, "", none, "用人单位采取委托项目、合作研究、兼职等方式引进和使用科研人员"⟩
theorem rule_db4bbb9103b7_33 (e : Evidence) (c : Claim) :
    review check_db4bbb9103b7_33 e c = .matchesText ↔ applies check_db4bbb9103b7_33 e c :=
  matches_iff check_db4bbb9103b7_33 e c
example : tests check_db4bbb9103b7_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十四条（节选）　鼓励法律、会计、税务、知识产权、报关、认证、船舶和船员代理、公证、司法鉴定等第三方专业机构在自贸试验区开展业务。
鼓励事项
-/
def check_42a3bf1a96dd_24 : Rule := ⟨.encourage, "", none, "法律、会计、税务、知识产权、报关、认证、船舶和船员代理、公证、司法鉴定等第三方专业机构在自贸试验区开展业务"⟩
theorem rule_42a3bf1a96dd_24 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_24 e c = .matchesText ↔ applies check_42a3bf1a96dd_24 e c :=
  matches_iff check_42a3bf1a96dd_24 e c
example : tests check_42a3bf1a96dd_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十五条（节选）　鼓励企业建设出口产品海外仓和海外运营中心。
鼓励事项
-/
def check_42a3bf1a96dd_25 : Rule := ⟨.encourage, "", none, "企业建设出口产品海外仓和海外运营中心"⟩
theorem rule_42a3bf1a96dd_25 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_25 e c = .matchesText ↔ applies check_42a3bf1a96dd_25 e c :=
  matches_iff check_42a3bf1a96dd_25 e c
example : tests check_42a3bf1a96dd_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十一条（节选）　支持互联网支付机构开展跨境电子商务人民币结算。
支持事项
-/
def check_42a3bf1a96dd_31 : Rule := ⟨.support, "", none, "互联网支付机构开展跨境电子商务人民币结算"⟩
theorem rule_42a3bf1a96dd_31 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_31 e c = .matchesText ↔ applies check_42a3bf1a96dd_31 e c :=
  matches_iff check_42a3bf1a96dd_31 e c
example : tests check_42a3bf1a96dd_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十二条（节选）　支持符合条件的发起人在自贸试验区内设立金融租赁、汽车金融、消费金融公司和企业集团财务公司等非银行金融机构。
支持事项
-/
def check_42a3bf1a96dd_32 : Rule := ⟨.support, "", some "符合条件的", "发起人在自贸试验区内设立金融租赁、汽车金融、消费金融公司和企业集团财务公司等非银行金融机构"⟩
theorem rule_42a3bf1a96dd_32 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_32 e c = .matchesText ↔ applies check_42a3bf1a96dd_32 e c :=
  matches_iff check_42a3bf1a96dd_32 e c
example : tests check_42a3bf1a96dd_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十三条（节选）　支持自贸试验区内的证券经营机构依法拓展境外证券投资相关业务。
支持事项
-/
def check_42a3bf1a96dd_33 : Rule := ⟨.support, "", none, "自贸试验区内的证券经营机构依法拓展境外证券投资相关业务"⟩
theorem rule_42a3bf1a96dd_33 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_33 e c = .matchesText ↔ applies check_42a3bf1a96dd_33 e c :=
  matches_iff check_42a3bf1a96dd_33 e c
example : tests check_42a3bf1a96dd_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十五条（节选）　支持自贸试验区内银行业金融机构开展信贷资产证券化业务；
支持事项
-/
def check_42a3bf1a96dd_35 : Rule := ⟨.support, "", none, "自贸试验区内银行业金融机构开展信贷资产证券化业务"⟩
theorem rule_42a3bf1a96dd_35 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_35 e c = .matchesText ↔ applies check_42a3bf1a96dd_35 e c :=
  matches_iff check_42a3bf1a96dd_35 e c
example : tests check_42a3bf1a96dd_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十六条（节选）　支持自贸试验区内金融机构开展投贷联动、供应链金融、知识产权质押融资、知识产权证券化等产品创新。
支持事项
-/
def check_42a3bf1a96dd_36 : Rule := ⟨.support, "", none, "自贸试验区内金融机构开展投贷联动、供应链金融、知识产权质押融资、知识产权证券化等产品创新"⟩
theorem rule_42a3bf1a96dd_36 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_36 e c = .matchesText ↔ applies check_42a3bf1a96dd_36 e c :=
  matches_iff check_42a3bf1a96dd_36 e c
example : tests check_42a3bf1a96dd_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十九条（节选）　鼓励自贸试验区与高校、科研院所合作共建知识产权公共服务平台和创新支撑平台。
鼓励事项
-/
def check_42a3bf1a96dd_39 : Rule := ⟨.encourage, "", none, "自贸试验区与高校、科研院所合作共建知识产权公共服务平台和创新支撑平台"⟩
theorem rule_42a3bf1a96dd_39 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_39 e c = .matchesText ↔ applies check_42a3bf1a96dd_39 e c :=
  matches_iff check_42a3bf1a96dd_39 e c
example : tests check_42a3bf1a96dd_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十九条（节选）　鼓励、支持企业事业单位运用专利参与国际标准、国家标准、行业标准或者地方标准的制定,推动自主研发的专利技术形成相关技术标准。
鼓励与支持事项
-/
def check_5516b293877e_19 : Rule := ⟨.both, "", none, "企业事业单位运用专利参与国际标准、国家标准、行业标准或者地方标准的制定,推动自主研发的专利技术形成相关技术标准"⟩
theorem rule_5516b293877e_19 (e : Evidence) (c : Claim) :
    review check_5516b293877e_19 e c = .matchesText ↔ applies check_5516b293877e_19 e c :=
  matches_iff check_5516b293877e_19 e c
example : tests check_5516b293877e_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第二十二条（节选）　鼓励保险公司开发专利质押融资保险、专利执行保险、专利侵权责任保险等与专利相关的保险产品。
鼓励事项
-/
def check_5516b293877e_22 : Rule := ⟨.encourage, "", none, "保险公司开发专利质押融资保险、专利执行保险、专利侵权责任保险等与专利相关的保险产品"⟩
theorem rule_5516b293877e_22 (e : Evidence) (c : Claim) :
    review check_5516b293877e_22 e c = .matchesText ↔ applies check_5516b293877e_22 e c :=
  matches_iff check_5516b293877e_22 e c
example : tests check_5516b293877e_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第二十一条（节选）　鼓励有条件的医疗机构和中医执业医师运用互联网等现代信息技术开展中医远程医疗、移动医疗、智慧医疗等新型医疗服务。
鼓励事项
-/
def check_b4d0975baf0a_21 : Rule := ⟨.encourage, "", some "有条件的", "医疗机构和中医执业医师运用互联网等现代信息技术开展中医远程医疗、移动医疗、智慧医疗等新型医疗服务"⟩
theorem rule_b4d0975baf0a_21 (e : Evidence) (c : Claim) :
    review check_b4d0975baf0a_21 e c = .matchesText ↔ applies check_b4d0975baf0a_21 e c :=
  matches_iff check_b4d0975baf0a_21 e c
example : tests check_b4d0975baf0a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第七条（节选）　鼓励经济较发达地区支援贫困地区、少数民族地区实施义务教育。
鼓励事项
-/
def check_ff0a24b463c4_7 : Rule := ⟨.encourage, "", none, "经济较发达地区支援贫困地区、少数民族地区实施义务教育"⟩
theorem rule_ff0a24b463c4_7 (e : Evidence) (c : Claim) :
    review check_ff0a24b463c4_7 e c = .matchesText ↔ applies check_ff0a24b463c4_7 e c :=
  matches_iff check_ff0a24b463c4_7 e c
example : tests check_ff0a24b463c4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第三十九条（节选）　支持从本村（社区）致富能手、外出务工经商返乡能人、回乡大中专毕业生、退役军人等人员中培养、选任村（社区）干部。
支持事项
-/
def check_e980e999d395_39 : Rule := ⟨.support, "", none, "从本村（社区）致富能手、外出务工经商返乡能人、回乡大中专毕业生、退役军人等人员中培养、选任村（社区）干部"⟩
theorem rule_e980e999d395_39 (e : Evidence) (c : Claim) :
    review check_e980e999d395_39 e c = .matchesText ↔ applies check_e980e999d395_39 e c :=
  matches_iff check_e980e999d395_39 e c
example : tests check_e980e999d395_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第五十七条（节选）　鼓励和支持金融机构面向小农户、新型农业经营主体、中小企业等开展小微普惠金融服务。
鼓励与支持事项
-/
def check_e980e999d395_57 : Rule := ⟨.both, "", none, "金融机构面向小农户、新型农业经营主体、中小企业等开展小微普惠金融服务"⟩
theorem rule_e980e999d395_57 (e : Evidence) (c : Claim) :
    review check_e980e999d395_57 e c = .matchesText ↔ applies check_e980e999d395_57 e c :=
  matches_iff check_e980e999d395_57 e c
example : tests check_e980e999d395_57 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第九条（节选）　鼓励发展有特色和潜力的中小型专业人力资源服务机构。
鼓励事项
-/
def check_e89c8cff8cf9_9 : Rule := ⟨.encourage, "", none, "发展有特色和潜力的中小型专业人力资源服务机构"⟩
theorem rule_e89c8cff8cf9_9 (e : Evidence) (c : Claim) :
    review check_e89c8cff8cf9_9 e c = .matchesText ↔ applies check_e89c8cff8cf9_9 e c :=
  matches_iff check_e89c8cff8cf9_9 e c
example : tests check_e89c8cff8cf9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第十一条（节选）　支持人力资源服务与实体经济、现代金融、科技创新融合协同发展。
支持事项
-/
def check_e89c8cff8cf9_11 : Rule := ⟨.support, "", none, "人力资源服务与实体经济、现代金融、科技创新融合协同发展"⟩
theorem rule_e89c8cff8cf9_11 (e : Evidence) (c : Claim) :
    review check_e89c8cff8cf9_11 e c = .matchesText ↔ applies check_e89c8cff8cf9_11 e c :=
  matches_iff check_e89c8cff8cf9_11 e c
example : tests check_e89c8cff8cf9_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十八条（节选）　鼓励商业银行等金融机构对中小微企业等予以合理优惠。
鼓励事项
-/
def check_fccf89162cd6_18 : Rule := ⟨.encourage, "", none, "商业银行等金融机构对中小微企业等予以合理优惠"⟩
theorem rule_fccf89162cd6_18 (e : Evidence) (c : Claim) :
    review check_fccf89162cd6_18 e c = .matchesText ↔ applies check_fccf89162cd6_18 e c :=
  matches_iff check_fccf89162cd6_18 e c
example : tests check_fccf89162cd6_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十一条（节选）　鼓励知识产权服务机构为市场主体提供专利导航、风险规避等服务。
鼓励事项
-/
def check_fccf89162cd6_41 : Rule := ⟨.encourage, "", none, "知识产权服务机构为市场主体提供专利导航、风险规避等服务"⟩
theorem rule_fccf89162cd6_41 (e : Evidence) (c : Claim) :
    review check_fccf89162cd6_41 e c = .matchesText ↔ applies check_fccf89162cd6_41 e c :=
  matches_iff check_fccf89162cd6_41 e c
example : tests check_fccf89162cd6_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第七条（节选）　鼓励、支持茶行业社会组织及企业制定严于国家、行业、地方标准的团体标准、企业标准。
鼓励与支持事项
-/
def check_77bfe32ea24e_7 : Rule := ⟨.both, "", none, "茶行业社会组织及企业制定严于国家、行业、地方标准的团体标准、企业标准"⟩
theorem rule_77bfe32ea24e_7 (e : Evidence) (c : Claim) :
    review check_77bfe32ea24e_7 e c = .matchesText ↔ applies check_77bfe32ea24e_7 e c :=
  matches_iff check_77bfe32ea24e_7 e c
example : tests check_77bfe32ea24e_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第二十六条（节选）　鼓励茶叶生产经营主体申请使用茶叶区域公用品牌。
鼓励事项
-/
def check_77bfe32ea24e_26 : Rule := ⟨.encourage, "", none, "茶叶生产经营主体申请使用茶叶区域公用品牌"⟩
theorem rule_77bfe32ea24e_26 (e : Evidence) (c : Claim) :
    review check_77bfe32ea24e_26 e c = .matchesText ↔ applies check_77bfe32ea24e_26 e c :=
  matches_iff check_77bfe32ea24e_26 e c
example : tests check_77bfe32ea24e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第三十六条（节选）　鼓励和支持机械装备制造企业研发生产、推广使用茶园管理机械和茶叶加工设备。
鼓励与支持事项
-/
def check_77bfe32ea24e_36 : Rule := ⟨.both, "", none, "机械装备制造企业研发生产、推广使用茶园管理机械和茶叶加工设备"⟩
theorem rule_77bfe32ea24e_36 (e : Evidence) (c : Claim) :
    review check_77bfe32ea24e_36 e c = .matchesText ↔ applies check_77bfe32ea24e_36 e c :=
  matches_iff check_77bfe32ea24e_36 e c
example : tests check_77bfe32ea24e_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四十条（节选）　鼓励茶叶生产经营主体采取租赁、承包、转让土地经营权等方式扩大茶园规模；
鼓励事项
-/
def check_77bfe32ea24e_40 : Rule := ⟨.encourage, "", none, "茶叶生产经营主体采取租赁、承包、转让土地经营权等方式扩大茶园规模"⟩
theorem rule_77bfe32ea24e_40 (e : Evidence) (c : Claim) :
    review check_77bfe32ea24e_40 e c = .matchesText ↔ applies check_77bfe32ea24e_40 e c :=
  matches_iff check_77bfe32ea24e_40 e c
example : tests check_77bfe32ea24e_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十六条（节选）　支持革命老区创建区域中心城市。
支持事项
-/
def check_c07c8100ec8d_16 : Rule := ⟨.support, "", none, "革命老区创建区域中心城市"⟩
theorem rule_c07c8100ec8d_16 (e : Evidence) (c : Claim) :
    review check_c07c8100ec8d_16 e c = .matchesText ↔ applies check_c07c8100ec8d_16 e c :=
  matches_iff check_c07c8100ec8d_16 e c
example : tests check_c07c8100ec8d_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十四条（节选）　鼓励各类体育设施在全民健身宣传周向公众免费开放。
鼓励事项
-/
def check_6b7b02789fb2_24 : Rule := ⟨.encourage, "", none, "各类体育设施在全民健身宣传周向公众免费开放"⟩
theorem rule_6b7b02789fb2_24 (e : Evidence) (c : Claim) :
    review check_6b7b02789fb2_24 e c = .matchesText ↔ applies check_6b7b02789fb2_24 e c :=
  matches_iff check_6b7b02789fb2_24 e c
example : tests check_6b7b02789fb2_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十六条（节选）　鼓励和支持学校图书馆、科研机构图书馆以及其他类型图书馆向社会公众开放。
鼓励与支持事项
-/
def check_50741d75a530_26 : Rule := ⟨.both, "", none, "学校图书馆、科研机构图书馆以及其他类型图书馆向社会公众开放"⟩
theorem rule_50741d75a530_26 (e : Evidence) (c : Claim) :
    review check_50741d75a530_26 e c = .matchesText ↔ applies check_50741d75a530_26 e c :=
  matches_iff check_50741d75a530_26 e c
example : tests check_50741d75a530_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三十条（节选）　鼓励和支持机关、学校和其他企事业单位的文化体育设施向公众开放。
鼓励与支持事项
-/
def check_944564c8d6fe_30 : Rule := ⟨.both, "", none, "机关、学校和其他企事业单位的文化体育设施向公众开放"⟩
theorem rule_944564c8d6fe_30 (e : Evidence) (c : Claim) :
    review check_944564c8d6fe_30 e c = .matchesText ↔ applies check_944564c8d6fe_30 e c :=
  matches_iff check_944564c8d6fe_30 e c
example : tests check_944564c8d6fe_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第二十四条（节选）　鼓励和支持公证机构、仲裁机构、司法鉴定机构、律师事务所、基层法律服务所及其法律服务人员参与公共法律服务。
鼓励与支持事项
-/
def check_bd33d7233293_24 : Rule := ⟨.both, "", none, "公证机构、仲裁机构、司法鉴定机构、律师事务所、基层法律服务所及其法律服务人员参与公共法律服务"⟩
theorem rule_bd33d7233293_24 (e : Evidence) (c : Claim) :
    review check_bd33d7233293_24 e c = .matchesText ↔ applies check_bd33d7233293_24 e c :=
  matches_iff check_bd33d7233293_24 e c
example : tests check_bd33d7233293_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第二十五条（节选）　鼓励和支持社会组织、企业事业单位、志愿者等提供和参与公共法律服务。
鼓励与支持事项
-/
def check_bd33d7233293_25 : Rule := ⟨.both, "", none, "社会组织、企业事业单位、志愿者等提供和参与公共法律服务"⟩
theorem rule_bd33d7233293_25 (e : Evidence) (c : Claim) :
    review check_bd33d7233293_25 e c = .matchesText ↔ applies check_bd33d7233293_25 e c :=
  matches_iff check_bd33d7233293_25 e c
example : tests check_bd33d7233293_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第三十四条（节选）　鼓励和支持社会力量通过投资或者捐助设施设备、资助项目、赞助活动、提供智力成果、产品或者服务等方式参与公共法律服务。
鼓励与支持事项
-/
def check_bd33d7233293_34 : Rule := ⟨.both, "", none, "社会力量通过投资或者捐助设施设备、资助项目、赞助活动、提供智力成果、产品或者服务等方式参与公共法律服务"⟩
theorem rule_bd33d7233293_34 (e : Evidence) (c : Claim) :
    review check_bd33d7233293_34 e c = .matchesText ↔ applies check_bd33d7233293_34 e c :=
  matches_iff check_bd33d7233293_34 e c
example : tests check_bd33d7233293_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六条（节选）　鼓励单位和个人通过各种形式参与养老服务工作。
鼓励事项
-/
def check_1fe3565e0c3c_6 : Rule := ⟨.encourage, "", none, "单位和个人通过各种形式参与养老服务工作"⟩
theorem rule_1fe3565e0c3c_6 (e : Evidence) (c : Claim) :
    review check_1fe3565e0c3c_6 e c = .matchesText ↔ applies check_1fe3565e0c3c_6 e c :=
  matches_iff check_1fe3565e0c3c_6 e c
example : tests check_1fe3565e0c3c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第二十二条（节选）　支持为老年人提供居家适老化改造、适老化产品安装、康复辅助器具配备使用指导、智能设备安装使用等服务。
支持事项
-/
def check_1fe3565e0c3c_22 : Rule := ⟨.support, "", none, "为老年人提供居家适老化改造、适老化产品安装、康复辅助器具配备使用指导、智能设备安装使用等服务"⟩
theorem rule_1fe3565e0c3c_22 (e : Evidence) (c : Claim) :
    review check_1fe3565e0c3c_22 e c = .matchesText ↔ applies check_1fe3565e0c3c_22 e c :=
  matches_iff check_1fe3565e0c3c_22 e c
example : tests check_1fe3565e0c3c_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十二条（节选）　支持有相关专业特长的医师和其他专业人员在养老机构开展疾病预防、营养、中医调理养生等健康服务。
支持事项
-/
def check_1fe3565e0c3c_52 : Rule := ⟨.support, "", none, "有相关专业特长的医师和其他专业人员在养老机构开展疾病预防、营养、中医调理养生等健康服务"⟩
theorem rule_1fe3565e0c3c_52 (e : Evidence) (c : Claim) :
    review check_1fe3565e0c3c_52 e c = .matchesText ↔ applies check_1fe3565e0c3c_52 e c :=
  matches_iff check_1fe3565e0c3c_52 e c
example : tests check_1fe3565e0c3c_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第六条（节选）　支持以科研开发、科研成果转让和科研成果投资入股以及合资合作等多种方式促进农业机械科研成果的转化。
支持事项
-/
def check_8b7b746f2e6a_6 : Rule := ⟨.support, "", none, "以科研开发、科研成果转让和科研成果投资入股以及合资合作等多种方式促进农业机械科研成果的转化"⟩
theorem rule_8b7b746f2e6a_6 (e : Evidence) (c : Claim) :
    review check_8b7b746f2e6a_6 e c = .matchesText ↔ applies check_8b7b746f2e6a_6 e c :=
  matches_iff check_8b7b746f2e6a_6 e c
example : tests check_8b7b746f2e6a_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第七条（节选）　各级人民政府支持农产品生产经营者依法成立、加入农产品行业协会或者农民专业合作社。
支持事项
-/
def check_c543ab12af9d_7 : Rule := ⟨.support, "各级人民政府", none, "农产品生产经营者依法成立、加入农产品行业协会或者农民专业合作社"⟩
theorem rule_c543ab12af9d_7 (e : Evidence) (c : Claim) :
    review check_c543ab12af9d_7 e c = .matchesText ↔ applies check_c543ab12af9d_7 e c :=
  matches_iff check_c543ab12af9d_7 e c
example : tests check_c543ab12af9d_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十一条（节选）　鼓励社区居民通过邻里互助的形式帮助分散供养对象。
鼓励事项
-/
def check_d1ef06c1e5ea_21 : Rule := ⟨.encourage, "", none, "社区居民通过邻里互助的形式帮助分散供养对象"⟩
theorem rule_d1ef06c1e5ea_21 (e : Evidence) (c : Claim) :
    review check_d1ef06c1e5ea_21 e c = .matchesText ↔ applies check_d1ef06c1e5ea_21 e c :=
  matches_iff check_d1ef06c1e5ea_21 e c
example : tests check_d1ef06c1e5ea_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十条（节选）　鼓励公民、法人和其他组织捐建供养服务机构、供养对象个人住房和其他相关设施。
鼓励事项
-/
def check_d1ef06c1e5ea_40 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐建供养服务机构、供养对象个人住房和其他相关设施"⟩
theorem rule_d1ef06c1e5ea_40 (e : Evidence) (c : Claim) :
    review check_d1ef06c1e5ea_40 e c = .matchesText ↔ applies check_d1ef06c1e5ea_40 e c :=
  matches_iff check_d1ef06c1e5ea_40 e c
example : tests check_d1ef06c1e5ea_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十二条（节选）　鼓励国家机关、社会团体、企业事业单位将供养服务机构作为精神文明建设窗口和青少年尊老敬老教育基地。
鼓励事项
-/
def check_d1ef06c1e5ea_42 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位将供养服务机构作为精神文明建设窗口和青少年尊老敬老教育基地"⟩
theorem rule_d1ef06c1e5ea_42 (e : Evidence) (c : Claim) :
    review check_d1ef06c1e5ea_42 e c = .matchesText ↔ applies check_d1ef06c1e5ea_42 e c :=
  matches_iff check_d1ef06c1e5ea_42 e c
example : tests check_d1ef06c1e5ea_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十一条（节选）　鼓励社会、企业事业单位和个人捐资用于农村公路建设、养护和管理；
鼓励事项
-/
def check_d1ff492bedb4_31 : Rule := ⟨.encourage, "", none, "社会、企业事业单位和个人捐资用于农村公路建设、养护和管理"⟩
theorem rule_d1ff492bedb4_31 (e : Evidence) (c : Claim) :
    review check_d1ff492bedb4_31 e c = .matchesText ↔ applies check_d1ff492bedb4_31 e c :=
  matches_iff check_d1ff492bedb4_31 e c
example : tests check_d1ff492bedb4_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十四条（节选）　鼓励农民以土地经营权入股发展农业合作经营；
鼓励事项
-/
def check_5f82e110aae9_44 : Rule := ⟨.encourage, "", none, "农民以土地经营权入股发展农业合作经营"⟩
theorem rule_5f82e110aae9_44 (e : Evidence) (c : Claim) :
    review check_5f82e110aae9_44 e c = .matchesText ↔ applies check_5f82e110aae9_44 e c :=
  matches_iff check_5f82e110aae9_44 e c
example : tests check_5f82e110aae9_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第十二条（节选）　支持扶贫基金会、老区建设促进会、扶贫开发协会以及其他组织和志愿者依法开展扶贫济困活动。
支持事项
-/
def check_26c40f5c1c83_12 : Rule := ⟨.support, "", none, "扶贫基金会、老区建设促进会、扶贫开发协会以及其他组织和志愿者依法开展扶贫济困活动"⟩
theorem rule_26c40f5c1c83_12 (e : Evidence) (c : Claim) :
    review check_26c40f5c1c83_12 e c = .matchesText ↔ applies check_26c40f5c1c83_12 e c :=
  matches_iff check_26c40f5c1c83_12 e c
example : tests check_26c40f5c1c83_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十八条（节选）　鼓励华侨及其投资企业开展专利申请、商标注册和著作权登记等活动；
鼓励事项
-/
def check_e4b29cf23f13_28 : Rule := ⟨.encourage, "", none, "华侨及其投资企业开展专利申请、商标注册和著作权登记等活动"⟩
theorem rule_e4b29cf23f13_28 (e : Evidence) (c : Claim) :
    review check_e4b29cf23f13_28 e c = .matchesText ↔ applies check_e4b29cf23f13_28 e c :=
  matches_iff check_e4b29cf23f13_28 e c
example : tests check_e4b29cf23f13_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三十一条（节选）　支持华侨投资企业依法通过信贷、股票、债券等方式融资。
支持事项
-/
def check_e4b29cf23f13_31 : Rule := ⟨.support, "", none, "华侨投资企业依法通过信贷、股票、债券等方式融资"⟩
theorem rule_e4b29cf23f13_31 (e : Evidence) (c : Claim) :
    review check_e4b29cf23f13_31 e c = .matchesText ↔ applies check_e4b29cf23f13_31 e c :=
  matches_iff check_e4b29cf23f13_31 e c
example : tests check_e4b29cf23f13_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法通过捐赠、资助、认养、志愿服务等方式参与天然林保护、监督和管理活动。
鼓励事项
-/
def check_a4ed74d30762_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法通过捐赠、资助、认养、志愿服务等方式参与天然林保护、监督和管理活动"⟩
theorem rule_a4ed74d30762_7 (e : Evidence) (c : Claim) :
    review check_a4ed74d30762_7 e c = .matchesText ↔ applies check_a4ed74d30762_7 e c :=
  matches_iff check_a4ed74d30762_7 e c
example : tests check_a4ed74d30762_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第三十条（节选）　支持中小企业参与国防科研、生产和保障服务。
支持事项
-/
def check_d76a19df33c5_30 : Rule := ⟨.support, "", none, "中小企业参与国防科研、生产和保障服务"⟩
theorem rule_d76a19df33c5_30 (e : Evidence) (c : Claim) :
    review check_d76a19df33c5_30 e c = .matchesText ↔ applies check_d76a19df33c5_30 e c :=
  matches_iff check_d76a19df33c5_30 e c
example : tests check_d76a19df33c5_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第三十一条（节选）　鼓励中小企业、行业协会参与国际标准、国家标准、行业标准和地方标准的制定。
鼓励事项
-/
def check_d76a19df33c5_31 : Rule := ⟨.encourage, "", none, "中小企业、行业协会参与国际标准、国家标准、行业标准和地方标准的制定"⟩
theorem rule_d76a19df33c5_31 (e : Evidence) (c : Claim) :
    review check_d76a19df33c5_31 e c = .matchesText ↔ applies check_d76a19df33c5_31 e c :=
  matches_iff check_d76a19df33c5_31 e c
example : tests check_d76a19df33c5_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第六条（节选）　鼓励和支持企业及其他组织建立风险投资机构或者设立风险投资基金。
鼓励与支持事项
-/
def check_3c92c55ac398_6 : Rule := ⟨.both, "", none, "企业及其他组织建立风险投资机构或者设立风险投资基金"⟩
theorem rule_3c92c55ac398_6 (e : Evidence) (c : Claim) :
    review check_3c92c55ac398_6 e c = .matchesText ↔ applies check_3c92c55ac398_6 e c :=
  matches_iff check_3c92c55ac398_6 e c
example : tests check_3c92c55ac398_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第七条（节选）　鼓励企业加大对科技成果转化的投入。
鼓励事项
-/
def check_3c92c55ac398_7 : Rule := ⟨.encourage, "", none, "企业加大对科技成果转化的投入"⟩
theorem rule_3c92c55ac398_7 (e : Evidence) (c : Claim) :
    review check_3c92c55ac398_7 e c = .matchesText ↔ applies check_3c92c55ac398_7 e c :=
  matches_iff check_3c92c55ac398_7 e c
example : tests check_3c92c55ac398_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第三条（节选）　鼓励企业和其他经济组织以及个人依法参办、领办农民专业合作社。
鼓励事项
-/
def check_a62a4bae143c_3 : Rule := ⟨.encourage, "", none, "企业和其他经济组织以及个人依法参办、领办农民专业合作社"⟩
theorem rule_a62a4bae143c_3 (e : Evidence) (c : Claim) :
    review check_a62a4bae143c_3 e c = .matchesText ↔ applies check_a62a4bae143c_3 e c :=
  matches_iff check_a62a4bae143c_3 e c
example : tests check_a62a4bae143c_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十四条（节选）　鼓励农民专业合作社开发、申请认证绿色食品、有机食品、原产地地理标志和注册名优农产品商标。
鼓励事项
-/
def check_a62a4bae143c_14 : Rule := ⟨.encourage, "", none, "农民专业合作社开发、申请认证绿色食品、有机食品、原产地地理标志和注册名优农产品商标"⟩
theorem rule_a62a4bae143c_14 (e : Evidence) (c : Claim) :
    review check_a62a4bae143c_14 e c = .matchesText ↔ applies check_a62a4bae143c_14 e c :=
  matches_iff check_a62a4bae143c_14 e c
example : tests check_a62a4bae143c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十一条（节选）　鼓励、支持台湾同胞投资企业科技创新和争创国家名牌产品、驰名商标、著名商标。
鼓励与支持事项
-/
def check_fad502b8d07c_11 : Rule := ⟨.both, "", none, "台湾同胞投资企业科技创新和争创国家名牌产品、驰名商标、著名商标"⟩
theorem rule_fad502b8d07c_11 (e : Evidence) (c : Claim) :
    review check_fad502b8d07c_11 e c = .matchesText ↔ applies check_fad502b8d07c_11 e c :=
  matches_iff check_fad502b8d07c_11 e c
example : tests check_fad502b8d07c_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五条（节选）　支持在新经济组织、新社会组织、新就业群体等新兴领域按照规定建立妇女组织。
支持事项
-/
def check_404c86af48be_5 : Rule := ⟨.support, "", none, "在新经济组织、新社会组织、新就业群体等新兴领域按照规定建立妇女组织"⟩
theorem rule_404c86af48be_5 (e : Evidence) (c : Claim) :
    review check_404c86af48be_5 e c = .matchesText ↔ applies check_404c86af48be_5 e c :=
  matches_iff check_404c86af48be_5 e c
example : tests check_404c86af48be_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十八条（节选）　鼓励和支持教师在教育教学、科学研究中的创造性工作。
鼓励与支持事项
-/
def check_db3efb96d407_18 : Rule := ⟨.both, "", none, "教师在教育教学、科学研究中的创造性工作"⟩
theorem rule_db3efb96d407_18 (e : Evidence) (c : Claim) :
    review check_db3efb96d407_18 e c = .matchesText ↔ applies check_db3efb96d407_18 e c :=
  matches_iff check_db3efb96d407_18 e c
example : tests check_db3efb96d407_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十条（节选）　鼓励和支持中小学校在节假日期间将文化体育设施对未成年人免费或者优惠开放。
鼓励与支持事项
-/
def check_e363feb4d1f9_20 : Rule := ⟨.both, "", none, "中小学校在节假日期间将文化体育设施对未成年人免费或者优惠开放"⟩
theorem rule_e363feb4d1f9_20 (e : Evidence) (c : Claim) :
    review check_e363feb4d1f9_20 e c = .matchesText ↔ applies check_e363feb4d1f9_20 e c :=
  matches_iff check_e363feb4d1f9_20 e c
example : tests check_e363feb4d1f9_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第三十九条（节选）　鼓励创作和出版反映残疾人生活和残疾人事业的作品。
鼓励事项
-/
def check_b335d74bc9ca_39 : Rule := ⟨.encourage, "", none, "创作和出版反映残疾人生活和残疾人事业的作品"⟩
theorem rule_b335d74bc9ca_39 (e : Evidence) (c : Claim) :
    review check_b335d74bc9ca_39 e c = .matchesText ↔ applies check_b335d74bc9ca_39 e c :=
  matches_iff check_b335d74bc9ca_39 e c
example : tests check_b335d74bc9ca_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二条（节选）　鼓励国家机关工作人员、现役军人和在校适龄学生率先献血。
鼓励事项
-/
def check_464f23542bda_2 : Rule := ⟨.encourage, "", none, "国家机关工作人员、现役军人和在校适龄学生率先献血"⟩
theorem rule_464f23542bda_2 (e : Evidence) (c : Claim) :
    review check_464f23542bda_2 e c = .matchesText ↔ applies check_464f23542bda_2 e c :=
  matches_iff check_464f23542bda_2 e c
example : tests check_464f23542bda_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十二条（节选）　鼓励社会力量兴办老年教育机构。
鼓励事项
-/
def check_ae7d3f2562ee_42 : Rule := ⟨.encourage, "", none, "社会力量兴办老年教育机构"⟩
theorem rule_ae7d3f2562ee_42 (e : Evidence) (c : Claim) :
    review check_ae7d3f2562ee_42 e c = .matchesText ↔ applies check_ae7d3f2562ee_42 e c :=
  matches_iff check_ae7d3f2562ee_42 e c
example : tests check_ae7d3f2562ee_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十四条（节选）　鼓励退役士兵到职业学校和职业培训机构接受职业教育。
鼓励事项
-/
def check_f1126cabf11c_14 : Rule := ⟨.encourage, "", none, "退役士兵到职业学校和职业培训机构接受职业教育"⟩
theorem rule_f1126cabf11c_14 (e : Evidence) (c : Claim) :
    review check_f1126cabf11c_14 e c = .matchesText ↔ applies check_f1126cabf11c_14 e c :=
  matches_iff check_f1126cabf11c_14 e c
example : tests check_f1126cabf11c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十四条（节选）　鼓励单位、个人兴办停车场或者出租自有场地供其他单位或者个人停放车辆。
鼓励事项
-/
def check_c95c89e21102_24 : Rule := ⟨.encourage, "", none, "单位、个人兴办停车场或者出租自有场地供其他单位或者个人停放车辆"⟩
theorem rule_c95c89e21102_24 (e : Evidence) (c : Claim) :
    review check_c95c89e21102_24 e c = .matchesText ↔ applies check_c95c89e21102_24 e c :=
  matches_iff check_c95c89e21102_24 e c
example : tests check_c95c89e21102_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十一条（节选）　鼓励利用先进的电子信息技术对道路交通安全实施管理和服务。
鼓励事项
-/
def check_c95c89e21102_61 : Rule := ⟨.encourage, "", none, "利用先进的电子信息技术对道路交通安全实施管理和服务"⟩
theorem rule_c95c89e21102_61 (e : Evidence) (c : Claim) :
    review check_c95c89e21102_61 e c = .matchesText ↔ applies check_c95c89e21102_61 e c :=
  matches_iff check_c95c89e21102_61 e c
example : tests check_c95c89e21102_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第五条（节选）　鼓励和支持开展野生动物科学研究。
鼓励与支持事项
-/
def check_5354f9d80627_5 : Rule := ⟨.both, "", none, "开展野生动物科学研究"⟩
theorem rule_5354f9d80627_5 (e : Evidence) (c : Claim) :
    review check_5354f9d80627_5 e c = .matchesText ↔ applies check_5354f9d80627_5 e c :=
  matches_iff check_5354f9d80627_5 e c
example : tests check_5354f9d80627_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十三条（节选）　鼓励单位、个人向开展公益性服务的家庭教育社会服务机构和志愿服务组织捐赠。
鼓励事项
-/
def check_ab603a8d45d2_43 : Rule := ⟨.encourage, "", none, "单位、个人向开展公益性服务的家庭教育社会服务机构和志愿服务组织捐赠"⟩
theorem rule_ab603a8d45d2_43 (e : Evidence) (c : Claim) :
    review check_ab603a8d45d2_43 e c = .matchesText ↔ applies check_ab603a8d45d2_43 e c :=
  matches_iff check_ab603a8d45d2_43 e c
example : tests check_ab603a8d45d2_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第四条（节选）　鼓励劳动者自主创业、自谋职业。
鼓励事项
-/
def check_436973e351c5_4 : Rule := ⟨.encourage, "", none, "劳动者自主创业、自谋职业"⟩
theorem rule_436973e351c5_4 (e : Evidence) (c : Claim) :
    review check_436973e351c5_4 e c = .matchesText ↔ applies check_436973e351c5_4 e c :=
  matches_iff check_436973e351c5_4 e c
example : tests check_436973e351c5_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十二条（节选）　鼓励经济技术开发区、工业园区、高新技术园区、大学科技园区、农业科技园开辟创业基地。
鼓励事项
-/
def check_436973e351c5_22 : Rule := ⟨.encourage, "", none, "经济技术开发区、工业园区、高新技术园区、大学科技园区、农业科技园开辟创业基地"⟩
theorem rule_436973e351c5_22 (e : Evidence) (c : Claim) :
    review check_436973e351c5_22 e c = .matchesText ↔ applies check_436973e351c5_22 e c :=
  matches_iff check_436973e351c5_22 e c
example : tests check_436973e351c5_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第五十三条（节选）　鼓励见习单位优先录用见习高校毕业生。
鼓励事项
-/
def check_436973e351c5_53 : Rule := ⟨.encourage, "", none, "见习单位优先录用见习高校毕业生"⟩
theorem rule_436973e351c5_53 (e : Evidence) (c : Claim) :
    review check_436973e351c5_53 e c = .matchesText ↔ applies check_436973e351c5_53 e c :=
  matches_iff check_436973e351c5_53 e c
example : tests check_436973e351c5_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十条（节选）　鼓励和支持开发区管理机构探索实行兼职兼薪、年薪制、协议工资制等多种分配方式。
鼓励与支持事项
-/
def check_6bc1d3a5fdd7_10 : Rule := ⟨.both, "", none, "开发区管理机构探索实行兼职兼薪、年薪制、协议工资制等多种分配方式"⟩
theorem rule_6bc1d3a5fdd7_10 (e : Evidence) (c : Claim) :
    review check_6bc1d3a5fdd7_10 e c = .matchesText ↔ applies check_6bc1d3a5fdd7_10 e c :=
  matches_iff check_6bc1d3a5fdd7_10 e c
example : tests check_6bc1d3a5fdd7_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十二条（节选）　支持开发区与国家自主创新示范区、自由贸易试验区等联动发展。
支持事项
-/
def check_6bc1d3a5fdd7_22 : Rule := ⟨.support, "", none, "开发区与国家自主创新示范区、自由贸易试验区等联动发展"⟩
theorem rule_6bc1d3a5fdd7_22 (e : Evidence) (c : Claim) :
    review check_6bc1d3a5fdd7_22 e c = .matchesText ↔ applies check_6bc1d3a5fdd7_22 e c :=
  matches_iff check_6bc1d3a5fdd7_22 e c
example : tests check_6bc1d3a5fdd7_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三十一条（节选）　鼓励和支持科技含量高、质量效益好、产业关联强、拥有高价值知识产权的项目进入开发区。
鼓励与支持事项
-/
def check_6bc1d3a5fdd7_31 : Rule := ⟨.both, "", none, "科技含量高、质量效益好、产业关联强、拥有高价值知识产权的项目进入开发区"⟩
theorem rule_6bc1d3a5fdd7_31 (e : Evidence) (c : Claim) :
    review check_6bc1d3a5fdd7_31 e c = .matchesText ↔ applies check_6bc1d3a5fdd7_31 e c :=
  matches_iff check_6bc1d3a5fdd7_31 e c
example : tests check_6bc1d3a5fdd7_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十九条（节选）　鼓励优先为未成年人、老年人、残疾人和其他有特殊困难需要帮助的社会群体提供志愿服务。
鼓励事项
-/
def check_2ea001829bc1_19 : Rule := ⟨.encourage, "", none, "优先为未成年人、老年人、残疾人和其他有特殊困难需要帮助的社会群体提供志愿服务"⟩
theorem rule_2ea001829bc1_19 (e : Evidence) (c : Claim) :
    review check_2ea001829bc1_19 e c = .matchesText ↔ applies check_2ea001829bc1_19 e c :=
  matches_iff check_2ea001829bc1_19 e c
example : tests check_2ea001829bc1_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十条（节选）　鼓励有条件的组织和个人依法设立志愿服务基金。
鼓励事项
-/
def check_2ea001829bc1_30 : Rule := ⟨.encourage, "", some "有条件的", "组织和个人依法设立志愿服务基金"⟩
theorem rule_2ea001829bc1_30 (e : Evidence) (c : Claim) :
    review check_2ea001829bc1_30 e c = .matchesText ↔ applies check_2ea001829bc1_30 e c :=
  matches_iff check_2ea001829bc1_30 e c
example : tests check_2ea001829bc1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十一条（节选）　鼓励组织和个人对志愿服务进行捐赠。
鼓励事项
-/
def check_2ea001829bc1_31 : Rule := ⟨.encourage, "", none, "组织和个人对志愿服务进行捐赠"⟩
theorem rule_2ea001829bc1_31 (e : Evidence) (c : Claim) :
    review check_2ea001829bc1_31 e c = .matchesText ↔ applies check_2ea001829bc1_31 e c :=
  matches_iff check_2ea001829bc1_31 e c
example : tests check_2ea001829bc1_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十七条（节选）　鼓励商业性保险公司开展干旱灾害保险业务。
鼓励事项
-/
def check_1adf542f1ca6_17 : Rule := ⟨.encourage, "", none, "商业性保险公司开展干旱灾害保险业务"⟩
theorem rule_1adf542f1ca6_17 (e : Evidence) (c : Claim) :
    review check_1adf542f1ca6_17 e c = .matchesText ↔ applies check_1adf542f1ca6_17 e c :=
  matches_iff check_1adf542f1ca6_17 e c
example : tests check_1adf542f1ca6_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第五十五条（节选）　支持数据安全检测评估、认证等专业服务机构依法开展数据安全相关服务。
支持事项
-/
def check_20f8718c0a5b_55 : Rule := ⟨.support, "", none, "数据安全检测评估、认证等专业服务机构依法开展数据安全相关服务"⟩
theorem rule_20f8718c0a5b_55 (e : Evidence) (c : Claim) :
    review check_20f8718c0a5b_55 e c = .matchesText ↔ applies check_20f8718c0a5b_55 e c :=
  matches_iff check_20f8718c0a5b_55 e c
example : tests check_20f8718c0a5b_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十三条（节选）　鼓励依托民间艺术、手工艺、传统节日等开展民俗旅游。
鼓励事项
-/
def check_f1ee77ccddae_23 : Rule := ⟨.encourage, "", none, "依托民间艺术、手工艺、传统节日等开展民俗旅游"⟩
theorem rule_f1ee77ccddae_23 (e : Evidence) (c : Claim) :
    review check_f1ee77ccddae_23 e c = .matchesText ↔ applies check_f1ee77ccddae_23 e c :=
  matches_iff check_f1ee77ccddae_23 e c
example : tests check_f1ee77ccddae_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十二条（节选）　鼓励和支持无线电频率共享。
鼓励与支持事项
-/
def check_f4f7a9a06d81_12 : Rule := ⟨.both, "", none, "无线电频率共享"⟩
theorem rule_f4f7a9a06d81_12 (e : Evidence) (c : Claim) :
    review check_f4f7a9a06d81_12 e c = .matchesText ↔ applies check_f4f7a9a06d81_12 e c :=
  matches_iff check_f4f7a9a06d81_12 e c
example : tests check_f4f7a9a06d81_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十条（节选）　鼓励机关、团体、企业事业单位以及城乡居民发展庭院林业经济和开展庭院绿化活动。
鼓励事项
-/
def check_f689939c800a_20 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位以及城乡居民发展庭院林业经济和开展庭院绿化活动"⟩
theorem rule_f689939c800a_20 (e : Evidence) (c : Claim) :
    review check_f689939c800a_20 e c = .matchesText ↔ applies check_f689939c800a_20 e c :=
  matches_iff check_f689939c800a_20 e c
example : tests check_f689939c800a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十七条（节选）　鼓励单位和个人向档案馆捐献、寄存属于其所有的对国家和社会具有重要保存价值的档案。
鼓励事项
-/
def check_068a878dedaa_17 : Rule := ⟨.encourage, "", none, "单位和个人向档案馆捐献、寄存属于其所有的对国家和社会具有重要保存价值的档案"⟩
theorem rule_068a878dedaa_17 (e : Evidence) (c : Claim) :
    review check_068a878dedaa_17 e c = .matchesText ↔ applies check_068a878dedaa_17 e c :=
  matches_iff check_068a878dedaa_17 e c
example : tests check_068a878dedaa_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十七条（节选）　鼓励和支持开展反映地方文化习俗、民族风貌、历史人物、历史事件、特色品牌等具有地域特色的各类档案资源建设。
鼓励与支持事项
-/
def check_068a878dedaa_27 : Rule := ⟨.both, "", none, "开展反映地方文化习俗、民族风貌、历史人物、历史事件、特色品牌等具有地域特色的各类档案资源建设"⟩
theorem rule_068a878dedaa_27 (e : Evidence) (c : Claim) :
    review check_068a878dedaa_27 e c = .matchesText ↔ applies check_068a878dedaa_27 e c :=
  matches_iff check_068a878dedaa_27 e c
example : tests check_068a878dedaa_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第四条（节选）　鼓励和支持在水利工程建设、运行和保护中研发、应用和推广先进适用技术和设施设备。
鼓励与支持事项
-/
def check_8fea2cc63fca_4 : Rule := ⟨.both, "", none, "在水利工程建设、运行和保护中研发、应用和推广先进适用技术和设施设备"⟩
theorem rule_8fea2cc63fca_4 (e : Evidence) (c : Claim) :
    review check_8fea2cc63fca_4 e c = .matchesText ↔ applies check_8fea2cc63fca_4 e c :=
  matches_iff check_8fea2cc63fca_4 e c
example : tests check_8fea2cc63fca_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第六十一条（节选）　鼓励外资和民间资本依法平等投资水路交通基础设施建设、养护和经营。
鼓励事项
-/
def check_9e49b8e8a7f1_61 : Rule := ⟨.encourage, "", none, "外资和民间资本依法平等投资水路交通基础设施建设、养护和经营"⟩
theorem rule_9e49b8e8a7f1_61 (e : Evidence) (c : Claim) :
    review check_9e49b8e8a7f1_61 e c = .matchesText ↔ applies check_9e49b8e8a7f1_61 e c :=
  matches_iff check_9e49b8e8a7f1_61 e c
example : tests check_9e49b8e8a7f1_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十条（节选）　支持法律规定的机关和有关社会组织依法提起公益诉讼。
支持事项
-/
def check_c678db679fa1_60 : Rule := ⟨.support, "", none, "法律规定的机关和有关社会组织依法提起公益诉讼"⟩
theorem rule_c678db679fa1_60 (e : Evidence) (c : Claim) :
    review check_c678db679fa1_60 e c = .matchesText ↔ applies check_c678db679fa1_60 e c :=
  matches_iff check_c678db679fa1_60 e c
example : tests check_c678db679fa1_60 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第七条（节选）　鼓励、支持具有法律职业资格和法律专业知识、法律工作经验的人员参与法律援助活动。
鼓励与支持事项
-/
def check_09bf010a5a0e_7 : Rule := ⟨.both, "", none, "具有法律职业资格和法律专业知识、法律工作经验的人员参与法律援助活动"⟩
theorem rule_09bf010a5a0e_7 (e : Evidence) (c : Claim) :
    review check_09bf010a5a0e_7 e c = .matchesText ↔ applies check_09bf010a5a0e_7 e c :=
  matches_iff check_09bf010a5a0e_7 e c
example : tests check_09bf010a5a0e_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二十五条（节选）　鼓励商会为流动人口创业、就业以及维权等提供咨询、帮助和服务。
鼓励事项
-/
def check_176346ce7c47_25 : Rule := ⟨.encourage, "", none, "商会为流动人口创业、就业以及维权等提供咨询、帮助和服务"⟩
theorem rule_176346ce7c47_25 (e : Evidence) (c : Claim) :
    review check_176346ce7c47_25 e c = .matchesText ↔ applies check_176346ce7c47_25 e c :=
  matches_iff check_176346ce7c47_25 e c
example : tests check_176346ce7c47_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第七条（节选）　鼓励、支持社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等公益活动。
鼓励与支持事项
-/
def check_0292a1a33743_7 : Rule := ⟨.both, "", none, "社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等公益活动"⟩
theorem rule_0292a1a33743_7 (e : Evidence) (c : Claim) :
    review check_0292a1a33743_7 e c = .matchesText ↔ applies check_0292a1a33743_7 e c :=
  matches_iff check_0292a1a33743_7 e c
example : tests check_0292a1a33743_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第八条（节选）　鼓励和支持公众参与燃气安全管理、供气服务质量的监督。
鼓励与支持事项
-/
def check_1b1bd60fbc4c_8 : Rule := ⟨.both, "", none, "公众参与燃气安全管理、供气服务质量的监督"⟩
theorem rule_1b1bd60fbc4c_8 (e : Evidence) (c : Claim) :
    review check_1b1bd60fbc4c_8 e c = .matchesText ↔ applies check_1b1bd60fbc4c_8 e c :=
  matches_iff check_1b1bd60fbc4c_8 e c
example : tests check_1b1bd60fbc4c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第四十六条（节选）　支持保险机构开发燃气事故责任保险。
支持事项
-/
def check_1b1bd60fbc4c_46 : Rule := ⟨.support, "", none, "保险机构开发燃气事故责任保险"⟩
theorem rule_1b1bd60fbc4c_46 (e : Evidence) (c : Claim) :
    review check_1b1bd60fbc4c_46 e c = .matchesText ↔ applies check_1b1bd60fbc4c_46 e c :=
  matches_iff check_1b1bd60fbc4c_46 e c
example : tests check_1b1bd60fbc4c_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十一条（节选）　鼓励国内外组织和个人捐赠、投资兴建各类基础卫生设施。
鼓励事项
-/
def check_9b9720f8ac2b_11 : Rule := ⟨.encourage, "", none, "国内外组织和个人捐赠、投资兴建各类基础卫生设施"⟩
theorem rule_9b9720f8ac2b_11 (e : Evidence) (c : Claim) :
    review check_9b9720f8ac2b_11 e c = .matchesText ↔ applies check_9b9720f8ac2b_11 e c :=
  matches_iff check_9b9720f8ac2b_11 e c
example : tests check_9b9720f8ac2b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第七条（节选）　鼓励各地区、各部门探索支撑创新发展的知识产权促进和保护工作机制。
鼓励事项
-/
def check_770b46c47394_7 : Rule := ⟨.encourage, "", none, "各地区、各部门探索支撑创新发展的知识产权促进和保护工作机制"⟩
theorem rule_770b46c47394_7 (e : Evidence) (c : Claim) :
    review check_770b46c47394_7 e c = .matchesText ↔ applies check_770b46c47394_7 e c :=
  matches_iff check_770b46c47394_7 e c
example : tests check_770b46c47394_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十六条（节选）　鼓励和支持知识产权权利人、创业投资机构、知识产权服务机构、行业协会等单位和个人探索建立知识产权转化运用新型合作模式。
鼓励与支持事项
-/
def check_770b46c47394_26 : Rule := ⟨.both, "", none, "知识产权权利人、创业投资机构、知识产权服务机构、行业协会等单位和个人探索建立知识产权转化运用新型合作模式"⟩
theorem rule_770b46c47394_26 (e : Evidence) (c : Claim) :
    review check_770b46c47394_26 e c = .matchesText ↔ applies check_770b46c47394_26 e c :=
  matches_iff check_770b46c47394_26 e c
example : tests check_770b46c47394_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十九条（节选）　鼓励权利人运用电子签名、数据加密、区块链等技术获取、固定知识产权证据。
鼓励事项
-/
def check_770b46c47394_39 : Rule := ⟨.encourage, "", none, "权利人运用电子签名、数据加密、区块链等技术获取、固定知识产权证据"⟩
theorem rule_770b46c47394_39 (e : Evidence) (c : Claim) :
    review check_770b46c47394_39 e c = .matchesText ↔ applies check_770b46c47394_39 e c :=
  matches_iff check_770b46c47394_39 e c
example : tests check_770b46c47394_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十条（节选）　鼓励具备知识产权专业知识、技能的志愿者、志愿服务组织提供知识产权志愿服务。
鼓励事项
-/
def check_770b46c47394_50 : Rule := ⟨.encourage, "", none, "具备知识产权专业知识、技能的志愿者、志愿服务组织提供知识产权志愿服务"⟩
theorem rule_770b46c47394_50 (e : Evidence) (c : Claim) :
    review check_770b46c47394_50 e c = .matchesText ↔ applies check_770b46c47394_50 e c :=
  matches_iff check_770b46c47394_50 e c
example : tests check_770b46c47394_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十五条（节选）　鼓励社会组织按照国家有关规定设立知识产权奖项。
鼓励事项
-/
def check_770b46c47394_55 : Rule := ⟨.encourage, "", none, "社会组织按照国家有关规定设立知识产权奖项"⟩
theorem rule_770b46c47394_55 (e : Evidence) (c : Claim) :
    review check_770b46c47394_55 e c = .matchesText ↔ applies check_770b46c47394_55 e c :=
  matches_iff check_770b46c47394_55 e c
example : tests check_770b46c47394_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十四条（节选）　鼓励自然人、法人和非法人组织依法参与石家河遗址的宣传推介、设施建设、游客服务、文化策划、文创产品开发、产业发展等利用活动。
鼓励事项
-/
def check_a11a0060db5d_34 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法参与石家河遗址的宣传推介、设施建设、游客服务、文化策划、文创产品开发、产业发展等利用活动"⟩
theorem rule_a11a0060db5d_34 (e : Evidence) (c : Claim) :
    review check_a11a0060db5d_34 e c = .matchesText ↔ applies check_a11a0060db5d_34 e c :=
  matches_iff check_a11a0060db5d_34 e c
example : tests check_a11a0060db5d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十四条（节选）　鼓励企业事业单位记录自身生产经营、提供服务过程中产生的信用信息；
鼓励事项
-/
def check_6b9207781be9_14 : Rule := ⟨.encourage, "", none, "企业事业单位记录自身生产经营、提供服务过程中产生的信用信息"⟩
theorem rule_6b9207781be9_14 (e : Evidence) (c : Claim) :
    review check_6b9207781be9_14 e c = .matchesText ↔ applies check_6b9207781be9_14 e c :=
  matches_iff check_6b9207781be9_14 e c
example : tests check_6b9207781be9_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十八条（节选）　鼓励单位和个人利用互联网站等现代传播媒体开展科普活动。
鼓励事项
-/
def check_b4ddbfb06af1_18 : Rule := ⟨.encourage, "", none, "单位和个人利用互联网站等现代传播媒体开展科普活动"⟩
theorem rule_b4ddbfb06af1_18 (e : Evidence) (c : Claim) :
    review check_b4ddbfb06af1_18 e c = .matchesText ↔ applies check_b4ddbfb06af1_18 e c :=
  matches_iff check_b4ddbfb06af1_18 e c
example : tests check_b4ddbfb06af1_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第十五条（节选）　鼓励科学技术研究开发机构、高等学校和企业建设或者参与建设公共技术服务平台。
鼓励事项
-/
def check_b5e8166d7f08_15 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校和企业建设或者参与建设公共技术服务平台"⟩
theorem rule_b5e8166d7f08_15 (e : Evidence) (c : Claim) :
    review check_b5e8166d7f08_15 e c = .matchesText ↔ applies check_b5e8166d7f08_15 e c :=
  matches_iff check_b5e8166d7f08_15 e c
example : tests check_b5e8166d7f08_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第二十三条（节选）　支持企业专业技术人员到科学技术研究开发机构、高等学校从事教学研究工作。
支持事项
-/
def check_b5e8166d7f08_23 : Rule := ⟨.support, "", none, "企业专业技术人员到科学技术研究开发机构、高等学校从事教学研究工作"⟩
theorem rule_b5e8166d7f08_23 (e : Evidence) (c : Claim) :
    review check_b5e8166d7f08_23 e c = .matchesText ↔ applies check_b5e8166d7f08_23 e c :=
  matches_iff check_b5e8166d7f08_23 e c
example : tests check_b5e8166d7f08_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第七条（节选）　鼓励和支持老年人参加老年教育活动。
鼓励与支持事项
-/
def check_f8543bf344ec_7 : Rule := ⟨.both, "", none, "老年人参加老年教育活动"⟩
theorem rule_f8543bf344ec_7 (e : Evidence) (c : Claim) :
    review check_f8543bf344ec_7 e c = .matchesText ↔ applies check_f8543bf344ec_7 e c :=
  matches_iff check_f8543bf344ec_7 e c
example : tests check_f8543bf344ec_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十七条（节选）　鼓励和支持高等学校、科研院所、行业协会、企业举办的老年大学、老年学校等面向社会开放办学。
鼓励与支持事项
-/
def check_f8543bf344ec_17 : Rule := ⟨.both, "", none, "高等学校、科研院所、行业协会、企业举办的老年大学、老年学校等面向社会开放办学"⟩
theorem rule_f8543bf344ec_17 (e : Evidence) (c : Claim) :
    review check_f8543bf344ec_17 e c = .matchesText ↔ applies check_f8543bf344ec_17 e c :=
  matches_iff check_f8543bf344ec_17 e c
example : tests check_f8543bf344ec_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十二条（节选）　鼓励志愿服务组织等社会组织依法广泛参与节约用水活动。
鼓励事项
-/
def check_bc94d2a8ca32_32 : Rule := ⟨.encourage, "", none, "志愿服务组织等社会组织依法广泛参与节约用水活动"⟩
theorem rule_bc94d2a8ca32_32 (e : Evidence) (c : Claim) :
    review check_bc94d2a8ca32_32 e c = .matchesText ↔ applies check_bc94d2a8ca32_32 e c :=
  matches_iff check_bc94d2a8ca32_32 e c
example : tests check_bc94d2a8ca32_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十七条（节选）　鼓励单位和个人将收藏的英雄烈士遗物、文献手稿、家书信件等捐赠或者出借给英雄烈士纪念设施保护单位或者管理单位进行展陈和研究。
鼓励事项
-/
def check_ebb28f10c8a3_27 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的英雄烈士遗物、文献手稿、家书信件等捐赠或者出借给英雄烈士纪念设施保护单位或者管理单位进行展陈和研究"⟩
theorem rule_ebb28f10c8a3_27 (e : Evidence) (c : Claim) :
    review check_ebb28f10c8a3_27 e c = .matchesText ↔ applies check_ebb28f10c8a3_27 e c :=
  matches_iff check_ebb28f10c8a3_27 e c
example : tests check_ebb28f10c8a3_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第八条（节选）　支持特殊用药、急救用药的生产。
支持事项
-/
def check_85d358200c7f_8 : Rule := ⟨.support, "", none, "特殊用药、急救用药的生产"⟩
theorem rule_85d358200c7f_8 (e : Evidence) (c : Claim) :
    review check_85d358200c7f_8 e c = .matchesText ↔ applies check_85d358200c7f_8 e c :=
  matches_iff check_85d358200c7f_8 e c
example : tests check_85d358200c7f_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第九条（节选）　鼓励公民、法人和其他组织积极参与质量促进活动。
鼓励事项
-/
def check_6d187b069b10_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织积极参与质量促进活动"⟩
theorem rule_6d187b069b10_9 (e : Evidence) (c : Claim) :
    review check_6d187b069b10_9 e c = .matchesText ↔ applies check_6d187b069b10_9 e c :=
  matches_iff check_6d187b069b10_9 e c
example : tests check_6d187b069b10_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第四十条（节选）　支持企业运用保险手段促进质量提升和新技术、新材料、新模式、新工艺的推广应用。
支持事项
-/
def check_6d187b069b10_40 : Rule := ⟨.support, "", none, "企业运用保险手段促进质量提升和新技术、新材料、新模式、新工艺的推广应用"⟩
theorem rule_6d187b069b10_40 (e : Evidence) (c : Claim) :
    review check_6d187b069b10_40 e c = .matchesText ↔ applies check_6d187b069b10_40 e c :=
  matches_iff check_6d187b069b10_40 e c
example : tests check_6d187b069b10_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十二条（节选）　鼓励发展利用余热、余压、煤矸石和城市垃圾等低热质燃料生产电力、热力的综合利用电厂。
鼓励事项
-/
def check_1e422418cc69_22 : Rule := ⟨.encourage, "", none, "发展利用余热、余压、煤矸石和城市垃圾等低热质燃料生产电力、热力的综合利用电厂"⟩
theorem rule_1e422418cc69_22 (e : Evidence) (c : Claim) :
    review check_1e422418cc69_22 e c = .matchesText ↔ applies check_1e422418cc69_22 e c :=
  matches_iff check_1e422418cc69_22 e c
example : tests check_1e422418cc69_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第九条（节选）　鼓励铁路运输企业建立奖励激励机制。
鼓励事项
-/
def check_de1fa597a792_9 : Rule := ⟨.encourage, "", none, "铁路运输企业建立奖励激励机制"⟩
theorem rule_de1fa597a792_9 (e : Evidence) (c : Claim) :
    review check_de1fa597a792_9 e c = .matchesText ↔ applies check_de1fa597a792_9 e c :=
  matches_iff check_de1fa597a792_9 e c
example : tests check_de1fa597a792_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十三条（节选）　鼓励各类志愿者组织参与应急救援、抗震救灾活动。
鼓励事项
-/
def check_2a344d7569b3_33 : Rule := ⟨.encourage, "", none, "各类志愿者组织参与应急救援、抗震救灾活动"⟩
theorem rule_2a344d7569b3_33 (e : Evidence) (c : Claim) :
    review check_2a344d7569b3_33 e c = .matchesText ↔ applies check_2a344d7569b3_33 e c :=
  matches_iff check_2a344d7569b3_33 e c
example : tests check_2a344d7569b3_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十八条（节选）　鼓励和支持开展非物质文化遗产代表性项目的传承、传播。
鼓励与支持事项
-/
def check_2bdfbe7f95fd_28 : Rule := ⟨.both, "", none, "开展非物质文化遗产代表性项目的传承、传播"⟩
theorem rule_2bdfbe7f95fd_28 (e : Evidence) (c : Claim) :
    review check_2bdfbe7f95fd_28 e c = .matchesText ↔ applies check_2bdfbe7f95fd_28 e c :=
  matches_iff check_2bdfbe7f95fd_28 e c
example : tests check_2bdfbe7f95fd_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十九条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产的科学技术研究和非物质文化遗产保护、保存方法的研究。
鼓励与支持事项
-/
def check_2bdfbe7f95fd_49 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与非物质文化遗产的科学技术研究和非物质文化遗产保护、保存方法的研究"⟩
theorem rule_2bdfbe7f95fd_49 (e : Evidence) (c : Claim) :
    review check_2bdfbe7f95fd_49 e c = .matchesText ↔ applies check_2bdfbe7f95fd_49 e c :=
  matches_iff check_2bdfbe7f95fd_49 e c
example : tests check_2bdfbe7f95fd_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十六条（节选）　鼓励和支持社会工作服务机构等社会组织、社会工作者参与预防未成年人犯罪工作。
鼓励与支持事项
-/
def check_cfc90dae5a2f_16 : Rule := ⟨.both, "", none, "社会工作服务机构等社会组织、社会工作者参与预防未成年人犯罪工作"⟩
theorem rule_cfc90dae5a2f_16 (e : Evidence) (c : Claim) :
    review check_cfc90dae5a2f_16 e c = .matchesText ↔ applies check_cfc90dae5a2f_16 e c :=
  matches_iff check_cfc90dae5a2f_16 e c
example : tests check_cfc90dae5a2f_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第五十条（节选）　鼓励和支持社会组织、企业事业单位和个人通过协议保护和授权管理等方式参与神农架国家公园生态保护活动。
鼓励与支持事项
-/
def check_c51764d30e3d_50 : Rule := ⟨.both, "", none, "社会组织、企业事业单位和个人通过协议保护和授权管理等方式参与神农架国家公园生态保护活动"⟩
theorem rule_c51764d30e3d_50 (e : Evidence) (c : Claim) :
    review check_c51764d30e3d_50 e c = .matchesText ↔ applies check_c51764d30e3d_50 e c :=
  matches_iff check_c51764d30e3d_50 e c
example : tests check_c51764d30e3d_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
