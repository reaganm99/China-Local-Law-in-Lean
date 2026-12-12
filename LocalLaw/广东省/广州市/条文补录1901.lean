import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十一条（节选）　支持高等院校、科研院所、高新技术企业在知识城开展职务科技成果和分红权激励改革，对做出突出贡献的科技人员和经营管理人员实施期权、技术入股、股权奖励、分红权等各种形式的激励。
政策表述与事项
-/
def check_49c462488d24_41 : Rule := ⟨"", [.support], .none, "高等院校、科研院所、高新技术企业在知识城开展职务科技成果和分红权激励改革，对做出突出贡献的科技人员和经营管理人员实施期权、技术入股、股权奖励、分红权等各种形式的激励"⟩
theorem rule_49c462488d24_41 (e : Evidence) (cs : List Claim) :
    review check_49c462488d24_41 e cs = .matchesText ↔ applies check_49c462488d24_41 e cs :=
  matches_iff check_49c462488d24_41 e cs
example : tests check_49c462488d24_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十二条（节选）　鼓励企业、科研机构和高等院校成立知识产权保护联盟，做好企业在采购、生产、销售等环节中的知识产权保护和侵权防范。
政策表述与事项
-/
def check_49c462488d24_52 : Rule := ⟨"", [.encourage], .none, "企业、科研机构和高等院校成立知识产权保护联盟，做好企业在采购、生产、销售等环节中的知识产权保护和侵权防范"⟩
theorem rule_49c462488d24_52 (e : Evidence) (cs : List Claim) :
    review check_49c462488d24_52 e cs = .matchesText ↔ applies check_49c462488d24_52 e cs :=
  matches_iff check_49c462488d24_52 e cs
example : tests check_49c462488d24_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十一条（节选）　市人民政府支持临空经济区建设发展临空高新技术产业集聚区，培育跨境电子商务以及离岸贸易、国际贸易结算、国际大宗商品交易、保税展示交易等开放型经济业态。
政策表述与事项
-/
def check_4c678874e1e1_21 : Rule := ⟨"市人民政府", [.support], .none, "临空经济区建设发展临空高新技术产业集聚区，培育跨境电子商务以及离岸贸易、国际贸易结算、国际大宗商品交易、保税展示交易等开放型经济业态"⟩
theorem rule_4c678874e1e1_21 (e : Evidence) (cs : List Claim) :
    review check_4c678874e1e1_21 e cs = .matchesText ↔ applies check_4c678874e1e1_21 e cs :=
  matches_iff check_4c678874e1e1_21 e cs
example : tests check_4c678874e1e1_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十六条（节选）　鼓励企业与高等院校、科研机构等主体深度融合，开展航空产业相关的高新技术研究开发、成果应用与推广、标准研究与制定等活动，促进成果转化。
政策表述与事项
-/
def check_4c678874e1e1_26 : Rule := ⟨"", [.encourage], .none, "企业与高等院校、科研机构等主体深度融合，开展航空产业相关的高新技术研究开发、成果应用与推广、标准研究与制定等活动，促进成果转化"⟩
theorem rule_4c678874e1e1_26 (e : Evidence) (cs : List Claim) :
    review check_4c678874e1e1_26 e cs = .matchesText ↔ applies check_4c678874e1e1_26 e cs :=
  matches_iff check_4c678874e1e1_26 e cs
example : tests check_4c678874e1e1_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第九条（节选）　鼓励建立优化营商环境第三方评价机制，由独立第三方社会机构对市、区人民政府及其部门的优化营商环境工作进行评价，并将结果向社会公开。
政策表述与事项
-/
def check_0b518ae15e59_9 : Rule := ⟨"", [.encourage], .none, "建立优化营商环境第三方评价机制，由独立第三方社会机构对市、区人民政府及其部门的优化营商环境工作进行评价，并将结果向社会公开"⟩
theorem rule_0b518ae15e59_9 (e : Evidence) (cs : List Claim) :
    review check_0b518ae15e59_9 e cs = .matchesText ↔ applies check_0b518ae15e59_9 e cs :=
  matches_iff check_0b518ae15e59_9 e cs
example : tests check_0b518ae15e59_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十三条（节选）　支持境外知名国际商事仲裁、调解等争议解决机构按照规定在中国（广东）自由贸易试验区广州南沙新区片区等区域设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展仲裁调解业务。
政策表述与事项
-/
def check_0b518ae15e59_83 : Rule := ⟨"", [.support], .none, "境外知名国际商事仲裁、调解等争议解决机构按照规定在中国（广东）自由贸易试验区广州南沙新区片区等区域设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展仲裁调解业务"⟩
theorem rule_0b518ae15e59_83 (e : Evidence) (cs : List Claim) :
    review check_0b518ae15e59_83 e cs = .matchesText ↔ applies check_0b518ae15e59_83 e cs :=
  matches_iff check_0b518ae15e59_83 e cs
