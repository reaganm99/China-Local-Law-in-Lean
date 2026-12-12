import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第七条（节选）　各级人民政府鼓励、支持敦煌莫高窟保护管理机构发展文化产业和吸纳捐赠、赞助等。
鼓励与支持事项
-/
def check_5c4892e7d977_7 : Rule := ⟨.both, "各级人民政府", none, "敦煌莫高窟保护管理机构发展文化产业和吸纳捐赠、赞助等"⟩
theorem rule_5c4892e7d977_7 (e : Evidence) (c : Claim) :
    review check_5c4892e7d977_7 e c = .matchesText ↔ applies check_5c4892e7d977_7 e c :=
  matches_iff check_5c4892e7d977_7 e c
example : tests check_5c4892e7d977_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十六条（节选）　鼓励企业事业单位和个人采取专利权入股、质押、转让、许可等方式实施专利。
鼓励事项
-/
def check_a8fc664d59d5_16 : Rule := ⟨.encourage, "", none, "企业事业单位和个人采取专利权入股、质押、转让、许可等方式实施专利"⟩
theorem rule_a8fc664d59d5_16 (e : Evidence) (c : Claim) :
    review check_a8fc664d59d5_16 e c = .matchesText ↔ applies check_a8fc664d59d5_16 e c :=
  matches_iff check_a8fc664d59d5_16 e c
example : tests check_a8fc664d59d5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十一条（节选）　支持社会力量举办中医医疗机构和其他中医药健康服务机构。
支持事项
-/
def check_67c369af68a3_11 : Rule := ⟨.support, "", none, "社会力量举办中医医疗机构和其他中医药健康服务机构"⟩
theorem rule_67c369af68a3_11 (e : Evidence) (c : Claim) :
    review check_67c369af68a3_11 e c = .matchesText ↔ applies check_67c369af68a3_11 e c :=
  matches_iff check_67c369af68a3_11 e c
example : tests check_67c369af68a3_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十七条（节选）　鼓励社会力量举办少数民族医医疗机构。
鼓励事项
-/
def check_67c369af68a3_17 : Rule := ⟨.encourage, "", none, "社会力量举办少数民族医医疗机构"⟩
theorem rule_67c369af68a3_17 (e : Evidence) (c : Claim) :
    review check_67c369af68a3_17 e c = .matchesText ↔ applies check_67c369af68a3_17 e c :=
  matches_iff check_67c369af68a3_17 e c
example : tests check_67c369af68a3_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十八条（节选）　鼓励有条件的医院开展中医药循证中心建设和中医经典病房建设；
鼓励事项
-/
def check_67c369af68a3_18 : Rule := ⟨.encourage, "", some "有条件的", "医院开展中医药循证中心建设和中医经典病房建设"⟩
theorem rule_67c369af68a3_18 (e : Evidence) (c : Claim) :
    review check_67c369af68a3_18 e c = .matchesText ↔ applies check_67c369af68a3_18 e c :=
  matches_iff check_67c369af68a3_18 e c
example : tests check_67c369af68a3_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十条（节选）　鼓励科研机构、社会组织开展有关学校安全的教育培训、技术研发、管理研究和宣传评价等活动。
鼓励事项
-/
def check_a5c6ea98f137_10 : Rule := ⟨.encourage, "", none, "科研机构、社会组织开展有关学校安全的教育培训、技术研发、管理研究和宣传评价等活动"⟩
theorem rule_a5c6ea98f137_10 (e : Evidence) (c : Claim) :
    review check_a5c6ea98f137_10 e c = .matchesText ↔ applies check_a5c6ea98f137_10 e c :=
  matches_iff check_a5c6ea98f137_10 e c
example : tests check_a5c6ea98f137_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十五条（节选）　鼓励学校购买无过失责任险和食品安全、体育运动伤害等领域的责任保险。
鼓励事项
-/
def check_a5c6ea98f137_15 : Rule := ⟨.encourage, "", none, "学校购买无过失责任险和食品安全、体育运动伤害等领域的责任保险"⟩
theorem rule_a5c6ea98f137_15 (e : Evidence) (c : Claim) :
    review check_a5c6ea98f137_15 e c = .matchesText ↔ applies check_a5c6ea98f137_15 e c :=
  matches_iff check_a5c6ea98f137_15 e c
example : tests check_a5c6ea98f137_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第七条（节选）　鼓励生产者制定并实施具有竞争力或者高于国家标准、行业标准的企业内控产品质量标准。
鼓励事项
-/
def check_23e5babcda3f_7 : Rule := ⟨.encourage, "", none, "生产者制定并实施具有竞争力或者高于国家标准、行业标准的企业内控产品质量标准"⟩
theorem rule_23e5babcda3f_7 (e : Evidence) (c : Claim) :
    review check_23e5babcda3f_7 e c = .matchesText ↔ applies check_23e5babcda3f_7 e c :=
  matches_iff check_23e5babcda3f_7 e c
example : tests check_23e5babcda3f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十八条（节选）　鼓励符合条件的电力用户、发电企业、售电企业参与电力市场化交易。
鼓励事项
-/
def check_ceb74e470c72_38 : Rule := ⟨.encourage, "", some "符合条件的", "电力用户、发电企业、售电企业参与电力市场化交易"⟩
theorem rule_ceb74e470c72_38 (e : Evidence) (c : Claim) :
    review check_ceb74e470c72_38 e c = .matchesText ↔ applies check_ceb74e470c72_38 e c :=
  matches_iff check_ceb74e470c72_38 e c
example : tests check_ceb74e470c72_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二十三条（节选）　鼓励各类社会资本参与投资中小企业。
鼓励事项
-/
def check_8feb23118829_23 : Rule := ⟨.encourage, "", none, "各类社会资本参与投资中小企业"⟩
theorem rule_8feb23118829_23 (e : Evidence) (c : Claim) :
    review check_8feb23118829_23 e c = .matchesText ↔ applies check_8feb23118829_23 e c :=
  matches_iff check_8feb23118829_23 e c
example : tests check_8feb23118829_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二十五条（节选）　鼓励中小企业通过农村集体用地使用权流转从事农业产业化经营。
鼓励事项
-/
def check_8feb23118829_25 : Rule := ⟨.encourage, "", none, "中小企业通过农村集体用地使用权流转从事农业产业化经营"⟩
theorem rule_8feb23118829_25 (e : Evidence) (c : Claim) :
    review check_8feb23118829_25 e c = .matchesText ↔ applies check_8feb23118829_25 e c :=
  matches_iff check_8feb23118829_25 e c
example : tests check_8feb23118829_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第三十一条（节选）　鼓励中小企业投保知识产权保险；
鼓励事项
-/
def check_8feb23118829_31 : Rule := ⟨.encourage, "", none, "中小企业投保知识产权保险"⟩
theorem rule_8feb23118829_31 (e : Evidence) (c : Claim) :
    review check_8feb23118829_31 e c = .matchesText ↔ applies check_8feb23118829_31 e c :=
  matches_iff check_8feb23118829_31 e c
