import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十二条（节选）　鼓励亲友、同事和其他公民之间定向互助、援助献血。
鼓励事项
-/
def check_56e5d664e1ad_12 : Rule := ⟨.encourage, "", none, "亲友、同事和其他公民之间定向互助、援助献血"⟩
theorem rule_56e5d664e1ad_12 (e : Evidence) (c : Claim) :
    review check_56e5d664e1ad_12 e c = .matchesText ↔ applies check_56e5d664e1ad_12 e c :=
  matches_iff check_56e5d664e1ad_12 e c
example : tests check_56e5d664e1ad_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六十二条（节选）　鼓励和支持企业事业单位和其他生产经营者投保环境污染责任保险。
鼓励与支持事项
-/
def check_bff3b40f8659_62 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者投保环境污染责任保险"⟩
theorem rule_bff3b40f8659_62 (e : Evidence) (c : Claim) :
    review check_bff3b40f8659_62 e c = .matchesText ↔ applies check_bff3b40f8659_62 e c :=
  matches_iff check_bff3b40f8659_62 e c
example : tests check_bff3b40f8659_62 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六十六条（节选）　鼓励和支持符合法律规定的社会组织依法提起环境公益诉讼。
鼓励与支持事项
-/
def check_bff3b40f8659_66 : Rule := ⟨.both, "", none, "符合法律规定的社会组织依法提起环境公益诉讼"⟩
theorem rule_bff3b40f8659_66 (e : Evidence) (c : Claim) :
    review check_bff3b40f8659_66 e c = .matchesText ↔ applies check_bff3b40f8659_66 e c :=
  matches_iff check_bff3b40f8659_66 e c
example : tests check_bff3b40f8659_66 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三十八条（节选）　鼓励商场、超市、便利店等经营者或者管理者就地设立便民回收点回收废旧物品。
鼓励事项
-/
def check_97e8557f0368_38 : Rule := ⟨.encourage, "", none, "商场、超市、便利店等经营者或者管理者就地设立便民回收点回收废旧物品"⟩
theorem rule_97e8557f0368_38 (e : Evidence) (c : Claim) :
    review check_97e8557f0368_38 e c = .matchesText ↔ applies check_97e8557f0368_38 e c :=
  matches_iff check_97e8557f0368_38 e c
example : tests check_97e8557f0368_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十四条（节选）　本市鼓励畜禽产品生产企业通过无公害畜禽产品、绿色畜禽产品、有机畜禽产品认证或者良好农业规范认证。
鼓励事项
-/
def check_51f6bbf57ecc_24 : Rule := ⟨.encourage, "本市", none, "畜禽产品生产企业通过无公害畜禽产品、绿色畜禽产品、有机畜禽产品认证或者良好农业规范认证"⟩
theorem rule_51f6bbf57ecc_24 (e : Evidence) (c : Claim) :
    review check_51f6bbf57ecc_24 e c = .matchesText ↔ applies check_51f6bbf57ecc_24 e c :=
  matches_iff check_51f6bbf57ecc_24 e c
example : tests check_51f6bbf57ecc_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十七条（节选）　鼓励人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制。
鼓励事项
-/
def check_9845eba9a994_37 : Rule := ⟨.encourage, "", none, "人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制"⟩
theorem rule_9845eba9a994_37 (e : Evidence) (c : Claim) :
    review check_9845eba9a994_37 e c = .matchesText ↔ applies check_9845eba9a994_37 e c :=
  matches_iff check_9845eba9a994_37 e c
example : tests check_9845eba9a994_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十六条（节选）　鼓励公众积极参与义务植树、野生动植物保护、生态环境保护宣传教育等绿色公益活动。
鼓励事项
-/
def check_c4127df071bb_36 : Rule := ⟨.encourage, "", none, "公众积极参与义务植树、野生动植物保护、生态环境保护宣传教育等绿色公益活动"⟩
theorem rule_c4127df071bb_36 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_36 e c = .matchesText ↔ applies check_c4127df071bb_36 e c :=
  matches_iff check_c4127df071bb_36 e c
example : tests check_c4127df071bb_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十三条（节选）　鼓励企业参与旧家电、旧家具和旧衣物等废旧物品的回收利用。
鼓励事项
-/
def check_c4127df071bb_43 : Rule := ⟨.encourage, "", none, "企业参与旧家电、旧家具和旧衣物等废旧物品的回收利用"⟩
theorem rule_c4127df071bb_43 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_43 e c = .matchesText ↔ applies check_c4127df071bb_43 e c :=
  matches_iff check_c4127df071bb_43 e c