example : tests check_0b518ae15e59_83 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十七条（节选）　本市支持人民法院探索建立个人债务集中清理机制，促进诚信债务人经济再生。
政策表述与事项
-/
def check_0b518ae15e59_87 : Rule := ⟨"本市", [.support], .none, "人民法院探索建立个人债务集中清理机制，促进诚信债务人经济再生"⟩
theorem rule_0b518ae15e59_87 (e : Evidence) (cs : List Claim) :
    review check_0b518ae15e59_87 e cs = .matchesText ↔ applies check_0b518ae15e59_87 e cs :=
  matches_iff check_0b518ae15e59_87 e cs
example : tests check_0b518ae15e59_87 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十八条（节选）　鼓励通过收购、合并、合作等市场化方式整合供水单位、优化供水资源配置，提高供水单位专业服务能力，保障供水安全，逐步实现供水用水同网、同质、同价、同服务。
政策表述与事项
-/
def check_4e2181b9fd90_38 : Rule := ⟨"", [.encourage], .none, "通过收购、合并、合作等市场化方式整合供水单位、优化供水资源配置，提高供水单位专业服务能力，保障供水安全，逐步实现供水用水同网、同质、同价、同服务"⟩
theorem rule_4e2181b9fd90_38 (e : Evidence) (cs : List Claim) :
    review check_4e2181b9fd90_38 e cs = .matchesText ↔ applies check_4e2181b9fd90_38 e cs :=
  matches_iff check_4e2181b9fd90_38 e cs
example : tests check_4e2181b9fd90_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十条（节选）　鼓励居民使用节水型生活器具，循环利用水资源，提高用水效率。
政策表述与事项
-/
def check_4e2181b9fd90_50 : Rule := ⟨"", [.encourage], .none, "居民使用节水型生活器具，循环利用水资源，提高用水效率"⟩
theorem rule_4e2181b9fd90_50 (e : Evidence) (cs : List Claim) :
    review check_4e2181b9fd90_50 e cs = .matchesText ↔ applies check_4e2181b9fd90_50 e cs :=
  matches_iff check_4e2181b9fd90_50 e cs
example : tests check_4e2181b9fd90_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第七条（节选）　鼓励用户安装和使用节能设备，建设绿色建筑、绿色园区，打造综合能源系统和多能互补模式，提升终端用能清洁化、低碳化水平。
政策表述与事项
-/
def check_29dd1a75d8ad_7 : Rule := ⟨"", [.encourage], .none, "用户安装和使用节能设备，建设绿色建筑、绿色园区，打造综合能源系统和多能互补模式，提升终端用能清洁化、低碳化水平"⟩
theorem rule_29dd1a75d8ad_7 (e : Evidence) (cs : List Claim) :
    review check_29dd1a75d8ad_7 e cs = .matchesText ↔ applies check_29dd1a75d8ad_7 e cs :=
  matches_iff check_29dd1a75d8ad_7 e cs
example : tests check_29dd1a75d8ad_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十一条（节选）　鼓励企业和个人应用信息技术依法从事商务活动，推进电子商务、电子金融等信息服务业的发展。
政策表述与事项
-/
def check_ee33a9bef93f_41 : Rule := ⟨"", [.encourage], .none, "企业和个人应用信息技术依法从事商务活动，推进电子商务、电子金融等信息服务业的发展"⟩
theorem rule_ee33a9bef93f_41 (e : Evidence) (cs : List Claim) :
    review check_ee33a9bef93f_41 e cs = .matchesText ↔ applies check_ee33a9bef93f_41 e cs :=
  matches_iff check_ee33a9bef93f_41 e cs
example : tests check_ee33a9bef93f_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第十四条（节选）　鼓励社会力量兴办经营性体育健身组织，满足公众健身需求。
政策表述与事项
-/
def check_f8e710213dd4_14 : Rule := ⟨"", [.encourage], .none, "社会力量兴办经营性体育健身组织，满足公众健身需求"⟩
theorem rule_f8e710213dd4_14 (e : Evidence) (cs : List Claim) :
    review check_f8e710213dd4_14 e cs = .matchesText ↔ applies check_f8e710213dd4_14 e cs :=
  matches_iff check_f8e710213dd4_14 e cs
example : tests check_f8e710213dd4_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十九条（节选）　鼓励学校图书馆、科学与专业图书馆及其他类型图书馆承担公共图书馆职能或者参与设立公共图书馆（室），提供公益性服务。
政策表述与事项
-/
def check_c0555304d246_49 : Rule := ⟨"", [.encourage], .none, "学校图书馆、科学与专业图书馆及其他类型图书馆承担公共图书馆职能或者参与设立公共图书馆（室），提供公益性服务"⟩
theorem rule_c0555304d246_49 (e : Evidence) (cs : List Claim) :
    review check_c0555304d246_49 e cs = .matchesText ↔ applies check_c0555304d246_49 e cs :=
  matches_iff check_c0555304d246_49 e cs
