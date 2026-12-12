import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十三条（节选）　鼓励国内外知名航运研究院所、交易服务机构、资格认证机构等航运功能性机构在本市发展。
鼓励事项
-/
def check_a847682e649c_23 : Rule := ⟨.encourage, "", none, "国内外知名航运研究院所、交易服务机构、资格认证机构等航运功能性机构在本市发展"⟩
theorem rule_a847682e649c_23 (e : Evidence) (c : Claim) :
    review check_a847682e649c_23 e c = .matchesText ↔ applies check_a847682e649c_23 e c :=
  matches_iff check_a847682e649c_23 e c
example : tests check_a847682e649c_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十六条（节选）　支持物流企业通过发行公司债券、可转换债券、非金融企业债务融资工具、企业债券和上市等多种方式拓宽融资渠道。
支持事项
-/
def check_a847682e649c_26 : Rule := ⟨.support, "", none, "物流企业通过发行公司债券、可转换债券、非金融企业债务融资工具、企业债券和上市等多种方式拓宽融资渠道"⟩
theorem rule_a847682e649c_26 (e : Evidence) (c : Claim) :
    review check_a847682e649c_26 e c = .matchesText ↔ applies check_a847682e649c_26 e c :=
  matches_iff check_a847682e649c_26 e c
example : tests check_a847682e649c_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第六条（节选）　鼓励境内外自然人、法人和非法人组织依法在保税区设立企业或者机构。
鼓励事项
-/
def check_4b01f9299330_6 : Rule := ⟨.encourage, "", none, "境内外自然人、法人和非法人组织依法在保税区设立企业或者机构"⟩
theorem rule_4b01f9299330_6 (e : Evidence) (c : Claim) :
    review check_4b01f9299330_6 e c = .matchesText ↔ applies check_4b01f9299330_6 e c :=
  matches_iff check_4b01f9299330_6 e c
example : tests check_4b01f9299330_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十五条（节选）　支持和鼓励大连外汇交易、结算中心发展。
鼓励与支持事项
-/
def check_69e62f032dd4_15 : Rule := ⟨.both, "", none, "大连外汇交易、结算中心发展"⟩
theorem rule_69e62f032dd4_15 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_15 e c = .matchesText ↔ applies check_69e62f032dd4_15 e c :=
  matches_iff check_69e62f032dd4_15 e c
example : tests check_69e62f032dd4_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十七条（节选）　支持发展股权投资主体和开发私募投资产品。
支持事项
-/
def check_69e62f032dd4_17 : Rule := ⟨.support, "", none, "发展股权投资主体和开发私募投资产品"⟩
theorem rule_69e62f032dd4_17 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_17 e c = .matchesText ↔ applies check_69e62f032dd4_17 e c :=
  matches_iff check_69e62f032dd4_17 e c
example : tests check_69e62f032dd4_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十条（节选）　支持产权、林权、污染物排放权、技术、金融资产等权益类和再生资源、煤炭、石油等大宗商品类交易场所规范发展。
支持事项
-/
def check_69e62f032dd4_20 : Rule := ⟨.support, "", none, "产权、林权、污染物排放权、技术、金融资产等权益类和再生资源、煤炭、石油等大宗商品类交易场所规范发展"⟩
theorem rule_69e62f032dd4_20 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_20 e c = .matchesText ↔ applies check_69e62f032dd4_20 e c :=
  matches_iff check_69e62f032dd4_20 e c
example : tests check_69e62f032dd4_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十四条（节选）　支持本地法人金融机构通过引进战略投资者、增资扩股、并购重组、开设异地分支机构、在境内外资本市场上市等形式加快发展。
支持事项
-/
def check_69e62f032dd4_24 : Rule := ⟨.support, "", none, "本地法人金融机构通过引进战略投资者、增资扩股、并购重组、开设异地分支机构、在境内外资本市场上市等形式加快发展"⟩
theorem rule_69e62f032dd4_24 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_24 e c = .matchesText ↔ applies check_69e62f032dd4_24 e c :=
  matches_iff check_69e62f032dd4_24 e c