example : tests check_c4127df071bb_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十八条（节选）　鼓励建筑节能新技术、新工艺、新材料、新设备推广应用。
鼓励事项
-/
def check_c4127df071bb_48 : Rule := ⟨.encourage, "", none, "建筑节能新技术、新工艺、新材料、新设备推广应用"⟩
theorem rule_c4127df071bb_48 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_48 e c = .matchesText ↔ applies check_c4127df071bb_48 e c :=
  matches_iff check_c4127df071bb_48 e c
example : tests check_c4127df071bb_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十二条（节选）　支持科研机构、高等院校和企业等单位开展低碳零碳负碳、清洁及可再生能源、循环经济等技术、产品、服务的创新研发、示范、推广。
支持事项
-/
def check_c4127df071bb_62 : Rule := ⟨.support, "", none, "科研机构、高等院校和企业等单位开展低碳零碳负碳、清洁及可再生能源、循环经济等技术、产品、服务的创新研发、示范、推广"⟩
theorem rule_c4127df071bb_62 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_62 e c = .matchesText ↔ applies check_c4127df071bb_62 e c :=
  matches_iff check_c4127df071bb_62 e c
example : tests check_c4127df071bb_62 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十九条（节选）　鼓励吸收社会资金参与节能减排投资、技术研发、技术推广、碳排放权交易等活动。
鼓励事项
-/
def check_c4127df071bb_69 : Rule := ⟨.encourage, "", none, "吸收社会资金参与节能减排投资、技术研发、技术推广、碳排放权交易等活动"⟩
theorem rule_c4127df071bb_69 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_69 e c = .matchesText ↔ applies check_c4127df071bb_69 e c :=
  matches_iff check_c4127df071bb_69 e c
example : tests check_c4127df071bb_69 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第七十一条（节选）　鼓励有条件的区域、企业事业单位开展近零碳排放、碳中和示范建设。
鼓励事项
-/
def check_c4127df071bb_71 : Rule := ⟨.encourage, "", some "有条件的", "区域、企业事业单位开展近零碳排放、碳中和示范建设"⟩
theorem rule_c4127df071bb_71 (e : Evidence) (c : Claim) :
    review check_c4127df071bb_71 e c = .matchesText ↔ applies check_c4127df071bb_71 e c :=
  matches_iff check_c4127df071bb_71 e c
example : tests check_c4127df071bb_71 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十条（节选）　鼓励信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息。
鼓励事项
-/
def check_3f085cebdfae_20 : Rule := ⟨.encourage, "", none, "信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息"⟩
theorem rule_3f085cebdfae_20 (e : Evidence) (c : Claim) :
    review check_3f085cebdfae_20 e c = .matchesText ↔ applies check_3f085cebdfae_20 e c :=
  matches_iff check_3f085cebdfae_20 e c
example : tests check_3f085cebdfae_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十四条（节选）　鼓励金融机构按照国家有关规定对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_3f085cebdfae_34 : Rule := ⟨.encourage, "", none, "金融机构按照国家有关规定对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_3f085cebdfae_34 (e : Evidence) (c : Claim) :
    review check_3f085cebdfae_34 e c = .matchesText ↔ applies check_3f085cebdfae_34 e c :=
  matches_iff check_3f085cebdfae_34 e c
example : tests check_3f085cebdfae_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十八条（节选）　鼓励信用服务机构与北京市、河北省以及其他省、自治区、直辖市的信用服务机构开展合作。
鼓励事项
-/
def check_3f085cebdfae_48 : Rule := ⟨.encourage, "", none, "信用服务机构与北京市、河北省以及其他省、自治区、直辖市的信用服务机构开展合作"⟩
theorem rule_3f085cebdfae_48 (e : Evidence) (c : Claim) :
    review check_3f085cebdfae_48 e c = .matchesText ↔ applies check_3f085cebdfae_48 e c :=
  matches_iff check_3f085cebdfae_48 e c