example : tests check_c0555304d246_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第九条（节选）　支持和鼓励社会各界参与对老年人的关爱、服务工作，开展科学、健康、形式多样的老年人文化、体育及娱乐活动，丰富老年人的精神文化生活。
政策表述与事项
-/
def check_9082bdd79955_9 : Rule := ⟨"", [.support, .encourage], .none, "社会各界参与对老年人的关爱、服务工作，开展科学、健康、形式多样的老年人文化、体育及娱乐活动，丰富老年人的精神文化生活"⟩
theorem rule_9082bdd79955_9 (e : Evidence) (cs : List Claim) :
    review check_9082bdd79955_9 e cs = .matchesText ↔ applies check_9082bdd79955_9 e cs :=
  matches_iff check_9082bdd79955_9 e cs
example : tests check_9082bdd79955_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十一条（节选）　鼓励医疗卫生机构与养老机构之间建立业务协作机制，协同做好老年人慢性病管理和康复护理工作。
政策表述与事项
-/
def check_9082bdd79955_41 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构与养老机构之间建立业务协作机制，协同做好老年人慢性病管理和康复护理工作"⟩
theorem rule_9082bdd79955_41 (e : Evidence) (cs : List Claim) :
    review check_9082bdd79955_41 e cs = .matchesText ↔ applies check_9082bdd79955_41 e cs :=
  matches_iff check_9082bdd79955_41 e cs
example : tests check_9082bdd79955_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十一条（节选）　支持养老服务产业与健康、养生、家政、旅游、文化、健身、休闲等产业融合发展，形成一批产业链长、覆盖领域广、品牌效益好、创新能力强的养老产业集群。
政策表述与事项
-/
def check_9082bdd79955_51 : Rule := ⟨"", [.support], .none, "养老服务产业与健康、养生、家政、旅游、文化、健身、休闲等产业融合发展，形成一批产业链长、覆盖领域广、品牌效益好、创新能力强的养老产业集群"⟩
theorem rule_9082bdd79955_51 (e : Evidence) (cs : List Claim) :
    review check_9082bdd79955_51 e cs = .matchesText ↔ applies check_9082bdd79955_51 e cs :=
  matches_iff check_9082bdd79955_51 e cs
example : tests check_9082bdd79955_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十六条（节选）　支持和引导养老服务行业组织开展养老服务业务交流、人才培训以及标准化建设等工作，促进养老服务行业自律、规范、健康、多元化发展。
政策表述与事项
-/
def check_9082bdd79955_66 : Rule := ⟨"", [.support, .guide], .none, "养老服务行业组织开展养老服务业务交流、人才培训以及标准化建设等工作，促进养老服务行业自律、规范、健康、多元化发展"⟩
theorem rule_9082bdd79955_66 (e : Evidence) (cs : List Claim) :
    review check_9082bdd79955_66 e cs = .matchesText ↔ applies check_9082bdd79955_66 e cs :=
  matches_iff check_9082bdd79955_66 e cs
example : tests check_9082bdd79955_66 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十条（节选）　鼓励港澳地区职业教育培训机构与内地院校、企业、机构在南沙新区建立职业教育培训学校和实训基地，为产业发展提供人才培养服务。
政策表述与事项
-/
def check_2779f59e98d6_30 : Rule := ⟨"", [.encourage], .none, "港澳地区职业教育培训机构与内地院校、企业、机构在南沙新区建立职业教育培训学校和实训基地，为产业发展提供人才培养服务"⟩
theorem rule_2779f59e98d6_30 (e : Evidence) (cs : List Claim) :
    review check_2779f59e98d6_30 e cs = .matchesText ↔ applies check_2779f59e98d6_30 e cs :=
  matches_iff check_2779f59e98d6_30 e cs
example : tests check_2779f59e98d6_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十五条（节选）　鼓励博物馆通过多媒体导览、电子讲解、互动展示、设立数字博物馆等方式，丰富藏品展示手段，提高智能化服务水平，提升观众参观体验。
政策表述与事项
-/
def check_a7d4bffbd845_45 : Rule := ⟨"", [.encourage], .none, "博物馆通过多媒体导览、电子讲解、互动展示、设立数字博物馆等方式，丰富藏品展示手段，提高智能化服务水平，提升观众参观体验"⟩
theorem rule_a7d4bffbd845_45 (e : Evidence) (cs : List Claim) :
    review check_a7d4bffbd845_45 e cs = .matchesText ↔ applies check_a7d4bffbd845_45 e cs :=
  matches_iff check_a7d4bffbd845_45 e cs