example : tests check_8feb23118829_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第四十四条（节选）　鼓励、支持市场化服务机构、行业协会、商会、产业联盟等服务资源在中小企业公共服务平台汇集。
鼓励与支持事项
-/
def check_8feb23118829_44 : Rule := ⟨.both, "", none, "市场化服务机构、行业协会、商会、产业联盟等服务资源在中小企业公共服务平台汇集"⟩
theorem rule_8feb23118829_44 (e : Evidence) (c : Claim) :
    review check_8feb23118829_44 e c = .matchesText ↔ applies check_8feb23118829_44 e c :=
  matches_iff check_8feb23118829_44 e c
example : tests check_8feb23118829_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十四条（节选）　鼓励设立风险投资机构和科技贷款担保组织。
鼓励事项
-/
def check_b231509666f4_14 : Rule := ⟨.encourage, "", none, "设立风险投资机构和科技贷款担保组织"⟩
theorem rule_b231509666f4_14 (e : Evidence) (c : Claim) :
    review check_b231509666f4_14 e c = .matchesText ↔ applies check_b231509666f4_14 e c :=
  matches_iff check_b231509666f4_14 e c
example : tests check_b231509666f4_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十一条（节选）　鼓励有科技成果转化实践经验的企业管理和科技人才到研究开发机构、高等院校兼职。
鼓励事项
-/
def check_b231509666f4_21 : Rule := ⟨.encourage, "", none, "有科技成果转化实践经验的企业管理和科技人才到研究开发机构、高等院校兼职"⟩
theorem rule_b231509666f4_21 (e : Evidence) (c : Claim) :
    review check_b231509666f4_21 e c = .matchesText ↔ applies check_b231509666f4_21 e c :=
  matches_iff check_b231509666f4_21 e c
example : tests check_b231509666f4_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十四条（节选）　鼓励开展适合未成年人、妇女、老年人、残疾人生理和心理特点的健身活动。
鼓励事项
-/
def check_646e60b1800d_14 : Rule := ⟨.encourage, "", none, "开展适合未成年人、妇女、老年人、残疾人生理和心理特点的健身活动"⟩
theorem rule_646e60b1800d_14 (e : Evidence) (c : Claim) :
    review check_646e60b1800d_14 e c = .matchesText ↔ applies check_646e60b1800d_14 e c :=
  matches_iff check_646e60b1800d_14 e c
example : tests check_646e60b1800d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十三条（节选）　鼓励企业事业单位和社会组织兴办体育健身服务业。
鼓励事项
-/
def check_646e60b1800d_43 : Rule := ⟨.encourage, "", none, "企业事业单位和社会组织兴办体育健身服务业"⟩
theorem rule_646e60b1800d_43 (e : Evidence) (c : Claim) :
    review check_646e60b1800d_43 e c = .matchesText ↔ applies check_646e60b1800d_43 e c :=
  matches_iff check_646e60b1800d_43 e c
example : tests check_646e60b1800d_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第四十条（节选）　鼓励公民参与公共图书馆志愿服务。
鼓励事项
-/
def check_096982c4a34c_40 : Rule := ⟨.encourage, "", none, "公民参与公共图书馆志愿服务"⟩
theorem rule_096982c4a34c_40 (e : Evidence) (c : Claim) :
    review check_096982c4a34c_40 e c = .matchesText ↔ applies check_096982c4a34c_40 e c :=
  matches_iff check_096982c4a34c_40 e c
example : tests check_096982c4a34c_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十条（节选）　鼓励民间文化团队、文化人才等开展文化惠民服务、文化演出等活动。
鼓励事项
-/
def check_099eb5788a1e_30 : Rule := ⟨.encourage, "", none, "民间文化团队、文化人才等开展文化惠民服务、文化演出等活动"⟩
theorem rule_099eb5788a1e_30 (e : Evidence) (c : Claim) :
    review check_099eb5788a1e_30 e c = .matchesText ↔ applies check_099eb5788a1e_30 e c :=
  matches_iff check_099eb5788a1e_30 e c
example : tests check_099eb5788a1e_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十三条（节选）　鼓励文化社团和组织依托村（社区）综合性文化服务中心就近向公众提供公共文化服务。
鼓励事项
-/
def check_099eb5788a1e_33 : Rule := ⟨.encourage, "", none, "文化社团和组织依托村（社区）综合性文化服务中心就近向公众提供公共文化服务"⟩
theorem rule_099eb5788a1e_33 (e : Evidence) (c : Claim) :
    review check_099eb5788a1e_33 e c = .matchesText ↔ applies check_099eb5788a1e_33 e c :=
  matches_iff check_099eb5788a1e_33 e c
example : tests check_099eb5788a1e_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十四条（节选）　鼓励公民、法人和其他组织参与文化志愿服务。
鼓励事项
-/
def check_099eb5788a1e_34 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与文化志愿服务"⟩
theorem rule_099eb5788a1e_34 (e : Evidence) (c : Claim) :
    review check_099eb5788a1e_34 e c = .matchesText ↔ applies check_099eb5788a1e_34 e c :=
  matches_iff check_099eb5788a1e_34 e c
example : tests check_099eb5788a1e_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十三条（节选）　鼓励高等院校、科研机构科研人员到兰白自创区企业兼职开展研发和成果转化。
鼓励事项
-/
def check_32685eeb93e6_13 : Rule := ⟨.encourage, "", none, "高等院校、科研机构科研人员到兰白自创区企业兼职开展研发和成果转化"⟩
theorem rule_32685eeb93e6_13 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_13 e c = .matchesText ↔ applies check_32685eeb93e6_13 e c :=
  matches_iff check_32685eeb93e6_13 e c
example : tests check_32685eeb93e6_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十八条（节选）　鼓励兰白自创区内企业、高等院校和科研机构建立技术研发中心、产业研究院等新型研发机构。
鼓励事项
-/
def check_32685eeb93e6_18 : Rule := ⟨.encourage, "", none, "兰白自创区内企业、高等院校和科研机构建立技术研发中心、产业研究院等新型研发机构"⟩
theorem rule_32685eeb93e6_18 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_18 e c = .matchesText ↔ applies check_32685eeb93e6_18 e c :=
  matches_iff check_32685eeb93e6_18 e c
example : tests check_32685eeb93e6_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十六条（节选）　鼓励民间资本创办或者参与投资科技创业投资机构；
鼓励事项
-/
def check_32685eeb93e6_26 : Rule := ⟨.encourage, "", none, "民间资本创办或者参与投资科技创业投资机构"⟩
theorem rule_32685eeb93e6_26 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_26 e c = .matchesText ↔ applies check_32685eeb93e6_26 e c :=
  matches_iff check_32685eeb93e6_26 e c