example : tests check_69e62f032dd4_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十六条（节选）　鼓励发展消费金融、汽车金融、金融租赁、财务公司、财富管理、货币经纪等专业金融机构。
鼓励事项
-/
def check_69e62f032dd4_26 : Rule := ⟨.encourage, "", none, "发展消费金融、汽车金融、金融租赁、财务公司、财富管理、货币经纪等专业金融机构"⟩
theorem rule_69e62f032dd4_26 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_26 e c = .matchesText ↔ applies check_69e62f032dd4_26 e c :=
  matches_iff check_69e62f032dd4_26 e c
example : tests check_69e62f032dd4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第三十一条（节选）　支持保险中介、投资咨询、信用评级、资产评估、会计、审计、法律服务等与金融相关的中介服务机构发展。
支持事项
-/
def check_69e62f032dd4_31 : Rule := ⟨.support, "", none, "保险中介、投资咨询、信用评级、资产评估、会计、审计、法律服务等与金融相关的中介服务机构发展"⟩
theorem rule_69e62f032dd4_31 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_31 e c = .matchesText ↔ applies check_69e62f032dd4_31 e c :=
  matches_iff check_69e62f032dd4_31 e c
example : tests check_69e62f032dd4_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第三十三条（节选）　鼓励金融机构、社会办学机构在本市设立金融教育和研究机构。
鼓励事项
-/
def check_69e62f032dd4_33 : Rule := ⟨.encourage, "", none, "金融机构、社会办学机构在本市设立金融教育和研究机构"⟩
theorem rule_69e62f032dd4_33 (e : Evidence) (c : Claim) :
    review check_69e62f032dd4_33 e c = .matchesText ↔ applies check_69e62f032dd4_33 e c :=
  matches_iff check_69e62f032dd4_33 e c
example : tests check_69e62f032dd4_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第五条（节选）　鼓励公民、法人和其他组织依法从事体育经营活动。
鼓励事项
-/
def check_94c101192deb_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法从事体育经营活动"⟩
theorem rule_94c101192deb_5 (e : Evidence) (c : Claim) :
    review check_94c101192deb_5 e c = .matchesText ↔ applies check_94c101192deb_5 e c :=
  matches_iff check_94c101192deb_5 e c
example : tests check_94c101192deb_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第九条（节选）　鼓励公共供水工程建设投资多元化。
鼓励事项
-/
def check_eebe28fada6e_9 : Rule := ⟨.encourage, "", none, "公共供水工程建设投资多元化"⟩
theorem rule_eebe28fada6e_9 (e : Evidence) (c : Claim) :
    review check_eebe28fada6e_9 e c = .matchesText ↔ applies check_eebe28fada6e_9 e c :=
  matches_iff check_eebe28fada6e_9 e c
example : tests check_eebe28fada6e_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第五条（节选）　鼓励、支持单位和个人成立或者引进各类科技中介服务机构。
鼓励与支持事项
-/
def check_48f4f5e7cbf3_5 : Rule := ⟨.both, "", none, "单位和个人成立或者引进各类科技中介服务机构"⟩
theorem rule_48f4f5e7cbf3_5 (e : Evidence) (c : Claim) :
    review check_48f4f5e7cbf3_5 e c = .matchesText ↔ applies check_48f4f5e7cbf3_5 e c :=
  matches_iff check_48f4f5e7cbf3_5 e c
example : tests check_48f4f5e7cbf3_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十八条（节选）　鼓励金融机构、融资性担保机构和其他金融企业为华侨投资者提供金融服务。
鼓励事项
-/
def check_54ae7fbd9045_28 : Rule := ⟨.encourage, "", none, "金融机构、融资性担保机构和其他金融企业为华侨投资者提供金融服务"⟩
theorem rule_54ae7fbd9045_28 (e : Evidence) (c : Claim) :
    review check_54ae7fbd9045_28 e c = .matchesText ↔ applies check_54ae7fbd9045_28 e c :=
  matches_iff check_54ae7fbd9045_28 e c
