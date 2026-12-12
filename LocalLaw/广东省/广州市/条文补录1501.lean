import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第九条（节选）　鼓励知识城管委会在行政管理体制、机构运行模式等方面进行创新。
鼓励事项
-/
def check_49c462488d24_9 : Rule := ⟨.encourage, "", none, "知识城管委会在行政管理体制、机构运行模式等方面进行创新"⟩
theorem rule_49c462488d24_9 (e : Evidence) (c : Claim) :
    review check_49c462488d24_9 e c = .matchesText ↔ applies check_49c462488d24_9 e c :=
  matches_iff check_49c462488d24_9 e c
example : tests check_49c462488d24_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十三条（节选）　支持知识城企业通过为在校学生提供科研、实习、见习条件等参与知识城人才培养计划。
支持事项
-/
def check_49c462488d24_43 : Rule := ⟨.support, "", none, "知识城企业通过为在校学生提供科研、实习、见习条件等参与知识城人才培养计划"⟩
theorem rule_49c462488d24_43 (e : Evidence) (c : Claim) :
    review check_49c462488d24_43 e c = .matchesText ↔ applies check_49c462488d24_43 e c :=
  matches_iff check_49c462488d24_43 e c
example : tests check_49c462488d24_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第九条（节选）　鼓励支持各类市场主体采用市场化运作方式依法参与临空经济区的投资建设、资源配置以及使用等活动。
鼓励与支持事项
-/
def check_4c678874e1e1_9 : Rule := ⟨.both, "", none, "各类市场主体采用市场化运作方式依法参与临空经济区的投资建设、资源配置以及使用等活动"⟩
theorem rule_4c678874e1e1_9 (e : Evidence) (c : Claim) :
    review check_4c678874e1e1_9 e c = .matchesText ↔ applies check_4c678874e1e1_9 e c :=
  matches_iff check_4c678874e1e1_9 e c
example : tests check_4c678874e1e1_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十五条（节选）　市人民政府支持金融服务机构为临空经济区提供跨境金融服务。
支持事项
-/
def check_4c678874e1e1_25 : Rule := ⟨.support, "市人民政府", none, "金融服务机构为临空经济区提供跨境金融服务"⟩
theorem rule_4c678874e1e1_25 (e : Evidence) (c : Claim) :
    review check_4c678874e1e1_25 e c = .matchesText ↔ applies check_4c678874e1e1_25 e c :=
  matches_iff check_4c678874e1e1_25 e c
example : tests check_4c678874e1e1_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十二条（节选）　本市支持开展知识产权质押融资、知识产权证券化等金融创新。
支持事项
-/
def check_0b518ae15e59_22 : Rule := ⟨.support, "本市", none, "开展知识产权质押融资、知识产权证券化等金融创新"⟩
theorem rule_0b518ae15e59_22 (e : Evidence) (c : Claim) :
    review check_0b518ae15e59_22 e c = .matchesText ↔ applies check_0b518ae15e59_22 e c :=
  matches_iff check_0b518ae15e59_22 e c
example : tests check_0b518ae15e59_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十九条（节选）　本市鼓励市场主体在开展市场交易、企业管理、行业治理、融资信贷、社会公益等活动中查询、使用信用信息。
鼓励事项
-/
def check_0b518ae15e59_29 : Rule := ⟨.encourage, "本市", none, "市场主体在开展市场交易、企业管理、行业治理、融资信贷、社会公益等活动中查询、使用信用信息"⟩
theorem rule_0b518ae15e59_29 (e : Evidence) (c : Claim) :
    review check_0b518ae15e59_29 e c = .matchesText ↔ applies check_0b518ae15e59_29 e c :=
  matches_iff check_0b518ae15e59_29 e c
example : tests check_0b518ae15e59_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十六条（节选）　鼓励新建商品房项目投保工程质量潜在缺陷保险。
鼓励事项
-/
def check_0b518ae15e59_46 : Rule := ⟨.encourage, "", none, "新建商品房项目投保工程质量潜在缺陷保险"⟩
theorem rule_0b518ae15e59_46 (e : Evidence) (c : Claim) :
    review check_0b518ae15e59_46 e c = .matchesText ↔ applies check_0b518ae15e59_46 e c :=
  matches_iff check_0b518ae15e59_46 e c