example : tests check_32685eeb93e6_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十八条（节选）　鼓励在兰白自创区内依法设立信用担保机构、再担保机构；
鼓励事项
-/
def check_32685eeb93e6_28 : Rule := ⟨.encourage, "", none, "在兰白自创区内依法设立信用担保机构、再担保机构"⟩
theorem rule_32685eeb93e6_28 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_28 e c = .matchesText ↔ applies check_32685eeb93e6_28 e c :=
  matches_iff check_32685eeb93e6_28 e c
example : tests check_32685eeb93e6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十五条（节选）　支持兰白自创区深化职称制度改革。
支持事项
-/
def check_32685eeb93e6_35 : Rule := ⟨.support, "", none, "兰白自创区深化职称制度改革"⟩
theorem rule_32685eeb93e6_35 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_35 e c = .matchesText ↔ applies check_32685eeb93e6_35 e c :=
  matches_iff check_32685eeb93e6_35 e c
example : tests check_32685eeb93e6_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第四十三条（节选）　鼓励支持医疗机构的专业技术人员向养老服务机构流动。
鼓励与支持事项
-/
def check_cc23b9ca1c1b_43 : Rule := ⟨.both, "", none, "医疗机构的专业技术人员向养老服务机构流动"⟩
theorem rule_cc23b9ca1c1b_43 (e : Evidence) (c : Claim) :
    review check_cc23b9ca1c1b_43 e c = .matchesText ↔ applies check_cc23b9ca1c1b_43 e c :=
  matches_iff check_cc23b9ca1c1b_43 e c
example : tests check_cc23b9ca1c1b_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第九条（节选）　鼓励、支持以科研开发、科研成果转让和科研成果投资入股等方式促进农业机械科研成果的转化。
鼓励与支持事项
-/
def check_34baffc9cf3a_9 : Rule := ⟨.both, "", none, "以科研开发、科研成果转让和科研成果投资入股等方式促进农业机械科研成果的转化"⟩
theorem rule_34baffc9cf3a_9 (e : Evidence) (c : Claim) :
    review check_34baffc9cf3a_9 e c = .matchesText ↔ applies check_34baffc9cf3a_9 e c :=
  matches_iff check_34baffc9cf3a_9 e c
example : tests check_34baffc9cf3a_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十四条（节选）　鼓励、支持农产品生产相关单位和个人申报无公害农产品产地认定。
鼓励与支持事项
-/
def check_f553e5b81196_14 : Rule := ⟨.both, "", none, "农产品生产相关单位和个人申报无公害农产品产地认定"⟩
theorem rule_f553e5b81196_14 (e : Evidence) (c : Claim) :
    review check_f553e5b81196_14 e c = .matchesText ↔ applies check_f553e5b81196_14 e c :=
  matches_iff check_f553e5b81196_14 e c
example : tests check_f553e5b81196_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十五条（节选）　鼓励、支持单位和个人申请无公害农产品、绿色食品、有机农产品的认定认证和农产品地理标志登记。
鼓励与支持事项
-/
def check_f553e5b81196_25 : Rule := ⟨.both, "", none, "单位和个人申请无公害农产品、绿色食品、有机农产品的认定认证和农产品地理标志登记"⟩
theorem rule_f553e5b81196_25 (e : Evidence) (c : Claim) :
    review check_f553e5b81196_25 e c = .matchesText ↔ applies check_f553e5b81196_25 e c :=
  matches_iff check_f553e5b81196_25 e c
example : tests check_f553e5b81196_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第九条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_3f8c023d0159_9 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_3f8c023d0159_9 (e : Evidence) (c : Claim) :
    review check_3f8c023d0159_9 e c = .matchesText ↔ applies check_3f8c023d0159_9 e c :=
  matches_iff check_3f8c023d0159_9 e c
example : tests check_3f8c023d0159_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第二十七条（节选）　鼓励企业和村民自愿出资承担农村生活垃圾日常保洁工作。
鼓励事项
-/
def check_fb350007d8fa_27 : Rule := ⟨.encourage, "", none, "企业和村民自愿出资承担农村生活垃圾日常保洁工作"⟩
theorem rule_fb350007d8fa_27 (e : Evidence) (c : Claim) :
    review check_fb350007d8fa_27 e c = .matchesText ↔ applies check_fb350007d8fa_27 e c :=
  matches_iff check_fb350007d8fa_27 e c
example : tests check_fb350007d8fa_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十三条（节选）　鼓励对非常规水源的开发利用。
鼓励事项
-/
def check_8a8a1fd97796_13 : Rule := ⟨.encourage, "", none, "对非常规水源的开发利用"⟩
theorem rule_8a8a1fd97796_13 (e : Evidence) (c : Claim) :
    review check_8a8a1fd97796_13 e c = .matchesText ↔ applies check_8a8a1fd97796_13 e c :=
  matches_iff check_8a8a1fd97796_13 e c
example : tests check_8a8a1fd97796_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十七条（节选）　鼓励县级以上人民政府建立因饮用水供水设施损坏而造成的财产损失风险防范机制。
鼓励事项
-/
def check_8a8a1fd97796_37 : Rule := ⟨.encourage, "", none, "县级以上人民政府建立因饮用水供水设施损坏而造成的财产损失风险防范机制"⟩
theorem rule_8a8a1fd97796_37 (e : Evidence) (c : Claim) :
    review check_8a8a1fd97796_37 e c = .matchesText ↔ applies check_8a8a1fd97796_37 e c :=
  matches_iff check_8a8a1fd97796_37 e c
example : tests check_8a8a1fd97796_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第九条（节选）　鼓励社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励事项
-/
def check_861fa29a8974_9 : Rule := ⟨.encourage, "", none, "社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_861fa29a8974_9 (e : Evidence) (c : Claim) :
    review check_861fa29a8974_9 e c = .matchesText ↔ applies check_861fa29a8974_9 e c :=
  matches_iff check_861fa29a8974_9 e c
example : tests check_861fa29a8974_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十九条（节选）　鼓励用人单位将反家庭暴力纳入员工行为规范。
鼓励事项
-/
def check_861fa29a8974_19 : Rule := ⟨.encourage, "", none, "用人单位将反家庭暴力纳入员工行为规范"⟩
theorem rule_861fa29a8974_19 (e : Evidence) (c : Claim) :
    review check_861fa29a8974_19 e c = .matchesText ↔ applies check_861fa29a8974_19 e c :=
  matches_iff check_861fa29a8974_19 e c
example : tests check_861fa29a8974_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十五条（节选）　支持房地产开发企业与住房租赁企业合作发展租赁地产。
支持事项
-/
def check_bd49e22160c2_15 : Rule := ⟨.support, "", none, "房地产开发企业与住房租赁企业合作发展租赁地产"⟩
theorem rule_bd49e22160c2_15 (e : Evidence) (c : Claim) :
    review check_bd49e22160c2_15 e c = .matchesText ↔ applies check_bd49e22160c2_15 e c :=
  matches_iff check_bd49e22160c2_15 e c
