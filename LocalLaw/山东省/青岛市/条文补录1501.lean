import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十四条（节选）　鼓励外地人员来本市从事个体经营和开办私营企业。
鼓励事项
-/
def check_f5bed2c6b44f_24 : Rule := ⟨.encourage, "", none, "外地人员来本市从事个体经营和开办私营企业"⟩
theorem rule_f5bed2c6b44f_24 (e : Evidence) (c : Claim) :
    review check_f5bed2c6b44f_24 e c = .matchesText ↔ applies check_f5bed2c6b44f_24 e c :=
  matches_iff check_f5bed2c6b44f_24 e c
example : tests check_f5bed2c6b44f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十条（节选）　鼓励中小企业承担或者参与科技计划项目、关键核心技术攻关等创新活动。
鼓励事项
-/
def check_a7b60cb15b17_20 : Rule := ⟨.encourage, "", none, "中小企业承担或者参与科技计划项目、关键核心技术攻关等创新活动"⟩
theorem rule_a7b60cb15b17_20 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_20 e c = .matchesText ↔ applies check_a7b60cb15b17_20 e c :=
  matches_iff check_a7b60cb15b17_20 e c
example : tests check_a7b60cb15b17_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十二条（节选）　鼓励高等学校、科研机构、大型企业等将自有的科研基础设施和大型科学仪器向中小企业开放共享。
鼓励事项
-/
def check_a7b60cb15b17_22 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、大型企业等将自有的科研基础设施和大型科学仪器向中小企业开放共享"⟩
theorem rule_a7b60cb15b17_22 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_22 e c = .matchesText ↔ applies check_a7b60cb15b17_22 e c :=
  matches_iff check_a7b60cb15b17_22 e c
example : tests check_a7b60cb15b17_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十六条（节选）　支持社会资金参与投资中小企业。
支持事项
-/
def check_a7b60cb15b17_26 : Rule := ⟨.support, "", none, "社会资金参与投资中小企业"⟩
theorem rule_a7b60cb15b17_26 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_26 e c = .matchesText ↔ applies check_a7b60cb15b17_26 e c :=
  matches_iff check_a7b60cb15b17_26 e c
example : tests check_a7b60cb15b17_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十一条（节选）　支持中小企业引进和培养符合产业发展需求的专业技术人才和高技能人才。
支持事项
-/
def check_a7b60cb15b17_41 : Rule := ⟨.support, "", none, "中小企业引进和培养符合产业发展需求的专业技术人才和高技能人才"⟩
theorem rule_a7b60cb15b17_41 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_41 e c = .matchesText ↔ applies check_a7b60cb15b17_41 e c :=
  matches_iff check_a7b60cb15b17_41 e c
example : tests check_a7b60cb15b17_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十六条（节选）　支持高技能人才参加境外技术交流、培训。
支持事项
-/
def check_e801fdbc44eb_16 : Rule := ⟨.support, "", none, "高技能人才参加境外技术交流、培训"⟩
theorem rule_e801fdbc44eb_16 (e : Evidence) (c : Claim) :
    review check_e801fdbc44eb_16 e c = .matchesText ↔ applies check_e801fdbc44eb_16 e c :=
  matches_iff check_e801fdbc44eb_16 e c
example : tests check_e801fdbc44eb_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十一条（节选）　支持符合条件的企业开展特级技师、首席技师评聘。
支持事项
-/
def check_e801fdbc44eb_21 : Rule := ⟨.support, "", some "符合条件的", "企业开展特级技师、首席技师评聘"⟩
theorem rule_e801fdbc44eb_21 (e : Evidence) (c : Claim) :
    review check_e801fdbc44eb_21 e c = .matchesText ↔ applies check_e801fdbc44eb_21 e c :=
  matches_iff check_e801fdbc44eb_21 e c
example : tests check_e801fdbc44eb_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十一条（节选）　支持高技能人才参与重大技术革新、科技攻关项目。
支持事项
-/
def check_e801fdbc44eb_31 : Rule := ⟨.support, "", none, "高技能人才参与重大技术革新、科技攻关项目"⟩
theorem rule_e801fdbc44eb_31 (e : Evidence) (c : Claim) :
    review check_e801fdbc44eb_31 e c = .matchesText ↔ applies check_e801fdbc44eb_31 e c :=
  matches_iff check_e801fdbc44eb_31 e c
example : tests check_e801fdbc44eb_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十七条（节选）　鼓励行业协会商会建立行业性纠纷调解或者专业调解组织。
鼓励事项
-/
def check_b9ee649dd88f_17 : Rule := ⟨.encourage, "", none, "行业协会商会建立行业性纠纷调解或者专业调解组织"⟩
theorem rule_b9ee649dd88f_17 (e : Evidence) (c : Claim) :
    review check_b9ee649dd88f_17 e c = .matchesText ↔ applies check_b9ee649dd88f_17 e c :=
  matches_iff check_b9ee649dd88f_17 e c
example : tests check_b9ee649dd88f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十五条（节选）　鼓励法律服务机构为与行政机关、事业单位存在纠纷的市场主体提供法律服务。
鼓励事项
-/
def check_b9ee649dd88f_45 : Rule := ⟨.encourage, "", none, "法律服务机构为与行政机关、事业单位存在纠纷的市场主体提供法律服务"⟩
theorem rule_b9ee649dd88f_45 (e : Evidence) (c : Claim) :
    review check_b9ee649dd88f_45 e c = .matchesText ↔ applies check_b9ee649dd88f_45 e c :=
  matches_iff check_b9ee649dd88f_45 e c