example : tests check_0b518ae15e59_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十九条（节选）　鼓励用人单位等社会力量通过直接投资、间接投资、参股等方式参与人才公寓建设、筹集、运营和管理。
鼓励事项
-/
def check_0b518ae15e59_59 : Rule := ⟨.encourage, "", none, "用人单位等社会力量通过直接投资、间接投资、参股等方式参与人才公寓建设、筹集、运营和管理"⟩
theorem rule_0b518ae15e59_59 (e : Evidence) (c : Claim) :
    review check_0b518ae15e59_59 e c = .matchesText ↔ applies check_0b518ae15e59_59 e c :=
  matches_iff check_0b518ae15e59_59 e c
example : tests check_0b518ae15e59_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第十一条（节选）　鼓励建设单位委托所在区域的供水单位建设供水设施。
鼓励事项
-/
def check_4e2181b9fd90_11 : Rule := ⟨.encourage, "", none, "建设单位委托所在区域的供水单位建设供水设施"⟩
theorem rule_4e2181b9fd90_11 (e : Evidence) (c : Claim) :
    review check_4e2181b9fd90_11 e c = .matchesText ↔ applies check_4e2181b9fd90_11 e c :=
  matches_iff check_4e2181b9fd90_11 e c
example : tests check_4e2181b9fd90_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十条（节选）　鼓励民办学校向公众开放学校体育设施。
鼓励事项
-/
def check_f8e710213dd4_30 : Rule := ⟨.encourage, "", none, "民办学校向公众开放学校体育设施"⟩
theorem rule_f8e710213dd4_30 (e : Evidence) (c : Claim) :
    review check_f8e710213dd4_30 e c = .matchesText ↔ applies check_f8e710213dd4_30 e c :=
  matches_iff check_f8e710213dd4_30 e c
example : tests check_f8e710213dd4_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十条（节选）　鼓励自然人、法人或者其他组织通过各种方式向公共图书馆捐赠其出版或者编印的各类出版物和资料。
鼓励事项
-/
def check_c0555304d246_30 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织通过各种方式向公共图书馆捐赠其出版或者编印的各类出版物和资料"⟩
theorem rule_c0555304d246_30 (e : Evidence) (c : Claim) :
    review check_c0555304d246_30 e c = .matchesText ↔ applies check_c0555304d246_30 e c :=
  matches_iff check_c0555304d246_30 e c
example : tests check_c0555304d246_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十六条（节选）　鼓励公园配套建设健步道、绿道以及老人、儿童活动场地等设施。
鼓励事项
-/
def check_7f49e8eb3eca_16 : Rule := ⟨.encourage, "", none, "公园配套建设健步道、绿道以及老人、儿童活动场地等设施"⟩
theorem rule_7f49e8eb3eca_16 (e : Evidence) (c : Claim) :
    review check_7f49e8eb3eca_16 e c = .matchesText ↔ applies check_7f49e8eb3eca_16 e c :=
  matches_iff check_7f49e8eb3eca_16 e c
example : tests check_7f49e8eb3eca_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六条（节选）　鼓励市场主体根据市场需求提供个性化的养老服务和产品。
鼓励事项
-/
def check_9082bdd79955_6 : Rule := ⟨.encourage, "", none, "市场主体根据市场需求提供个性化的养老服务和产品"⟩
theorem rule_9082bdd79955_6 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_6 e c = .matchesText ↔ applies check_9082bdd79955_6 e c :=
  matches_iff check_9082bdd79955_6 e c
example : tests check_9082bdd79955_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十条（节选）　鼓励和支持物业服务企业探索开展物业服务和养老服务相结合的居家社区养老服务。
鼓励与支持事项
-/
def check_9082bdd79955_20 : Rule := ⟨.both, "", none, "物业服务企业探索开展物业服务和养老服务相结合的居家社区养老服务"⟩
theorem rule_9082bdd79955_20 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_20 e c = .matchesText ↔ applies check_9082bdd79955_20 e c :=
  matches_iff check_9082bdd79955_20 e c
example : tests check_9082bdd79955_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第三十九条（节选）　支持养老机构内设医疗卫生机构与基层医疗机构、二级以上医院建立相互的服务转介、医师多点执业、会诊、医疗培训指导等合作机制。
支持事项
-/
def check_9082bdd79955_39 : Rule := ⟨.support, "", none, "养老机构内设医疗卫生机构与基层医疗机构、二级以上医院建立相互的服务转介、医师多点执业、会诊、医疗培训指导等合作机制"⟩
theorem rule_9082bdd79955_39 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_39 e c = .matchesText ↔ applies check_9082bdd79955_39 e c :=
  matches_iff check_9082bdd79955_39 e c