example : tests check_bd49e22160c2_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第六条（节选）　支持在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇女联合会、妇女小组等妇女组织。
支持事项
-/
def check_572ccde5d809_6 : Rule := ⟨.support, "", none, "在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇女联合会、妇女小组等妇女组织"⟩
theorem rule_572ccde5d809_6 (e : Evidence) (c : Claim) :
    review check_572ccde5d809_6 e c = .matchesText ↔ applies check_572ccde5d809_6 e c :=
  matches_iff check_572ccde5d809_6 e c
example : tests check_572ccde5d809_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十四条（节选）　各级人民政府鼓励企业事业单位、社会团体及个人自愿捐赠和赞助体育事业。
鼓励事项
-/
def check_a6347e270ec6_34 : Rule := ⟨.encourage, "各级人民政府", none, "企业事业单位、社会团体及个人自愿捐赠和赞助体育事业"⟩
theorem rule_a6347e270ec6_34 (e : Evidence) (c : Claim) :
    review check_a6347e270ec6_34 e c = .matchesText ↔ applies check_a6347e270ec6_34 e c :=
  matches_iff check_a6347e270ec6_34 e c
example : tests check_a6347e270ec6_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十二条（节选）　鼓励社会投资主体依法投资或者参与土地整理。
鼓励事项
-/
def check_b31370d62281_22 : Rule := ⟨.encourage, "", none, "社会投资主体依法投资或者参与土地整理"⟩
theorem rule_b31370d62281_22 (e : Evidence) (c : Claim) :
    review check_b31370d62281_22 e c = .matchesText ↔ applies check_b31370d62281_22 e c :=
  matches_iff check_b31370d62281_22 e c
example : tests check_b31370d62281_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十七条（节选）　鼓励农村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_b31370d62281_37 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_b31370d62281_37 (e : Evidence) (c : Claim) :
    review check_b31370d62281_37 e c = .matchesText ↔ applies check_b31370d62281_37 e c :=
  matches_iff check_b31370d62281_37 e c
example : tests check_b31370d62281_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十二条（节选）　鼓励非师范院校毕业生从事教师工作。
鼓励事项
-/
def check_3ffcf0a7a46a_12 : Rule := ⟨.encourage, "", none, "非师范院校毕业生从事教师工作"⟩
theorem rule_3ffcf0a7a46a_12 (e : Evidence) (c : Claim) :
    review check_3ffcf0a7a46a_12 e c = .matchesText ↔ applies check_3ffcf0a7a46a_12 e c :=
  matches_iff check_3ffcf0a7a46a_12 e c
example : tests check_3ffcf0a7a46a_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十八条（节选）　鼓励教师参加各种社会保险。
鼓励事项
-/
def check_3ffcf0a7a46a_18 : Rule := ⟨.encourage, "", none, "教师参加各种社会保险"⟩
theorem rule_3ffcf0a7a46a_18 (e : Evidence) (c : Claim) :
    review check_3ffcf0a7a46a_18 e c = .matchesText ↔ applies check_3ffcf0a7a46a_18 e c :=
  matches_iff check_3ffcf0a7a46a_18 e c
example : tests check_3ffcf0a7a46a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第七条（节选）　支持单位和个人从事开发性渔业养殖生产和培育、推广优良品种。
支持事项
-/
def check_390c586843c6_7 : Rule := ⟨.support, "", none, "单位和个人从事开发性渔业养殖生产和培育、推广优良品种"⟩
theorem rule_390c586843c6_7 (e : Evidence) (c : Claim) :
    review check_390c586843c6_7 e c = .matchesText ↔ applies check_390c586843c6_7 e c :=
  matches_iff check_390c586843c6_7 e c
example : tests check_390c586843c6_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第四十条（节选）　鼓励单位、个人按照防洪规划投资整治河道和修建防洪工程设施。
鼓励事项
-/
def check_1f2c3ed51a00_40 : Rule := ⟨.encourage, "", none, "单位、个人按照防洪规划投资整治河道和修建防洪工程设施"⟩
theorem rule_1f2c3ed51a00_40 (e : Evidence) (c : Claim) :
    review check_1f2c3ed51a00_40 e c = .matchesText ↔ applies check_1f2c3ed51a00_40 e c :=
  matches_iff check_1f2c3ed51a00_40 e c
example : tests check_1f2c3ed51a00_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十二条（节选）　鼓励和支持高等院校毕业生到城乡基层、非公有制企业和中小企业就业。
鼓励与支持事项
-/
def check_dfe0c77d9a1e_12 : Rule := ⟨.both, "", none, "高等院校毕业生到城乡基层、非公有制企业和中小企业就业"⟩
theorem rule_dfe0c77d9a1e_12 (e : Evidence) (c : Claim) :
    review check_dfe0c77d9a1e_12 e c = .matchesText ↔ applies check_dfe0c77d9a1e_12 e c :=
  matches_iff check_dfe0c77d9a1e_12 e c
example : tests check_dfe0c77d9a1e_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十八条（节选）　县级以上人民政府鼓励企业吸纳就业困难人员就业。
鼓励事项
-/
def check_dfe0c77d9a1e_48 : Rule := ⟨.encourage, "县级以上人民政府", none, "企业吸纳就业困难人员就业"⟩
theorem rule_dfe0c77d9a1e_48 (e : Evidence) (c : Claim) :
    review check_dfe0c77d9a1e_48 e c = .matchesText ↔ applies check_dfe0c77d9a1e_48 e c :=
  matches_iff check_dfe0c77d9a1e_48 e c
example : tests check_dfe0c77d9a1e_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第四条（节选）　鼓励在建设工程勘察、设计活动中采用先进技术、先进工艺、先进设备、节能环保的新型材料和现代管理方法。
鼓励事项
-/
def check_87475d177329_4 : Rule := ⟨.encourage, "", none, "在建设工程勘察、设计活动中采用先进技术、先进工艺、先进设备、节能环保的新型材料和现代管理方法"⟩
theorem rule_87475d177329_4 (e : Evidence) (c : Claim) :
    review check_87475d177329_4 e c = .matchesText ↔ applies check_87475d177329_4 e c :=
  matches_iff check_87475d177329_4 e c
example : tests check_87475d177329_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十五条（节选）　鼓励非政府投资的建设工程采用工程量清单计价。
鼓励事项
-/
def check_e2086a87a87f_15 : Rule := ⟨.encourage, "", none, "非政府投资的建设工程采用工程量清单计价"⟩
theorem rule_e2086a87a87f_15 (e : Evidence) (c : Claim) :
    review check_e2086a87a87f_15 e c = .matchesText ↔ applies check_e2086a87a87f_15 e c :=
  matches_iff check_e2086a87a87f_15 e c