example : tests check_54ae7fbd9045_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第七条（节选）　鼓励单位和个人采用出资、捐资、捐赠、设立基金等方式参与历史文化名城的保护和利用工作。
鼓励事项
-/
def check_2028b2c6187d_7 : Rule := ⟨.encourage, "", none, "单位和个人采用出资、捐资、捐赠、设立基金等方式参与历史文化名城的保护和利用工作"⟩
theorem rule_2028b2c6187d_7 (e : Evidence) (c : Claim) :
    review check_2028b2c6187d_7 e c = .matchesText ↔ applies check_2028b2c6187d_7 e c :=
  matches_iff check_2028b2c6187d_7 e c
example : tests check_2028b2c6187d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三十二条（节选）　鼓励居民燃气用户安装燃气自动切断装置和燃气泄漏报警器等安全装置。
鼓励事项
-/
def check_5f04f24adbbb_32 : Rule := ⟨.encourage, "", none, "居民燃气用户安装燃气自动切断装置和燃气泄漏报警器等安全装置"⟩
theorem rule_5f04f24adbbb_32 (e : Evidence) (c : Claim) :
    review check_5f04f24adbbb_32 e c = .matchesText ↔ applies check_5f04f24adbbb_32 e c :=
  matches_iff check_5f04f24adbbb_32 e c
example : tests check_5f04f24adbbb_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十条（节选）　鼓励外商投资企业代表参加全国专业标准化技术委员会。
鼓励事项
-/
def check_f976b1814a85_10 : Rule := ⟨.encourage, "", none, "外商投资企业代表参加全国专业标准化技术委员会"⟩
theorem rule_f976b1814a85_10 (e : Evidence) (c : Claim) :
    review check_f976b1814a85_10 e c = .matchesText ↔ applies check_f976b1814a85_10 e c :=
  matches_iff check_f976b1814a85_10 e c
example : tests check_f976b1814a85_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十五条（节选）　支持外商投资企业在本市设立研发中心；
支持事项
-/
def check_f976b1814a85_15 : Rule := ⟨.support, "", none, "外商投资企业在本市设立研发中心"⟩
theorem rule_f976b1814a85_15 (e : Evidence) (c : Claim) :
    review check_f976b1814a85_15 e c = .matchesText ↔ applies check_f976b1814a85_15 e c :=
  matches_iff check_f976b1814a85_15 e c
example : tests check_f976b1814a85_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十三条（节选）　鼓励在连金融机构为外商投资企业提供多渠道融资服务。
鼓励事项
-/
def check_f976b1814a85_23 : Rule := ⟨.encourage, "", none, "在连金融机构为外商投资企业提供多渠道融资服务"⟩
theorem rule_f976b1814a85_23 (e : Evidence) (c : Claim) :
    review check_f976b1814a85_23 e c = .matchesText ↔ applies check_f976b1814a85_23 e c :=
  matches_iff check_f976b1814a85_23 e c
example : tests check_f976b1814a85_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十四条（节选）　鼓励小型、微型企业等小规模生产经营单位购买社会化应急救援服务。
鼓励事项
-/
def check_a35407d43299_54 : Rule := ⟨.encourage, "", none, "小型、微型企业等小规模生产经营单位购买社会化应急救援服务"⟩
theorem rule_a35407d43299_54 (e : Evidence) (c : Claim) :
    review check_a35407d43299_54 e c = .matchesText ↔ applies check_a35407d43299_54 e c :=
  matches_iff check_a35407d43299_54 e c
example : tests check_a35407d43299_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第八条（节选）　鼓励依法成立客运出租汽车行业协会。
鼓励事项
-/
def check_968474dd1085_8 : Rule := ⟨.encourage, "", none, "依法成立客运出租汽车行业协会"⟩
theorem rule_968474dd1085_8 (e : Evidence) (c : Claim) :
    review check_968474dd1085_8 e c = .matchesText ↔ applies check_968474dd1085_8 e c :=
  matches_iff check_968474dd1085_8 e c