example : tests check_9082bdd79955_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十五条（节选）　鼓励保险机构开发和推广适合居家社区机构等多样化护理需求的商业长期护理保险产品。
鼓励事项
-/
def check_9082bdd79955_55 : Rule := ⟨.encourage, "", none, "保险机构开发和推广适合居家社区机构等多样化护理需求的商业长期护理保险产品"⟩
theorem rule_9082bdd79955_55 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_55 e c = .matchesText ↔ applies check_9082bdd79955_55 e c :=
  matches_iff check_9082bdd79955_55 e c
example : tests check_9082bdd79955_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十九条（节选）　支持老年人的邻居、亲友、志愿者等对老年人开展互助性养老服务。
支持事项
-/
def check_9082bdd79955_59 : Rule := ⟨.support, "", none, "老年人的邻居、亲友、志愿者等对老年人开展互助性养老服务"⟩
theorem rule_9082bdd79955_59 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_59 e c = .matchesText ↔ applies check_9082bdd79955_59 e c :=
  matches_iff check_9082bdd79955_59 e c
example : tests check_9082bdd79955_59 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第十七条（节选）　鼓励港澳等境内外企业或者个人以独资、合资、合作、联营、项目融资等方式依法在南沙新区投资建设基础设施项目。
鼓励事项
-/
def check_2779f59e98d6_17 : Rule := ⟨.encourage, "", none, "港澳等境内外企业或者个人以独资、合资、合作、联营、项目融资等方式依法在南沙新区投资建设基础设施项目"⟩
theorem rule_2779f59e98d6_17 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_17 e c = .matchesText ↔ applies check_2779f59e98d6_17 e c :=
  matches_iff check_2779f59e98d6_17 e c
example : tests check_2779f59e98d6_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十三条（节选）　鼓励和支持跨区域的行业组织或者国际标准认证组织依法在南沙新区设立机构从事相关的认证活动。
鼓励与支持事项
-/
def check_2779f59e98d6_33 : Rule := ⟨.both, "", none, "跨区域的行业组织或者国际标准认证组织依法在南沙新区设立机构从事相关的认证活动"⟩
theorem rule_2779f59e98d6_33 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_33 e c = .matchesText ↔ applies check_2779f59e98d6_33 e c :=
  matches_iff check_2779f59e98d6_33 e c
example : tests check_2779f59e98d6_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十八条（节选）　鼓励高等院校、科研院所和其他各类人才培训机构为南沙新区的企业培训、输送技术以及管理人才；
鼓励事项
-/
def check_2779f59e98d6_58 : Rule := ⟨.encourage, "", none, "高等院校、科研院所和其他各类人才培训机构为南沙新区的企业培训、输送技术以及管理人才"⟩
theorem rule_2779f59e98d6_58 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_58 e c = .matchesText ↔ applies check_2779f59e98d6_58 e c :=
  matches_iff check_2779f59e98d6_58 e c
example : tests check_2779f59e98d6_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十六条（节选）　鼓励博物馆通过举办联合展览、互换展览等形式开展交流合作。
鼓励事项
-/
def check_a7d4bffbd845_36 : Rule := ⟨.encourage, "", none, "博物馆通过举办联合展览、互换展览等形式开展交流合作"⟩
theorem rule_a7d4bffbd845_36 (e : Evidence) (c : Claim) :
    review check_a7d4bffbd845_36 e c = .matchesText ↔ applies check_a7d4bffbd845_36 e c :=
  matches_iff check_a7d4bffbd845_36 e c
example : tests check_a7d4bffbd845_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十三条（节选）　鼓励博物馆通过合作、授权、独立开发等途径开发文化创意产品。
鼓励事项
-/
def check_a7d4bffbd845_43 : Rule := ⟨.encourage, "", none, "博物馆通过合作、授权、独立开发等途径开发文化创意产品"⟩
theorem rule_a7d4bffbd845_43 (e : Evidence) (c : Claim) :
    review check_a7d4bffbd845_43 e c = .matchesText ↔ applies check_a7d4bffbd845_43 e c :=
  matches_iff check_a7d4bffbd845_43 e c