example : tests check_e2086a87a87f_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十条（节选）　支持开发区管理机构、开发运营公司和行政事业单位之间按规定实行人员双向交流。
支持事项
-/
def check_a2f21c192f35_10 : Rule := ⟨.support, "", none, "开发区管理机构、开发运营公司和行政事业单位之间按规定实行人员双向交流"⟩
theorem rule_a2f21c192f35_10 (e : Evidence) (c : Claim) :
    review check_a2f21c192f35_10 e c = .matchesText ↔ applies check_a2f21c192f35_10 e c :=
  matches_iff check_a2f21c192f35_10 e c
example : tests check_a2f21c192f35_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十六条（节选）　鼓励已完成开发建设任务、工业或者新型产业用地比例低、产城融合程度高的开发区向城市综合功能区转型。
鼓励事项
-/
def check_a2f21c192f35_16 : Rule := ⟨.encourage, "", none, "已完成开发建设任务、工业或者新型产业用地比例低、产城融合程度高的开发区向城市综合功能区转型"⟩
theorem rule_a2f21c192f35_16 (e : Evidence) (c : Claim) :
    review check_a2f21c192f35_16 e c = .matchesText ↔ applies check_a2f21c192f35_16 e c :=
  matches_iff check_a2f21c192f35_16 e c
example : tests check_a2f21c192f35_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三十三条（节选）　支持民营企业依法参与开发区内公共服务领域的特许经营项目。
支持事项
-/
def check_a2f21c192f35_33 : Rule := ⟨.support, "", none, "民营企业依法参与开发区内公共服务领域的特许经营项目"⟩
theorem rule_a2f21c192f35_33 (e : Evidence) (c : Claim) :
    review check_a2f21c192f35_33 e c = .matchesText ↔ applies check_a2f21c192f35_33 e c :=
  matches_iff check_a2f21c192f35_33 e c
example : tests check_a2f21c192f35_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十二条（节选）　鼓励购买、使用能耗低、污染物排放少的节能型车辆和新能源车辆；
鼓励事项
-/
def check_4a43c0af6082_32 : Rule := ⟨.encourage, "", none, "购买、使用能耗低、污染物排放少的节能型车辆和新能源车辆"⟩
theorem rule_4a43c0af6082_32 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_32 e c = .matchesText ↔ applies check_4a43c0af6082_32 e c :=
  matches_iff check_4a43c0af6082_32 e c
example : tests check_4a43c0af6082_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十七条（节选）　鼓励和支持林业生产者建设林业废弃物和次小薪材、沙生灌木等综合利用项目。
鼓励与支持事项
-/
def check_4a43c0af6082_37 : Rule := ⟨.both, "", none, "林业生产者建设林业废弃物和次小薪材、沙生灌木等综合利用项目"⟩
theorem rule_4a43c0af6082_37 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_37 e c = .matchesText ↔ applies check_4a43c0af6082_37 e c :=
  matches_iff check_4a43c0af6082_37 e c
example : tests check_4a43c0af6082_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十九条（节选）　鼓励和支持对农副产品加工废弃物、废旧农用塑料薄膜等农业固体废弃物进行回收和综合利用；
鼓励与支持事项
-/
def check_4a43c0af6082_39 : Rule := ⟨.both, "", none, "对农副产品加工废弃物、废旧农用塑料薄膜等农业固体废弃物进行回收和综合利用"⟩
theorem rule_4a43c0af6082_39 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_39 e c = .matchesText ↔ applies check_4a43c0af6082_39 e c :=
  matches_iff check_4a43c0af6082_39 e c
example : tests check_4a43c0af6082_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十二条（节选）　鼓励利用废水、废气、废渣和提高矿石回采率、选矿回收率、冶炼回收率、加工材成品率等综合利用适用技术的研究开发、推广应用。
鼓励事项
-/
def check_4a43c0af6082_42 : Rule := ⟨.encourage, "", none, "利用废水、废气、废渣和提高矿石回采率、选矿回收率、冶炼回收率、加工材成品率等综合利用适用技术的研究开发、推广应用"⟩
theorem rule_4a43c0af6082_42 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_42 e c = .matchesText ↔ applies check_4a43c0af6082_42 e c :=
  matches_iff check_4a43c0af6082_42 e c
example : tests check_4a43c0af6082_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十七条（节选）　鼓励因地制宜选用厨余垃圾处理工艺。
鼓励事项
-/
def check_4a43c0af6082_47 : Rule := ⟨.encourage, "", none, "因地制宜选用厨余垃圾处理工艺"⟩
theorem rule_4a43c0af6082_47 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_47 e c = .matchesText ↔ applies check_4a43c0af6082_47 e c :=
  matches_iff check_4a43c0af6082_47 e c
example : tests check_4a43c0af6082_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十九条（节选）　鼓励有条件的城乡道路、机关单位、居民区、公共设施使用太阳能、风能照明。
鼓励事项
-/
def check_4a43c0af6082_49 : Rule := ⟨.encourage, "", some "有条件的", "城乡道路、机关单位、居民区、公共设施使用太阳能、风能照明"⟩
theorem rule_4a43c0af6082_49 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_49 e c = .matchesText ↔ applies check_4a43c0af6082_49 e c :=
  matches_iff check_4a43c0af6082_49 e c
example : tests check_4a43c0af6082_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十条（节选）　鼓励利用粉煤灰、冶炼废渣、脱硫石膏生产新型环保建材和利用粉煤灰筑路、回填、造地。
鼓励事项
-/
def check_4a43c0af6082_50 : Rule := ⟨.encourage, "", none, "利用粉煤灰、冶炼废渣、脱硫石膏生产新型环保建材和利用粉煤灰筑路、回填、造地"⟩
theorem rule_4a43c0af6082_50 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_50 e c = .matchesText ↔ applies check_4a43c0af6082_50 e c :=
  matches_iff check_4a43c0af6082_50 e c
example : tests check_4a43c0af6082_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十六条（节选）　鼓励融资担保机构为资源循环利用的企业提供融资担保。
鼓励事项
-/
def check_4a43c0af6082_56 : Rule := ⟨.encourage, "", none, "融资担保机构为资源循环利用的企业提供融资担保"⟩
theorem rule_4a43c0af6082_56 (e : Evidence) (c : Claim) :
    review check_4a43c0af6082_56 e c = .matchesText ↔ applies check_4a43c0af6082_56 e c :=
  matches_iff check_4a43c0af6082_56 e c
example : tests check_4a43c0af6082_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第七条（节选）　鼓励技术交易中介服务机构为技术交易和科技成果转化提供服务。
鼓励事项
-/
def check_ee87960ac23f_7 : Rule := ⟨.encourage, "", none, "技术交易中介服务机构为技术交易和科技成果转化提供服务"⟩
theorem rule_ee87960ac23f_7 (e : Evidence) (c : Claim) :
    review check_ee87960ac23f_7 e c = .matchesText ↔ applies check_ee87960ac23f_7 e c :=
  matches_iff check_ee87960ac23f_7 e c