example : tests check_968474dd1085_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十一条（节选）　鼓励单位和个人参与制定资源节约、综合利用及减少污染物排放的国家标准、行业标准、地方标准和企业标准。
鼓励事项
-/
def check_97356cbeecd9_11 : Rule := ⟨.encourage, "", none, "单位和个人参与制定资源节约、综合利用及减少污染物排放的国家标准、行业标准、地方标准和企业标准"⟩
theorem rule_97356cbeecd9_11 (e : Evidence) (c : Claim) :
    review check_97356cbeecd9_11 e c = .matchesText ↔ applies check_97356cbeecd9_11 e c :=
  matches_iff check_97356cbeecd9_11 e c
example : tests check_97356cbeecd9_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十三条（节选）　鼓励企业之间进行产业链整合和资源优化集成。
鼓励事项
-/
def check_97356cbeecd9_23 : Rule := ⟨.encourage, "", none, "企业之间进行产业链整合和资源优化集成"⟩
theorem rule_97356cbeecd9_23 (e : Evidence) (c : Claim) :
    review check_97356cbeecd9_23 e c = .matchesText ↔ applies check_97356cbeecd9_23 e c :=
  matches_iff check_97356cbeecd9_23 e c
example : tests check_97356cbeecd9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十一条（节选）　鼓励农村建设大中型和户用沼气设施。
鼓励事项
-/
def check_97356cbeecd9_31 : Rule := ⟨.encourage, "", none, "农村建设大中型和户用沼气设施"⟩
theorem rule_97356cbeecd9_31 (e : Evidence) (c : Claim) :
    review check_97356cbeecd9_31 e c = .matchesText ↔ applies check_97356cbeecd9_31 e c :=
  matches_iff check_97356cbeecd9_31 e c
example : tests check_97356cbeecd9_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第六条（节选）　鼓励具备志愿服务能力的个人参加志愿服务活动。
鼓励事项
-/
def check_674908747713_6 : Rule := ⟨.encourage, "", none, "具备志愿服务能力的个人参加志愿服务活动"⟩
theorem rule_674908747713_6 (e : Evidence) (c : Claim) :
    review check_674908747713_6 e c = .matchesText ↔ applies check_674908747713_6 e c :=
  matches_iff check_674908747713_6 e c
example : tests check_674908747713_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十一条（节选）　鼓励符合条件的个人向志愿服务组织申请成为注册志愿者。
鼓励事项
-/
def check_674908747713_11 : Rule := ⟨.encourage, "", some "符合条件的", "个人向志愿服务组织申请成为注册志愿者"⟩
theorem rule_674908747713_11 (e : Evidence) (c : Claim) :
    review check_674908747713_11 e c = .matchesText ↔ applies check_674908747713_11 e c :=
  matches_iff check_674908747713_11 e c
example : tests check_674908747713_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十九条（节选）　鼓励公民、法人或者其他组织捐赠、资助志愿服务组织和志愿服务活动。
鼓励事项
-/
def check_674908747713_29 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织捐赠、资助志愿服务组织和志愿服务活动"⟩
theorem rule_674908747713_29 (e : Evidence) (c : Claim) :
    review check_674908747713_29 e c = .matchesText ↔ applies check_674908747713_29 e c :=
  matches_iff check_674908747713_29 e c
example : tests check_674908747713_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第五条（节选）　鼓励航运企业、组织及相关行业协会通过航运商贸推介、国际性航运论坛等形式开展国际交流合作。
鼓励事项
-/
def check_701ef0267459_5 : Rule := ⟨.encourage, "", none, "航运企业、组织及相关行业协会通过航运商贸推介、国际性航运论坛等形式开展国际交流合作"⟩
theorem rule_701ef0267459_5 (e : Evidence) (c : Claim) :
    review check_701ef0267459_5 e c = .matchesText ↔ applies check_701ef0267459_5 e c :=
  matches_iff check_701ef0267459_5 e c