example : tests check_a7d4bffbd845_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十六条（节选）　鼓励博物馆建立健全资源共享机制，通过博物馆联盟、对口帮扶、总分馆制等方式，促进博物馆共同发展。
政策表述与事项
-/
def check_a7d4bffbd845_46 : Rule := ⟨"", [.encourage], .none, "博物馆建立健全资源共享机制，通过博物馆联盟、对口帮扶、总分馆制等方式，促进博物馆共同发展"⟩
theorem rule_a7d4bffbd845_46 (e : Evidence) (cs : List Claim) :
    review check_a7d4bffbd845_46 e cs = .matchesText ↔ applies check_a7d4bffbd845_46 e cs :=
  matches_iff check_a7d4bffbd845_46 e cs
example : tests check_a7d4bffbd845_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十四条（节选）　鼓励和支持有条件的餐饮企业发展中央厨房、集体用餐配送等经营模式，减少原材料浪费。
政策表述与资格
-/
def check_dda2d2695802_14 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "餐饮企业发展中央厨房、集体用餐配送等经营模式，减少原材料浪费"⟩
theorem rule_dda2d2695802_14 (e : Evidence) (cs : List Claim) :
    review check_dda2d2695802_14 e cs = .matchesText ↔ applies check_dda2d2695802_14 e cs :=
  matches_iff check_dda2d2695802_14 e cs
example : tests check_dda2d2695802_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十八条（节选）　倡导婚丧喜庆宴席、聚餐活动从简节约，自觉抵制讲排场、比阔气、搞攀比等陋习。
政策表述与事项
-/
def check_dda2d2695802_18 : Rule := ⟨"", [.advocate], .none, "婚丧喜庆宴席、聚餐活动从简节约，自觉抵制讲排场、比阔气、搞攀比等陋习"⟩
theorem rule_dda2d2695802_18 (e : Evidence) (cs : List Claim) :
    review check_dda2d2695802_18 e cs = .matchesText ↔ applies check_dda2d2695802_18 e cs :=
  matches_iff check_dda2d2695802_18 e cs
example : tests check_dda2d2695802_18 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十四条（节选）　支持和鼓励社会力量开发标准地名信息应用服务产品，推动标准地名信息的社会化应用。
政策表述与事项
-/
def check_0bddd17f4d7f_14 : Rule := ⟨"", [.support, .encourage], .none, "社会力量开发标准地名信息应用服务产品，推动标准地名信息的社会化应用"⟩
theorem rule_0bddd17f4d7f_14 (e : Evidence) (cs : List Claim) :
    review check_0bddd17f4d7f_14 e cs = .matchesText ↔ applies check_0bddd17f4d7f_14 e cs :=
  matches_iff check_0bddd17f4d7f_14 e cs
example : tests check_0bddd17f4d7f_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第六条（节选）　鼓励社会组织、企业事业单位和个人等社会力量以捐赠、志愿服务等方式参与学校安全工作，为学校提供安全设施设备、急救器材，开展宣传、教育、培训、演练等活动。
政策表述与事项
-/
def check_ae4730b3c2da_6 : Rule := ⟨"", [.encourage], .none, "社会组织、企业事业单位和个人等社会力量以捐赠、志愿服务等方式参与学校安全工作，为学校提供安全设施设备、急救器材，开展宣传、教育、培训、演练等活动"⟩
theorem rule_ae4730b3c2da_6 (e : Evidence) (cs : List Claim) :
    review check_ae4730b3c2da_6 e cs = .matchesText ↔ applies check_ae4730b3c2da_6 e cs :=
  matches_iff check_ae4730b3c2da_6 e cs
example : tests check_ae4730b3c2da_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十七条（节选）　鼓励教育行政主管部门、中小学校利用财政资金、学校自有资金、社会慈善资源，通过购买服务等方式建立学校社会工作站、设立社会工作岗位，引入社会工作者或者第三方专业机构协助学校开展安全教育、预防欺凌、行为矫正、心理健康教育、资源帮扶等服务。
政策表述与事项
-/
def check_ae4730b3c2da_37 : Rule := ⟨"", [.encourage], .none, "教育行政主管部门、中小学校利用财政资金、学校自有资金、社会慈善资源，通过购买服务等方式建立学校社会工作站、设立社会工作岗位，引入社会工作者或者第三方专业机构协助学校开展安全教育、预防欺凌、行为矫正、心理健康教育、资源帮扶等服务"⟩
theorem rule_ae4730b3c2da_37 (e : Evidence) (cs : List Claim) :
    review check_ae4730b3c2da_37 e cs = .matchesText ↔ applies check_ae4730b3c2da_37 e cs :=
  matches_iff check_ae4730b3c2da_37 e cs
example : tests check_ae4730b3c2da_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十一条（节选）　鼓励和支持机关、镇街、集体经济组织、企业事业单位、高等院校等举办幼儿园，在为本单位职工子女入园提供便利的同时，为社会提供普惠性服务。
政策表述与事项
-/
def check_9d783a2744d0_11 : Rule := ⟨"", [.encourage, .support], .none, "机关、镇街、集体经济组织、企业事业单位、高等院校等举办幼儿园，在为本单位职工子女入园提供便利的同时，为社会提供普惠性服务"⟩
theorem rule_9d783a2744d0_11 (e : Evidence) (cs : List Claim) :
    review check_9d783a2744d0_11 e cs = .matchesText ↔ applies check_9d783a2744d0_11 e cs :=
  matches_iff check_9d783a2744d0_11 e cs