example : tests check_ee87960ac23f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十九条（节选）　鼓励数据流通交易主体通过数据交易机构开展数据交易。
鼓励事项
-/
def check_178da1c14f8d_29 : Rule := ⟨.encourage, "", none, "数据流通交易主体通过数据交易机构开展数据交易"⟩
theorem rule_178da1c14f8d_29 (e : Evidence) (c : Claim) :
    review check_178da1c14f8d_29 e c = .matchesText ↔ applies check_178da1c14f8d_29 e c :=
  matches_iff check_178da1c14f8d_29 e c
example : tests check_178da1c14f8d_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二十一条（节选）　鼓励旅游经营者加强与省外、境外旅游经营者的跨区域合作。
鼓励事项
-/
def check_00a1e21648f1_21 : Rule := ⟨.encourage, "", none, "旅游经营者加强与省外、境外旅游经营者的跨区域合作"⟩
theorem rule_00a1e21648f1_21 (e : Evidence) (c : Claim) :
    review check_00a1e21648f1_21 e c = .matchesText ↔ applies check_00a1e21648f1_21 e c :=
  matches_iff check_00a1e21648f1_21 e c
example : tests check_00a1e21648f1_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第五条（节选）　鼓励单位和个人选育林木良种。
鼓励事项
-/
def check_72699bfb0296_5 : Rule := ⟨.encourage, "", none, "单位和个人选育林木良种"⟩
theorem rule_72699bfb0296_5 (e : Evidence) (c : Claim) :
    review check_72699bfb0296_5 e c = .matchesText ↔ applies check_72699bfb0296_5 e c :=
  matches_iff check_72699bfb0296_5 e c
example : tests check_72699bfb0296_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十九条（节选）　鼓励依法设立的学会、协会、商会、联合会等社会团体和产业技术联盟协调相关市场主体按照市场需求共同制定高于国家标准、行业标准和地方标准的团体标准。
鼓励事项
-/
def check_b3cc62ac21d0_19 : Rule := ⟨.encourage, "", none, "依法设立的学会、协会、商会、联合会等社会团体和产业技术联盟协调相关市场主体按照市场需求共同制定高于国家标准、行业标准和地方标准的团体标准"⟩
theorem rule_b3cc62ac21d0_19 (e : Evidence) (c : Claim) :
    review check_b3cc62ac21d0_19 e c = .matchesText ↔ applies check_b3cc62ac21d0_19 e c :=
  matches_iff check_b3cc62ac21d0_19 e c
example : tests check_b3cc62ac21d0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十六条（节选）　鼓励社会团体、企业通过国家标准信息公共服务平台向社会公开其制定的标准并接受社会监督。
鼓励事项
-/
def check_b3cc62ac21d0_26 : Rule := ⟨.encourage, "", none, "社会团体、企业通过国家标准信息公共服务平台向社会公开其制定的标准并接受社会监督"⟩
theorem rule_b3cc62ac21d0_26 (e : Evidence) (c : Claim) :
    review check_b3cc62ac21d0_26 e c = .matchesText ↔ applies check_b3cc62ac21d0_26 e c :=
  matches_iff check_b3cc62ac21d0_26 e c
example : tests check_b3cc62ac21d0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第九条（节选）　鼓励和支持在省内外开展档案工作交流与合作。
鼓励与支持事项
-/
def check_bc9a48e43f00_9 : Rule := ⟨.both, "", none, "在省内外开展档案工作交流与合作"⟩
theorem rule_bc9a48e43f00_9 (e : Evidence) (c : Claim) :
    review check_bc9a48e43f00_9 e c = .matchesText ↔ applies check_bc9a48e43f00_9 e c :=
  matches_iff check_bc9a48e43f00_9 e c
example : tests check_bc9a48e43f00_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十三条（节选）　鼓励和支持部门档案馆、企业事业单位档案馆向社会开放档案。
鼓励与支持事项
-/
def check_bc9a48e43f00_33 : Rule := ⟨.both, "", none, "部门档案馆、企业事业单位档案馆向社会开放档案"⟩
theorem rule_bc9a48e43f00_33 (e : Evidence) (c : Claim) :
    review check_bc9a48e43f00_33 e c = .matchesText ↔ applies check_bc9a48e43f00_33 e c :=
  matches_iff check_bc9a48e43f00_33 e c
example : tests check_bc9a48e43f00_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织建设数字档案室。
鼓励与支持事项
-/
def check_bc9a48e43f00_40 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位和其他组织建设数字档案室"⟩
theorem rule_bc9a48e43f00_40 (e : Evidence) (c : Claim) :
    review check_bc9a48e43f00_40 e c = .matchesText ↔ applies check_bc9a48e43f00_40 e c :=
  matches_iff check_bc9a48e43f00_40 e c
example : tests check_bc9a48e43f00_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第五条（节选）　鼓励和支持水利工程设施管理保护与利用先进科学技术的研究、推广和应用。
鼓励与支持事项
-/
def check_a3309b8c371f_5 : Rule := ⟨.both, "", none, "水利工程设施管理保护与利用先进科学技术的研究、推广和应用"⟩
theorem rule_a3309b8c371f_5 (e : Evidence) (c : Claim) :
    review check_a3309b8c371f_5 e c = .matchesText ↔ applies check_a3309b8c371f_5 e c :=
  matches_iff check_a3309b8c371f_5 e c
example : tests check_a3309b8c371f_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第十二条（节选）　鼓励引导金融、保险和社会资本投资甘味农产品品牌建设。
鼓励事项
-/
def check_8507c6f5107d_12 : Rule := ⟨.encourage, "", none, "引导金融、保险和社会资本投资甘味农产品品牌建设"⟩
theorem rule_8507c6f5107d_12 (e : Evidence) (c : Claim) :
    review check_8507c6f5107d_12 e c = .matchesText ↔ applies check_8507c6f5107d_12 e c :=
  matches_iff check_8507c6f5107d_12 e c
example : tests check_8507c6f5107d_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第八条（节选）　鼓励社会资本按照国家有关规定参与电信设施的建设和保护。
鼓励事项
-/
def check_2b94c47f8c63_8 : Rule := ⟨.encourage, "", none, "社会资本按照国家有关规定参与电信设施的建设和保护"⟩
theorem rule_2b94c47f8c63_8 (e : Evidence) (c : Claim) :
    review check_2b94c47f8c63_8 e c = .matchesText ↔ applies check_2b94c47f8c63_8 e c :=
  matches_iff check_2b94c47f8c63_8 e c