example : tests check_b9ee649dd88f_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五十条（节选）　鼓励新闻媒体发挥舆论监督作用,对损害营商环境的行为和典型案件予以报道。
鼓励事项
-/
def check_b9ee649dd88f_50 : Rule := ⟨.encourage, "", none, "新闻媒体发挥舆论监督作用,对损害营商环境的行为和典型案件予以报道"⟩
theorem rule_b9ee649dd88f_50 (e : Evidence) (c : Claim) :
    review check_b9ee649dd88f_50 e c = .matchesText ↔ applies check_b9ee649dd88f_50 e c :=
  matches_iff check_b9ee649dd88f_50 e c
example : tests check_b9ee649dd88f_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六条（节选）　鼓励社会力量投资建设、经营公共停车场。
鼓励事项
-/
def check_709e18a77cb9_6 : Rule := ⟨.encourage, "", none, "社会力量投资建设、经营公共停车场"⟩
theorem rule_709e18a77cb9_6 (e : Evidence) (c : Claim) :
    review check_709e18a77cb9_6 e c = .matchesText ↔ applies check_709e18a77cb9_6 e c :=
  matches_iff check_709e18a77cb9_6 e c
example : tests check_709e18a77cb9_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十一条（节选）　鼓励国家机关、企业事业单位、社会组织的体育场地设施免费或者低收费向公众开放。
鼓励事项
-/
def check_ee8c890a4a03_21 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织的体育场地设施免费或者低收费向公众开放"⟩
theorem rule_ee8c890a4a03_21 (e : Evidence) (c : Claim) :
    review check_ee8c890a4a03_21 e c = .matchesText ↔ applies check_ee8c890a4a03_21 e c :=
  matches_iff check_ee8c890a4a03_21 e c
example : tests check_ee8c890a4a03_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十六条（节选）　鼓励开展校际体育联赛。
鼓励事项
-/
def check_ee8c890a4a03_26 : Rule := ⟨.encourage, "", none, "开展校际体育联赛"⟩
theorem rule_ee8c890a4a03_26 (e : Evidence) (c : Claim) :
    review check_ee8c890a4a03_26 e c = .matchesText ↔ applies check_ee8c890a4a03_26 e c :=
  matches_iff check_ee8c890a4a03_26 e c
example : tests check_ee8c890a4a03_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十六条（节选）　鼓励家政、物业等企业以及其他社会组织为老年人提供多样化的居家养老服务。
鼓励事项
-/
def check_ad080f2d3d6f_16 : Rule := ⟨.encourage, "", none, "家政、物业等企业以及其他社会组织为老年人提供多样化的居家养老服务"⟩
theorem rule_ad080f2d3d6f_16 (e : Evidence) (c : Claim) :
    review check_ad080f2d3d6f_16 e c = .matchesText ↔ applies check_ad080f2d3d6f_16 e c :=
  matches_iff check_ad080f2d3d6f_16 e c
example : tests check_ad080f2d3d6f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十一条（节选）　鼓励电信企业为社区养老服务中心、养老机构提供优惠的固定电话、宽带互联网费用资费方案。
鼓励事项
-/
def check_ad080f2d3d6f_41 : Rule := ⟨.encourage, "", none, "电信企业为社区养老服务中心、养老机构提供优惠的固定电话、宽带互联网费用资费方案"⟩
theorem rule_ad080f2d3d6f_41 (e : Evidence) (c : Claim) :
    review check_ad080f2d3d6f_41 e c = .matchesText ↔ applies check_ad080f2d3d6f_41 e c :=
  matches_iff check_ad080f2d3d6f_41 e c
example : tests check_ad080f2d3d6f_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第六条（节选）　鼓励单位和个人通过捐赠、资助、提供技术服务等方式参与历史建筑和传统风貌建筑的保护利用工作。
鼓励事项
-/
def check_be1e75f810e4_6 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、资助、提供技术服务等方式参与历史建筑和传统风貌建筑的保护利用工作"⟩
theorem rule_be1e75f810e4_6 (e : Evidence) (c : Claim) :
    review check_be1e75f810e4_6 e c = .matchesText ↔ applies check_be1e75f810e4_6 e c :=
  matches_iff check_be1e75f810e4_6 e c
example : tests check_be1e75f810e4_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十九条（节选）　鼓励和支持对历史建筑和传统风貌建筑进行合理利用。
鼓励与支持事项
-/
def check_be1e75f810e4_29 : Rule := ⟨.both, "", none, "对历史建筑和传统风貌建筑进行合理利用"⟩
theorem rule_be1e75f810e4_29 (e : Evidence) (c : Claim) :
    review check_be1e75f810e4_29 e c = .matchesText ↔ applies check_be1e75f810e4_29 e c :=
  matches_iff check_be1e75f810e4_29 e c
example : tests check_be1e75f810e4_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十九条（节选）　鼓励经营主体制定高于推荐性标准相关技术要求的企业标准、团体标准。
鼓励事项
-/
def check_c76aa3e69189_19 : Rule := ⟨.encourage, "", none, "经营主体制定高于推荐性标准相关技术要求的企业标准、团体标准"⟩
theorem rule_c76aa3e69189_19 (e : Evidence) (c : Claim) :
    review check_c76aa3e69189_19 e c = .matchesText ↔ applies check_c76aa3e69189_19 e c :=
  matches_iff check_c76aa3e69189_19 e c