example : tests check_9d783a2744d0_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十四条（节选）　鼓励快递企业使用新能源汽车，探索使用无人机、无人车等运载工具，加大智能传感器、工业机器人等智能产品在快递作业场景的应用。
政策表述与事项
-/
def check_66dcc5a3f5d9_34 : Rule := ⟨"", [.encourage], .none, "快递企业使用新能源汽车，探索使用无人机、无人车等运载工具，加大智能传感器、工业机器人等智能产品在快递作业场景的应用"⟩
theorem rule_66dcc5a3f5d9_34 (e : Evidence) (cs : List Claim) :
    review check_66dcc5a3f5d9_34 e cs = .matchesText ↔ applies check_66dcc5a3f5d9_34 e cs :=
  matches_iff check_66dcc5a3f5d9_34 e cs
example : tests check_66dcc5a3f5d9_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第七条（节选）　鼓励会展场所、体育场馆、车站、码头、机场、地铁、公园、商场等为开展慈善活动提供场地和其他便利，并减免相关费用。
政策表述与事项
-/
def check_c057acaf272e_7 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、车站、码头、机场、地铁、公园、商场等为开展慈善活动提供场地和其他便利，并减免相关费用"⟩
theorem rule_c057acaf272e_7 (e : Evidence) (cs : List Claim) :
    review check_c057acaf272e_7 e cs = .matchesText ↔ applies check_c057acaf272e_7 e cs :=
  matches_iff check_c057acaf272e_7 e cs
example : tests check_c057acaf272e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十六条（节选）　鼓励款物募集能力强的慈善组织采取协议委托、公益招投标、联合劝募、公益创投等方式，与有服务专长的组织合作开展慈善项目。
政策表述与事项
-/
def check_c057acaf272e_16 : Rule := ⟨"", [.encourage], .none, "款物募集能力强的慈善组织采取协议委托、公益招投标、联合劝募、公益创投等方式，与有服务专长的组织合作开展慈善项目"⟩
theorem rule_c057acaf272e_16 (e : Evidence) (cs : List Claim) :
    review check_c057acaf272e_16 e cs = .matchesText ↔ applies check_c057acaf272e_16 e cs :=
  matches_iff check_c057acaf272e_16 e cs
example : tests check_c057acaf272e_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第九条（节选）　鼓励和支持开展排水的科学研究和技术开发，引进和推广新技术、新工艺、新材料、新设备，提高排水效能。
政策表述与事项
-/
def check_a15888d3b283_9 : Rule := ⟨"", [.encourage, .support], .none, "开展排水的科学研究和技术开发，引进和推广新技术、新工艺、新材料、新设备，提高排水效能"⟩
theorem rule_a15888d3b283_9 (e : Evidence) (cs : List Claim) :
    review check_a15888d3b283_9 e cs = .matchesText ↔ applies check_a15888d3b283_9 e cs :=
  matches_iff check_a15888d3b283_9 e cs
example : tests check_a15888d3b283_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十一条（节选）　鼓励各类医疗卫生机构设立戒烟服务门诊，为吸烟者提供戒烟指导和帮助。
政策表述与事项
-/
def check_6da637f67460_21 : Rule := ⟨"", [.encourage], .none, "各类医疗卫生机构设立戒烟服务门诊，为吸烟者提供戒烟指导和帮助"⟩
theorem rule_6da637f67460_21 (e : Evidence) (cs : List Claim) :
    review check_6da637f67460_21 e cs = .matchesText ↔ applies check_6da637f67460_21 e cs :=
  matches_iff check_6da637f67460_21 e cs
example : tests check_6da637f67460_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十七条（节选）　支持发展计算机辅助设计、智能设计，推广应用工业设计软件。
政策表述与事项
-/
def check_7fd2a85a6232_27 : Rule := ⟨"", [.support], .none, "发展计算机辅助设计、智能设计，推广应用工业设计软件"⟩
theorem rule_7fd2a85a6232_27 (e : Evidence) (cs : List Claim) :
    review check_7fd2a85a6232_27 e cs = .matchesText ↔ applies check_7fd2a85a6232_27 e cs :=
  matches_iff check_7fd2a85a6232_27 e cs
example : tests check_7fd2a85a6232_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十二条（节选）　鼓励施工单位建设应用数字化工地管理平台，充分运用数字技术实现施工全过程智能化。
政策表述与事项
-/
def check_7fd2a85a6232_32 : Rule := ⟨"", [.encourage], .none, "施工单位建设应用数字化工地管理平台，充分运用数字技术实现施工全过程智能化"⟩
theorem rule_7fd2a85a6232_32 (e : Evidence) (cs : List Claim) :
    review check_7fd2a85a6232_32 e cs = .matchesText ↔ applies check_7fd2a85a6232_32 e cs :=
  matches_iff check_7fd2a85a6232_32 e cs
