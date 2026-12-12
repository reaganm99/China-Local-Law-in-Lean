import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十一条（节选）　鼓励推行惠企政策免申即享办理模式。
鼓励事项
-/
def check_fdb5285a6d90_41 : Rule := ⟨.encourage, "", none, "推行惠企政策免申即享办理模式"⟩
theorem rule_fdb5285a6d90_41 (e : Evidence) (c : Claim) :
    review check_fdb5285a6d90_41 e c = .matchesText ↔ applies check_fdb5285a6d90_41 e c :=
  matches_iff check_fdb5285a6d90_41 e c
example : tests check_fdb5285a6d90_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十一条（节选）　鼓励和支持市场主体依法开展有利于促进城市国际化的经济、社会、科技、文化等领域的交流合作。
鼓励与支持事项
-/
def check_fdb5285a6d90_61 : Rule := ⟨.both, "", none, "市场主体依法开展有利于促进城市国际化的经济、社会、科技、文化等领域的交流合作"⟩
theorem rule_fdb5285a6d90_61 (e : Evidence) (c : Claim) :
    review check_fdb5285a6d90_61 e c = .matchesText ↔ applies check_fdb5285a6d90_61 e c :=
  matches_iff check_fdb5285a6d90_61 e c
example : tests check_fdb5285a6d90_61 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十三条（节选）　支持民用无人驾驶航空器在快递、即时配送等物流场景的应用。
支持事项
-/
def check_87fabaf35add_23 : Rule := ⟨.support, "", none, "民用无人驾驶航空器在快递、即时配送等物流场景的应用"⟩
theorem rule_87fabaf35add_23 (e : Evidence) (c : Claim) :
    review check_87fabaf35add_23 e c = .matchesText ↔ applies check_87fabaf35add_23 e c :=
  matches_iff check_87fabaf35add_23 e c
example : tests check_87fabaf35add_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十九条（节选）　鼓励科研院所和高等学校开展低空经济相关支撑学科建设。
鼓励事项
-/
def check_87fabaf35add_39 : Rule := ⟨.encourage, "", none, "科研院所和高等学校开展低空经济相关支撑学科建设"⟩
theorem rule_87fabaf35add_39 (e : Evidence) (c : Claim) :
    review check_87fabaf35add_39 e c = .matchesText ↔ applies check_87fabaf35add_39 e c :=
  matches_iff check_87fabaf35add_39 e c
example : tests check_87fabaf35add_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十二条（节选）　鼓励科研院所、高等学校、企业和行业协会参与制定低空经济领域相关标准。
鼓励事项
-/
def check_87fabaf35add_42 : Rule := ⟨.encourage, "", none, "科研院所、高等学校、企业和行业协会参与制定低空经济领域相关标准"⟩
theorem rule_87fabaf35add_42 (e : Evidence) (c : Claim) :
    review check_87fabaf35add_42 e c = .matchesText ↔ applies check_87fabaf35add_42 e c :=
  matches_iff check_87fabaf35add_42 e c
example : tests check_87fabaf35add_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十三条（节选）　鼓励和支持科研院所、高等学校、企业、行业协会等在技术研发、成果转化、人才引育和业态孵化等方面开展交流合作。
鼓励与支持事项
-/
def check_87fabaf35add_43 : Rule := ⟨.both, "", none, "科研院所、高等学校、企业、行业协会等在技术研发、成果转化、人才引育和业态孵化等方面开展交流合作"⟩
theorem rule_87fabaf35add_43 (e : Evidence) (c : Claim) :
    review check_87fabaf35add_43 e c = .matchesText ↔ applies check_87fabaf35add_43 e c :=
  matches_iff check_87fabaf35add_43 e c
example : tests check_87fabaf35add_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十七条（节选）　鼓励从事低空飞行活动的单位或者个人投保其他商业保险。
鼓励事项
-/
def check_87fabaf35add_47 : Rule := ⟨.encourage, "", none, "从事低空飞行活动的单位或者个人投保其他商业保险"⟩
theorem rule_87fabaf35add_47 (e : Evidence) (c : Claim) :
    review check_87fabaf35add_47 e c = .matchesText ↔ applies check_87fabaf35add_47 e c :=
  matches_iff check_87fabaf35add_47 e c
example : tests check_87fabaf35add_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十九条（节选）　鼓励和支持社会力量参与投资体育健身休闲、体育场馆服务、体育培训等体育经营活动。
鼓励与支持事项
-/
def check_5ca36d02107e_19 : Rule := ⟨.both, "", none, "社会力量参与投资体育健身休闲、体育场馆服务、体育培训等体育经营活动"⟩
theorem rule_5ca36d02107e_19 (e : Evidence) (c : Claim) :
    review check_5ca36d02107e_19 e c = .matchesText ↔ applies check_5ca36d02107e_19 e c :=
  matches_iff check_5ca36d02107e_19 e c
example : tests check_5ca36d02107e_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十五条（节选）　支持中小企业通过发行集合债券、集合票据、短期融资券、中期票据、私募债券或者集合信托等方式进行融资。
支持事项
-/
def check_f3e718aa6b43_15 : Rule := ⟨.support, "", none, "中小企业通过发行集合债券、集合票据、短期融资券、中期票据、私募债券或者集合信托等方式进行融资"⟩
theorem rule_f3e718aa6b43_15 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_15 e c = .matchesText ↔ applies check_f3e718aa6b43_15 e c :=
  matches_iff check_f3e718aa6b43_15 e c
example : tests check_f3e718aa6b43_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十八条（节选）　鼓励相关机构或者组织举办创新创业大赛。
鼓励事项
-/
def check_f3e718aa6b43_18 : Rule := ⟨.encourage, "", none, "相关机构或者组织举办创新创业大赛"⟩
theorem rule_f3e718aa6b43_18 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_18 e c = .matchesText ↔ applies check_f3e718aa6b43_18 e c :=
  matches_iff check_f3e718aa6b43_18 e c
example : tests check_f3e718aa6b43_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十九条（节选）　支持中小企业采用新技术、新工艺、新设备、新材料进行技术创新。
支持事项
-/
def check_f3e718aa6b43_19 : Rule := ⟨.support, "", none, "中小企业采用新技术、新工艺、新设备、新材料进行技术创新"⟩
theorem rule_f3e718aa6b43_19 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_19 e c = .matchesText ↔ applies check_f3e718aa6b43_19 e c :=
  matches_iff check_f3e718aa6b43_19 e c
example : tests check_f3e718aa6b43_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十一条（节选）　鼓励中小企业投保知识产权保险。
鼓励事项
-/
def check_f3e718aa6b43_21 : Rule := ⟨.encourage, "", none, "中小企业投保知识产权保险"⟩
theorem rule_f3e718aa6b43_21 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_21 e c = .matchesText ↔ applies check_f3e718aa6b43_21 e c :=
  matches_iff check_f3e718aa6b43_21 e c
example : tests check_f3e718aa6b43_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十二条（节选）　鼓励中小企业参与制订国际标准、国家标准和行业标准。
鼓励事项
-/
def check_f3e718aa6b43_22 : Rule := ⟨.encourage, "", none, "中小企业参与制订国际标准、国家标准和行业标准"⟩
theorem rule_f3e718aa6b43_22 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_22 e c = .matchesText ↔ applies check_f3e718aa6b43_22 e c :=
  matches_iff check_f3e718aa6b43_22 e c