example : tests check_c76aa3e69189_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十三条（节选）　鼓励大型超市、商场等设置再生资源集中回收站点。
鼓励事项
-/
def check_6334d38d8d0a_13 : Rule := ⟨.encourage, "", none, "大型超市、商场等设置再生资源集中回收站点"⟩
theorem rule_6334d38d8d0a_13 (e : Evidence) (c : Claim) :
    review check_6334d38d8d0a_13 e c = .matchesText ↔ applies check_6334d38d8d0a_13 e c :=
  matches_iff check_6334d38d8d0a_13 e c
example : tests check_6334d38d8d0a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十九条（节选）　鼓励电子商务企业、专业电子商务平台在本市设立物流中心、采购中心、结算中心、运营中心等机构。
鼓励事项
-/
def check_6334d38d8d0a_19 : Rule := ⟨.encourage, "", none, "电子商务企业、专业电子商务平台在本市设立物流中心、采购中心、结算中心、运营中心等机构"⟩
theorem rule_6334d38d8d0a_19 (e : Evidence) (c : Claim) :
    review check_6334d38d8d0a_19 e c = .matchesText ↔ applies check_6334d38d8d0a_19 e c :=
  matches_iff check_6334d38d8d0a_19 e c
example : tests check_6334d38d8d0a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十二条（节选）　支持中小流通企业发展。
支持事项
-/
def check_6334d38d8d0a_22 : Rule := ⟨.support, "", none, "中小流通企业发展"⟩
theorem rule_6334d38d8d0a_22 (e : Evidence) (c : Claim) :
    review check_6334d38d8d0a_22 e c = .matchesText ↔ applies check_6334d38d8d0a_22 e c :=
  matches_iff check_6334d38d8d0a_22 e c
example : tests check_6334d38d8d0a_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十五条（节选）　鼓励经营者采用冷链物流方式储存、加工、运输和销售鲜活农产品。
鼓励事项
-/
def check_6334d38d8d0a_25 : Rule := ⟨.encourage, "", none, "经营者采用冷链物流方式储存、加工、运输和销售鲜活农产品"⟩
theorem rule_6334d38d8d0a_25 (e : Evidence) (c : Claim) :
    review check_6334d38d8d0a_25 e c = .matchesText ↔ applies check_6334d38d8d0a_25 e c :=
  matches_iff check_6334d38d8d0a_25 e c
example : tests check_6334d38d8d0a_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十条（节选）　鼓励社会资本投资开发建设和运营管理地下空间。
鼓励事项
-/
def check_6ec6308781b3_10 : Rule := ⟨.encourage, "", none, "社会资本投资开发建设和运营管理地下空间"⟩
theorem rule_6ec6308781b3_10 (e : Evidence) (c : Claim) :
    review check_6ec6308781b3_10 e c = .matchesText ↔ applies check_6ec6308781b3_10 e c :=
  matches_iff check_6ec6308781b3_10 e c
example : tests check_6ec6308781b3_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十条（节选）　鼓励区域地下空间整体开发建设。
鼓励事项
-/
def check_6ec6308781b3_20 : Rule := ⟨.encourage, "", none, "区域地下空间整体开发建设"⟩
theorem rule_6ec6308781b3_20 (e : Evidence) (c : Claim) :
    review check_6ec6308781b3_20 e c = .matchesText ↔ applies check_6ec6308781b3_20 e c :=
  matches_iff check_6ec6308781b3_20 e c
example : tests check_6ec6308781b3_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第六条（节选）　鼓励城市供水和节约用水新技术、新工艺、新设备、新材料的研究、开发、应用和推广。
鼓励事项
-/
def check_4b925ffb6665_6 : Rule := ⟨.encourage, "", none, "城市供水和节约用水新技术、新工艺、新设备、新材料的研究、开发、应用和推广"⟩
theorem rule_4b925ffb6665_6 (e : Evidence) (c : Claim) :
    review check_4b925ffb6665_6 e c = .matchesText ↔ applies check_4b925ffb6665_6 e c :=
  matches_iff check_4b925ffb6665_6 e c
example : tests check_4b925ffb6665_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十四条（节选）　鼓励公民个人购买公有住宅。
鼓励事项
-/
def check_4b8f453a6c21_14 : Rule := ⟨.encourage, "", none, "公民个人购买公有住宅"⟩
theorem rule_4b8f453a6c21_14 (e : Evidence) (c : Claim) :
    review check_4b8f453a6c21_14 e c = .matchesText ↔ applies check_4b8f453a6c21_14 e c :=
  matches_iff check_4b8f453a6c21_14 e c
example : tests check_4b8f453a6c21_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十八条（节选）　支持地下管线管理维护单位参与综合管廊的投资建设、运营管理。
支持事项
-/
def check_73108cbece54_48 : Rule := ⟨.support, "", none, "地下管线管理维护单位参与综合管廊的投资建设、运营管理"⟩
theorem rule_73108cbece54_48 (e : Evidence) (c : Claim) :
    review check_73108cbece54_48 e c = .matchesText ↔ applies check_73108cbece54_48 e c :=
  matches_iff check_73108cbece54_48 e c