example : tests check_2b94c47f8c63_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十八条（节选）　鼓励和支持人大代表、政协委员、律师、行业领域专业人员、有执法司法工作经历的退休人员和热心调解、群众认可的社会人士参与矛盾纠纷调处化解。
鼓励与支持事项
-/
def check_0a64da2d4846_38 : Rule := ⟨.both, "", none, "人大代表、政协委员、律师、行业领域专业人员、有执法司法工作经历的退休人员和热心调解、群众认可的社会人士参与矛盾纠纷调处化解"⟩
theorem rule_0a64da2d4846_38 (e : Evidence) (c : Claim) :
    review check_0a64da2d4846_38 e c = .matchesText ↔ applies check_0a64da2d4846_38 e c :=
  matches_iff check_0a64da2d4846_38 e c
example : tests check_0a64da2d4846_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十四条（节选）　鼓励有条件的地方建立知识产权质押融资风险补偿、知识产权质押财产处置、知识产权评估等机制。
鼓励事项
-/
def check_564b468649c5_24 : Rule := ⟨.encourage, "", some "有条件的", "地方建立知识产权质押融资风险补偿、知识产权质押财产处置、知识产权评估等机制"⟩
theorem rule_564b468649c5_24 (e : Evidence) (c : Claim) :
    review check_564b468649c5_24 e c = .matchesText ↔ applies check_564b468649c5_24 e c :=
  matches_iff check_564b468649c5_24 e c
example : tests check_564b468649c5_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十六条（节选）　鼓励信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息。
鼓励事项
-/
def check_8569de9331d4_26 : Rule := ⟨.encourage, "", none, "信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息"⟩
theorem rule_8569de9331d4_26 (e : Evidence) (c : Claim) :
    review check_8569de9331d4_26 e c = .matchesText ↔ applies check_8569de9331d4_26 e c :=
  matches_iff check_8569de9331d4_26 e c
example : tests check_8569de9331d4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十一条（节选）　鼓励国家机关及金融机构开发信贷、融资等方面的信用产品。
鼓励事项
-/
def check_8569de9331d4_41 : Rule := ⟨.encourage, "", none, "国家机关及金融机构开发信贷、融资等方面的信用产品"⟩
theorem rule_8569de9331d4_41 (e : Evidence) (c : Claim) :
    review check_8569de9331d4_41 e c = .matchesText ↔ applies check_8569de9331d4_41 e c :=
  matches_iff check_8569de9331d4_41 e c
example : tests check_8569de9331d4_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十二条（节选）　鼓励有关部门和单位与信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作。
鼓励事项
-/
def check_8569de9331d4_52 : Rule := ⟨.encourage, "", none, "有关部门和单位与信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作"⟩
theorem rule_8569de9331d4_52 (e : Evidence) (c : Claim) :
    review check_8569de9331d4_52 e c = .matchesText ↔ applies check_8569de9331d4_52 e c :=
  matches_iff check_8569de9331d4_52 e c
example : tests check_8569de9331d4_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第七条（节选）　鼓励、支持社会力量参与社会救助。
鼓励与支持事项
-/
def check_341d47226214_7 : Rule := ⟨.both, "", none, "社会力量参与社会救助"⟩
theorem rule_341d47226214_7 (e : Evidence) (c : Claim) :
    review check_341d47226214_7 e c = .matchesText ↔ applies check_341d47226214_7 e c :=
  matches_iff check_341d47226214_7 e c
example : tests check_341d47226214_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第八条（节选）　鼓励和支持社会力量广泛参与禁毒宣传、戒毒科研、戒毒康复和戒毒社会公益服务。
鼓励与支持事项
-/
def check_1856cfe5cbc9_8 : Rule := ⟨.both, "", none, "社会力量广泛参与禁毒宣传、戒毒科研、戒毒康复和戒毒社会公益服务"⟩
theorem rule_1856cfe5cbc9_8 (e : Evidence) (c : Claim) :
    review check_1856cfe5cbc9_8 e c = .matchesText ↔ applies check_1856cfe5cbc9_8 e c :=
  matches_iff check_1856cfe5cbc9_8 e c
example : tests check_1856cfe5cbc9_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十三条（节选）　鼓励科学技术团体和科技工作者依靠科技致富。
鼓励事项
-/
def check_084502eb7457_13 : Rule := ⟨.encourage, "", none, "科学技术团体和科技工作者依靠科技致富"⟩
theorem rule_084502eb7457_13 (e : Evidence) (c : Claim) :
    review check_084502eb7457_13 e c = .matchesText ↔ applies check_084502eb7457_13 e c :=
  matches_iff check_084502eb7457_13 e c
example : tests check_084502eb7457_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第九条（节选）　支持有关社会组织、企业事业单位和科技人员进行科普研究、科普创作和科普推广；
支持事项
-/
def check_2745e50a0608_9 : Rule := ⟨.support, "", none, "有关社会组织、企业事业单位和科技人员进行科普研究、科普创作和科普推广"⟩
theorem rule_2745e50a0608_9 (e : Evidence) (c : Claim) :
    review check_2745e50a0608_9 e c = .matchesText ↔ applies check_2745e50a0608_9 e c :=
  matches_iff check_2745e50a0608_9 e c
example : tests check_2745e50a0608_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第二十六条（节选）　鼓励国有企业建立免于增值保值考核、独立核算、容错纠错的研发准备金制度。
鼓励事项
-/
def check_f2dfcc3c08bb_26 : Rule := ⟨.encourage, "", none, "国有企业建立免于增值保值考核、独立核算、容错纠错的研发准备金制度"⟩
theorem rule_f2dfcc3c08bb_26 (e : Evidence) (c : Claim) :
    review check_f2dfcc3c08bb_26 e c = .matchesText ↔ applies check_f2dfcc3c08bb_26 e c :=
  matches_iff check_f2dfcc3c08bb_26 e c
example : tests check_f2dfcc3c08bb_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第二十八条（节选）　鼓励民营经济组织开展自主创新和国内外技术合作。
鼓励事项
-/
def check_f2dfcc3c08bb_28 : Rule := ⟨.encourage, "", none, "民营经济组织开展自主创新和国内外技术合作"⟩
theorem rule_f2dfcc3c08bb_28 (e : Evidence) (c : Claim) :
    review check_f2dfcc3c08bb_28 e c = .matchesText ↔ applies check_f2dfcc3c08bb_28 e c :=
  matches_iff check_f2dfcc3c08bb_28 e c
example : tests check_f2dfcc3c08bb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十四条（节选）　鼓励社会力量在本省依法设立科学技术研究开发机构。
鼓励事项
-/
def check_f2dfcc3c08bb_34 : Rule := ⟨.encourage, "", none, "社会力量在本省依法设立科学技术研究开发机构"⟩
theorem rule_f2dfcc3c08bb_34 (e : Evidence) (c : Claim) :
    review check_f2dfcc3c08bb_34 e c = .matchesText ↔ applies check_f2dfcc3c08bb_34 e c :=
  matches_iff check_f2dfcc3c08bb_34 e c