example : tests check_3f085cebdfae_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第五十二条（节选）　支持信用服务机构引进国内外高层次信用服务人才。
支持事项
-/
def check_3f085cebdfae_52 : Rule := ⟨.support, "", none, "信用服务机构引进国内外高层次信用服务人才"⟩
theorem rule_3f085cebdfae_52 (e : Evidence) (c : Claim) :
    review check_3f085cebdfae_52 e c = .matchesText ↔ applies check_3f085cebdfae_52 e c :=
  matches_iff check_3f085cebdfae_52 e c
example : tests check_3f085cebdfae_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十七条（节选）　鼓励社会力量以投资、提供生产项目、技术服务等方式参与建设戒毒康复场所。
鼓励事项
-/
def check_059695ed251c_37 : Rule := ⟨.encourage, "", none, "社会力量以投资、提供生产项目、技术服务等方式参与建设戒毒康复场所"⟩
theorem rule_059695ed251c_37 (e : Evidence) (c : Claim) :
    review check_059695ed251c_37 e c = .matchesText ↔ applies check_059695ed251c_37 e c :=
  matches_iff check_059695ed251c_37 e c
example : tests check_059695ed251c_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十六条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_31d3ab42cd18_26 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_31d3ab42cd18_26 (e : Evidence) (c : Claim) :
    review check_31d3ab42cd18_26 e c = .matchesText ↔ applies check_31d3ab42cd18_26 e c :=
  matches_iff check_31d3ab42cd18_26 e c
example : tests check_31d3ab42cd18_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十二条（节选）　本市支持科技创业服务、科技风险投资、科技担保、科技评价、科技成果交易等科学技术中介服务机构的建设与发展。
支持事项
-/
def check_31d3ab42cd18_32 : Rule := ⟨.support, "本市", none, "科技创业服务、科技风险投资、科技担保、科技评价、科技成果交易等科学技术中介服务机构的建设与发展"⟩
theorem rule_31d3ab42cd18_32 (e : Evidence) (c : Claim) :
    review check_31d3ab42cd18_32 e c = .matchesText ↔ applies check_31d3ab42cd18_32 e c :=
  matches_iff check_31d3ab42cd18_32 e c
example : tests check_31d3ab42cd18_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十九条（节选）　鼓励科学技术研究开发机构和高等学校的科学技术人员深入企业和农村开展科学研究、技术创新和成果转化活动。
鼓励事项
-/
def check_31d3ab42cd18_39 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构和高等学校的科学技术人员深入企业和农村开展科学研究、技术创新和成果转化活动"⟩
theorem rule_31d3ab42cd18_39 (e : Evidence) (c : Claim) :
    review check_31d3ab42cd18_39 e c = .matchesText ↔ applies check_31d3ab42cd18_39 e c :=
  matches_iff check_31d3ab42cd18_39 e c
example : tests check_31d3ab42cd18_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十三条（节选）　鼓励企业、科学技术研究开发机构、高等学校牵头组建或者参与跨区域产业技术创新联盟。
鼓励事项
-/
def check_31d3ab42cd18_53 : Rule := ⟨.encourage, "", none, "企业、科学技术研究开发机构、高等学校牵头组建或者参与跨区域产业技术创新联盟"⟩
theorem rule_31d3ab42cd18_53 (e : Evidence) (c : Claim) :
    review check_31d3ab42cd18_53 e c = .matchesText ↔ applies check_31d3ab42cd18_53 e c :=
  matches_iff check_31d3ab42cd18_53 e c
example : tests check_31d3ab42cd18_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十五条（节选）　鼓励和支持社会力量建立提供社会化应急救援服务的应急救援队伍。
鼓励与支持事项
-/
def check_17aebc376d83_25 : Rule := ⟨.both, "", none, "社会力量建立提供社会化应急救援服务的应急救援队伍"⟩
theorem rule_17aebc376d83_25 (e : Evidence) (c : Claim) :
    review check_17aebc376d83_25 e c = .matchesText ↔ applies check_17aebc376d83_25 e c :=
  matches_iff check_17aebc376d83_25 e c
example : tests check_17aebc376d83_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十条（节选）　鼓励支持单位和个人向市和区人民政府及其有关部门举报突发公共卫生事件隐患。
鼓励与支持事项
-/
def check_65f63c8970f6_10 : Rule := ⟨.both, "", none, "单位和个人向市和区人民政府及其有关部门举报突发公共卫生事件隐患"⟩
theorem rule_65f63c8970f6_10 (e : Evidence) (c : Claim) :
    review check_65f63c8970f6_10 e c = .matchesText ↔ applies check_65f63c8970f6_10 e c :=
  matches_iff check_65f63c8970f6_10 e c