example : tests check_73108cbece54_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第四条（节选）　鼓励节约用水新技术、新工艺、新设备、新材料的研究、开发、推广、应用。
鼓励事项
-/
def check_4d2331ec7b76_4 : Rule := ⟨.encourage, "", none, "节约用水新技术、新工艺、新设备、新材料的研究、开发、推广、应用"⟩
theorem rule_4d2331ec7b76_4 (e : Evidence) (c : Claim) :
    review check_4d2331ec7b76_4 e c = .matchesText ↔ applies check_4d2331ec7b76_4 e c :=
  matches_iff check_4d2331ec7b76_4 e c
example : tests check_4d2331ec7b76_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十六条（节选）　鼓励社会各类康复机构、福利机构为残疾幼儿提供康复帮助。
鼓励事项
-/
def check_a2ace94286c2_26 : Rule := ⟨.encourage, "", none, "社会各类康复机构、福利机构为残疾幼儿提供康复帮助"⟩
theorem rule_a2ace94286c2_26 (e : Evidence) (c : Claim) :
    review check_a2ace94286c2_26 e c = .matchesText ↔ applies check_a2ace94286c2_26 e c :=
  matches_iff check_a2ace94286c2_26 e c
example : tests check_a2ace94286c2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十条（节选）　鼓励企事业单位、社会团体和公民个人捐助学前教育或者出资举办幼儿园。
鼓励事项
-/
def check_a2ace94286c2_40 : Rule := ⟨.encourage, "", none, "企事业单位、社会团体和公民个人捐助学前教育或者出资举办幼儿园"⟩
theorem rule_a2ace94286c2_40 (e : Evidence) (c : Claim) :
    review check_a2ace94286c2_40 e c = .matchesText ↔ applies check_a2ace94286c2_40 e c :=
  matches_iff check_a2ace94286c2_40 e c
example : tests check_a2ace94286c2_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十七条（节选）　鼓励社会团体、企业事业单位、其他组织和个人为有困难的女性青少年就学提供帮助。
鼓励事项
-/
def check_aecad8dee743_17 : Rule := ⟨.encourage, "", none, "社会团体、企业事业单位、其他组织和个人为有困难的女性青少年就学提供帮助"⟩
theorem rule_aecad8dee743_17 (e : Evidence) (c : Claim) :
    review check_aecad8dee743_17 e c = .matchesText ↔ applies check_aecad8dee743_17 e c :=
  matches_iff check_aecad8dee743_17 e c
example : tests check_aecad8dee743_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十六条（节选）　鼓励教师到农村学校任教。
鼓励事项
-/
def check_95d79d4d917f_16 : Rule := ⟨.encourage, "", none, "教师到农村学校任教"⟩
theorem rule_95d79d4d917f_16 (e : Evidence) (c : Claim) :
    review check_95d79d4d917f_16 e c = .matchesText ↔ applies check_95d79d4d917f_16 e c :=
  matches_iff check_95d79d4d917f_16 e c
example : tests check_95d79d4d917f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十八条（节选）　鼓励社会组织、个人向教育发展基金组织捐助专项资金,用于奖励教师或者为教师开展教学、科研提供资助。
鼓励事项
-/
def check_95d79d4d917f_18 : Rule := ⟨.encourage, "", none, "社会组织、个人向教育发展基金组织捐助专项资金,用于奖励教师或者为教师开展教学、科研提供资助"⟩
theorem rule_95d79d4d917f_18 (e : Evidence) (c : Claim) :
    review check_95d79d4d917f_18 e c = .matchesText ↔ applies check_95d79d4d917f_18 e c :=
  matches_iff check_95d79d4d917f_18 e c
example : tests check_95d79d4d917f_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第六条（节选）　鼓励国家工作人员、现役军人、医务人员、教师和高等院校在校学生率先献血。
鼓励事项
-/
def check_64e46ae96f62_6 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人、医务人员、教师和高等院校在校学生率先献血"⟩
theorem rule_64e46ae96f62_6 (e : Evidence) (c : Claim) :
    review check_64e46ae96f62_6 e c = .matchesText ↔ applies check_64e46ae96f62_6 e c :=
  matches_iff check_64e46ae96f62_6 e c
example : tests check_64e46ae96f62_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十二条（节选）　鼓励社会组织和个人无偿提供临时献血场所。
鼓励事项
-/
def check_64e46ae96f62_12 : Rule := ⟨.encourage, "", none, "社会组织和个人无偿提供临时献血场所"⟩
theorem rule_64e46ae96f62_12 (e : Evidence) (c : Claim) :
    review check_64e46ae96f62_12 e c = .matchesText ↔ applies check_64e46ae96f62_12 e c :=
  matches_iff check_64e46ae96f62_12 e c
example : tests check_64e46ae96f62_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第二十二条（节选）　鼓励社会各界为献血者提供优待服务。
鼓励事项
-/
def check_64e46ae96f62_22 : Rule := ⟨.encourage, "", none, "社会各界为献血者提供优待服务"⟩
theorem rule_64e46ae96f62_22 (e : Evidence) (c : Claim) :
    review check_64e46ae96f62_22 e c = .matchesText ↔ applies check_64e46ae96f62_22 e c :=
  matches_iff check_64e46ae96f62_22 e c
example : tests check_64e46ae96f62_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十条（节选）　鼓励单位和个人对生活困难的患病老年人提供援助。
鼓励事项
-/
def check_18ac2ae92b39_10 : Rule := ⟨.encourage, "", none, "单位和个人对生活困难的患病老年人提供援助"⟩
theorem rule_18ac2ae92b39_10 (e : Evidence) (c : Claim) :
    review check_18ac2ae92b39_10 e c = .matchesText ↔ applies check_18ac2ae92b39_10 e c :=
  matches_iff check_18ac2ae92b39_10 e c