example : tests check_701ef0267459_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十条（节选）　鼓励航运业市场主体整合航运资源、开展境外投资和跨国经营。
鼓励事项
-/
def check_701ef0267459_20 : Rule := ⟨.encourage, "", none, "航运业市场主体整合航运资源、开展境外投资和跨国经营"⟩
theorem rule_701ef0267459_20 (e : Evidence) (c : Claim) :
    review check_701ef0267459_20 e c = .matchesText ↔ applies check_701ef0267459_20 e c :=
  matches_iff check_701ef0267459_20 e c
example : tests check_701ef0267459_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十二条（节选）　鼓励航运相关企业利用多层次资本市场募集资金。
鼓励事项
-/
def check_701ef0267459_22 : Rule := ⟨.encourage, "", none, "航运相关企业利用多层次资本市场募集资金"⟩
theorem rule_701ef0267459_22 (e : Evidence) (c : Claim) :
    review check_701ef0267459_22 e c = .matchesText ↔ applies check_701ef0267459_22 e c :=
  matches_iff check_701ef0267459_22 e c
example : tests check_701ef0267459_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十五条（节选）　本市支持符合国家规定的航运企业经营以大连港为国际中转港的沿海捎带业务。
支持事项
-/
def check_701ef0267459_25 : Rule := ⟨.support, "本市", none, "符合国家规定的航运企业经营以大连港为国际中转港的沿海捎带业务"⟩
theorem rule_701ef0267459_25 (e : Evidence) (c : Claim) :
    review check_701ef0267459_25 e c = .matchesText ↔ applies check_701ef0267459_25 e c :=
  matches_iff check_701ef0267459_25 e c
example : tests check_701ef0267459_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十六条（节选）　本市鼓励大连商品交易所加快航运期货品种研发。
鼓励事项
-/
def check_701ef0267459_26 : Rule := ⟨.encourage, "本市", none, "大连商品交易所加快航运期货品种研发"⟩
theorem rule_701ef0267459_26 (e : Evidence) (c : Claim) :
    review check_701ef0267459_26 e c = .matchesText ↔ applies check_701ef0267459_26 e c :=
  matches_iff check_701ef0267459_26 e c
example : tests check_701ef0267459_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第二十条（节选）　鼓励单位和个人对实施见义勇为行为的公民予以保护和援助。
鼓励事项
-/
def check_32261f92ae51_20 : Rule := ⟨.encourage, "", none, "单位和个人对实施见义勇为行为的公民予以保护和援助"⟩
theorem rule_32261f92ae51_20 (e : Evidence) (c : Claim) :
    review check_32261f92ae51_20 e c = .matchesText ↔ applies check_32261f92ae51_20 e c :=
  matches_iff check_32261f92ae51_20 e c
example : tests check_32261f92ae51_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第二十六条（节选）　鼓励国家机关、企业事业单位、社会组织对本单位的文明行为进行表彰、奖励。
鼓励事项
-/
def check_32261f92ae51_26 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织对本单位的文明行为进行表彰、奖励"⟩
theorem rule_32261f92ae51_26 (e : Evidence) (c : Claim) :
    review check_32261f92ae51_26 e c = .matchesText ↔ applies check_32261f92ae51_26 e c :=
  matches_iff check_32261f92ae51_26 e c
example : tests check_32261f92ae51_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十五条（节选）　鼓励景区实现无线网络全覆盖。
鼓励事项
-/
def check_fbac4d2b03b2_35 : Rule := ⟨.encourage, "", none, "景区实现无线网络全覆盖"⟩
theorem rule_fbac4d2b03b2_35 (e : Evidence) (c : Claim) :
    review check_fbac4d2b03b2_35 e c = .matchesText ↔ applies check_fbac4d2b03b2_35 e c :=
  matches_iff check_fbac4d2b03b2_35 e c