example : tests check_65f63c8970f6_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第八条（节选）　鼓励和支持自然人、法人和非法人组织通过捐赠、资助、志愿服务等方式参与红色资源保护与传承活动。
鼓励与支持事项
-/
def check_73ae437a02ae_8 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织通过捐赠、资助、志愿服务等方式参与红色资源保护与传承活动"⟩
theorem rule_73ae437a02ae_8 (e : Evidence) (c : Claim) :
    review check_73ae437a02ae_8 e c = .matchesText ↔ applies check_73ae437a02ae_8 e c :=
  matches_iff check_73ae437a02ae_8 e c
example : tests check_73ae437a02ae_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十一条（节选）　鼓励各类文化团体、文化场所经营单位和社会力量等开展红色主题文艺作品创作、展演展映展播展示等活动。
鼓励事项
-/
def check_73ae437a02ae_31 : Rule := ⟨.encourage, "", none, "各类文化团体、文化场所经营单位和社会力量等开展红色主题文艺作品创作、展演展映展播展示等活动"⟩
theorem rule_73ae437a02ae_31 (e : Evidence) (c : Claim) :
    review check_73ae437a02ae_31 e c = .matchesText ↔ applies check_73ae437a02ae_31 e c :=
  matches_iff check_73ae437a02ae_31 e c
example : tests check_73ae437a02ae_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第十三条（节选）　鼓励采用安全可信的芯片、软件、工具、算力和数据资源。
鼓励事项
-/
def check_b60a6dd5fd31_13 : Rule := ⟨.encourage, "", none, "采用安全可信的芯片、软件、工具、算力和数据资源"⟩
theorem rule_b60a6dd5fd31_13 (e : Evidence) (c : Claim) :
    review check_b60a6dd5fd31_13 e c = .matchesText ↔ applies check_b60a6dd5fd31_13 e c :=
  matches_iff check_b60a6dd5fd31_13 e c
example : tests check_b60a6dd5fd31_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十二条（节选）　鼓励为老年人、残疾人等群体提供有针对性的生产生活实用信息服务。
鼓励事项
-/
def check_b60a6dd5fd31_42 : Rule := ⟨.encourage, "", none, "为老年人、残疾人等群体提供有针对性的生产生活实用信息服务"⟩
theorem rule_b60a6dd5fd31_42 (e : Evidence) (c : Claim) :
    review check_b60a6dd5fd31_42 e c = .matchesText ↔ applies check_b60a6dd5fd31_42 e c :=
  matches_iff check_b60a6dd5fd31_42 e c
example : tests check_b60a6dd5fd31_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第七条（节选）　鼓励非政府组织和个人举办各类老年人学校或者其他形式的老年人教育活动。
鼓励事项
-/
def check_6c21e014ad3a_7 : Rule := ⟨.encourage, "", none, "非政府组织和个人举办各类老年人学校或者其他形式的老年人教育活动"⟩
theorem rule_6c21e014ad3a_7 (e : Evidence) (c : Claim) :
    review check_6c21e014ad3a_7 e c = .matchesText ↔ applies check_6c21e014ad3a_7 e c :=
  matches_iff check_6c21e014ad3a_7 e c
example : tests check_6c21e014ad3a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十四条（节选）　鼓励兼职教师依法取得教师资格、教师系列专业技术职务职称。
鼓励事项
-/
def check_d81165adba48_24 : Rule := ⟨.encourage, "", none, "兼职教师依法取得教师资格、教师系列专业技术职务职称"⟩
theorem rule_d81165adba48_24 (e : Evidence) (c : Claim) :
    review check_d81165adba48_24 e c = .matchesText ↔ applies check_d81165adba48_24 e c :=
  matches_iff check_d81165adba48_24 e c
example : tests check_d81165adba48_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十一条（节选）　支持产教融合型企业以信用贷款方式融资。
支持事项
-/
def check_d81165adba48_31 : Rule := ⟨.support, "", none, "产教融合型企业以信用贷款方式融资"⟩
theorem rule_d81165adba48_31 (e : Evidence) (c : Claim) :
    review check_d81165adba48_31 e c = .matchesText ↔ applies check_d81165adba48_31 e c :=
  matches_iff check_d81165adba48_31 e c