example : tests check_18ac2ae92b39_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十四条（节选）　支持老年人对婚前财产进行公证。
支持事项
-/
def check_18ac2ae92b39_14 : Rule := ⟨.support, "", none, "老年人对婚前财产进行公证"⟩
theorem rule_18ac2ae92b39_14 (e : Evidence) (c : Claim) :
    review check_18ac2ae92b39_14 e c = .matchesText ↔ applies check_18ac2ae92b39_14 e c :=
  matches_iff check_18ac2ae92b39_14 e c
example : tests check_18ac2ae92b39_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十五条（节选）　鼓励和支持老年人自愿与其子女及其他亲属就赡养义务的履行签订家庭赡养协议。
鼓励与支持事项
-/
def check_18ac2ae92b39_15 : Rule := ⟨.both, "", none, "老年人自愿与其子女及其他亲属就赡养义务的履行签订家庭赡养协议"⟩
theorem rule_18ac2ae92b39_15 (e : Evidence) (c : Claim) :
    review check_18ac2ae92b39_15 e c = .matchesText ↔ applies check_18ac2ae92b39_15 e c :=
  matches_iff check_18ac2ae92b39_15 e c
example : tests check_18ac2ae92b39_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十九条（节选）　鼓励和支持社会组织或者个人开办养老院、老年公寓、托老所、老年医疗康复机构和老年文化体育活动场所等社会福利设施。
鼓励与支持事项
-/
def check_18ac2ae92b39_19 : Rule := ⟨.both, "", none, "社会组织或者个人开办养老院、老年公寓、托老所、老年医疗康复机构和老年文化体育活动场所等社会福利设施"⟩
theorem rule_18ac2ae92b39_19 (e : Evidence) (c : Claim) :
    review check_18ac2ae92b39_19 e c = .matchesText ↔ applies check_18ac2ae92b39_19 e c :=
  matches_iff check_18ac2ae92b39_19 e c
example : tests check_18ac2ae92b39_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十条（节选）　鼓励社会开办各类老年学校。
鼓励事项
-/
def check_18ac2ae92b39_20 : Rule := ⟨.encourage, "", none, "社会开办各类老年学校"⟩
theorem rule_18ac2ae92b39_20 (e : Evidence) (c : Claim) :
    review check_18ac2ae92b39_20 e c = .matchesText ↔ applies check_18ac2ae92b39_20 e c :=
  matches_iff check_18ac2ae92b39_20 e c
example : tests check_18ac2ae92b39_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六条（节选）　鼓励单位和个人参与市容和环境卫生的文明宣传、引导。
鼓励事项
-/
def check_eabe4aa2086b_6 : Rule := ⟨.encourage, "", none, "单位和个人参与市容和环境卫生的文明宣传、引导"⟩
theorem rule_eabe4aa2086b_6 (e : Evidence) (c : Claim) :
    review check_eabe4aa2086b_6 e c = .matchesText ↔ applies check_eabe4aa2086b_6 e c :=
  matches_iff check_eabe4aa2086b_6 e c
example : tests check_eabe4aa2086b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十六条（节选）　鼓励企业和个人投资建筑废弃物资源化利用项目。
鼓励事项
-/
def check_47a0a6bebe7d_16 : Rule := ⟨.encourage, "", none, "企业和个人投资建筑废弃物资源化利用项目"⟩
theorem rule_47a0a6bebe7d_16 (e : Evidence) (c : Claim) :
    review check_47a0a6bebe7d_16 e c = .matchesText ↔ applies check_47a0a6bebe7d_16 e c :=
  matches_iff check_47a0a6bebe7d_16 e c
example : tests check_47a0a6bebe7d_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十三条（节选）　鼓励国家机关、企业事业单位等在同等条件下优先录用、聘用和录取有志愿服务经历者。
鼓励事项
-/
def check_7c01f934b1eb_23 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位等在同等条件下优先录用、聘用和录取有志愿服务经历者"⟩
theorem rule_7c01f934b1eb_23 (e : Evidence) (c : Claim) :
    review check_7c01f934b1eb_23 e c = .matchesText ↔ applies check_7c01f934b1eb_23 e c :=
  matches_iff check_7c01f934b1eb_23 e c
example : tests check_7c01f934b1eb_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十六条（节选）　鼓励社会组织和个人对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_7c01f934b1eb_26 : Rule := ⟨.encourage, "", none, "社会组织和个人对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_7c01f934b1eb_26 (e : Evidence) (c : Claim) :
    review check_7c01f934b1eb_26 e c = .matchesText ↔ applies check_7c01f934b1eb_26 e c :=
  matches_iff check_7c01f934b1eb_26 e c
example : tests check_7c01f934b1eb_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第七条（节选）　鼓励、支持学生及其家长、社会组织、公众有序参与教育督导工作。
鼓励与支持事项
-/
def check_b1ab4f580d0f_7 : Rule := ⟨.both, "", none, "学生及其家长、社会组织、公众有序参与教育督导工作"⟩
theorem rule_b1ab4f580d0f_7 (e : Evidence) (c : Claim) :
    review check_b1ab4f580d0f_7 e c = .matchesText ↔ applies check_b1ab4f580d0f_7 e c :=
  matches_iff check_b1ab4f580d0f_7 e c