example : tests check_a7d4bffbd845_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第九条（节选）　鼓励和支持志愿组织、志愿者开展倡导节约粮食、反对餐饮浪费的志愿服务活动。
鼓励与支持事项
-/
def check_dda2d2695802_9 : Rule := ⟨.both, "", none, "志愿组织、志愿者开展倡导节约粮食、反对餐饮浪费的志愿服务活动"⟩
theorem rule_dda2d2695802_9 (e : Evidence) (c : Claim) :
    review check_dda2d2695802_9 e c = .matchesText ↔ applies check_dda2d2695802_9 e c :=
  matches_iff check_dda2d2695802_9 e c
example : tests check_dda2d2695802_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十四条（节选）　鼓励和支持符合条件的社会组织参与反邪教、应急处置、社区治理、社区禁毒、社区矫正、社会帮教、精神障碍社区康复和精神障碍患者服务管理等公益性、服务性、互助性平安建设活动。
鼓励与支持事项
-/
def check_139a36455d9b_44 : Rule := ⟨.both, "", some "符合条件的", "社会组织参与反邪教、应急处置、社区治理、社区禁毒、社区矫正、社会帮教、精神障碍社区康复和精神障碍患者服务管理等公益性、服务性、互助性平安建设活动"⟩
theorem rule_139a36455d9b_44 (e : Evidence) (c : Claim) :
    review check_139a36455d9b_44 e c = .matchesText ↔ applies check_139a36455d9b_44 e c :=
  matches_iff check_139a36455d9b_44 e c
example : tests check_139a36455d9b_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第七条（节选）　鼓励以捐赠助学等各种形式为幼儿园开展保育教育工作提供资助、服务与便利。
鼓励事项
-/
def check_9d783a2744d0_7 : Rule := ⟨.encourage, "", none, "以捐赠助学等各种形式为幼儿园开展保育教育工作提供资助、服务与便利"⟩
theorem rule_9d783a2744d0_7 (e : Evidence) (c : Claim) :
    review check_9d783a2744d0_7 e c = .matchesText ↔ applies check_9d783a2744d0_7 e c :=
  matches_iff check_9d783a2744d0_7 e c
example : tests check_9d783a2744d0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十条（节选）　支持特殊教育学校附设幼儿园或者幼儿班。
支持事项
-/
def check_9d783a2744d0_20 : Rule := ⟨.support, "", none, "特殊教育学校附设幼儿园或者幼儿班"⟩
theorem rule_9d783a2744d0_20 (e : Evidence) (c : Claim) :
    review check_9d783a2744d0_20 e c = .matchesText ↔ applies check_9d783a2744d0_20 e c :=
  matches_iff check_9d783a2744d0_20 e c
example : tests check_9d783a2744d0_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十三条（节选）　鼓励国家机关、企业事业单位、社会团体为幼儿教育活动提供场所和其他便利条件。
鼓励事项
-/
def check_9d783a2744d0_23 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体为幼儿教育活动提供场所和其他便利条件"⟩
theorem rule_9d783a2744d0_23 (e : Evidence) (c : Claim) :
    review check_9d783a2744d0_23 e c = .matchesText ↔ applies check_9d783a2744d0_23 e c :=
  matches_iff check_9d783a2744d0_23 e c
example : tests check_9d783a2744d0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十八条（节选）　鼓励公办幼儿园与民办幼儿园进行教师挂职交流。
鼓励事项
-/
def check_9d783a2744d0_38 : Rule := ⟨.encourage, "", none, "公办幼儿园与民办幼儿园进行教师挂职交流"⟩
theorem rule_9d783a2744d0_38 (e : Evidence) (c : Claim) :
    review check_9d783a2744d0_38 e c = .matchesText ↔ applies check_9d783a2744d0_38 e c :=
  matches_iff check_9d783a2744d0_38 e c
example : tests check_9d783a2744d0_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第八条（节选）　鼓励和支持慈善组织成立慈善行业组织。
鼓励与支持事项
-/
def check_c057acaf272e_8 : Rule := ⟨.both, "", none, "慈善组织成立慈善行业组织"⟩
theorem rule_c057acaf272e_8 (e : Evidence) (c : Claim) :
    review check_c057acaf272e_8 e c = .matchesText ↔ applies check_c057acaf272e_8 e c :=
  matches_iff check_c057acaf272e_8 e c