example : tests check_7fd2a85a6232_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十八条（节选）　支持智慧农场、数字田园、智慧农业公园建设，发展智能车间农业，推动智能技术和装备在农业种植上的集成应用，推进种植业生产经营智能化管理。
政策表述与事项
-/
def check_7fd2a85a6232_48 : Rule := ⟨"", [.support], .none, "智慧农场、数字田园、智慧农业公园建设，发展智能车间农业，推动智能技术和装备在农业种植上的集成应用，推进种植业生产经营智能化管理"⟩
theorem rule_7fd2a85a6232_48 (e : Evidence) (cs : List Claim) :
    review check_7fd2a85a6232_48 e cs = .matchesText ↔ applies check_7fd2a85a6232_48 e cs :=
  matches_iff check_7fd2a85a6232_48 e cs
example : tests check_7fd2a85a6232_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第十九条（节选）　本市支持智能网联汽车在经过道路测试、示范应用充分验证的基础上，有序开展示范运营、商业运营和其他规模化应用活动。
政策表述与事项
-/
def check_892ede9c75cb_19 : Rule := ⟨"本市", [.support], .none, "智能网联汽车在经过道路测试、示范应用充分验证的基础上，有序开展示范运营、商业运营和其他规模化应用活动"⟩
theorem rule_892ede9c75cb_19 (e : Evidence) (cs : List Claim) :
    review check_892ede9c75cb_19 e cs = .matchesText ↔ applies check_892ede9c75cb_19 e cs :=
  matches_iff check_892ede9c75cb_19 e cs
example : tests check_892ede9c75cb_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十七条（节选）　支持在应用场景相对简单固定的区域，规模化推广应用无人驾驶装备。
政策表述与事项
-/
def check_892ede9c75cb_37 : Rule := ⟨"", [.support], .none, "在应用场景相对简单固定的区域，规模化推广应用无人驾驶装备"⟩
theorem rule_892ede9c75cb_37 (e : Evidence) (cs : List Claim) :
    review check_892ede9c75cb_37 e cs = .matchesText ↔ applies check_892ede9c75cb_37 e cs :=
  matches_iff check_892ede9c75cb_37 e cs
example : tests check_892ede9c75cb_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第十三条（节选）　鼓励、支持公民、法人和其他组织通过开展志愿服务等方式，参与流溪河流域的保护、管理和监督。
政策表述与事项
-/
def check_d74ff28c1361_13 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过开展志愿服务等方式，参与流溪河流域的保护、管理和监督"⟩
theorem rule_d74ff28c1361_13 (e : Evidence) (cs : List Claim) :
    review check_d74ff28c1361_13 e cs = .matchesText ↔ applies check_d74ff28c1361_13 e cs :=
  matches_iff check_d74ff28c1361_13 e cs
example : tests check_d74ff28c1361_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十七条（节选）　鼓励旧居住区综合改造后实施物业管理，由物业服务人根据业主的需求，提供环境卫生保洁、公共秩序维护、设施维修养护、绿化养护和房屋维修养护等物业服务，合理收取物业服务费。
政策表述与事项
-/
def check_0297df22a88d_17 : Rule := ⟨"", [.encourage], .none, "旧居住区综合改造后实施物业管理，由物业服务人根据业主的需求，提供环境卫生保洁、公共秩序维护、设施维修养护、绿化养护和房屋维修养护等物业服务，合理收取物业服务费"⟩
theorem rule_0297df22a88d_17 (e : Evidence) (cs : List Claim) :
    review check_0297df22a88d_17 e cs = .matchesText ↔ applies check_0297df22a88d_17 e cs :=
  matches_iff check_0297df22a88d_17 e cs
example : tests check_0297df22a88d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十七条（节选）　鼓励有条件的企业建设固体废物利用处置设施，处置自身产生的固体废物，并根据处置能力依法提供社会化服务。
政策表述与资格
-/
def check_369481497de3_37 : Rule := ⟨"", [.encourage], .qualification "有条件的", "企业建设固体废物利用处置设施，处置自身产生的固体废物，并根据处置能力依法提供社会化服务"⟩
theorem rule_369481497de3_37 (e : Evidence) (cs : List Claim) :
    review check_369481497de3_37 e cs = .matchesText ↔ applies check_369481497de3_37 e cs :=
  matches_iff check_369481497de3_37 e cs
example : tests check_369481497de3_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十四条（节选）　鼓励和支持生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_b0306e9adc9d_44 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等新技术、新工艺的引进、研发与应用"⟩
theorem rule_b0306e9adc9d_44 (e : Evidence) (cs : List Claim) :
    review check_b0306e9adc9d_44 e cs = .matchesText ↔ applies check_b0306e9adc9d_44 e cs :=
  matches_iff check_b0306e9adc9d_44 e cs