example : tests check_f3e718aa6b43_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十四条（节选）　鼓励支持中小企业提升创新能力、整合要素资源、拓展产业链条、跨界融合发展。
鼓励与支持事项
-/
def check_f3e718aa6b43_24 : Rule := ⟨.both, "", none, "中小企业提升创新能力、整合要素资源、拓展产业链条、跨界融合发展"⟩
theorem rule_f3e718aa6b43_24 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_24 e c = .matchesText ↔ applies check_f3e718aa6b43_24 e c :=
  matches_iff check_f3e718aa6b43_24 e c
example : tests check_f3e718aa6b43_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十五条（节选）　支持金融机构为中小企业提供以应收账款、知识产权、存货、机器设备等为担保物的担保融资。
支持事项
-/
def check_f3e718aa6b43_25 : Rule := ⟨.support, "", none, "金融机构为中小企业提供以应收账款、知识产权、存货、机器设备等为担保物的担保融资"⟩
theorem rule_f3e718aa6b43_25 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_25 e c = .matchesText ↔ applies check_f3e718aa6b43_25 e c :=
  matches_iff check_f3e718aa6b43_25 e c
example : tests check_f3e718aa6b43_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十六条（节选）　鼓励中小企业通过连锁经营、品牌经营等方式实现营销模式创新。
鼓励事项
-/
def check_f3e718aa6b43_26 : Rule := ⟨.encourage, "", none, "中小企业通过连锁经营、品牌经营等方式实现营销模式创新"⟩
theorem rule_f3e718aa6b43_26 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_26 e c = .matchesText ↔ applies check_f3e718aa6b43_26 e c :=
  matches_iff check_f3e718aa6b43_26 e c
example : tests check_f3e718aa6b43_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十四条（节选）　鼓励各类担保机构为中小企业融资提供信用担保。
鼓励事项
-/
def check_f3e718aa6b43_34 : Rule := ⟨.encourage, "", none, "各类担保机构为中小企业融资提供信用担保"⟩
theorem rule_f3e718aa6b43_34 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_34 e c = .matchesText ↔ applies check_f3e718aa6b43_34 e c :=
  matches_iff check_f3e718aa6b43_34 e c
example : tests check_f3e718aa6b43_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十五条（节选）　支持中小企业参加展览展销活动。
支持事项
-/
def check_f3e718aa6b43_35 : Rule := ⟨.support, "", none, "中小企业参加展览展销活动"⟩
theorem rule_f3e718aa6b43_35 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_35 e c = .matchesText ↔ applies check_f3e718aa6b43_35 e c :=
  matches_iff check_f3e718aa6b43_35 e c
example : tests check_f3e718aa6b43_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十一条（节选）　鼓励社会资本参与公共交通建设、运营。
鼓励事项
-/
def check_2d1b19d5a5cd_41 : Rule := ⟨.encourage, "", none, "社会资本参与公共交通建设、运营"⟩
theorem rule_2d1b19d5a5cd_41 (e : Evidence) (c : Claim) :
    review check_2d1b19d5a5cd_41 e c = .matchesText ↔ applies check_2d1b19d5a5cd_41 e c :=
  matches_iff check_2d1b19d5a5cd_41 e c
example : tests check_2d1b19d5a5cd_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十四条（节选）　鼓励农村集体经济组织和社会力量参与农村公路养护工作。
鼓励事项
-/
def check_583625fa1c80_34 : Rule := ⟨.encourage, "", none, "农村集体经济组织和社会力量参与农村公路养护工作"⟩
theorem rule_583625fa1c80_34 (e : Evidence) (c : Claim) :
    review check_583625fa1c80_34 e c = .matchesText ↔ applies check_583625fa1c80_34 e c :=
  matches_iff check_583625fa1c80_34 e c
example : tests check_583625fa1c80_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十九条（节选）　鼓励规划编制部门对一般专项规划实施情况进行动态监测。
鼓励事项
-/
def check_f20523b276f8_29 : Rule := ⟨.encourage, "", none, "规划编制部门对一般专项规划实施情况进行动态监测"⟩
theorem rule_f20523b276f8_29 (e : Evidence) (c : Claim) :
    review check_f20523b276f8_29 e c = .matchesText ↔ applies check_f20523b276f8_29 e c :=
  matches_iff check_f20523b276f8_29 e c
example : tests check_f20523b276f8_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第十三条（节选）　鼓励有条件的其他村庄开展村庄设计。
鼓励事项
-/
def check_11cef00b7965_13 : Rule := ⟨.encourage, "", some "有条件的", "其他村庄开展村庄设计"⟩
theorem rule_11cef00b7965_13 (e : Evidence) (c : Claim) :
    review check_11cef00b7965_13 e c = .matchesText ↔ applies check_11cef00b7965_13 e c :=
  matches_iff check_11cef00b7965_13 e c
example : tests check_11cef00b7965_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十二条（节选）　鼓励有关部门、单位和个人积极参与历史地名的研究、保护和宣传工作。
鼓励事项
-/
def check_38bfce2b8504_52 : Rule := ⟨.encourage, "", none, "有关部门、单位和个人积极参与历史地名的研究、保护和宣传工作"⟩
theorem rule_38bfce2b8504_52 (e : Evidence) (c : Claim) :
    review check_38bfce2b8504_52 e c = .matchesText ↔ applies check_38bfce2b8504_52 e c :=
  matches_iff check_38bfce2b8504_52 e c
example : tests check_38bfce2b8504_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十八条（节选）　鼓励沿岸机关、企业事业单位、住宅小区向社会错时开放停车资源。
鼓励事项
-/
def check_411d801f030f_28 : Rule := ⟨.encourage, "", none, "沿岸机关、企业事业单位、住宅小区向社会错时开放停车资源"⟩
theorem rule_411d801f030f_28 (e : Evidence) (c : Claim) :
    review check_411d801f030f_28 e c = .matchesText ↔ applies check_411d801f030f_28 e c :=
  matches_iff check_411d801f030f_28 e c
example : tests check_411d801f030f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第九条（节选）　鼓励对正在实施见义勇为的人员进行援助；
鼓励事项
-/
def check_58f8394d5e5b_9 : Rule := ⟨.encourage, "", none, "对正在实施见义勇为的人员进行援助"⟩
theorem rule_58f8394d5e5b_9 (e : Evidence) (c : Claim) :
    review check_58f8394d5e5b_9 e c = .matchesText ↔ applies check_58f8394d5e5b_9 e c :=
  matches_iff check_58f8394d5e5b_9 e c
example : tests check_58f8394d5e5b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十九条（节选）　鼓励公民、法人和其他组织向见义勇为基金会、见义勇为人员或者其近亲属捐赠、捐助。
鼓励事项
-/
def check_58f8394d5e5b_49 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向见义勇为基金会、见义勇为人员或者其近亲属捐赠、捐助"⟩
theorem rule_58f8394d5e5b_49 (e : Evidence) (c : Claim) :
    review check_58f8394d5e5b_49 e c = .matchesText ↔ applies check_58f8394d5e5b_49 e c :=
  matches_iff check_58f8394d5e5b_49 e c
example : tests check_58f8394d5e5b_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十一条（节选）　鼓励中介服务机构采取多种形式提升技术能力和服务水平。
鼓励事项
-/
def check_3f1138a69e6d_61 : Rule := ⟨.encourage, "", none, "中介服务机构采取多种形式提升技术能力和服务水平"⟩
theorem rule_3f1138a69e6d_61 (e : Evidence) (c : Claim) :
    review check_3f1138a69e6d_61 e c = .matchesText ↔ applies check_3f1138a69e6d_61 e c :=
  matches_iff check_3f1138a69e6d_61 e c