example : tests check_b1ab4f580d0f_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第九条（节选）　鼓励使用节能、节水、废弃物再生利用等有利于环境与资源保护的产品。
鼓励事项
-/
def check_4d9f38e8a458_9 : Rule := ⟨.encourage, "", none, "使用节能、节水、废弃物再生利用等有利于环境与资源保护的产品"⟩
theorem rule_4d9f38e8a458_9 (e : Evidence) (c : Claim) :
    review check_4d9f38e8a458_9 e c = .matchesText ↔ applies check_4d9f38e8a458_9 e c :=
  matches_iff check_4d9f38e8a458_9 e c
example : tests check_4d9f38e8a458_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十九条（节选）　鼓励单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动。
鼓励事项
-/
def check_4d9f38e8a458_19 : Rule := ⟨.encourage, "", none, "单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动"⟩
theorem rule_4d9f38e8a458_19 (e : Evidence) (c : Claim) :
    review check_4d9f38e8a458_19 e c = .matchesText ↔ applies check_4d9f38e8a458_19 e c :=
  matches_iff check_4d9f38e8a458_19 e c
example : tests check_4d9f38e8a458_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十二条（节选）　鼓励利用重要节庆、商贸会展、体育赛事等开发旅游项目和产品。
鼓励事项
-/
def check_bf7935d78eee_22 : Rule := ⟨.encourage, "", none, "利用重要节庆、商贸会展、体育赛事等开发旅游项目和产品"⟩
theorem rule_bf7935d78eee_22 (e : Evidence) (c : Claim) :
    review check_bf7935d78eee_22 e c = .matchesText ↔ applies check_bf7935d78eee_22 e c :=
  matches_iff check_bf7935d78eee_22 e c
example : tests check_bf7935d78eee_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十四条（节选）　鼓励发展田园观光、农业采摘、农耕体验、特色美食等乡村旅游项目。
鼓励事项
-/
def check_bf7935d78eee_24 : Rule := ⟨.encourage, "", none, "发展田园观光、农业采摘、农耕体验、特色美食等乡村旅游项目"⟩
theorem rule_bf7935d78eee_24 (e : Evidence) (c : Claim) :
    review check_bf7935d78eee_24 e c = .matchesText ↔ applies check_bf7935d78eee_24 e c :=
  matches_iff check_bf7935d78eee_24 e c
example : tests check_bf7935d78eee_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十八条（节选）　鼓励有条件的景区、场馆开展夜间游览服务。
鼓励事项
-/
def check_bf7935d78eee_28 : Rule := ⟨.encourage, "", some "有条件的", "景区、场馆开展夜间游览服务"⟩
theorem rule_bf7935d78eee_28 (e : Evidence) (c : Claim) :
    review check_bf7935d78eee_28 e c = .matchesText ↔ applies check_bf7935d78eee_28 e c :=
  matches_iff check_bf7935d78eee_28 e c
example : tests check_bf7935d78eee_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十三条（节选）　鼓励导游参加等级考核。
鼓励事项
-/
def check_bf7935d78eee_33 : Rule := ⟨.encourage, "", none, "导游参加等级考核"⟩
theorem rule_bf7935d78eee_33 (e : Evidence) (c : Claim) :
    review check_bf7935d78eee_33 e c = .matchesText ↔ applies check_bf7935d78eee_33 e c :=
  matches_iff check_bf7935d78eee_33 e c
example : tests check_bf7935d78eee_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十七条（节选）　鼓励和支持社会力量投资旅游业。
鼓励与支持事项
-/
def check_bf7935d78eee_57 : Rule := ⟨.both, "", none, "社会力量投资旅游业"⟩
theorem rule_bf7935d78eee_57 (e : Evidence) (c : Claim) :
    review check_bf7935d78eee_57 e c = .matchesText ↔ applies check_bf7935d78eee_57 e c :=
  matches_iff check_bf7935d78eee_57 e c
example : tests check_bf7935d78eee_57 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十一条（节选）　鼓励职业学校、高等院校开设适合残疾人学习的专业。
鼓励事项
-/
def check_99d386e0fb91_21 : Rule := ⟨.encourage, "", none, "职业学校、高等院校开设适合残疾人学习的专业"⟩
theorem rule_99d386e0fb91_21 (e : Evidence) (c : Claim) :
    review check_99d386e0fb91_21 e c = .matchesText ↔ applies check_99d386e0fb91_21 e c :=
  matches_iff check_99d386e0fb91_21 e c
example : tests check_99d386e0fb91_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十三条（节选）　鼓励和支持无障碍技术产品的研发、推广和使用。
鼓励与支持事项
-/
def check_99d386e0fb91_43 : Rule := ⟨.both, "", none, "无障碍技术产品的研发、推广和使用"⟩
theorem rule_99d386e0fb91_43 (e : Evidence) (c : Claim) :
    review check_99d386e0fb91_43 e c = .matchesText ↔ applies check_99d386e0fb91_43 e c :=
  matches_iff check_99d386e0fb91_43 e c
example : tests check_99d386e0fb91_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十七条（节选）　鼓励各类服务行业从业人员推广手语交流服务。
鼓励事项
-/
def check_99d386e0fb91_47 : Rule := ⟨.encourage, "", none, "各类服务行业从业人员推广手语交流服务"⟩
theorem rule_99d386e0fb91_47 (e : Evidence) (c : Claim) :
    review check_99d386e0fb91_47 e c = .matchesText ↔ applies check_99d386e0fb91_47 e c :=
  matches_iff check_99d386e0fb91_47 e c