example : tests check_b0306e9adc9d_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第十九条（节选）　鼓励社会工作行业组织参与相关法律法规、行业规划、行业标准、服务协议范本的研究制定，为社会工作服务机构、社会工作者提供诉求反映、政策咨询、规划指导、项目推介、信息发布、矛盾调处、权益维护、能力建设、合作交流等服务。
政策表述与事项
-/
def check_6b7cfa451e48_19 : Rule := ⟨"", [.encourage], .none, "社会工作行业组织参与相关法律法规、行业规划、行业标准、服务协议范本的研究制定，为社会工作服务机构、社会工作者提供诉求反映、政策咨询、规划指导、项目推介、信息发布、矛盾调处、权益维护、能力建设、合作交流等服务"⟩
theorem rule_6b7cfa451e48_19 (e : Evidence) (cs : List Claim) :
    review check_6b7cfa451e48_19 e cs = .matchesText ↔ applies check_6b7cfa451e48_19 e cs :=
  matches_iff check_6b7cfa451e48_19 e cs
example : tests check_6b7cfa451e48_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十六条（节选）　鼓励和支持科技工作者、教师、高校学生和离退休科技、教育、传媒工作者等社会各界人士充分发挥专业和技术特长，参与科普志愿服务活动。
政策表述与事项
-/
def check_4b067e99f7ea_16 : Rule := ⟨"", [.encourage, .support], .none, "科技工作者、教师、高校学生和离退休科技、教育、传媒工作者等社会各界人士充分发挥专业和技术特长，参与科普志愿服务活动"⟩
theorem rule_4b067e99f7ea_16 (e : Evidence) (cs : List Claim) :
    review check_4b067e99f7ea_16 e cs = .matchesText ↔ applies check_4b067e99f7ea_16 e cs :=
  matches_iff check_4b067e99f7ea_16 e cs
example : tests check_4b067e99f7ea_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十一条（节选）　鼓励和引导社会资金投入科普产品开发，开展科普影视制作、科普图书创作与出版、科普展品展具研发、科普动漫游戏开发、科普网站开发与维护、科普旅游等，促进科普事业的发展。
政策表述与事项
-/
def check_4b067e99f7ea_31 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金投入科普产品开发，开展科普影视制作、科普图书创作与出版、科普展品展具研发、科普动漫游戏开发、科普网站开发与维护、科普旅游等，促进科普事业的发展"⟩
theorem rule_4b067e99f7ea_31 (e : Evidence) (cs : List Claim) :
    review check_4b067e99f7ea_31 e cs = .matchesText ↔ applies check_4b067e99f7ea_31 e cs :=
  matches_iff check_4b067e99f7ea_31 e cs
example : tests check_4b067e99f7ea_31 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十二条（节选）　鼓励开展政府和民间的境内外科普交流与合作，与香港、澳门建立科普合作机制，开展穗港澳科普交流活动。
政策表述与事项
-/
def check_4b067e99f7ea_32 : Rule := ⟨"", [.encourage], .none, "开展政府和民间的境内外科普交流与合作，与香港、澳门建立科普合作机制，开展穗港澳科普交流活动"⟩
theorem rule_4b067e99f7ea_32 (e : Evidence) (cs : List Claim) :
    review check_4b067e99f7ea_32 e cs = .matchesText ↔ applies check_4b067e99f7ea_32 e cs :=
  matches_iff check_4b067e99f7ea_32 e cs
example : tests check_4b067e99f7ea_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十四条（节选）　支持科普机构、传播媒体、高等学校、科研机构、科普基地、社会科学普及基地、科普类社团、企业等建立非营利性的科普合作组织，搭建科普资源共享和交流合作平台，形成协作机制和制度，提高为公众提供科普服务的能力。
政策表述与事项
-/
def check_4b067e99f7ea_34 : Rule := ⟨"", [.support], .none, "科普机构、传播媒体、高等学校、科研机构、科普基地、社会科学普及基地、科普类社团、企业等建立非营利性的科普合作组织，搭建科普资源共享和交流合作平台，形成协作机制和制度，提高为公众提供科普服务的能力"⟩
theorem rule_4b067e99f7ea_34 (e : Evidence) (cs : List Claim) :
    review check_4b067e99f7ea_34 e cs = .matchesText ↔ applies check_4b067e99f7ea_34 e cs :=
  matches_iff check_4b067e99f7ea_34 e cs
example : tests check_4b067e99f7ea_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十三条（节选）　支持高等学校、科研机构、企业和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成相关技术标准。
政策表述与事项
-/
def check_ff3556877d73_23 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成相关技术标准"⟩
theorem rule_ff3556877d73_23 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_23 e cs = .matchesText ↔ applies check_ff3556877d73_23 e cs :=
  matches_iff check_ff3556877d73_23 e cs