example : tests check_3f1138a69e6d_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十三条（节选）　鼓励保险机构开发适应各类生产经营单位安全生产保障需求的个性化保险产品。
鼓励事项
-/
def check_3f1138a69e6d_63 : Rule := ⟨.encourage, "", none, "保险机构开发适应各类生产经营单位安全生产保障需求的个性化保险产品"⟩
theorem rule_3f1138a69e6d_63 (e : Evidence) (c : Claim) :
    review check_3f1138a69e6d_63 e c = .matchesText ↔ applies check_3f1138a69e6d_63 e c :=
  matches_iff check_3f1138a69e6d_63 e c
example : tests check_3f1138a69e6d_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十四条（节选）　鼓励工艺美术大师、工艺美术名人、陶瓷艺术大师、陶瓷艺术名人、宜兴紫砂陶制作技艺非物质文化遗产代表性传承人等与中小学校合作开展实践活动。
鼓励事项
-/
def check_922c826c40d6_14 : Rule := ⟨.encourage, "", none, "工艺美术大师、工艺美术名人、陶瓷艺术大师、陶瓷艺术名人、宜兴紫砂陶制作技艺非物质文化遗产代表性传承人等与中小学校合作开展实践活动"⟩
theorem rule_922c826c40d6_14 (e : Evidence) (c : Claim) :
    review check_922c826c40d6_14 e c = .matchesText ↔ applies check_922c826c40d6_14 e c :=
  matches_iff check_922c826c40d6_14 e c
example : tests check_922c826c40d6_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十五条（节选）　支持具备条件的高等学校、职业学校（含技工院校）建立健全宜兴紫砂人才职业教育和培养体系。
支持事项
-/
def check_922c826c40d6_15 : Rule := ⟨.support, "", some "具备条件的", "高等学校、职业学校（含技工院校）建立健全宜兴紫砂人才职业教育和培养体系"⟩
theorem rule_922c826c40d6_15 (e : Evidence) (c : Claim) :
    review check_922c826c40d6_15 e c = .matchesText ↔ applies check_922c826c40d6_15 e c :=
  matches_iff check_922c826c40d6_15 e c
example : tests check_922c826c40d6_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十八条（节选）　鼓励和支持宜兴紫砂与茶、书画、旅游、数字、会展、创意设计等产业融合发展。
鼓励与支持事项
-/
def check_922c826c40d6_18 : Rule := ⟨.both, "", none, "宜兴紫砂与茶、书画、旅游、数字、会展、创意设计等产业融合发展"⟩
theorem rule_922c826c40d6_18 (e : Evidence) (c : Claim) :
    review check_922c826c40d6_18 e c = .matchesText ↔ applies check_922c826c40d6_18 e c :=
  matches_iff check_922c826c40d6_18 e c
example : tests check_922c826c40d6_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五条（节选）　支持老年人组织、慈善组织、志愿服务组织等社会组织在居家养老服务工作中发挥积极作用。
支持事项
-/
def check_61d4f2868fa2_5 : Rule := ⟨.support, "", none, "老年人组织、慈善组织、志愿服务组织等社会组织在居家养老服务工作中发挥积极作用"⟩
theorem rule_61d4f2868fa2_5 (e : Evidence) (c : Claim) :
    review check_61d4f2868fa2_5 e c = .matchesText ↔ applies check_61d4f2868fa2_5 e c :=
  matches_iff check_61d4f2868fa2_5 e c
example : tests check_61d4f2868fa2_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十八条（节选）　支持农村集体经济组织依法为本组织成员居家养老建设相关服务设施。
支持事项
-/
def check_61d4f2868fa2_18 : Rule := ⟨.support, "", none, "农村集体经济组织依法为本组织成员居家养老建设相关服务设施"⟩
theorem rule_61d4f2868fa2_18 (e : Evidence) (c : Claim) :
    review check_61d4f2868fa2_18 e c = .matchesText ↔ applies check_61d4f2868fa2_18 e c :=
  matches_iff check_61d4f2868fa2_18 e c
example : tests check_61d4f2868fa2_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十三条（节选）　鼓励有条件的企业事业单位和社会组织为居家老年人提供助餐服务。
鼓励事项
-/
def check_61d4f2868fa2_23 : Rule := ⟨.encourage, "", some "有条件的", "企业事业单位和社会组织为居家老年人提供助餐服务"⟩
theorem rule_61d4f2868fa2_23 (e : Evidence) (c : Claim) :
    review check_61d4f2868fa2_23 e c = .matchesText ↔ applies check_61d4f2868fa2_23 e c :=
  matches_iff check_61d4f2868fa2_23 e c
example : tests check_61d4f2868fa2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十二条（节选）　鼓励和支持居家养老服务产业与健康、文化、旅游、物业、家政等产业融合发展。
鼓励与支持事项
-/
def check_61d4f2868fa2_42 : Rule := ⟨.both, "", none, "居家养老服务产业与健康、文化、旅游、物业、家政等产业融合发展"⟩
theorem rule_61d4f2868fa2_42 (e : Evidence) (c : Claim) :
    review check_61d4f2868fa2_42 e c = .matchesText ↔ applies check_61d4f2868fa2_42 e c :=
  matches_iff check_61d4f2868fa2_42 e c
example : tests check_61d4f2868fa2_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十一条（节选）　鼓励应用先离场后付费等电子不停车收费系统。
鼓励事项
-/
def check_c19bf90261c5_21 : Rule := ⟨.encourage, "", none, "应用先离场后付费等电子不停车收费系统"⟩
theorem rule_c19bf90261c5_21 (e : Evidence) (c : Claim) :
    review check_c19bf90261c5_21 e c = .matchesText ↔ applies check_c19bf90261c5_21 e c :=
  matches_iff check_c19bf90261c5_21 e c
example : tests check_c19bf90261c5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第十条（节选）　鼓励、支持社会资本参与建设、经营建筑垃圾处理设施和场所。
鼓励与支持事项
-/
def check_48608b8dc31b_10 : Rule := ⟨.both, "", none, "社会资本参与建设、经营建筑垃圾处理设施和场所"⟩
theorem rule_48608b8dc31b_10 (e : Evidence) (c : Claim) :
    review check_48608b8dc31b_10 e c = .matchesText ↔ applies check_48608b8dc31b_10 e c :=
  matches_iff check_48608b8dc31b_10 e c
example : tests check_48608b8dc31b_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十二条（节选）　鼓励社会资本投资建设的工程建设项目使用建筑垃圾资源化利用产品。
鼓励事项
-/
def check_48608b8dc31b_32 : Rule := ⟨.encourage, "", none, "社会资本投资建设的工程建设项目使用建筑垃圾资源化利用产品"⟩
theorem rule_48608b8dc31b_32 (e : Evidence) (c : Claim) :
    review check_48608b8dc31b_32 e c = .matchesText ↔ applies check_48608b8dc31b_32 e c :=
  matches_iff check_48608b8dc31b_32 e c
example : tests check_48608b8dc31b_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十一条（节选）　鼓励单位和个人参与提升建设工程质量的活动。
鼓励事项
-/
def check_baea46f1855e_11 : Rule := ⟨.encourage, "", none, "单位和个人参与提升建设工程质量的活动"⟩
theorem rule_baea46f1855e_11 (e : Evidence) (c : Claim) :
    review check_baea46f1855e_11 e c = .matchesText ↔ applies check_baea46f1855e_11 e c :=
  matches_iff check_baea46f1855e_11 e c