example : tests check_c057acaf272e_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十二条（节选）　鼓励创建无吸烟单位。
鼓励事项
-/
def check_6da637f67460_22 : Rule := ⟨.encourage, "", none, "创建无吸烟单位"⟩
theorem rule_6da637f67460_22 (e : Evidence) (c : Claim) :
    review check_6da637f67460_22 e c = .matchesText ↔ applies check_6da637f67460_22 e c :=
  matches_iff check_6da637f67460_22 e c
example : tests check_6da637f67460_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十四条（节选）　鼓励境内外组织和个人对各级各类学校和教育机构提供资助或捐赠。
鼓励事项
-/
def check_82e2f0530a7e_14 : Rule := ⟨.encourage, "", none, "境内外组织和个人对各级各类学校和教育机构提供资助或捐赠"⟩
theorem rule_82e2f0530a7e_14 (e : Evidence) (c : Claim) :
    review check_82e2f0530a7e_14 e c = .matchesText ↔ applies check_82e2f0530a7e_14 e c :=
  matches_iff check_82e2f0530a7e_14 e c
example : tests check_82e2f0530a7e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十条（节选）　本市鼓励和支持企业、高等院校、科研机构、学术团体、行业协会、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动。
鼓励与支持事项
-/
def check_7fd2a85a6232_10 : Rule := ⟨.both, "本市", none, "企业、高等院校、科研机构、学术团体、行业协会、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动"⟩
theorem rule_7fd2a85a6232_10 (e : Evidence) (c : Claim) :
    review check_7fd2a85a6232_10 e c = .matchesText ↔ applies check_7fd2a85a6232_10 e c :=
  matches_iff check_7fd2a85a6232_10 e c
example : tests check_7fd2a85a6232_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十九条（节选）　鼓励社会公共服务机构对贫困残疾人家庭给予减免电话费、煤气费、水费、电费、有线电视费等费用的优惠。
鼓励事项
-/
def check_44d37c6babfb_39 : Rule := ⟨.encourage, "", none, "社会公共服务机构对贫困残疾人家庭给予减免电话费、煤气费、水费、电费、有线电视费等费用的优惠"⟩
theorem rule_44d37c6babfb_39 (e : Evidence) (c : Claim) :
    review check_44d37c6babfb_39 e c = .matchesText ↔ applies check_44d37c6babfb_39 e c :=
  matches_iff check_44d37c6babfb_39 e c
example : tests check_44d37c6babfb_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第六条（节选）　鼓励自然人、法人和其他组织通过捐赠、认种认养、参加志愿服务活动等方式依法参与生态公益林的建设、保护和管理。
鼓励事项
-/
def check_94541b94951b_6 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织通过捐赠、认种认养、参加志愿服务活动等方式依法参与生态公益林的建设、保护和管理"⟩
theorem rule_94541b94951b_6 (e : Evidence) (c : Claim) :
    review check_94541b94951b_6 e c = .matchesText ↔ applies check_94541b94951b_6 e c :=
  matches_iff check_94541b94951b_6 e c
example : tests check_94541b94951b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十五条（节选）　鼓励企业事业单位和其他生产经营者向社会公开温室气体排放信息。
鼓励事项
-/
def check_369481497de3_15 : Rule := ⟨.encourage, "", none, "企业事业单位和其他生产经营者向社会公开温室气体排放信息"⟩
theorem rule_369481497de3_15 (e : Evidence) (c : Claim) :
    review check_369481497de3_15 e c = .matchesText ↔ applies check_369481497de3_15 e c :=
  matches_iff check_369481497de3_15 e c
example : tests check_369481497de3_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十九条（节选）　鼓励商场、超市、便利店等经营者或者管理者就地设立便民回收点。
鼓励事项
-/
def check_b0306e9adc9d_39 : Rule := ⟨.encourage, "", none, "商场、超市、便利店等经营者或者管理者就地设立便民回收点"⟩
theorem rule_b0306e9adc9d_39 (e : Evidence) (c : Claim) :
    review check_b0306e9adc9d_39 e c = .matchesText ↔ applies check_b0306e9adc9d_39 e c :=
  matches_iff check_b0306e9adc9d_39 e c