example : tests check_d81165adba48_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十三条（节选）　鼓励职业学校的实训场所、课程、师资等教育教学资源面向普通中小学、普通高等学校开放。
鼓励事项
-/
def check_8b2b9d4ca953_13 : Rule := ⟨.encourage, "", none, "职业学校的实训场所、课程、师资等教育教学资源面向普通中小学、普通高等学校开放"⟩
theorem rule_8b2b9d4ca953_13 (e : Evidence) (c : Claim) :
    review check_8b2b9d4ca953_13 e c = .matchesText ↔ applies check_8b2b9d4ca953_13 e c :=
  matches_iff check_8b2b9d4ca953_13 e c
example : tests check_8b2b9d4ca953_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十七条（节选）　支持普通高等学校开展职业规划指导及劳动教育。
支持事项
-/
def check_8b2b9d4ca953_17 : Rule := ⟨.support, "", none, "普通高等学校开展职业规划指导及劳动教育"⟩
theorem rule_8b2b9d4ca953_17 (e : Evidence) (c : Claim) :
    review check_8b2b9d4ca953_17 e c = .matchesText ↔ applies check_8b2b9d4ca953_17 e c :=
  matches_iff check_8b2b9d4ca953_17 e c
example : tests check_8b2b9d4ca953_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十二条（节选）　鼓励实习单位为实习学生参加工伤保险、购买意外伤害险。
鼓励事项
-/
def check_8b2b9d4ca953_42 : Rule := ⟨.encourage, "", none, "实习单位为实习学生参加工伤保险、购买意外伤害险"⟩
theorem rule_8b2b9d4ca953_42 (e : Evidence) (c : Claim) :
    review check_8b2b9d4ca953_42 e c = .matchesText ↔ applies check_8b2b9d4ca953_42 e c :=
  matches_iff check_8b2b9d4ca953_42 e c
example : tests check_8b2b9d4ca953_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五条（节选）　本市鼓励、支持开发和利用新能源、可再生能源。
鼓励与支持事项
-/
def check_bd5974a5473a_5 : Rule := ⟨.both, "本市", none, "开发和利用新能源、可再生能源"⟩
theorem rule_bd5974a5473a_5 (e : Evidence) (c : Claim) :
    review check_bd5974a5473a_5 e c = .matchesText ↔ applies check_bd5974a5473a_5 e c :=
  matches_iff check_bd5974a5473a_5 e c
example : tests check_bd5974a5473a_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第九条（节选）　本市鼓励和支持行业组织和其他节能社会团体在行业节能规划、节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用。
鼓励与支持事项
-/
def check_bd5974a5473a_9 : Rule := ⟨.both, "本市", none, "行业组织和其他节能社会团体在行业节能规划、节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用"⟩
theorem rule_bd5974a5473a_9 (e : Evidence) (c : Claim) :
    review check_bd5974a5473a_9 e c = .matchesText ↔ applies check_bd5974a5473a_9 e c :=
  matches_iff check_bd5974a5473a_9 e c
example : tests check_bd5974a5473a_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十五条（节选）　本市鼓励利用余热、余压、垃圾、农作物秸秆和低热值废弃物生产电力；
鼓励事项
-/
def check_bd5974a5473a_35 : Rule := ⟨.encourage, "本市", none, "利用余热、余压、垃圾、农作物秸秆和低热值废弃物生产电力"⟩
theorem rule_bd5974a5473a_35 (e : Evidence) (c : Claim) :
    review check_bd5974a5473a_35 e c = .matchesText ↔ applies check_bd5974a5473a_35 e c :=
  matches_iff check_bd5974a5473a_35 e c
example : tests check_bd5974a5473a_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十二条（节选）　本市鼓励企事业单位、科研机构、大专院校采取多种方式开展国内、国际节能和可再生能源技术与信息交流。
鼓励事项
-/
def check_bd5974a5473a_52 : Rule := ⟨.encourage, "本市", none, "企事业单位、科研机构、大专院校采取多种方式开展国内、国际节能和可再生能源技术与信息交流"⟩
theorem rule_bd5974a5473a_52 (e : Evidence) (c : Claim) :
    review check_bd5974a5473a_52 e c = .matchesText ↔ applies check_bd5974a5473a_52 e c :=
  matches_iff check_bd5974a5473a_52 e c