example : tests check_baea46f1855e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十六条（节选）　鼓励房屋安全责任人投保房屋安全类商业保险。
鼓励事项
-/
def check_f073d67d341c_36 : Rule := ⟨.encourage, "", none, "房屋安全责任人投保房屋安全类商业保险"⟩
theorem rule_f073d67d341c_36 (e : Evidence) (c : Claim) :
    review check_f073d67d341c_36 e c = .matchesText ↔ applies check_f073d67d341c_36 e c :=
  matches_iff check_f073d67d341c_36 e c
example : tests check_f073d67d341c_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第六条（节选）　鼓励和支持学生及其家长、教师、社会组织、社会公众以及人大代表、政协委员、专家学者等依法有序参与教育督导相关活动。
鼓励与支持事项
-/
def check_a851c0dc8868_6 : Rule := ⟨.both, "", none, "学生及其家长、教师、社会组织、社会公众以及人大代表、政协委员、专家学者等依法有序参与教育督导相关活动"⟩
theorem rule_a851c0dc8868_6 (e : Evidence) (c : Claim) :
    review check_a851c0dc8868_6 e c = .matchesText ↔ applies check_a851c0dc8868_6 e c :=
  matches_iff check_a851c0dc8868_6 e c
example : tests check_a851c0dc8868_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第七条（节选）　支持运用数字化方式提升科技创新、经济发展、城市建设、生态环境、人文交流等领域国际化水平。
支持事项
-/
def check_0274cc242b2c_7 : Rule := ⟨.support, "", none, "运用数字化方式提升科技创新、经济发展、城市建设、生态环境、人文交流等领域国际化水平"⟩
theorem rule_0274cc242b2c_7 (e : Evidence) (c : Claim) :
    review check_0274cc242b2c_7 e c = .matchesText ↔ applies check_0274cc242b2c_7 e c :=
  matches_iff check_0274cc242b2c_7 e c
example : tests check_0274cc242b2c_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第六条（节选）　鼓励科研机构、高等学校、企业、行业协会等参与制定数据相关的国际标准、国家标准、行业标准和地方标准。
鼓励事项
-/
def check_e2b87a45285a_6 : Rule := ⟨.encourage, "", none, "科研机构、高等学校、企业、行业协会等参与制定数据相关的国际标准、国家标准、行业标准和地方标准"⟩
theorem rule_e2b87a45285a_6 (e : Evidence) (c : Claim) :
    review check_e2b87a45285a_6 e c = .matchesText ↔ applies check_e2b87a45285a_6 e c :=
  matches_iff check_e2b87a45285a_6 e c
example : tests check_e2b87a45285a_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第二十四条（节选）　鼓励企业按照国家统一的会计制度对数据资源进行会计处理。
鼓励事项
-/
def check_e2b87a45285a_24 : Rule := ⟨.encourage, "", none, "企业按照国家统一的会计制度对数据资源进行会计处理"⟩
theorem rule_e2b87a45285a_24 (e : Evidence) (c : Claim) :
    review check_e2b87a45285a_24 e c = .matchesText ↔ applies check_e2b87a45285a_24 e c :=
  matches_iff check_e2b87a45285a_24 e c
example : tests check_e2b87a45285a_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十二条（节选）　鼓励企业设立首席数据官。
鼓励事项
-/
def check_e2b87a45285a_42 : Rule := ⟨.encourage, "", none, "企业设立首席数据官"⟩
theorem rule_e2b87a45285a_42 (e : Evidence) (c : Claim) :
    review check_e2b87a45285a_42 e c = .matchesText ↔ applies check_e2b87a45285a_42 e c :=
  matches_iff check_e2b87a45285a_42 e c
example : tests check_e2b87a45285a_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十一条（节选）　鼓励国家机关、人民团体、企业事业单位、社会组织对其工作人员的文明行为进行表扬奖励。
鼓励事项
-/
def check_f8e4ccbfedfb_11 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位、社会组织对其工作人员的文明行为进行表扬奖励"⟩
theorem rule_f8e4ccbfedfb_11 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_11 e c = .matchesText ↔ applies check_f8e4ccbfedfb_11 e c :=
  matches_iff check_f8e4ccbfedfb_11 e c
example : tests check_f8e4ccbfedfb_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十五条（节选）　鼓励单位和个人开展志愿服务活动。
鼓励事项
-/
def check_f8e4ccbfedfb_15 : Rule := ⟨.encourage, "", none, "单位和个人开展志愿服务活动"⟩
theorem rule_f8e4ccbfedfb_15 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_15 e c = .matchesText ↔ applies check_f8e4ccbfedfb_15 e c :=
  matches_iff check_f8e4ccbfedfb_15 e c
example : tests check_f8e4ccbfedfb_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十六条（节选）　鼓励为他人提供力所能及的帮助。
鼓励事项
-/
def check_f8e4ccbfedfb_16 : Rule := ⟨.encourage, "", none, "为他人提供力所能及的帮助"⟩
theorem rule_f8e4ccbfedfb_16 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_16 e c = .matchesText ↔ applies check_f8e4ccbfedfb_16 e c :=
  matches_iff check_f8e4ccbfedfb_16 e c
example : tests check_f8e4ccbfedfb_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十八条（节选）　鼓励临街宾馆、饭店等经营性场所厕所向社会免费开放。
鼓励事项
-/
def check_f8e4ccbfedfb_18 : Rule := ⟨.encourage, "", none, "临街宾馆、饭店等经营性场所厕所向社会免费开放"⟩
theorem rule_f8e4ccbfedfb_18 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_18 e c = .matchesText ↔ applies check_f8e4ccbfedfb_18 e c :=
  matches_iff check_f8e4ccbfedfb_18 e c
example : tests check_f8e4ccbfedfb_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十九条（节选）　鼓励医疗机构、旅游景区景点等人员密集场所设置母婴室。
鼓励事项
-/
def check_f8e4ccbfedfb_19 : Rule := ⟨.encourage, "", none, "医疗机构、旅游景区景点等人员密集场所设置母婴室"⟩
theorem rule_f8e4ccbfedfb_19 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_19 e c = .matchesText ↔ applies check_f8e4ccbfedfb_19 e c :=
  matches_iff check_f8e4ccbfedfb_19 e c
example : tests check_f8e4ccbfedfb_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十一条（节选）　鼓励各类单位利用本单位场所设施设立公益阅读点、借阅点、漂流书箱。
鼓励事项
-/
def check_f8e4ccbfedfb_21 : Rule := ⟨.encourage, "", none, "各类单位利用本单位场所设施设立公益阅读点、借阅点、漂流书箱"⟩
theorem rule_f8e4ccbfedfb_21 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_21 e c = .matchesText ↔ applies check_f8e4ccbfedfb_21 e c :=
  matches_iff check_f8e4ccbfedfb_21 e c
example : tests check_f8e4ccbfedfb_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十五条（节选）　鼓励利用城乡居民自有住宅依法从事旅游经营活动。
鼓励事项
-/
def check_f83dc4fde213_15 : Rule := ⟨.encourage, "", none, "利用城乡居民自有住宅依法从事旅游经营活动"⟩
theorem rule_f83dc4fde213_15 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_15 e c = .matchesText ↔ applies check_f83dc4fde213_15 e c :=
  matches_iff check_f83dc4fde213_15 e c