example : tests check_fbac4d2b03b2_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第六条（节选）　鼓励公民、法人和其他组织依法参加气象灾害灾情收集与报告、防御知识宣传、防灾避灾等志愿服务活动。
鼓励事项
-/
def check_d349e684a890_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法参加气象灾害灾情收集与报告、防御知识宣传、防灾避灾等志愿服务活动"⟩
theorem rule_d349e684a890_6 (e : Evidence) (c : Claim) :
    review check_d349e684a890_6 e c = .matchesText ↔ applies check_d349e684a890_6 e c :=
  matches_iff check_d349e684a890_6 e c
example : tests check_d349e684a890_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第七条（节选）　鼓励、支持海洋环境科技创新和海洋资源合理利用。
鼓励与支持事项
-/
def check_5dad91f0e2d5_7 : Rule := ⟨.both, "", none, "海洋环境科技创新和海洋资源合理利用"⟩
theorem rule_5dad91f0e2d5_7 (e : Evidence) (c : Claim) :
    review check_5dad91f0e2d5_7 e c = .matchesText ↔ applies check_5dad91f0e2d5_7 e c :=
  matches_iff check_5dad91f0e2d5_7 e c
example : tests check_5dad91f0e2d5_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十一条（节选）　鼓励石油、化工、钢铁、电力、冶金、表面处理等高环境风险企业投保环境污染责任保险。
鼓励事项
-/
def check_320925f3caed_41 : Rule := ⟨.encourage, "", none, "石油、化工、钢铁、电力、冶金、表面处理等高环境风险企业投保环境污染责任保险"⟩
theorem rule_320925f3caed_41 (e : Evidence) (c : Claim) :
    review check_320925f3caed_41 e c = .matchesText ↔ applies check_320925f3caed_41 e c :=
  matches_iff check_320925f3caed_41 e c
example : tests check_320925f3caed_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十四条（节选）　鼓励和支持高排放机动车、非道路移动机械提前报废。
鼓励与支持事项
-/
def check_320925f3caed_44 : Rule := ⟨.both, "", none, "高排放机动车、非道路移动机械提前报废"⟩
theorem rule_320925f3caed_44 (e : Evidence) (c : Claim) :
    review check_320925f3caed_44 e c = .matchesText ↔ applies check_320925f3caed_44 e c :=
  matches_iff check_320925f3caed_44 e c
example : tests check_320925f3caed_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十八条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾分类投放的宣传、示范等活动。
鼓励事项
-/
def check_4f9a76a581cd_28 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾分类投放的宣传、示范等活动"⟩
theorem rule_4f9a76a581cd_28 (e : Evidence) (c : Claim) :
    review check_4f9a76a581cd_28 e c = .matchesText ↔ applies check_4f9a76a581cd_28 e c :=
  matches_iff check_4f9a76a581cd_28 e c
example : tests check_4f9a76a581cd_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十四条（节选）　鼓励和支持社会资本参与畜禽养殖废弃物处理的建设与运营。
鼓励与支持事项
-/
def check_2ee7efad73e6_24 : Rule := ⟨.both, "", none, "社会资本参与畜禽养殖废弃物处理的建设与运营"⟩
theorem rule_2ee7efad73e6_24 (e : Evidence) (c : Claim) :
    review check_2ee7efad73e6_24 e c = .matchesText ↔ applies check_2ee7efad73e6_24 e c :=
  matches_iff check_2ee7efad73e6_24 e c
example : tests check_2ee7efad73e6_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十六条（节选）　鼓励畜禽养殖专业户、养殖散户自行建设畜禽养殖废弃物综合利用和无害化处理设施。
鼓励事项
-/
def check_2ee7efad73e6_26 : Rule := ⟨.encourage, "", none, "畜禽养殖专业户、养殖散户自行建设畜禽养殖废弃物综合利用和无害化处理设施"⟩
theorem rule_2ee7efad73e6_26 (e : Evidence) (c : Claim) :
    review check_2ee7efad73e6_26 e c = .matchesText ↔ applies check_2ee7efad73e6_26 e c :=
  matches_iff check_2ee7efad73e6_26 e c