example : tests check_bd5974a5473a_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十六条（节选）　本市鼓励采用高效照明、高效电机、蓄能设备等节电技术和产品以及节煤、节油、节气、节热等技术和产品；
鼓励事项
-/
def check_bd5974a5473a_56 : Rule := ⟨.encourage, "本市", none, "采用高效照明、高效电机、蓄能设备等节电技术和产品以及节煤、节油、节气、节热等技术和产品"⟩
theorem rule_bd5974a5473a_56 (e : Evidence) (c : Claim) :
    review check_bd5974a5473a_56 e c = .matchesText ↔ applies check_bd5974a5473a_56 e c :=
  matches_iff check_bd5974a5473a_56 e c
example : tests check_bd5974a5473a_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十九条（节选）　鼓励和支持在蓄滞洪区发展洪水保险事业。
鼓励与支持事项
-/
def check_0445e0254d69_19 : Rule := ⟨.both, "", none, "在蓄滞洪区发展洪水保险事业"⟩
theorem rule_0445e0254d69_19 (e : Evidence) (c : Claim) :
    review check_0445e0254d69_19 e c = .matchesText ↔ applies check_0445e0254d69_19 e c :=
  matches_iff check_0445e0254d69_19 e c
example : tests check_0445e0254d69_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十四条（节选）　鼓励电动自行车、残疾人机动轮椅车所有人投保第三者责任保险。
鼓励事项
-/
def check_a97898b6f428_34 : Rule := ⟨.encourage, "", none, "电动自行车、残疾人机动轮椅车所有人投保第三者责任保险"⟩
theorem rule_a97898b6f428_34 (e : Evidence) (c : Claim) :
    review check_a97898b6f428_34 e c = .matchesText ↔ applies check_a97898b6f428_34 e c :=
  matches_iff check_a97898b6f428_34 e c
example : tests check_a97898b6f428_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十五条（节选）　鼓励智能网联汽车按照国家和本市有关规定在道路运输领域开展示范应用。
鼓励事项
-/
def check_b31ded5f9ff3_15 : Rule := ⟨.encourage, "", none, "智能网联汽车按照国家和本市有关规定在道路运输领域开展示范应用"⟩
theorem rule_b31ded5f9ff3_15 (e : Evidence) (c : Claim) :
    review check_b31ded5f9ff3_15 e c = .matchesText ↔ applies check_b31ded5f9ff3_15 e c :=
  matches_iff check_b31ded5f9ff3_15 e c
example : tests check_b31ded5f9ff3_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十八条（节选）　鼓励货运经营者采用集装箱车辆、封闭厢式车辆、多轴重型车辆以及甩挂运输、多式联运方式从事道路货物运输。
鼓励事项
-/
def check_b31ded5f9ff3_28 : Rule := ⟨.encourage, "", none, "货运经营者采用集装箱车辆、封闭厢式车辆、多轴重型车辆以及甩挂运输、多式联运方式从事道路货物运输"⟩
theorem rule_b31ded5f9ff3_28 (e : Evidence) (c : Claim) :
    review check_b31ded5f9ff3_28 e c = .matchesText ↔ applies check_b31ded5f9ff3_28 e c :=
  matches_iff check_b31ded5f9ff3_28 e c
example : tests check_b31ded5f9ff3_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第九条（节选）　本市鼓励单位和个人通过捐赠、志愿服务等方式参与长城保护。
鼓励事项
-/
def check_64f87b800f49_9 : Rule := ⟨.encourage, "本市", none, "单位和个人通过捐赠、志愿服务等方式参与长城保护"⟩
theorem rule_64f87b800f49_9 (e : Evidence) (c : Claim) :
    review check_64f87b800f49_9 e c = .matchesText ↔ applies check_64f87b800f49_9 e c :=
  matches_iff check_64f87b800f49_9 e c
example : tests check_64f87b800f49_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十七条（节选）　本市鼓励博物馆、美术馆等公共文化设施展示长城考古发现、建造技艺、防御体系以及历史沿革等。
鼓励事项
-/
def check_64f87b800f49_27 : Rule := ⟨.encourage, "本市", none, "博物馆、美术馆等公共文化设施展示长城考古发现、建造技艺、防御体系以及历史沿革等"⟩
theorem rule_64f87b800f49_27 (e : Evidence) (c : Claim) :
    review check_64f87b800f49_27 e c = .matchesText ↔ applies check_64f87b800f49_27 e c :=
  matches_iff check_64f87b800f49_27 e c