example : tests check_f83dc4fde213_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十三条（节选）　支持利用荒山、荒地、荒滩、废弃矿山、岛屿等开发旅游项目。
支持事项
-/
def check_f83dc4fde213_23 : Rule := ⟨.support, "", none, "利用荒山、荒地、荒滩、废弃矿山、岛屿等开发旅游项目"⟩
theorem rule_f83dc4fde213_23 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_23 e c = .matchesText ↔ applies check_f83dc4fde213_23 e c :=
  matches_iff check_f83dc4fde213_23 e c
example : tests check_f83dc4fde213_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十四条（节选）　鼓励各类资本通过参股、兼并、收购、迁移总部等方式组建跨区域、跨行业、跨所有制的旅游企业集团或者经营合作网络。
鼓励事项
-/
def check_f83dc4fde213_24 : Rule := ⟨.encourage, "", none, "各类资本通过参股、兼并、收购、迁移总部等方式组建跨区域、跨行业、跨所有制的旅游企业集团或者经营合作网络"⟩
theorem rule_f83dc4fde213_24 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_24 e c = .matchesText ↔ applies check_f83dc4fde213_24 e c :=
  matches_iff check_f83dc4fde213_24 e c
example : tests check_f83dc4fde213_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十五条（节选）　鼓励信用担保机构为旅游企业提供贷款担保；
鼓励事项
-/
def check_f83dc4fde213_25 : Rule := ⟨.encourage, "", none, "信用担保机构为旅游企业提供贷款担保"⟩
theorem rule_f83dc4fde213_25 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_25 e c = .matchesText ↔ applies check_f83dc4fde213_25 e c :=
  matches_iff check_f83dc4fde213_25 e c
example : tests check_f83dc4fde213_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十六条（节选）　支持符合条件的旅游企业通过发行股票、债券等融资方式进入资本市场。
支持事项
-/
def check_f83dc4fde213_26 : Rule := ⟨.support, "", some "符合条件的", "旅游企业通过发行股票、债券等融资方式进入资本市场"⟩
theorem rule_f83dc4fde213_26 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_26 e c = .matchesText ↔ applies check_f83dc4fde213_26 e c :=
  matches_iff check_f83dc4fde213_26 e c
example : tests check_f83dc4fde213_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十五条（节选）　鼓励、支持具备条件的旅游景区（点）逐步扩大门票价格优惠范围。
鼓励与支持事项
-/
def check_f83dc4fde213_45 : Rule := ⟨.both, "", some "具备条件的", "旅游景区（点）逐步扩大门票价格优惠范围"⟩
theorem rule_f83dc4fde213_45 (e : Evidence) (c : Claim) :
    review check_f83dc4fde213_45 e c = .matchesText ↔ applies check_f83dc4fde213_45 e c :=
  matches_iff check_f83dc4fde213_45 e c
example : tests check_f83dc4fde213_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十六条（节选）　鼓励单位和个人向综合档案馆捐赠、寄存档案。
鼓励事项
-/
def check_494774c1e335_26 : Rule := ⟨.encourage, "", none, "单位和个人向综合档案馆捐赠、寄存档案"⟩
theorem rule_494774c1e335_26 (e : Evidence) (c : Claim) :
    review check_494774c1e335_26 e c = .matchesText ↔ applies check_494774c1e335_26 e c :=
  matches_iff check_494774c1e335_26 e c
example : tests check_494774c1e335_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十三条（节选）　鼓励个人建立私人档案。
鼓励事项
-/
def check_494774c1e335_33 : Rule := ⟨.encourage, "", none, "个人建立私人档案"⟩
theorem rule_494774c1e335_33 (e : Evidence) (c : Claim) :
    review check_494774c1e335_33 e c = .matchesText ↔ applies check_494774c1e335_33 e c :=
  matches_iff check_494774c1e335_33 e c
example : tests check_494774c1e335_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第八条（节选）　鼓励举报人使用自己真实姓名、地址和联系方式。
鼓励事项
-/
def check_814abf84965b_8 : Rule := ⟨.encourage, "", none, "举报人使用自己真实姓名、地址和联系方式"⟩
theorem rule_814abf84965b_8 (e : Evidence) (c : Claim) :
    review check_814abf84965b_8 e c = .matchesText ↔ applies check_814abf84965b_8 e c :=
  matches_iff check_814abf84965b_8 e c
example : tests check_814abf84965b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十三条（节选）　鼓励社会力量通过兴办特殊教育机构等方式参与残疾人教育事业。
鼓励事项
-/
def check_cd04728146cd_23 : Rule := ⟨.encourage, "", none, "社会力量通过兴办特殊教育机构等方式参与残疾人教育事业"⟩
theorem rule_cd04728146cd_23 (e : Evidence) (c : Claim) :
    review check_cd04728146cd_23 e c = .matchesText ↔ applies check_cd04728146cd_23 e c :=
  matches_iff check_cd04728146cd_23 e c
example : tests check_cd04728146cd_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十七条（节选）　鼓励实行排污许可重点管理的企业事业单位和其他生产经营者开展水平衡核算。
鼓励事项
-/
def check_163d6b0a7b41_17 : Rule := ⟨.encourage, "", none, "实行排污许可重点管理的企业事业单位和其他生产经营者开展水平衡核算"⟩
theorem rule_163d6b0a7b41_17 (e : Evidence) (c : Claim) :
    review check_163d6b0a7b41_17 e c = .matchesText ↔ applies check_163d6b0a7b41_17 e c :=
  matches_iff check_163d6b0a7b41_17 e c
example : tests check_163d6b0a7b41_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第二十九条（节选）　鼓励有条件的污水处理厂采用人工湿地等方式配置生态安全缓冲区净化尾水。
鼓励事项
-/
def check_163d6b0a7b41_29 : Rule := ⟨.encourage, "", some "有条件的", "污水处理厂采用人工湿地等方式配置生态安全缓冲区净化尾水"⟩
theorem rule_163d6b0a7b41_29 (e : Evidence) (c : Claim) :
    review check_163d6b0a7b41_29 e c = .matchesText ↔ applies check_163d6b0a7b41_29 e c :=
  matches_iff check_163d6b0a7b41_29 e c
example : tests check_163d6b0a7b41_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第九条（节选）　鼓励、支持社会力量通过投资、捐赠、科学研究、志愿服务等方式参与河道管理、保护和监督。
鼓励与支持事项
-/
def check_5aba2b9d4b26_9 : Rule := ⟨.both, "", none, "社会力量通过投资、捐赠、科学研究、志愿服务等方式参与河道管理、保护和监督"⟩
theorem rule_5aba2b9d4b26_9 (e : Evidence) (c : Claim) :
    review check_5aba2b9d4b26_9 e c = .matchesText ↔ applies check_5aba2b9d4b26_9 e c :=
  matches_iff check_5aba2b9d4b26_9 e c
example : tests check_5aba2b9d4b26_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十四条（节选）　鼓励设置消防车通道智能视频报警系统。
鼓励事项
-/
def check_93335003cc38_24 : Rule := ⟨.encourage, "", none, "设置消防车通道智能视频报警系统"⟩
theorem rule_93335003cc38_24 (e : Evidence) (c : Claim) :
    review check_93335003cc38_24 e c = .matchesText ↔ applies check_93335003cc38_24 e c :=
  matches_iff check_93335003cc38_24 e c
example : tests check_93335003cc38_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十一条（节选）　鼓励用户购买燃气意外伤害保险。
鼓励事项
-/
def check_4034f05c8b82_31 : Rule := ⟨.encourage, "", none, "用户购买燃气意外伤害保险"⟩
theorem rule_4034f05c8b82_31 (e : Evidence) (c : Claim) :
    review check_4034f05c8b82_31 e c = .matchesText ↔ applies check_4034f05c8b82_31 e c :=
  matches_iff check_4034f05c8b82_31 e c