example : tests check_b0306e9adc9d_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第八条（节选）　本市鼓励生猪产品生产企业创立品牌进行经营。
鼓励事项
-/
def check_03f283a6cda7_8 : Rule := ⟨.encourage, "本市", none, "生猪产品生产企业创立品牌进行经营"⟩
theorem rule_03f283a6cda7_8 (e : Evidence) (c : Claim) :
    review check_03f283a6cda7_8 e c = .matchesText ↔ applies check_03f283a6cda7_8 e c :=
  matches_iff check_03f283a6cda7_8 e c
example : tests check_03f283a6cda7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十一条（节选）　鼓励本市参加城乡居民社会医疗保险的人员按年度持续参保缴费。
鼓励事项
-/
def check_c44b958f285e_21 : Rule := ⟨.encourage, "", none, "本市参加城乡居民社会医疗保险的人员按年度持续参保缴费"⟩
theorem rule_c44b958f285e_21 (e : Evidence) (c : Claim) :
    review check_c44b958f285e_21 e c = .matchesText ↔ applies check_c44b958f285e_21 e c :=
  matches_iff check_c44b958f285e_21 e c
example : tests check_c44b958f285e_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十二条（节选）　鼓励参保人员到基层医疗卫生服务机构就诊。
鼓励事项
-/
def check_c44b958f285e_22 : Rule := ⟨.encourage, "", none, "参保人员到基层医疗卫生服务机构就诊"⟩
theorem rule_c44b958f285e_22 (e : Evidence) (c : Claim) :
    review check_c44b958f285e_22 e c = .matchesText ↔ applies check_c44b958f285e_22 e c :=
  matches_iff check_c44b958f285e_22 e c
example : tests check_c44b958f285e_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十条（节选）　鼓励单位和个人利用互联网等媒体开展科普活动。
鼓励事项
-/
def check_4b067e99f7ea_10 : Rule := ⟨.encourage, "", none, "单位和个人利用互联网等媒体开展科普活动"⟩
theorem rule_4b067e99f7ea_10 (e : Evidence) (c : Claim) :
    review check_4b067e99f7ea_10 e c = .matchesText ↔ applies check_4b067e99f7ea_10 e c :=
  matches_iff check_4b067e99f7ea_10 e c
example : tests check_4b067e99f7ea_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十条（节选）　鼓励和支持境内外的组织或者个人在本市投资兴建科普场馆或者参与建设科普场馆。
鼓励与支持事项
-/
def check_4b067e99f7ea_20 : Rule := ⟨.both, "", none, "境内外的组织或者个人在本市投资兴建科普场馆或者参与建设科普场馆"⟩
theorem rule_4b067e99f7ea_20 (e : Evidence) (c : Claim) :
    review check_4b067e99f7ea_20 e c = .matchesText ↔ applies check_4b067e99f7ea_20 e c :=
  matches_iff check_4b067e99f7ea_20 e c
example : tests check_4b067e99f7ea_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十七条（节选）　支持企业及其他社会力量通过设立基金、捐赠等方式投入基础研究和应用基础研究。
支持事项
-/
def check_ff3556877d73_17 : Rule := ⟨.support, "", none, "企业及其他社会力量通过设立基金、捐赠等方式投入基础研究和应用基础研究"⟩
theorem rule_ff3556877d73_17 (e : Evidence) (c : Claim) :
    review check_ff3556877d73_17 e c = .matchesText ↔ applies check_ff3556877d73_17 e c :=
  matches_iff check_ff3556877d73_17 e c
example : tests check_ff3556877d73_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十二条（节选）　鼓励社区为居民提供便民交通工具。
鼓励事项
-/
def check_670724c0a563_32 : Rule := ⟨.encourage, "", none, "社区为居民提供便民交通工具"⟩
theorem rule_670724c0a563_32 (e : Evidence) (c : Claim) :
    review check_670724c0a563_32 e c = .matchesText ↔ applies check_670724c0a563_32 e c :=
  matches_iff check_670724c0a563_32 e c
example : tests check_670724c0a563_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十七条（节选）　鼓励社会资本参与投资建设开发区公共服务、基础设施、特色产业园等项目。
鼓励事项
-/
def check_fcb849798720_17 : Rule := ⟨.encourage, "", none, "社会资本参与投资建设开发区公共服务、基础设施、特色产业园等项目"⟩
theorem rule_fcb849798720_17 (e : Evidence) (c : Claim) :
    review check_fcb849798720_17 e c = .matchesText ↔ applies check_fcb849798720_17 e c :=
  matches_iff check_fcb849798720_17 e c
example : tests check_fcb849798720_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