example : tests check_2ee7efad73e6_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第六条（节选）　鼓励大众传播媒体通过多种形式开展知识产权保护与促进公益宣传。
鼓励事项
-/
def check_7c7a67370032_6 : Rule := ⟨.encourage, "", none, "大众传播媒体通过多种形式开展知识产权保护与促进公益宣传"⟩
theorem rule_7c7a67370032_6 (e : Evidence) (c : Claim) :
    review check_7c7a67370032_6 e c = .matchesText ↔ applies check_7c7a67370032_6 e c :=
  matches_iff check_7c7a67370032_6 e c
example : tests check_7c7a67370032_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第二十八条（节选）　鼓励和支持经营主体依法采取质押融资、作价入股等方式运用知识产权。
鼓励与支持事项
-/
def check_7c7a67370032_28 : Rule := ⟨.both, "", none, "经营主体依法采取质押融资、作价入股等方式运用知识产权"⟩
theorem rule_7c7a67370032_28 (e : Evidence) (c : Claim) :
    review check_7c7a67370032_28 e c = .matchesText ↔ applies check_7c7a67370032_28 e c :=
  matches_iff check_7c7a67370032_28 e c
example : tests check_7c7a67370032_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十六条（节选）　鼓励法人以及非法人组织记录自身业务活动中产生的市场信用信息。
鼓励事项
-/
def check_d15e3820234d_16 : Rule := ⟨.encourage, "", none, "法人以及非法人组织记录自身业务活动中产生的市场信用信息"⟩
theorem rule_d15e3820234d_16 (e : Evidence) (c : Claim) :
    review check_d15e3820234d_16 e c = .matchesText ↔ applies check_d15e3820234d_16 e c :=
  matches_iff check_d15e3820234d_16 e c
example : tests check_d15e3820234d_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十二条（节选）　鼓励社会信用主体自行披露其市场信用信息。
鼓励事项
-/
def check_d15e3820234d_22 : Rule := ⟨.encourage, "", none, "社会信用主体自行披露其市场信用信息"⟩
theorem rule_d15e3820234d_22 (e : Evidence) (c : Claim) :
    review check_d15e3820234d_22 e c = .matchesText ↔ applies check_d15e3820234d_22 e c :=
  matches_iff check_d15e3820234d_22 e c
example : tests check_d15e3820234d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十七条（节选）　鼓励市场主体在进行生产经营、交易谈判、融资信贷、企业管理、行业自律等经济活动中查询社会信用信息和使用社会信用报告等信用产品。
鼓励事项
-/
def check_d15e3820234d_37 : Rule := ⟨.encourage, "", none, "市场主体在进行生产经营、交易谈判、融资信贷、企业管理、行业自律等经济活动中查询社会信用信息和使用社会信用报告等信用产品"⟩
theorem rule_d15e3820234d_37 (e : Evidence) (c : Claim) :
    review check_d15e3820234d_37 e c = .matchesText ↔ applies check_d15e3820234d_37 e c :=
  matches_iff check_d15e3820234d_37 e c
example : tests check_d15e3820234d_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四十七条（节选）　鼓励有关部门和单位按照国家有关规定与信用服务机构在信用信息记录归集、信用信息共享、信用大数据分析、信用风险预警、失信案例核查、失信行为跟踪监测等方面开展合作。
鼓励事项
-/
def check_d15e3820234d_47 : Rule := ⟨.encourage, "", none, "有关部门和单位按照国家有关规定与信用服务机构在信用信息记录归集、信用信息共享、信用大数据分析、信用风险预警、失信案例核查、失信行为跟踪监测等方面开展合作"⟩
theorem rule_d15e3820234d_47 (e : Evidence) (c : Claim) :
    review check_d15e3820234d_47 e c = .matchesText ↔ applies check_d15e3820234d_47 e c :=
  matches_iff check_d15e3820234d_47 e c