example : tests check_64f87b800f49_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十五条（节选）　本市鼓励对雨洪水资源的开发利用。
鼓励事项
-/
def check_9a1738c56eb8_15 : Rule := ⟨.encourage, "本市", none, "对雨洪水资源的开发利用"⟩
theorem rule_9a1738c56eb8_15 (e : Evidence) (c : Claim) :
    review check_9a1738c56eb8_15 e c = .matchesText ↔ applies check_9a1738c56eb8_15 e c :=
  matches_iff check_9a1738c56eb8_15 e c
example : tests check_9a1738c56eb8_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十三条（节选）　本市鼓励志愿者、志愿服务组织开展与非物质文化遗产保护相关的志愿服务活动。
鼓励事项
-/
def check_15cc1f10c5cf_43 : Rule := ⟨.encourage, "本市", none, "志愿者、志愿服务组织开展与非物质文化遗产保护相关的志愿服务活动"⟩
theorem rule_15cc1f10c5cf_43 (e : Evidence) (c : Claim) :
    review check_15cc1f10c5cf_43 e c = .matchesText ↔ applies check_15cc1f10c5cf_43 e c :=
  matches_iff check_15cc1f10c5cf_43 e c
example : tests check_15cc1f10c5cf_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十六条（节选）　鼓励和支持社会组织对学校相关人员开展预防和治理校园欺凌的专门培训。
鼓励与支持事项
-/
def check_7c815777aa26_26 : Rule := ⟨.both, "", none, "社会组织对学校相关人员开展预防和治理校园欺凌的专门培训"⟩
theorem rule_7c815777aa26_26 (e : Evidence) (c : Claim) :
    review check_7c815777aa26_26 e c = .matchesText ↔ applies check_7c815777aa26_26 e c :=
  matches_iff check_7c815777aa26_26 e c
example : tests check_7c815777aa26_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十条（节选）　鼓励心理咨询机构和专业心理咨询师为涉罪的未成年人提供心理干预服务。
鼓励事项
-/
def check_7748fcb17c58_50 : Rule := ⟨.encourage, "", none, "心理咨询机构和专业心理咨询师为涉罪的未成年人提供心理干预服务"⟩
theorem rule_7748fcb17c58_50 (e : Evidence) (c : Claim) :
    review check_7748fcb17c58_50 e c = .matchesText ↔ applies check_7748fcb17c58_50 e c :=
  matches_iff check_7748fcb17c58_50 e c
example : tests check_7748fcb17c58_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三十一条（节选）　鼓励和支持符合条件的食用农产品生产经营者申请使用农产品质量标志。
鼓励与支持事项
-/
def check_19272fb95564_31 : Rule := ⟨.both, "", some "符合条件的", "食用农产品生产经营者申请使用农产品质量标志"⟩
theorem rule_19272fb95564_31 (e : Evidence) (c : Claim) :
    review check_19272fb95564_31 e c = .matchesText ↔ applies check_19272fb95564_31 e c :=
  matches_iff check_19272fb95564_31 e c
example : tests check_19272fb95564_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第五条（节选）　鼓励国内外科技人员到园区工作或者兴办高新技术企业。
鼓励事项
-/
def check_680d457bf860_5 : Rule := ⟨.encourage, "", none, "国内外科技人员到园区工作或者兴办高新技术企业"⟩
theorem rule_680d457bf860_5 (e : Evidence) (c : Claim) :
    review check_680d457bf860_5 e c = .matchesText ↔ applies check_680d457bf860_5 e c :=
  matches_iff check_680d457bf860_5 e c
example : tests check_680d457bf860_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第七条（节选）　鼓励国内外投资者在园区内投资兴建和经营供水、供气、供电、供热、排水、道路以及其他基础设施。
鼓励事项
-/
def check_680d457bf860_7 : Rule := ⟨.encourage, "", none, "国内外投资者在园区内投资兴建和经营供水、供气、供电、供热、排水、道路以及其他基础设施"⟩
theorem rule_680d457bf860_7 (e : Evidence) (c : Claim) :
    review check_680d457bf860_7 e c = .matchesText ↔ applies check_680d457bf860_7 e c :=
  matches_iff check_680d457bf860_7 e c
example : tests check_680d457bf860_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