example : tests check_f2dfcc3c08bb_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第四十二条（节选）　鼓励科学技术研究开发机构、高等学校和企业选派科学技术人员到农村、边远艰苦地区以及其他基层单位开展科学技术普及、科学技术创新与服务、科学技术成果转化等活动。
鼓励事项
-/
def check_f2dfcc3c08bb_42 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校和企业选派科学技术人员到农村、边远艰苦地区以及其他基层单位开展科学技术普及、科学技术创新与服务、科学技术成果转化等活动"⟩
theorem rule_f2dfcc3c08bb_42 (e : Evidence) (c : Claim) :
    review check_f2dfcc3c08bb_42 e c = .matchesText ↔ applies check_f2dfcc3c08bb_42 e c :=
  matches_iff check_f2dfcc3c08bb_42 e c
example : tests check_f2dfcc3c08bb_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十七条（节选）　鼓励精神卫生社会工作者为居家精神障碍患者提供服务。
鼓励事项
-/
def check_306315bf40c7_17 : Rule := ⟨.encourage, "", none, "精神卫生社会工作者为居家精神障碍患者提供服务"⟩
theorem rule_306315bf40c7_17 (e : Evidence) (c : Claim) :
    review check_306315bf40c7_17 e c = .matchesText ↔ applies check_306315bf40c7_17 e c :=
  matches_iff check_306315bf40c7_17 e c
example : tests check_306315bf40c7_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十七条（节选）　鼓励和支持红色主题文艺作品的创作和传播。
鼓励与支持事项
-/
def check_746700117999_37 : Rule := ⟨.both, "", none, "红色主题文艺作品的创作和传播"⟩
theorem rule_746700117999_37 (e : Evidence) (c : Claim) :
    review check_746700117999_37 e c = .matchesText ↔ applies check_746700117999_37 e c :=
  matches_iff check_746700117999_37 e c
example : tests check_746700117999_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十三条（节选）　鼓励保险机构依法开发推广适合老年人的健康、意外伤害和长期护理等保险产品。
鼓励事项
-/
def check_7f384622ee36_33 : Rule := ⟨.encourage, "", none, "保险机构依法开发推广适合老年人的健康、意外伤害和长期护理等保险产品"⟩
theorem rule_7f384622ee36_33 (e : Evidence) (c : Claim) :
    review check_7f384622ee36_33 e c = .matchesText ↔ applies check_7f384622ee36_33 e c :=
  matches_iff check_7f384622ee36_33 e c
example : tests check_7f384622ee36_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第四十七条（节选）　鼓励农村集体经济组织、农民专业合作社、农民用水合作组织以及其他专业化服务组织参与农业节水服务。
鼓励事项
-/
def check_6a8723e49c97_47 : Rule := ⟨.encourage, "", none, "农村集体经济组织、农民专业合作社、农民用水合作组织以及其他专业化服务组织参与农业节水服务"⟩
theorem rule_6a8723e49c97_47 (e : Evidence) (c : Claim) :
    review check_6a8723e49c97_47 e c = .matchesText ↔ applies check_6a8723e49c97_47 e c :=
  matches_iff check_6a8723e49c97_47 e c
example : tests check_6a8723e49c97_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十三条（节选）　鼓励巡游出租汽车实行规模化、集约化、公司化经营。
鼓励事项
-/
def check_1e792596ecdc_33 : Rule := ⟨.encourage, "", none, "巡游出租汽车实行规模化、集约化、公司化经营"⟩
theorem rule_1e792596ecdc_33 (e : Evidence) (c : Claim) :
    review check_1e792596ecdc_33 e c = .matchesText ↔ applies check_1e792596ecdc_33 e c :=
  matches_iff check_1e792596ecdc_33 e c
example : tests check_1e792596ecdc_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十八条（节选）　鼓励发展货物配送和快递服务等货物运输。
鼓励事项
-/
def check_1e792596ecdc_38 : Rule := ⟨.encourage, "", none, "发展货物配送和快递服务等货物运输"⟩
theorem rule_1e792596ecdc_38 (e : Evidence) (c : Claim) :
    review check_1e792596ecdc_38 e c = .matchesText ↔ applies check_1e792596ecdc_38 e c :=
  matches_iff check_1e792596ecdc_38 e c
example : tests check_1e792596ecdc_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十六条（节选）　鼓励邮政企业、快递企业使用新能源车辆和清洁能源车辆。
鼓励事项
-/
def check_8bdce6e75612_16 : Rule := ⟨.encourage, "", none, "邮政企业、快递企业使用新能源车辆和清洁能源车辆"⟩
theorem rule_8bdce6e75612_16 (e : Evidence) (c : Claim) :
    review check_8bdce6e75612_16 e c = .matchesText ↔ applies check_8bdce6e75612_16 e c :=
  matches_iff check_8bdce6e75612_16 e c
example : tests check_8bdce6e75612_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第三十五条（节选）　鼓励电子商务经营者在快递企业、快件包装、定时派送、投递方式等方面为收件人提供个性化、差异化的快递服务选择。
鼓励事项
-/
def check_8bdce6e75612_35 : Rule := ⟨.encourage, "", none, "电子商务经营者在快递企业、快件包装、定时派送、投递方式等方面为收件人提供个性化、差异化的快递服务选择"⟩
theorem rule_8bdce6e75612_35 (e : Evidence) (c : Claim) :
    review check_8bdce6e75612_35 e c = .matchesText ↔ applies check_8bdce6e75612_35 e c :=
  matches_iff check_8bdce6e75612_35 e c
example : tests check_8bdce6e75612_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十二条（节选）　鼓励陇剧院团（演出团体）与演出院线合作进行驻场演出和巡演；
鼓励事项
-/
def check_41afca0ff24d_22 : Rule := ⟨.encourage, "", none, "陇剧院团（演出团体）与演出院线合作进行驻场演出和巡演"⟩
theorem rule_41afca0ff24d_22 (e : Evidence) (c : Claim) :
    review check_41afca0ff24d_22 e c = .matchesText ↔ applies check_41afca0ff24d_22 e c :=
  matches_iff check_41afca0ff24d_22 e c
example : tests check_41afca0ff24d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十九条（节选）　鼓励、支持知识产权公共服务机构、法律服务专业机构等,依法为代表性传承人、项目保护单位、行业协会或者其他组织提供专业指导、咨询、代理和信息服务。
鼓励与支持事项
-/
def check_3ff8b573fae6_49 : Rule := ⟨.both, "", none, "知识产权公共服务机构、法律服务专业机构等,依法为代表性传承人、项目保护单位、行业协会或者其他组织提供专业指导、咨询、代理和信息服务"⟩
theorem rule_3ff8b573fae6_49 (e : Evidence) (c : Claim) :
    review check_3ff8b573fae6_49 e c = .matchesText ↔ applies check_3ff8b573fae6_49 e c :=
  matches_iff check_3ff8b573fae6_49 e c
example : tests check_3ff8b573fae6_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