example : tests check_99d386e0fb91_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十条（节选）　鼓励发展滨海度假旅游、海洋休闲旅游、海洋科普教育旅游。
鼓励事项
-/
def check_c4af96de9cfd_40 : Rule := ⟨.encourage, "", none, "发展滨海度假旅游、海洋休闲旅游、海洋科普教育旅游"⟩
theorem rule_c4af96de9cfd_40 (e : Evidence) (c : Claim) :
    review check_c4af96de9cfd_40 e c = .matchesText ↔ applies check_c4af96de9cfd_40 e c :=
  matches_iff check_c4af96de9cfd_40 e c
example : tests check_c4af96de9cfd_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十五条（节选）　鼓励社会资本通过自主投资、与政府合作等方式参与海洋牧场建设；
鼓励事项
-/
def check_639bd327ba7c_15 : Rule := ⟨.encourage, "", none, "社会资本通过自主投资、与政府合作等方式参与海洋牧场建设"⟩
theorem rule_639bd327ba7c_15 (e : Evidence) (c : Claim) :
    review check_639bd327ba7c_15 e c = .matchesText ↔ applies check_639bd327ba7c_15 e c :=
  matches_iff check_639bd327ba7c_15 e c
example : tests check_639bd327ba7c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十六条（节选）　鼓励海洋牧场经营者拓展海洋牧场功能,建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场。
鼓励事项
-/
def check_639bd327ba7c_16 : Rule := ⟨.encourage, "", none, "海洋牧场经营者拓展海洋牧场功能,建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场"⟩
theorem rule_639bd327ba7c_16 (e : Evidence) (c : Claim) :
    review check_639bd327ba7c_16 e c = .matchesText ↔ applies check_639bd327ba7c_16 e c :=
  matches_iff check_639bd327ba7c_16 e c
example : tests check_639bd327ba7c_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第八条（节选）　鼓励各类市场主体参与海洋领域投资、建设和运营。
鼓励事项
-/
def check_911482436ee2_8 : Rule := ⟨.encourage, "", none, "各类市场主体参与海洋领域投资、建设和运营"⟩
theorem rule_911482436ee2_8 (e : Evidence) (c : Claim) :
    review check_911482436ee2_8 e c = .matchesText ↔ applies check_911482436ee2_8 e c :=
  matches_iff check_911482436ee2_8 e c
example : tests check_911482436ee2_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第九条（节选）　鼓励国内外组织、个人依法设立科学技术奖项。
鼓励事项
-/
def check_ab0717cf7995_9 : Rule := ⟨.encourage, "", none, "国内外组织、个人依法设立科学技术奖项"⟩
theorem rule_ab0717cf7995_9 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_9 e c = .matchesText ↔ applies check_ab0717cf7995_9 e c :=
  matches_iff check_ab0717cf7995_9 e c
example : tests check_ab0717cf7995_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十二条（节选）　鼓励企业以及其他社会力量通过捐赠、设立基金等方式投入基础研究。
鼓励事项
-/
def check_ab0717cf7995_12 : Rule := ⟨.encourage, "", none, "企业以及其他社会力量通过捐赠、设立基金等方式投入基础研究"⟩
theorem rule_ab0717cf7995_12 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_12 e c = .matchesText ↔ applies check_ab0717cf7995_12 e c :=
  matches_iff check_ab0717cf7995_12 e c
example : tests check_ab0717cf7995_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十九条（节选）　支持开展职工创新创效成果评选、创新创业大赛等活动。
支持事项
-/
def check_ab0717cf7995_29 : Rule := ⟨.support, "", none, "开展职工创新创效成果评选、创新创业大赛等活动"⟩
theorem rule_ab0717cf7995_29 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_29 e c = .matchesText ↔ applies check_ab0717cf7995_29 e c :=
  matches_iff check_ab0717cf7995_29 e c
example : tests check_ab0717cf7995_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十条（节选）　支持企业依法保护本单位的商业秘密。
支持事项
-/
def check_ab0717cf7995_30 : Rule := ⟨.support, "", none, "企业依法保护本单位的商业秘密"⟩
theorem rule_ab0717cf7995_30 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_30 e c = .matchesText ↔ applies check_ab0717cf7995_30 e c :=
  matches_iff check_ab0717cf7995_30 e c
example : tests check_ab0717cf7995_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十二条（节选）　鼓励依法设立科研机构。
鼓励事项
-/
def check_ab0717cf7995_32 : Rule := ⟨.encourage, "", none, "依法设立科研机构"⟩
theorem rule_ab0717cf7995_32 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_32 e c = .matchesText ↔ applies check_ab0717cf7995_32 e c :=
  matches_iff check_ab0717cf7995_32 e c
example : tests check_ab0717cf7995_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十三条（节选）　鼓励企业与科研机构、高等学校建立科学技术人员双向流动机制。
鼓励事项
-/
def check_ab0717cf7995_43 : Rule := ⟨.encourage, "", none, "企业与科研机构、高等学校建立科学技术人员双向流动机制"⟩
theorem rule_ab0717cf7995_43 (e : Evidence) (c : Claim) :
    review check_ab0717cf7995_43 e c = .matchesText ↔ applies check_ab0717cf7995_43 e c :=
  matches_iff check_ab0717cf7995_43 e c