example : tests check_4034f05c8b82_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第六条（节选）　鼓励公民、法人或者其他组织依法开展献血志愿服务；
鼓励事项
-/
def check_9dd445fd9ce9_6 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织依法开展献血志愿服务"⟩
theorem rule_9dd445fd9ce9_6 (e : Evidence) (c : Claim) :
    review check_9dd445fd9ce9_6 e c = .matchesText ↔ applies check_9dd445fd9ce9_6 e c :=
  matches_iff check_9dd445fd9ce9_6 e c
example : tests check_9dd445fd9ce9_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第十七条（节选）　鼓励行业协会、商会选择有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）。
鼓励事项
-/
def check_9dd445fd9ce9_17 : Rule := ⟨.encourage, "", none, "行业协会、商会选择有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）"⟩
theorem rule_9dd445fd9ce9_17 (e : Evidence) (c : Claim) :
    review check_9dd445fd9ce9_17 e c = .matchesText ↔ applies check_9dd445fd9ce9_17 e c :=
  matches_iff check_9dd445fd9ce9_17 e c
example : tests check_9dd445fd9ce9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十二条（节选）　鼓励各级人民政府及有关部门、法人和其他组织对本市无偿献血获奖者给予相应的奖励、优惠和优待。
鼓励事项
-/
def check_9dd445fd9ce9_32 : Rule := ⟨.encourage, "", none, "各级人民政府及有关部门、法人和其他组织对本市无偿献血获奖者给予相应的奖励、优惠和优待"⟩
theorem rule_9dd445fd9ce9_32 (e : Evidence) (c : Claim) :
    review check_9dd445fd9ce9_32 e c = .matchesText ↔ applies check_9dd445fd9ce9_32 e c :=
  matches_iff check_9dd445fd9ce9_32 e c
example : tests check_9dd445fd9ce9_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第八条（节选）　鼓励受益地区与生态保护地区之间建立横向生态补偿制度。
鼓励事项
-/
def check_1699a8a9a1bc_8 : Rule := ⟨.encourage, "", none, "受益地区与生态保护地区之间建立横向生态补偿制度"⟩
theorem rule_1699a8a9a1bc_8 (e : Evidence) (c : Claim) :
    review check_1699a8a9a1bc_8 e c = .matchesText ↔ applies check_1699a8a9a1bc_8 e c :=
  matches_iff check_1699a8a9a1bc_8 e c
example : tests check_1699a8a9a1bc_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第九条（节选）　鼓励引进、研发、应用能够促进生活垃圾减量化、资源化、无害化处理的新技术、新工艺、新材料、新装备。
鼓励事项
-/
def check_9e42d22ba14c_9 : Rule := ⟨.encourage, "", none, "引进、研发、应用能够促进生活垃圾减量化、资源化、无害化处理的新技术、新工艺、新材料、新装备"⟩
theorem rule_9e42d22ba14c_9 (e : Evidence) (c : Claim) :
    review check_9e42d22ba14c_9 e c = .matchesText ↔ applies check_9e42d22ba14c_9 e c :=
  matches_iff check_9e42d22ba14c_9 e c
example : tests check_9e42d22ba14c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十条（节选）　鼓励单位和个人通过捐赠、志愿服务等方式参与生活垃圾分类、回收利用、无害化处理。
鼓励事项
-/
def check_9e42d22ba14c_10 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、志愿服务等方式参与生活垃圾分类、回收利用、无害化处理"⟩
theorem rule_9e42d22ba14c_10 (e : Evidence) (c : Claim) :
    review check_9e42d22ba14c_10 e c = .matchesText ↔ applies check_9e42d22ba14c_10 e c :=
  matches_iff check_9e42d22ba14c_10 e c
example : tests check_9e42d22ba14c_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十九条（节选）　鼓励单位和个人减少使用或者不使用一次性用品。
鼓励事项
-/
def check_9e42d22ba14c_39 : Rule := ⟨.encourage, "", none, "单位和个人减少使用或者不使用一次性用品"⟩
theorem rule_9e42d22ba14c_39 (e : Evidence) (c : Claim) :
    review check_9e42d22ba14c_39 e c = .matchesText ↔ applies check_9e42d22ba14c_39 e c :=
  matches_iff check_9e42d22ba14c_39 e c
example : tests check_9e42d22ba14c_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十三条（节选）　鼓励生产者、销售者、快递企业采取押金返还、以旧换新等措施对其生产、销售、使用的产品及包装物进行回收、再利用。
鼓励事项
-/
def check_9e42d22ba14c_43 : Rule := ⟨.encourage, "", none, "生产者、销售者、快递企业采取押金返还、以旧换新等措施对其生产、销售、使用的产品及包装物进行回收、再利用"⟩
theorem rule_9e42d22ba14c_43 (e : Evidence) (c : Claim) :
    review check_9e42d22ba14c_43 e c = .matchesText ↔ applies check_9e42d22ba14c_43 e c :=
  matches_iff check_9e42d22ba14c_43 e c
example : tests check_9e42d22ba14c_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第八条（节选）　鼓励电梯制造单位、使用单位、维护保养单位单独或者联合投保电梯安全责任保险。
鼓励事项
-/
def check_899c1a097606_8 : Rule := ⟨.encourage, "", none, "电梯制造单位、使用单位、维护保养单位单独或者联合投保电梯安全责任保险"⟩
theorem rule_899c1a097606_8 (e : Evidence) (c : Claim) :
    review check_899c1a097606_8 e c = .matchesText ↔ applies check_899c1a097606_8 e c :=
  matches_iff check_899c1a097606_8 e c
example : tests check_899c1a097606_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第二十九条（节选）　鼓励具备专业知识、技能的志愿者、志愿服务组织依法参与知识产权相关活动。
鼓励事项
-/
def check_dbbea5e914b4_29 : Rule := ⟨.encourage, "", none, "具备专业知识、技能的志愿者、志愿服务组织依法参与知识产权相关活动"⟩
theorem rule_dbbea5e914b4_29 (e : Evidence) (c : Claim) :
    review check_dbbea5e914b4_29 e c = .matchesText ↔ applies check_dbbea5e914b4_29 e c :=
  matches_iff check_dbbea5e914b4_29 e c
example : tests check_dbbea5e914b4_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第二十四条（节选）　鼓励利用存量土地和资产发展社会医疗机构。
鼓励事项
-/
def check_ae5cdf40cfd9_24 : Rule := ⟨.encourage, "", none, "利用存量土地和资产发展社会医疗机构"⟩
theorem rule_ae5cdf40cfd9_24 (e : Evidence) (c : Claim) :
    review check_ae5cdf40cfd9_24 e c = .matchesText ↔ applies check_ae5cdf40cfd9_24 e c :=
  matches_iff check_ae5cdf40cfd9_24 e c
example : tests check_ae5cdf40cfd9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十五条（节选）　鼓励高等学校、科研院所、企业以及其他社会组织主导和参与关键性技术的国际标准、国家标准、行业标准、地方标准和团体标准的制定或者修订。
鼓励事项
-/
def check_89eadd110cc4_15 : Rule := ⟨.encourage, "", none, "高等学校、科研院所、企业以及其他社会组织主导和参与关键性技术的国际标准、国家标准、行业标准、地方标准和团体标准的制定或者修订"⟩
theorem rule_89eadd110cc4_15 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_15 e c = .matchesText ↔ applies check_89eadd110cc4_15 e c :=
  matches_iff check_89eadd110cc4_15 e c