example : tests check_ff3556877d73_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十八条（节选）　本市鼓励和支持高等学校对学科专业实行动态调整，推动与本市产业需求相适应的人才培养，促进交叉学科发展，提高人才培养质量。
政策表述与事项
-/
def check_ff3556877d73_28 : Rule := ⟨"本市", [.encourage, .support], .none, "高等学校对学科专业实行动态调整，推动与本市产业需求相适应的人才培养，促进交叉学科发展，提高人才培养质量"⟩
theorem rule_ff3556877d73_28 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_28 e cs = .matchesText ↔ applies check_ff3556877d73_28 e cs :=
  matches_iff check_ff3556877d73_28 e cs
example : tests check_ff3556877d73_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十九条（节选）　本市支持企业开展职工在岗教育培训，建立首席技师制度，建设技能大师工作室、劳模和工匠人才创新工作室、职工创新工作室、青创先锋工作室等。
政策表述与事项
-/
def check_ff3556877d73_29 : Rule := ⟨"本市", [.support], .none, "企业开展职工在岗教育培训，建立首席技师制度，建设技能大师工作室、劳模和工匠人才创新工作室、职工创新工作室、青创先锋工作室等"⟩
theorem rule_ff3556877d73_29 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_29 e cs = .matchesText ↔ applies check_ff3556877d73_29 e cs :=
  matches_iff check_ff3556877d73_29 e cs
example : tests check_ff3556877d73_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十九条（节选）　本市鼓励商业银行建立聚焦科技企业信贷服务的风险控制和激励考核体系，开展知识产权质押贷款、预期收益质押贷款、高新技术产品订单贷款等适应科技创新创业需求的融资业务。
政策表述与事项
-/
def check_ff3556877d73_39 : Rule := ⟨"本市", [.encourage], .none, "商业银行建立聚焦科技企业信贷服务的风险控制和激励考核体系，开展知识产权质押贷款、预期收益质押贷款、高新技术产品订单贷款等适应科技创新创业需求的融资业务"⟩
theorem rule_ff3556877d73_39 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_39 e cs = .matchesText ↔ applies check_ff3556877d73_39 e cs :=
  matches_iff check_ff3556877d73_39 e cs
example : tests check_ff3556877d73_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十二条（节选）　本市鼓励保险机构依法开展科技保险业务，创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保障，建立科技企业保险理赔快速通道。
政策表述与事项
-/
def check_ff3556877d73_42 : Rule := ⟨"本市", [.encourage], .none, "保险机构依法开展科技保险业务，创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保障，建立科技企业保险理赔快速通道"⟩
theorem rule_ff3556877d73_42 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_42 e cs = .matchesText ↔ applies check_ff3556877d73_42 e cs :=
  matches_iff check_ff3556877d73_42 e cs
example : tests check_ff3556877d73_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十七条（节选）　本市支持科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下为开展技术合作、技术贸易，引进、消化和吸收境外先进技术提供服务。
政策表述与事项
-/
def check_ff3556877d73_67 : Rule := ⟨"本市", [.support], .none, "科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下为开展技术合作、技术贸易，引进、消化和吸收境外先进技术提供服务"⟩
theorem rule_ff3556877d73_67 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_67 e cs = .matchesText ↔ applies check_ff3556877d73_67 e cs :=
  matches_iff check_ff3556877d73_67 e cs
example : tests check_ff3556877d73_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十七条（节选）　本市支持重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施向社会开放，为其他单位和个人开展科技创新活动提供共享服务。
政策表述与事项
-/
def check_ff3556877d73_77 : Rule := ⟨"本市", [.support], .none, "重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施向社会开放，为其他单位和个人开展科技创新活动提供共享服务"⟩
theorem rule_ff3556877d73_77 (e : Evidence) (cs : List Claim) :
    review check_ff3556877d73_77 e cs = .matchesText ↔ applies check_ff3556877d73_77 e cs :=
  matches_iff check_ff3556877d73_77 e cs
example : tests check_ff3556877d73_77 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第四十七条（节选）　鼓励志愿者在古树名木、古树后续资源普查、巡查、养护、科普宣传等环节发挥积极作用，参与古树名木、古树后续资源的保护和管理。
政策表述与事项
-/
def check_68e198947cb1_47 : Rule := ⟨"", [.encourage], .none, "志愿者在古树名木、古树后续资源普查、巡查、养护、科普宣传等环节发挥积极作用，参与古树名木、古树后续资源的保护和管理"⟩
theorem rule_68e198947cb1_47 (e : Evidence) (cs : List Claim) :
    review check_68e198947cb1_47 e cs = .matchesText ↔ applies check_68e198947cb1_47 e cs :=
  matches_iff check_68e198947cb1_47 e cs
example : tests check_68e198947cb1_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