example : tests check_ab0717cf7995_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第八条（节选）　鼓励企业事业单位、社会团体、其他社会组织以及个人投资举办职业教育和对职业教育事业给予资助、捐赠。
鼓励事项
-/
def check_7b4a8b7eb0a5_8 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、其他社会组织以及个人投资举办职业教育和对职业教育事业给予资助、捐赠"⟩
theorem rule_7b4a8b7eb0a5_8 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_8 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_8 e c :=
  matches_iff check_7b4a8b7eb0a5_8 e c
example : tests check_7b4a8b7eb0a5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十六条（节选）　鼓励职业学校引进境外优质教育资源、专业课程、人才培养模式等。
鼓励事项
-/
def check_7b4a8b7eb0a5_16 : Rule := ⟨.encourage, "", none, "职业学校引进境外优质教育资源、专业课程、人才培养模式等"⟩
theorem rule_7b4a8b7eb0a5_16 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_16 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_16 e c :=
  matches_iff check_7b4a8b7eb0a5_16 e c
example : tests check_7b4a8b7eb0a5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十六条（节选）　支持不同层级职业学校之间、职业学校与应用型本科高校之间对口贯通分段培养学生。
支持事项
-/
def check_7b4a8b7eb0a5_26 : Rule := ⟨.support, "", none, "不同层级职业学校之间、职业学校与应用型本科高校之间对口贯通分段培养学生"⟩
theorem rule_7b4a8b7eb0a5_26 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_26 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_26 e c :=
  matches_iff check_7b4a8b7eb0a5_26 e c
example : tests check_7b4a8b7eb0a5_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十七条（节选）　鼓励职业学校毕业生取得多个职业资格证书。
鼓励事项
-/
def check_7b4a8b7eb0a5_27 : Rule := ⟨.encourage, "", none, "职业学校毕业生取得多个职业资格证书"⟩
theorem rule_7b4a8b7eb0a5_27 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_27 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_27 e c :=
  matches_iff check_7b4a8b7eb0a5_27 e c
example : tests check_7b4a8b7eb0a5_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十八条（节选）　鼓励、支持职业学校与企业事业单位及其他组织在合作办学、人才培养、资源共享、共同发展等方面开展合作（以下简称校企合作）。
鼓励与支持事项
-/
def check_7b4a8b7eb0a5_28 : Rule := ⟨.both, "", none, "职业学校与企业事业单位及其他组织在合作办学、人才培养、资源共享、共同发展等方面开展合作（以下简称校企合作）"⟩
theorem rule_7b4a8b7eb0a5_28 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_28 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_28 e c :=
  matches_iff check_7b4a8b7eb0a5_28 e c
example : tests check_7b4a8b7eb0a5_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十七条（节选）　鼓励社会力量投资建设职业教育公共实训基地。
鼓励事项
-/
def check_7b4a8b7eb0a5_47 : Rule := ⟨.encourage, "", none, "社会力量投资建设职业教育公共实训基地"⟩
theorem rule_7b4a8b7eb0a5_47 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_47 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_47 e c :=
  matches_iff check_7b4a8b7eb0a5_47 e c
example : tests check_7b4a8b7eb0a5_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十九条（节选）　支持第三方开展教育质量评价。
支持事项
-/
def check_7b4a8b7eb0a5_49 : Rule := ⟨.support, "", none, "第三方开展教育质量评价"⟩
theorem rule_7b4a8b7eb0a5_49 (e : Evidence) (c : Claim) :
    review check_7b4a8b7eb0a5_49 e c = .matchesText ↔ applies check_7b4a8b7eb0a5_49 e c :=
  matches_iff check_7b4a8b7eb0a5_49 e c
example : tests check_7b4a8b7eb0a5_49 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第九条（节选）　鼓励民间资本以入股方式参与金融机构、金融组织的设立、兼并重组和增资扩股。
鼓励事项
-/
def check_c7aa265ed432_9 : Rule := ⟨.encourage, "", none, "民间资本以入股方式参与金融机构、金融组织的设立、兼并重组和增资扩股"⟩
theorem rule_c7aa265ed432_9 (e : Evidence) (c : Claim) :
    review check_c7aa265ed432_9 e c = .matchesText ↔ applies check_c7aa265ed432_9 e c :=
  matches_iff check_c7aa265ed432_9 e c
example : tests check_c7aa265ed432_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十二条（节选）　鼓励和支持保险机构根据经济社会发展需要创新保险产品和服务模式。
鼓励与支持事项
-/
def check_c7aa265ed432_22 : Rule := ⟨.both, "", none, "保险机构根据经济社会发展需要创新保险产品和服务模式"⟩
theorem rule_c7aa265ed432_22 (e : Evidence) (c : Claim) :
    review check_c7aa265ed432_22 e c = .matchesText ↔ applies check_c7aa265ed432_22 e c :=
  matches_iff check_c7aa265ed432_22 e c
example : tests check_c7aa265ed432_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三十二条（节选）　鼓励和支持高等院校培养适应本市金融发展需要的金融专业人才。
鼓励与支持事项
-/
def check_c7aa265ed432_32 : Rule := ⟨.both, "", none, "高等院校培养适应本市金融发展需要的金融专业人才"⟩
theorem rule_c7aa265ed432_32 (e : Evidence) (c : Claim) :
    review check_c7aa265ed432_32 e c = .matchesText ↔ applies check_c7aa265ed432_32 e c :=
  matches_iff check_c7aa265ed432_32 e c
example : tests check_c7aa265ed432_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