example : tests check_89eadd110cc4_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十八条（节选）　鼓励企业、高等学校、科研院所、科技服务机构等开展利益共享、风险共担的科技成果转化合作。
鼓励事项
-/
def check_89eadd110cc4_18 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研院所、科技服务机构等开展利益共享、风险共担的科技成果转化合作"⟩
theorem rule_89eadd110cc4_18 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_18 e c = .matchesText ↔ applies check_89eadd110cc4_18 e c :=
  matches_iff check_89eadd110cc4_18 e c
example : tests check_89eadd110cc4_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十一条（节选）　支持高等学校、科研院所等开展科学研究、技术开发和社会服务。
支持事项
-/
def check_89eadd110cc4_31 : Rule := ⟨.support, "", none, "高等学校、科研院所等开展科学研究、技术开发和社会服务"⟩
theorem rule_89eadd110cc4_31 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_31 e c = .matchesText ↔ applies check_89eadd110cc4_31 e c :=
  matches_iff check_89eadd110cc4_31 e c
example : tests check_89eadd110cc4_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十三条（节选）　鼓励高等学校、科研院所与本市企业等其他组织在科学研究、技术开发和推广等方面进行多种形式的合作。
鼓励事项
-/
def check_89eadd110cc4_33 : Rule := ⟨.encourage, "", none, "高等学校、科研院所与本市企业等其他组织在科学研究、技术开发和推广等方面进行多种形式的合作"⟩
theorem rule_89eadd110cc4_33 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_33 e c = .matchesText ↔ applies check_89eadd110cc4_33 e c :=
  matches_iff check_89eadd110cc4_33 e c
example : tests check_89eadd110cc4_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十七条（节选）　支持用人单位建立以创新能力、质量、实效、贡献等为导向的市场化科技人才评价体系。
支持事项
-/
def check_89eadd110cc4_37 : Rule := ⟨.support, "", none, "用人单位建立以创新能力、质量、实效、贡献等为导向的市场化科技人才评价体系"⟩
theorem rule_89eadd110cc4_37 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_37 e c = .matchesText ↔ applies check_89eadd110cc4_37 e c :=
  matches_iff check_89eadd110cc4_37 e c
example : tests check_89eadd110cc4_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十七条（节选）　支持老旧商业设施、闲置楼宇、存量工业房产等按照有关规定转型为创新创业载体。
支持事项
-/
def check_89eadd110cc4_47 : Rule := ⟨.support, "", none, "老旧商业设施、闲置楼宇、存量工业房产等按照有关规定转型为创新创业载体"⟩
theorem rule_89eadd110cc4_47 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_47 e c = .matchesText ↔ applies check_89eadd110cc4_47 e c :=
  matches_iff check_89eadd110cc4_47 e c
example : tests check_89eadd110cc4_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十二条（节选）　支持企业、高等学校、科研院所实施知识产权管理规范化建设；
支持事项
-/
def check_89eadd110cc4_52 : Rule := ⟨.support, "", none, "企业、高等学校、科研院所实施知识产权管理规范化建设"⟩
theorem rule_89eadd110cc4_52 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_52 e c = .matchesText ↔ applies check_89eadd110cc4_52 e c :=
  matches_iff check_89eadd110cc4_52 e c
example : tests check_89eadd110cc4_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十三条（节选）　支持企业、高等学校、科研院所申请高技术含量、高价值知识产权；
支持事项
-/
def check_89eadd110cc4_53 : Rule := ⟨.support, "", none, "企业、高等学校、科研院所申请高技术含量、高价值知识产权"⟩
theorem rule_89eadd110cc4_53 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_53 e c = .matchesText ↔ applies check_89eadd110cc4_53 e c :=
  matches_iff check_89eadd110cc4_53 e c
example : tests check_89eadd110cc4_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十一条（节选）　支持科技企业投保科技保险。
支持事项
-/
def check_89eadd110cc4_61 : Rule := ⟨.support, "", none, "科技企业投保科技保险"⟩
theorem rule_89eadd110cc4_61 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_61 e c = .matchesText ↔ applies check_89eadd110cc4_61 e c :=
  matches_iff check_89eadd110cc4_61 e c
example : tests check_89eadd110cc4_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十二条（节选）　支持科技企业通过发行集合债券、集合票据、短期融资券、中期票据、私募债券等方式融资。
支持事项
-/
def check_89eadd110cc4_62 : Rule := ⟨.support, "", none, "科技企业通过发行集合债券、集合票据、短期融资券、中期票据、私募债券等方式融资"⟩
theorem rule_89eadd110cc4_62 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_62 e c = .matchesText ↔ applies check_89eadd110cc4_62 e c :=
  matches_iff check_89eadd110cc4_62 e c
example : tests check_89eadd110cc4_62 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十六条（节选）　鼓励各类科技创新服务机构为科技创新提供研究开发、技术转移、检验检测认证、创业孵化等专业化服务。
鼓励事项
-/
def check_89eadd110cc4_66 : Rule := ⟨.encourage, "", none, "各类科技创新服务机构为科技创新提供研究开发、技术转移、检验检测认证、创业孵化等专业化服务"⟩
theorem rule_89eadd110cc4_66 (e : Evidence) (c : Claim) :
    review check_89eadd110cc4_66 e c = .matchesText ↔ applies check_89eadd110cc4_66 e c :=
  matches_iff check_89eadd110cc4_66 e c
example : tests check_89eadd110cc4_66 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第六条（节选）　鼓励社会力量参与精神卫生工作。
鼓励事项
-/
def check_e19c0cc1029a_6 : Rule := ⟨.encourage, "", none, "社会力量参与精神卫生工作"⟩
theorem rule_e19c0cc1029a_6 (e : Evidence) (c : Claim) :
    review check_e19c0cc1029a_6 e c = .matchesText ↔ applies check_e19c0cc1029a_6 e c :=
  matches_iff check_e19c0cc1029a_6 e c
example : tests check_e19c0cc1029a_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十四条（节选）　鼓励符合条件的综合医院和专科医院、妇幼保健院、中医医院、康复医院、镇卫生院、社区卫生服务中心等开设精神科或者心理科。
鼓励事项
-/
def check_e19c0cc1029a_34 : Rule := ⟨.encourage, "", some "符合条件的", "综合医院和专科医院、妇幼保健院、中医医院、康复医院、镇卫生院、社区卫生服务中心等开设精神科或者心理科"⟩
theorem rule_e19c0cc1029a_34 (e : Evidence) (c : Claim) :
    review check_e19c0cc1029a_34 e c = .matchesText ↔ applies check_e19c0cc1029a_34 e c :=
  matches_iff check_e19c0cc1029a_34 e c
example : tests check_e19c0cc1029a_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第七条（节选）　鼓励社会力量举办或者参与举办职业教育。
鼓励事项
-/
def check_1b9d89d6a25f_7 : Rule := ⟨.encourage, "", none, "社会力量举办或者参与举办职业教育"⟩
theorem rule_1b9d89d6a25f_7 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_7 e c = .matchesText ↔ applies check_1b9d89d6a25f_7 e c :=
  matches_iff check_1b9d89d6a25f_7 e c