example : tests check_d15e3820234d_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第六条（节选）　鼓励选育、引进农作物新品种和林木良种。
鼓励事项
-/
def check_11720c215635_6 : Rule := ⟨.encourage, "", none, "选育、引进农作物新品种和林木良种"⟩
theorem rule_11720c215635_6 (e : Evidence) (c : Claim) :
    review check_11720c215635_6 e c = .matchesText ↔ applies check_11720c215635_6 e c :=
  matches_iff check_11720c215635_6 e c
example : tests check_11720c215635_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十六条（节选）　鼓励机关、企业事业单位、大专院校、较大的宾馆、住宅区、商业区按照国家标准建设智能寄递终端。
鼓励事项
-/
def check_282d85aeb833_16 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、大专院校、较大的宾馆、住宅区、商业区按照国家标准建设智能寄递终端"⟩
theorem rule_282d85aeb833_16 (e : Evidence) (c : Claim) :
    review check_282d85aeb833_16 e c = .matchesText ↔ applies check_282d85aeb833_16 e c :=
  matches_iff check_282d85aeb833_16 e c
example : tests check_282d85aeb833_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第二十八条（节选）　鼓励对快递物品实行保价或者保险服务。
鼓励事项
-/
def check_282d85aeb833_28 : Rule := ⟨.encourage, "", none, "对快递物品实行保价或者保险服务"⟩
theorem rule_282d85aeb833_28 (e : Evidence) (c : Claim) :
    review check_282d85aeb833_28 e c = .matchesText ↔ applies check_282d85aeb833_28 e c :=
  matches_iff check_282d85aeb833_28 e c
example : tests check_282d85aeb833_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十一条（节选）　支持国家和省垂直领导的部门、机构在高新区设立分支、派出机构或者配备派出人员。
支持事项
-/
def check_6a15cea3ea74_11 : Rule := ⟨.support, "", none, "国家和省垂直领导的部门、机构在高新区设立分支、派出机构或者配备派出人员"⟩
theorem rule_6a15cea3ea74_11 (e : Evidence) (c : Claim) :
    review check_6a15cea3ea74_11 e c = .matchesText ↔ applies check_6a15cea3ea74_11 e c :=
  matches_iff check_6a15cea3ea74_11 e c
example : tests check_6a15cea3ea74_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十六条（节选）　鼓励单位、个人在高新区兴办科技园和创业园、创业服务中心等形式的孵化器以及其他中介服务机构。
鼓励事项
-/
def check_6a15cea3ea74_16 : Rule := ⟨.encourage, "", none, "单位、个人在高新区兴办科技园和创业园、创业服务中心等形式的孵化器以及其他中介服务机构"⟩
theorem rule_6a15cea3ea74_16 (e : Evidence) (c : Claim) :
    review check_6a15cea3ea74_16 e c = .matchesText ↔ applies check_6a15cea3ea74_16 e c :=
  matches_iff check_6a15cea3ea74_16 e c
example : tests check_6a15cea3ea74_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十七条（节选）　鼓励机关、团体、企业、高等学校等多元主体在高新区内建设旨在提高自主创新能力的公共技术创新平台；
鼓励事项
-/
def check_6a15cea3ea74_17 : Rule := ⟨.encourage, "", none, "机关、团体、企业、高等学校等多元主体在高新区内建设旨在提高自主创新能力的公共技术创新平台"⟩
theorem rule_6a15cea3ea74_17 (e : Evidence) (c : Claim) :
    review check_6a15cea3ea74_17 e c = .matchesText ↔ applies check_6a15cea3ea74_17 e c :=
  matches_iff check_6a15cea3ea74_17 e c
example : tests check_6a15cea3ea74_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十九条（节选）　鼓励单位和个人在高新区设立各种人才培训基地。
鼓励事项
-/
def check_6a15cea3ea74_19 : Rule := ⟨.encourage, "", none, "单位和个人在高新区设立各种人才培训基地"⟩
theorem rule_6a15cea3ea74_19 (e : Evidence) (c : Claim) :
    review check_6a15cea3ea74_19 e c = .matchesText ↔ applies check_6a15cea3ea74_19 e c :=
  matches_iff check_6a15cea3ea74_19 e c
example : tests check_6a15cea3ea74_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