example : tests check_1b9d89d6a25f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十一条（节选）　支持符合条件的高水平高等职业学校申办本科层次职业学校；
支持事项
-/
def check_1b9d89d6a25f_11 : Rule := ⟨.support, "", some "符合条件的", "高水平高等职业学校申办本科层次职业学校"⟩
theorem rule_1b9d89d6a25f_11 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_11 e c = .matchesText ↔ applies check_1b9d89d6a25f_11 e c :=
  matches_iff check_1b9d89d6a25f_11 e c
example : tests check_1b9d89d6a25f_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十三条（节选）　支持企业和其他社会力量依法以资本、技术、管理等要素与职业学校合作举办实体性二级学院、产业学院等办学机构和办学项目。
支持事项
-/
def check_1b9d89d6a25f_13 : Rule := ⟨.support, "", none, "企业和其他社会力量依法以资本、技术、管理等要素与职业学校合作举办实体性二级学院、产业学院等办学机构和办学项目"⟩
theorem rule_1b9d89d6a25f_13 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_13 e c = .matchesText ↔ applies check_1b9d89d6a25f_13 e c :=
  matches_iff check_1b9d89d6a25f_13 e c
example : tests check_1b9d89d6a25f_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十七条（节选）　支持职业学校与企业、其他社会力量共建共享生产性实训基地、技能培训基地。
支持事项
-/
def check_1b9d89d6a25f_17 : Rule := ⟨.support, "", none, "职业学校与企业、其他社会力量共建共享生产性实训基地、技能培训基地"⟩
theorem rule_1b9d89d6a25f_17 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_17 e c = .matchesText ↔ applies check_1b9d89d6a25f_17 e c :=
  matches_iff check_1b9d89d6a25f_17 e c
example : tests check_1b9d89d6a25f_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十八条（节选）　鼓励兼职教师参与职业学校的专业建设、课程教学、技术攻关、技艺技能传承等工作。
鼓励事项
-/
def check_1b9d89d6a25f_28 : Rule := ⟨.encourage, "", none, "兼职教师参与职业学校的专业建设、课程教学、技术攻关、技艺技能传承等工作"⟩
theorem rule_1b9d89d6a25f_28 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_28 e c = .matchesText ↔ applies check_1b9d89d6a25f_28 e c :=
  matches_iff check_1b9d89d6a25f_28 e c
example : tests check_1b9d89d6a25f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十二条（节选）　鼓励企业以出让、租赁方式取得土地使用权。
鼓励事项
-/
def check_1b9d89d6a25f_42 : Rule := ⟨.encourage, "", none, "企业以出让、租赁方式取得土地使用权"⟩
theorem rule_1b9d89d6a25f_42 (e : Evidence) (c : Claim) :
    review check_1b9d89d6a25f_42 e c = .matchesText ↔ applies check_1b9d89d6a25f_42 e c :=
  matches_iff check_1b9d89d6a25f_42 e c
example : tests check_1b9d89d6a25f_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十二条（节选）　鼓励车联网应用与运营企业使用车联网专用频率开展车路协同相关应用。
鼓励事项
-/
def check_1449a441bb63_12 : Rule := ⟨.encourage, "", none, "车联网应用与运营企业使用车联网专用频率开展车路协同相关应用"⟩
theorem rule_1449a441bb63_12 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_12 e c = .matchesText ↔ applies check_1449a441bb63_12 e c :=
  matches_iff check_1449a441bb63_12 e c
example : tests check_1449a441bb63_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十九条（节选）　支持开展智能网联汽车异地道路测试和示范应用结果互认。
支持事项
-/
def check_1449a441bb63_19 : Rule := ⟨.support, "", none, "开展智能网联汽车异地道路测试和示范应用结果互认"⟩
theorem rule_1449a441bb63_19 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_19 e c = .matchesText ↔ applies check_1449a441bb63_19 e c :=
  matches_iff check_1449a441bb63_19 e c
example : tests check_1449a441bb63_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十条（节选）　鼓励在智能网联汽车示范应用过程中探索商业模式。
鼓励事项
-/
def check_1449a441bb63_20 : Rule := ⟨.encourage, "", none, "在智能网联汽车示范应用过程中探索商业模式"⟩
theorem rule_1449a441bb63_20 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_20 e c = .matchesText ↔ applies check_1449a441bb63_20 e c :=
  matches_iff check_1449a441bb63_20 e c
example : tests check_1449a441bb63_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十六条（节选）　鼓励和支持车联网领域国家、省科技重大专项和重点研发计划项目研究成果在本地区产业化应用。
鼓励与支持事项
-/
def check_1449a441bb63_26 : Rule := ⟨.both, "", none, "车联网领域国家、省科技重大专项和重点研发计划项目研究成果在本地区产业化应用"⟩
theorem rule_1449a441bb63_26 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_26 e c = .matchesText ↔ applies check_1449a441bb63_26 e c :=
  matches_iff check_1449a441bb63_26 e c
example : tests check_1449a441bb63_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十八条（节选）　鼓励科研院所、高等学校、企业和车联网相关行业协会牵头或者参与制定车联网相关国际标准、国家标准、行业标准和地方标准。
鼓励事项
-/
def check_1449a441bb63_28 : Rule := ⟨.encourage, "", none, "科研院所、高等学校、企业和车联网相关行业协会牵头或者参与制定车联网相关国际标准、国家标准、行业标准和地方标准"⟩
theorem rule_1449a441bb63_28 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_28 e c = .matchesText ↔ applies check_1449a441bb63_28 e c :=
  matches_iff check_1449a441bb63_28 e c
example : tests check_1449a441bb63_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第四十七条（节选）　鼓励科研院所、高等学校、企业引进车联网人才和人才团队。
鼓励事项
-/
def check_1449a441bb63_47 : Rule := ⟨.encourage, "", none, "科研院所、高等学校、企业引进车联网人才和人才团队"⟩
theorem rule_1449a441bb63_47 (e : Evidence) (c : Claim) :
    review check_1449a441bb63_47 e c = .matchesText ↔ applies check_1449a441bb63_47 e c :=
  matches_iff check_1449a441bb63_47 e c
example : tests check_1449a441bb63_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十九条（节选）　鼓励锡剧院团、学校、研究创作机构、代表性传承人在唱腔音乐、表演程式、舞台美术、服装道具、演出展示等方面推动锡剧创新发展。
鼓励事项
-/
def check_dfae19bd5462_19 : Rule := ⟨.encourage, "", none, "锡剧院团、学校、研究创作机构、代表性传承人在唱腔音乐、表演程式、舞台美术、服装道具、演出展示等方面推动锡剧创新发展"⟩
theorem rule_dfae19bd5462_19 (e : Evidence) (c : Claim) :
    review check_dfae19bd5462_19 e c = .matchesText ↔ applies check_dfae19bd5462_19 e c :=
  matches_iff check_dfae19bd5462_19 e c
example : tests check_dfae19bd5462_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第二十二条（节选）　鼓励锡剧创作者、演出团体和相关机构依法对锡剧作品包括剧本、音乐、表演视频等进行著作权登记。
鼓励事项
-/
def check_dfae19bd5462_22 : Rule := ⟨.encourage, "", none, "锡剧创作者、演出团体和相关机构依法对锡剧作品包括剧本、音乐、表演视频等进行著作权登记"⟩
theorem rule_dfae19bd5462_22 (e : Evidence) (c : Claim) :
    review check_dfae19bd5462_22 e c = .matchesText ↔ applies check_dfae19bd5462_22 e c :=
  matches_iff check_dfae19bd5462_22 e c
example : tests check_dfae19bd5462_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
