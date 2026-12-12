import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第三条（节选）　鼓励公民多次献血、固定预约献血、成分献血。
鼓励事项
-/
def check_a6da7749e7e3_3 : Rule := ⟨.encourage, "", none, "公民多次献血、固定预约献血、成分献血"⟩
theorem rule_a6da7749e7e3_3 (e : Evidence) (c : Claim) :
    review check_a6da7749e7e3_3 e c = .matchesText ↔ applies check_a6da7749e7e3_3 e c :=
  matches_iff check_a6da7749e7e3_3 e c
example : tests check_a6da7749e7e3_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第七十条（节选）　支持新闻媒体客观公正地对营商环境进行舆论监督。
支持事项
-/
def check_aafa900937ca_70 : Rule := ⟨.support, "", none, "新闻媒体客观公正地对营商环境进行舆论监督"⟩
theorem rule_aafa900937ca_70 (e : Evidence) (c : Claim) :
    review check_aafa900937ca_70 e c = .matchesText ↔ applies check_aafa900937ca_70 e c :=
  matches_iff check_aafa900937ca_70 e c
example : tests check_aafa900937ca_70 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十三条（节选）　支持会展企业通过品牌合作、管理合作等形式参与区域联动主题会展活动。
支持事项
-/
def check_4043a63a668d_13 : Rule := ⟨.support, "", none, "会展企业通过品牌合作、管理合作等形式参与区域联动主题会展活动"⟩
theorem rule_4043a63a668d_13 (e : Evidence) (c : Claim) :
    review check_4043a63a668d_13 e c = .matchesText ↔ applies check_4043a63a668d_13 e c :=
  matches_iff check_4043a63a668d_13 e c
example : tests check_4043a63a668d_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十九条（节选）　鼓励使用低碳、环保、节能及可循环材料、产品、设备和技术。
鼓励事项
-/
def check_4043a63a668d_19 : Rule := ⟨.encourage, "", none, "使用低碳、环保、节能及可循环材料、产品、设备和技术"⟩
theorem rule_4043a63a668d_19 (e : Evidence) (c : Claim) :
    review check_4043a63a668d_19 e c = .matchesText ↔ applies check_4043a63a668d_19 e c :=
  matches_iff check_4043a63a668d_19 e c
example : tests check_4043a63a668d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第九条（节选）　支持体育组织参与体育运动规则的制定。
支持事项
-/
def check_96e70077625b_9 : Rule := ⟨.support, "", none, "体育组织参与体育运动规则的制定"⟩
theorem rule_96e70077625b_9 (e : Evidence) (c : Claim) :
    review check_96e70077625b_9 e c = .matchesText ↔ applies check_96e70077625b_9 e c :=
  matches_iff check_96e70077625b_9 e c
example : tests check_96e70077625b_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十九条（节选）　鼓励退役运动员、体育运动学校和业余体育学校教练员、社会体育指导员和社会体育俱乐部教练员等参与学校体育课后服务。
鼓励事项
-/
def check_96e70077625b_19 : Rule := ⟨.encourage, "", none, "退役运动员、体育运动学校和业余体育学校教练员、社会体育指导员和社会体育俱乐部教练员等参与学校体育课后服务"⟩
theorem rule_96e70077625b_19 (e : Evidence) (c : Claim) :
    review check_96e70077625b_19 e c = .matchesText ↔ applies check_96e70077625b_19 e c :=
  matches_iff check_96e70077625b_19 e c
example : tests check_96e70077625b_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十九条（节选）　鼓励社会力量通过组建职业体育俱乐部、赞助职业体育联赛等方式参与职业体育。
鼓励事项
-/
def check_96e70077625b_29 : Rule := ⟨.encourage, "", none, "社会力量通过组建职业体育俱乐部、赞助职业体育联赛等方式参与职业体育"⟩
theorem rule_96e70077625b_29 (e : Evidence) (c : Claim) :
    review check_96e70077625b_29 e c = .matchesText ↔ applies check_96e70077625b_29 e c :=
  matches_iff check_96e70077625b_29 e c
example : tests check_96e70077625b_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十八条（节选）　本市鼓励户外运动、都市极限运动、科技体育、虚拟体育等领域新兴体育产业发展。
鼓励事项
-/
def check_96e70077625b_38 : Rule := ⟨.encourage, "本市", none, "户外运动、都市极限运动、科技体育、虚拟体育等领域新兴体育产业发展"⟩
theorem rule_96e70077625b_38 (e : Evidence) (c : Claim) :
    review check_96e70077625b_38 e c = .matchesText ↔ applies check_96e70077625b_38 e c :=
  matches_iff check_96e70077625b_38 e c
example : tests check_96e70077625b_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十三条（节选）　鼓励社会力量依法参与体育场地设施建设、改造、运营。
鼓励事项
-/
def check_96e70077625b_43 : Rule := ⟨.encourage, "", none, "社会力量依法参与体育场地设施建设、改造、运营"⟩
theorem rule_96e70077625b_43 (e : Evidence) (c : Claim) :
    review check_96e70077625b_43 e c = .matchesText ↔ applies check_96e70077625b_43 e c :=
  matches_iff check_96e70077625b_43 e c
example : tests check_96e70077625b_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十五条（节选）　鼓励有条件的古镇名村引入电竞、戏剧、音乐、足球等消费业态。
鼓励事项
-/
def check_81eb5e09953f_15 : Rule := ⟨.encourage, "", some "有条件的", "古镇名村引入电竞、戏剧、音乐、足球等消费业态"⟩
theorem rule_81eb5e09953f_15 (e : Evidence) (c : Claim) :
    review check_81eb5e09953f_15 e c = .matchesText ↔ applies check_81eb5e09953f_15 e c :=
  matches_iff check_81eb5e09953f_15 e c
example : tests check_81eb5e09953f_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第三十五条（节选）　鼓励酒店、宾馆、餐馆、茶馆、网吧等经营性场所和公共写字楼、办公楼等单位的内部厕所免费向社会公众开放。
鼓励事项
-/
def check_a88d2e34a41d_35 : Rule := ⟨.encourage, "", none, "酒店、宾馆、餐馆、茶馆、网吧等经营性场所和公共写字楼、办公楼等单位的内部厕所免费向社会公众开放"⟩
theorem rule_a88d2e34a41d_35 (e : Evidence) (c : Claim) :
    review check_a88d2e34a41d_35 e c = .matchesText ↔ applies check_a88d2e34a41d_35 e c :=
  matches_iff check_a88d2e34a41d_35 e c
example : tests check_a88d2e34a41d_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第十四条（节选）　鼓励单位和个人参与公共场所控制吸烟工作。
鼓励事项
-/
def check_c70095156d47_14 : Rule := ⟨.encourage, "", none, "单位和个人参与公共场所控制吸烟工作"⟩
theorem rule_c70095156d47_14 (e : Evidence) (c : Claim) :
    review check_c70095156d47_14 e c = .matchesText ↔ applies check_c70095156d47_14 e c :=
  matches_iff check_c70095156d47_14 e c
example : tests check_c70095156d47_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第九条（节选）　鼓励利用荒滩、荒地等建造公园。
鼓励事项
-/
def check_150ddaea0c1c_9 : Rule := ⟨.encourage, "", none, "利用荒滩、荒地等建造公园"⟩
theorem rule_150ddaea0c1c_9 (e : Evidence) (c : Claim) :
    review check_150ddaea0c1c_9 e c = .matchesText ↔ applies check_150ddaea0c1c_9 e c :=
  matches_iff check_150ddaea0c1c_9 e c
example : tests check_150ddaea0c1c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三十四条（节选）　本市鼓励和支持养老机构投保责任险和老年人投保个人意外伤害险。
鼓励与支持事项
-/
def check_f429f881d0e9_34 : Rule := ⟨.both, "本市", none, "养老机构投保责任险和老年人投保个人意外伤害险"⟩
theorem rule_f429f881d0e9_34 (e : Evidence) (c : Claim) :
    review check_f429f881d0e9_34 e c = .matchesText ↔ applies check_f429f881d0e9_34 e c :=
  matches_iff check_f429f881d0e9_34 e c
example : tests check_f429f881d0e9_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第四十条（节选）　鼓励、支持社会组织和个人参加为老年人服务的志愿活动。
鼓励与支持事项
-/
def check_f429f881d0e9_40 : Rule := ⟨.both, "", none, "社会组织和个人参加为老年人服务的志愿活动"⟩
theorem rule_f429f881d0e9_40 (e : Evidence) (c : Claim) :
    review check_f429f881d0e9_40 e c = .matchesText ↔ applies check_f429f881d0e9_40 e c :=
  matches_iff check_f429f881d0e9_40 e c
example : tests check_f429f881d0e9_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第五十一条（节选）　本市支持相关企业以老年人需求为导向研发老年用品和服务产品；
支持事项
-/
def check_f429f881d0e9_51 : Rule := ⟨.support, "本市", none, "相关企业以老年人需求为导向研发老年用品和服务产品"⟩
theorem rule_f429f881d0e9_51 (e : Evidence) (c : Claim) :
    review check_f429f881d0e9_51 e c = .matchesText ↔ applies check_f429f881d0e9_51 e c :=
  matches_iff check_f429f881d0e9_51 e c
example : tests check_f429f881d0e9_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十六条（节选）　鼓励、支持利用历史建筑开展与保护要求相适应的文博创意、休闲旅游、开办展览馆和博物馆以及其他形式的特色经营活动。
鼓励与支持事项
-/
def check_25e98c4a04dc_36 : Rule := ⟨.both, "", none, "利用历史建筑开展与保护要求相适应的文博创意、休闲旅游、开办展览馆和博物馆以及其他形式的特色经营活动"⟩
theorem rule_25e98c4a04dc_36 (e : Evidence) (c : Claim) :
    review check_25e98c4a04dc_36 e c = .matchesText ↔ applies check_25e98c4a04dc_36 e c :=
  matches_iff check_25e98c4a04dc_36 e c
example : tests check_25e98c4a04dc_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第九条（节选）　鼓励社会资本依法参与地下空间开发利用。
鼓励事项
-/
def check_0b453f2f8185_9 : Rule := ⟨.encourage, "", none, "社会资本依法参与地下空间开发利用"⟩
theorem rule_0b453f2f8185_9 (e : Evidence) (c : Claim) :
    review check_0b453f2f8185_9 e c = .matchesText ↔ applies check_0b453f2f8185_9 e c :=
  matches_iff check_0b453f2f8185_9 e c
example : tests check_0b453f2f8185_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十一条（节选）　鼓励地下空间整体连片开发建设。
鼓励事项
-/
def check_0b453f2f8185_21 : Rule := ⟨.encourage, "", none, "地下空间整体连片开发建设"⟩
theorem rule_0b453f2f8185_21 (e : Evidence) (c : Claim) :
    review check_0b453f2f8185_21 e c = .matchesText ↔ applies check_0b453f2f8185_21 e c :=
  matches_iff check_0b453f2f8185_21 e c
example : tests check_0b453f2f8185_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五条（节选）　本市鼓励城市公共汽车客运运营企业实行规模化、集约化经营。
鼓励事项
-/
def check_dcffcea8d02f_5 : Rule := ⟨.encourage, "本市", none, "城市公共汽车客运运营企业实行规模化、集约化经营"⟩
theorem rule_dcffcea8d02f_5 (e : Evidence) (c : Claim) :
    review check_dcffcea8d02f_5 e c = .matchesText ↔ applies check_dcffcea8d02f_5 e c :=
  matches_iff check_dcffcea8d02f_5 e c
example : tests check_dcffcea8d02f_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第十条（节选）　鼓励社会资本依法参与城市公共汽车场站建设。
鼓励事项
-/
def check_dcffcea8d02f_10 : Rule := ⟨.encourage, "", none, "社会资本依法参与城市公共汽车场站建设"⟩
theorem rule_dcffcea8d02f_10 (e : Evidence) (c : Claim) :
    review check_dcffcea8d02f_10 e c = .matchesText ↔ applies check_dcffcea8d02f_10 e c :=
  matches_iff check_dcffcea8d02f_10 e c
example : tests check_dcffcea8d02f_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十条（节选）　支持策划、规划、设计、建设、运营、经济、法律等领域专业人员为城市更新活动提供需求分析、技术指导、沟通协调等服务。
支持事项
-/
def check_8b551e7085db_10 : Rule := ⟨.support, "", none, "策划、规划、设计、建设、运营、经济、法律等领域专业人员为城市更新活动提供需求分析、技术指导、沟通协调等服务"⟩
theorem rule_8b551e7085db_10 (e : Evidence) (c : Claim) :
    review check_8b551e7085db_10 e c = .matchesText ↔ applies check_8b551e7085db_10 e c :=
  matches_iff check_8b551e7085db_10 e c
example : tests check_8b551e7085db_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十五条（节选）　支持存量非住宅空置房屋改造利用。
支持事项
-/
def check_8b551e7085db_35 : Rule := ⟨.support, "", none, "存量非住宅空置房屋改造利用"⟩
theorem rule_8b551e7085db_35 (e : Evidence) (c : Claim) :
    review check_8b551e7085db_35 e c = .matchesText ↔ applies check_8b551e7085db_35 e c :=
  matches_iff check_8b551e7085db_35 e c
example : tests check_8b551e7085db_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十四条（节选）　鼓励对城市轨道交通场站及周边土地实施综合开发。
鼓励事项
-/
def check_41d7b33bcc53_24 : Rule := ⟨.encourage, "", none, "对城市轨道交通场站及周边土地实施综合开发"⟩
theorem rule_41d7b33bcc53_24 (e : Evidence) (c : Claim) :
    review check_41d7b33bcc53_24 e c = .matchesText ↔ applies check_41d7b33bcc53_24 e c :=
  matches_iff check_41d7b33bcc53_24 e c
example : tests check_41d7b33bcc53_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第七条（节选）　鼓励单位和个人等社会力量对城镇排水与污水处理事业进行捐赠。
鼓励事项
-/
def check_c61c57343173_7 : Rule := ⟨.encourage, "", none, "单位和个人等社会力量对城镇排水与污水处理事业进行捐赠"⟩
theorem rule_c61c57343173_7 (e : Evidence) (c : Claim) :
    review check_c61c57343173_7 e c = .matchesText ↔ applies check_c61c57343173_7 e c :=
  matches_iff check_c61c57343173_7 e c
example : tests check_c61c57343173_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十八条（节选）　鼓励业主、物业服务人将住宅小区内部共用排水设施委托给市政排水设施运行维护单位进行管理。
鼓励事项
-/
def check_c61c57343173_28 : Rule := ⟨.encourage, "", none, "业主、物业服务人将住宅小区内部共用排水设施委托给市政排水设施运行维护单位进行管理"⟩
theorem rule_c61c57343173_28 (e : Evidence) (c : Claim) :
    review check_c61c57343173_28 e c = .matchesText ↔ applies check_c61c57343173_28 e c :=
  matches_iff check_c61c57343173_28 e c
example : tests check_c61c57343173_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十九条（节选）　鼓励货物运输向铁路运输和新能源车辆运输转变。
鼓励事项
-/
def check_e5d34c41c2db_19 : Rule := ⟨.encourage, "", none, "货物运输向铁路运输和新能源车辆运输转变"⟩
theorem rule_e5d34c41c2db_19 (e : Evidence) (c : Claim) :
    review check_e5d34c41c2db_19 e c = .matchesText ↔ applies check_e5d34c41c2db_19 e c :=
  matches_iff check_e5d34c41c2db_19 e c
example : tests check_e5d34c41c2db_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十八条（节选）　支持条件成熟的大遗址申报国家考古遗址公园和世界文化遗产。
支持事项
-/
def check_0dc2fec6ae05_18 : Rule := ⟨.support, "", none, "条件成熟的大遗址申报国家考古遗址公园和世界文化遗产"⟩
theorem rule_0dc2fec6ae05_18 (e : Evidence) (c : Claim) :
    review check_0dc2fec6ae05_18 e c = .matchesText ↔ applies check_0dc2fec6ae05_18 e c :=
  matches_iff check_0dc2fec6ae05_18 e c
example : tests check_0dc2fec6ae05_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第二十一条（节选）　本市鼓励在大遗址保护范围和建设控制地带内开展宣传历史文化、展示大遗址格局风貌和出土文物等活动。
鼓励事项
-/
def check_0dc2fec6ae05_21 : Rule := ⟨.encourage, "本市", none, "在大遗址保护范围和建设控制地带内开展宣传历史文化、展示大遗址格局风貌和出土文物等活动"⟩
theorem rule_0dc2fec6ae05_21 (e : Evidence) (c : Claim) :
    review check_0dc2fec6ae05_21 e c = .matchesText ↔ applies check_0dc2fec6ae05_21 e c :=
  matches_iff check_0dc2fec6ae05_21 e c
example : tests check_0dc2fec6ae05_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十三条（节选）　鼓励社会各类服务机构为创业者开展创业指导服务。
鼓励事项
-/
def check_b038cac912cf_33 : Rule := ⟨.encourage, "", none, "社会各类服务机构为创业者开展创业指导服务"⟩
theorem rule_b038cac912cf_33 (e : Evidence) (c : Claim) :
    review check_b038cac912cf_33 e c = .matchesText ↔ applies check_b038cac912cf_33 e c :=
  matches_iff check_b038cac912cf_33 e c
example : tests check_b038cac912cf_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十四条（节选）　鼓励单位和个人提供创业项目。
鼓励事项
-/
def check_b038cac912cf_34 : Rule := ⟨.encourage, "", none, "单位和个人提供创业项目"⟩
theorem rule_b038cac912cf_34 (e : Evidence) (c : Claim) :
    review check_b038cac912cf_34 e c = .matchesText ↔ applies check_b038cac912cf_34 e c :=
  matches_iff check_b038cac912cf_34 e c
example : tests check_b038cac912cf_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十一条（节选）　鼓励经营性人力资源服务机构参与公益性就业服务。
鼓励事项
-/
def check_b038cac912cf_51 : Rule := ⟨.encourage, "", none, "经营性人力资源服务机构参与公益性就业服务"⟩
theorem rule_b038cac912cf_51 (e : Evidence) (c : Claim) :
    review check_b038cac912cf_51 e c = .matchesText ↔ applies check_b038cac912cf_51 e c :=
  matches_iff check_b038cac912cf_51 e c
example : tests check_b038cac912cf_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十一条（节选）　鼓励社会各界关爱环卫工人。
鼓励事项
-/
def check_20990d653258_11 : Rule := ⟨.encourage, "", none, "社会各界关爱环卫工人"⟩
theorem rule_20990d653258_11 (e : Evidence) (c : Claim) :
    review check_20990d653258_11 e c = .matchesText ↔ applies check_20990d653258_11 e c :=
  matches_iff check_20990d653258_11 e c
example : tests check_20990d653258_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十三条（节选）　鼓励单位和个人兴办市容和环境卫生服务企业。
鼓励事项
-/
def check_20990d653258_13 : Rule := ⟨.encourage, "", none, "单位和个人兴办市容和环境卫生服务企业"⟩
theorem rule_20990d653258_13 (e : Evidence) (c : Claim) :
    review check_20990d653258_13 e c = .matchesText ↔ applies check_20990d653258_13 e c :=
  matches_iff check_20990d653258_13 e c
example : tests check_20990d653258_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十八条（节选）　鼓励和支持市政工程设施管理维护机构购买市政工程设施公众责任险。
鼓励与支持事项
-/
def check_9d62371b0773_18 : Rule := ⟨.both, "", none, "市政工程设施管理维护机构购买市政工程设施公众责任险"⟩
theorem rule_9d62371b0773_18 (e : Evidence) (c : Claim) :
    review check_9d62371b0773_18 e c = .matchesText ↔ applies check_9d62371b0773_18 e c :=
  matches_iff check_9d62371b0773_18 e c
example : tests check_9d62371b0773_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第九条（节选）　鼓励采用可重复使用的材料搭设施工现场临时建筑物、临时围挡。
鼓励事项
-/
def check_56daf865b7ca_9 : Rule := ⟨.encourage, "", none, "采用可重复使用的材料搭设施工现场临时建筑物、临时围挡"⟩
theorem rule_56daf865b7ca_9 (e : Evidence) (c : Claim) :
    review check_56daf865b7ca_9 e c = .matchesText ↔ applies check_56daf865b7ca_9 e c :=
  matches_iff check_56daf865b7ca_9 e c
example : tests check_56daf865b7ca_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十条（节选）　本市鼓励具备现场分类条件的施工单位按照分类要求结合施工或者拆除步骤对建筑垃圾进行分类。
鼓励事项
-/
def check_56daf865b7ca_10 : Rule := ⟨.encourage, "本市", none, "具备现场分类条件的施工单位按照分类要求结合施工或者拆除步骤对建筑垃圾进行分类"⟩
theorem rule_56daf865b7ca_10 (e : Evidence) (c : Claim) :
    review check_56daf865b7ca_10 e c = .matchesText ↔ applies check_56daf865b7ca_10 e c :=
  matches_iff check_56daf865b7ca_10 e c
example : tests check_56daf865b7ca_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第二十九条（节选）　鼓励本市建设项目使用建筑垃圾综合利用产品。
鼓励事项
-/
def check_56daf865b7ca_29 : Rule := ⟨.encourage, "", none, "本市建设项目使用建筑垃圾综合利用产品"⟩
theorem rule_56daf865b7ca_29 (e : Evidence) (c : Claim) :
    review check_56daf865b7ca_29 e c = .matchesText ↔ applies check_56daf865b7ca_29 e c :=
  matches_iff check_56daf865b7ca_29 e c
example : tests check_56daf865b7ca_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三十条（节选）　鼓励道路工程的建设、施工单位使用建筑垃圾作为路基垫层。
鼓励事项
-/
def check_56daf865b7ca_30 : Rule := ⟨.encourage, "", none, "道路工程的建设、施工单位使用建筑垃圾作为路基垫层"⟩
theorem rule_56daf865b7ca_30 (e : Evidence) (c : Claim) :
    review check_56daf865b7ca_30 e c = .matchesText ↔ applies check_56daf865b7ca_30 e c :=
  matches_iff check_56daf865b7ca_30 e c
example : tests check_56daf865b7ca_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十七条（节选）　鼓励自然人、法人和其他组织对志愿者组织和志愿服务活动进行各种形式的捐赠。
鼓励事项
-/
def check_f8cb3d6c8e7b_27 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织对志愿者组织和志愿服务活动进行各种形式的捐赠"⟩
theorem rule_f8cb3d6c8e7b_27 (e : Evidence) (c : Claim) :
    review check_f8cb3d6c8e7b_27 e c = .matchesText ↔ applies check_f8cb3d6c8e7b_27 e c :=
  matches_iff check_f8cb3d6c8e7b_27 e c
example : tests check_f8cb3d6c8e7b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第二十四条（节选）　鼓励自然人、法人和非法人组织依法依规开展数据加工和使用。
鼓励事项
-/
def check_d102e837a934_24 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法依规开展数据加工和使用"⟩
theorem rule_d102e837a934_24 (e : Evidence) (c : Claim) :
    review check_d102e837a934_24 e c = .matchesText ↔ applies check_d102e837a934_24 e c :=
  matches_iff check_d102e837a934_24 e c
example : tests check_d102e837a934_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十五条（节选）　本市鼓励公民、法人和其他组织利用其收藏的文物依法设立博物馆。
鼓励事项
-/
def check_188a14e6b874_25 : Rule := ⟨.encourage, "本市", none, "公民、法人和其他组织利用其收藏的文物依法设立博物馆"⟩
theorem rule_188a14e6b874_25 (e : Evidence) (c : Claim) :
    review check_188a14e6b874_25 e c = .matchesText ↔ applies check_188a14e6b874_25 e c :=
  matches_iff check_188a14e6b874_25 e c
example : tests check_188a14e6b874_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十四条（节选）　鼓励单位和个人依法利用待建土地、存量建设用地等场所设置临时停车场。
鼓励事项
-/
def check_7ec8d810156a_14 : Rule := ⟨.encourage, "", none, "单位和个人依法利用待建土地、存量建设用地等场所设置临时停车场"⟩
theorem rule_7ec8d810156a_14 (e : Evidence) (c : Claim) :
    review check_7ec8d810156a_14 e c = .matchesText ↔ applies check_7ec8d810156a_14 e c :=
  matches_iff check_7ec8d810156a_14 e c
example : tests check_7ec8d810156a_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第十九条（节选）　鼓励社会组织和法学专家、法律工作者及其他志愿者以多种方式参与法制宣传教育活动。
鼓励事项
-/
def check_f7b7ac4345d5_19 : Rule := ⟨.encourage, "", none, "社会组织和法学专家、法律工作者及其他志愿者以多种方式参与法制宣传教育活动"⟩
theorem rule_f7b7ac4345d5_19 (e : Evidence) (c : Claim) :
    review check_f7b7ac4345d5_19 e c = .matchesText ↔ applies check_f7b7ac4345d5_19 e c :=
  matches_iff check_f7b7ac4345d5_19 e c
example : tests check_f7b7ac4345d5_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十二条（节选）　鼓励单位和个人为发展法律援助事业提供捐赠。
鼓励事项
-/
def check_05f22fa19209_12 : Rule := ⟨.encourage, "", none, "单位和个人为发展法律援助事业提供捐赠"⟩
theorem rule_05f22fa19209_12 (e : Evidence) (c : Claim) :
    review check_05f22fa19209_12 e c = .matchesText ↔ applies check_05f22fa19209_12 e c :=
  matches_iff check_05f22fa19209_12 e c
example : tests check_05f22fa19209_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十条（节选）　鼓励志愿者组织、社会工作者、人民调解员、网格员、律师等参加物业管理纠纷调解、开展社会心理服务等。
鼓励事项
-/
def check_82d30cd49249_10 : Rule := ⟨.encourage, "", none, "志愿者组织、社会工作者、人民调解员、网格员、律师等参加物业管理纠纷调解、开展社会心理服务等"⟩
theorem rule_82d30cd49249_10 (e : Evidence) (c : Claim) :
    review check_82d30cd49249_10 e c = .matchesText ↔ applies check_82d30cd49249_10 e c :=
  matches_iff check_82d30cd49249_10 e c
example : tests check_82d30cd49249_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十一条（节选）　本市鼓励和支持生活垃圾源头减量、分类投放、就地处理、资源化利用等方面的新技术、新工艺的引进、研发和应用。
鼓励与支持事项
-/
def check_2a90d6335968_11 : Rule := ⟨.both, "本市", none, "生活垃圾源头减量、分类投放、就地处理、资源化利用等方面的新技术、新工艺的引进、研发和应用"⟩
theorem rule_2a90d6335968_11 (e : Evidence) (c : Claim) :
    review check_2a90d6335968_11 e c = .matchesText ↔ applies check_2a90d6335968_11 e c :=
  matches_iff check_2a90d6335968_11 e c
example : tests check_2a90d6335968_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十五条（节选）　鼓励企业、社会团体节约使用和重复利用办公用品。
鼓励事项
-/
def check_2a90d6335968_25 : Rule := ⟨.encourage, "", none, "企业、社会团体节约使用和重复利用办公用品"⟩
theorem rule_2a90d6335968_25 (e : Evidence) (c : Claim) :
    review check_2a90d6335968_25 e c = .matchesText ↔ applies check_2a90d6335968_25 e c :=
  matches_iff check_2a90d6335968_25 e c
example : tests check_2a90d6335968_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十七条（节选）　鼓励有条件的居住区、家庭安装符合标准的厨余垃圾处理装置。
鼓励事项
-/
def check_2a90d6335968_27 : Rule := ⟨.encourage, "", some "有条件的", "居住区、家庭安装符合标准的厨余垃圾处理装置"⟩
theorem rule_2a90d6335968_27 (e : Evidence) (c : Claim) :
    review check_2a90d6335968_27 e c = .matchesText ↔ applies check_2a90d6335968_27 e c :=
  matches_iff check_2a90d6335968_27 e c
example : tests check_2a90d6335968_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十八条（节选）　鼓励商场、超市、便利店、物业服务人等经营者或者管理者就地设立便民回收点。
鼓励事项
-/
def check_2a90d6335968_28 : Rule := ⟨.encourage, "", none, "商场、超市、便利店、物业服务人等经营者或者管理者就地设立便民回收点"⟩
theorem rule_2a90d6335968_28 (e : Evidence) (c : Claim) :
    review check_2a90d6335968_28 e c = .matchesText ↔ applies check_2a90d6335968_28 e c :=
  matches_iff check_2a90d6335968_28 e c
example : tests check_2a90d6335968_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第七条（节选）　鼓励单位和个人等社会力量依照《中华人民共和国公益事业捐赠法》向社会急救医疗事业进行捐赠。
鼓励事项
-/
def check_584a32c36a02_7 : Rule := ⟨.encourage, "", none, "单位和个人等社会力量依照《中华人民共和国公益事业捐赠法》向社会急救医疗事业进行捐赠"⟩
theorem rule_584a32c36a02_7 (e : Evidence) (c : Claim) :
    review check_584a32c36a02_7 e c = .matchesText ↔ applies check_584a32c36a02_7 e c :=
  matches_iff check_584a32c36a02_7 e c
example : tests check_584a32c36a02_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第四十条（节选）　鼓励具备条件的社会团体、志愿者组织以及其他社会组织开展急救知识和技能的培训。
鼓励事项
-/
def check_584a32c36a02_40 : Rule := ⟨.encourage, "", some "具备条件的", "社会团体、志愿者组织以及其他社会组织开展急救知识和技能的培训"⟩
theorem rule_584a32c36a02_40 (e : Evidence) (c : Claim) :
    review check_584a32c36a02_40 e c = .matchesText ↔ applies check_584a32c36a02_40 e c :=
  matches_iff check_584a32c36a02_40 e c
example : tests check_584a32c36a02_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十三条（节选）　鼓励有条件的地方建立院落学习室、楼组学习中心。
鼓励事项
-/
def check_946588ca726c_13 : Rule := ⟨.encourage, "", some "有条件的", "地方建立院落学习室、楼组学习中心"⟩
theorem rule_946588ca726c_13 (e : Evidence) (c : Claim) :
    review check_946588ca726c_13 e c = .matchesText ↔ applies check_946588ca726c_13 e c :=
  matches_iff check_946588ca726c_13 e c
example : tests check_946588ca726c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十八条（节选）　鼓励专家、学者以及其他具有专业知识和专门技能的人员兼职从事社区教育工作。
鼓励事项
-/
def check_946588ca726c_18 : Rule := ⟨.encourage, "", none, "专家、学者以及其他具有专业知识和专门技能的人员兼职从事社区教育工作"⟩
theorem rule_946588ca726c_18 (e : Evidence) (c : Claim) :
    review check_946588ca726c_18 e c = .matchesText ↔ applies check_946588ca726c_18 e c :=
  matches_iff check_946588ca726c_18 e c
example : tests check_946588ca726c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十三条（节选）　鼓励开展社区教育领域的国际交流与合作。
鼓励事项
-/
def check_946588ca726c_23 : Rule := ⟨.encourage, "", none, "开展社区教育领域的国际交流与合作"⟩
theorem rule_946588ca726c_23 (e : Evidence) (c : Claim) :
    review check_946588ca726c_23 e c = .matchesText ↔ applies check_946588ca726c_23 e c :=
  matches_iff check_946588ca726c_23 e c
example : tests check_946588ca726c_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十四条（节选）　鼓励自然人、法人或者其他组织捐助社区教育。
鼓励事项
-/
def check_946588ca726c_24 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织捐助社区教育"⟩
theorem rule_946588ca726c_24 (e : Evidence) (c : Claim) :
    review check_946588ca726c_24 e c = .matchesText ↔ applies check_946588ca726c_24 e c :=
  matches_iff check_946588ca726c_24 e c
example : tests check_946588ca726c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十五条（节选）　鼓励公民参与社区教育志愿服务,建立社区教育志愿服务管理办法和激励机制。
鼓励事项
-/
def check_946588ca726c_25 : Rule := ⟨.encourage, "", none, "公民参与社区教育志愿服务,建立社区教育志愿服务管理办法和激励机制"⟩
theorem rule_946588ca726c_25 (e : Evidence) (c : Claim) :
    review check_946588ca726c_25 e c = .matchesText ↔ applies check_946588ca726c_25 e c :=
  matches_iff check_946588ca726c_25 e c
example : tests check_946588ca726c_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第二十五条（节选）　本市支持科研机构、高等院校等事业单位选派专业技术人员到企业挂职、参与项目合作。
支持事项
-/
def check_dc9e860d555c_25 : Rule := ⟨.support, "本市", none, "科研机构、高等院校等事业单位选派专业技术人员到企业挂职、参与项目合作"⟩
theorem rule_dc9e860d555c_25 (e : Evidence) (c : Claim) :
    review check_dc9e860d555c_25 e c = .matchesText ↔ applies check_dc9e860d555c_25 e c :=
  matches_iff check_dc9e860d555c_25 e c
example : tests check_dc9e860d555c_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十九条（节选）　鼓励市外的科学技术研究开发机构、高等院校和企业事业单位到本市开展科学技术活动。
鼓励事项
-/
def check_dc9e860d555c_39 : Rule := ⟨.encourage, "", none, "市外的科学技术研究开发机构、高等院校和企业事业单位到本市开展科学技术活动"⟩
theorem rule_dc9e860d555c_39 (e : Evidence) (c : Claim) :
    review check_dc9e860d555c_39 e c = .matchesText ↔ applies check_dc9e860d555c_39 e c :=
  matches_iff check_dc9e860d555c_39 e c
example : tests check_dc9e860d555c_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十三条（节选）　鼓励科学技术研究开发机构、高等院校、企业等向社会开放共享科学技术基础设施和科研仪器设备、科学数据、科学技术文献、科学技术报告等科学技术资源。
鼓励事项
-/
def check_dc9e860d555c_43 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等院校、企业等向社会开放共享科学技术基础设施和科研仪器设备、科学数据、科学技术文献、科学技术报告等科学技术资源"⟩
theorem rule_dc9e860d555c_43 (e : Evidence) (c : Claim) :
    review check_dc9e860d555c_43 e c = .matchesText ↔ applies check_dc9e860d555c_43 e c :=
  matches_iff check_dc9e860d555c_43 e c
example : tests check_dc9e860d555c_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十七条（节选）　本市鼓励科技创新人才在科研事业单位与企业间合理流动。
鼓励事项
-/
def check_74e310a9e7a9_37 : Rule := ⟨.encourage, "本市", none, "科技创新人才在科研事业单位与企业间合理流动"⟩
theorem rule_74e310a9e7a9_37 (e : Evidence) (c : Claim) :
    review check_74e310a9e7a9_37 e c = .matchesText ↔ applies check_74e310a9e7a9_37 e c :=
  matches_iff check_74e310a9e7a9_37 e c
example : tests check_74e310a9e7a9_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十八条（节选）　鼓励现场具备综合利用条件的房屋拆除工程开展现场综合利用。
鼓励事项
-/
def check_f0914e60044f_38 : Rule := ⟨.encourage, "", none, "现场具备综合利用条件的房屋拆除工程开展现场综合利用"⟩
theorem rule_f0914e60044f_38 (e : Evidence) (c : Claim) :
    review check_f0914e60044f_38 e c = .matchesText ↔ applies check_f0914e60044f_38 e c :=
  matches_iff check_f0914e60044f_38 e c
example : tests check_f0914e60044f_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十六条（节选）　鼓励和支持自然人、法人和非法人组织等积极参与绿色建筑相关的各项工作。
鼓励与支持事项
-/
def check_f0914e60044f_46 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织等积极参与绿色建筑相关的各项工作"⟩
theorem rule_f0914e60044f_46 (e : Evidence) (c : Claim) :
    review check_f0914e60044f_46 e c = .matchesText ↔ applies check_f0914e60044f_46 e c :=
  matches_iff check_f0914e60044f_46 e c
example : tests check_f0914e60044f_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第六十条（节选）　本市鼓励农村农户自建房采用绿色建筑相关技术与措施。
鼓励事项
-/
def check_f0914e60044f_60 : Rule := ⟨.encourage, "本市", none, "农村农户自建房采用绿色建筑相关技术与措施"⟩
theorem rule_f0914e60044f_60 (e : Evidence) (c : Claim) :
    review check_f0914e60044f_60 e c = .matchesText ↔ applies check_f0914e60044f_60 e c :=
  matches_iff check_f0914e60044f_60 e c
example : tests check_f0914e60044f_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十四条（节选）　本市鼓励职业院校教师加人行业协会组织。
鼓励事项
-/
def check_76cf1a8fa0d1_24 : Rule := ⟨.encourage, "本市", none, "职业院校教师加人行业协会组织"⟩
theorem rule_76cf1a8fa0d1_24 (e : Evidence) (c : Claim) :
    review check_76cf1a8fa0d1_24 e c = .matchesText ↔ applies check_76cf1a8fa0d1_24 e c :=
  matches_iff check_76cf1a8fa0d1_24 e c
example : tests check_76cf1a8fa0d1_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十三条（节选）　本市鼓励企业、事业单位、社会团体、境内外组织及公民个人对职业教育事业给予资助和捐赠。
鼓励事项
-/
def check_76cf1a8fa0d1_43 : Rule := ⟨.encourage, "本市", none, "企业、事业单位、社会团体、境内外组织及公民个人对职业教育事业给予资助和捐赠"⟩
theorem rule_76cf1a8fa0d1_43 (e : Evidence) (c : Claim) :
    review check_76cf1a8fa0d1_43 e c = .matchesText ↔ applies check_76cf1a8fa0d1_43 e c :=
  matches_iff check_76cf1a8fa0d1_43 e c
example : tests check_76cf1a8fa0d1_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十四条（节选）　本市鼓励和支持职业院校建立和健全包括工学联动、实践嵌入、课程外包在内的社会化教学合作运行机制。
鼓励与支持事项
-/
def check_76cf1a8fa0d1_44 : Rule := ⟨.both, "本市", none, "职业院校建立和健全包括工学联动、实践嵌入、课程外包在内的社会化教学合作运行机制"⟩
theorem rule_76cf1a8fa0d1_44 (e : Evidence) (c : Claim) :
    review check_76cf1a8fa0d1_44 e c = .matchesText ↔ applies check_76cf1a8fa0d1_44 e c :=
  matches_iff check_76cf1a8fa0d1_44 e c
example : tests check_76cf1a8fa0d1_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第九条（节选）　鼓励邮政企业、快递企业为大型会展、重大赛事、重要活动、旅游景区等应用场景提供定制化、专业化的寄递服务。
鼓励事项
-/
def check_a05e978f9e4b_9 : Rule := ⟨.encourage, "", none, "邮政企业、快递企业为大型会展、重大赛事、重要活动、旅游景区等应用场景提供定制化、专业化的寄递服务"⟩
theorem rule_a05e978f9e4b_9 (e : Evidence) (c : Claim) :
    review check_a05e978f9e4b_9 e c = .matchesText ↔ applies check_a05e978f9e4b_9 e c :=
  matches_iff check_a05e978f9e4b_9 e c
example : tests check_a05e978f9e4b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十一条（节选）　本市鼓励邮政企业、快递企业使用经过绿色产品认证的包装材料。
鼓励事项
-/
def check_a05e978f9e4b_11 : Rule := ⟨.encourage, "本市", none, "邮政企业、快递企业使用经过绿色产品认证的包装材料"⟩
theorem rule_a05e978f9e4b_11 (e : Evidence) (c : Claim) :
    review check_a05e978f9e4b_11 e c = .matchesText ↔ applies check_a05e978f9e4b_11 e c :=
  matches_iff check_a05e978f9e4b_11 e c
example : tests check_a05e978f9e4b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十四条（节选）　鼓励非机动车所有人或者管理人投保第三者责任险、人身伤害险和财产损失险。
鼓励事项
-/
def check_096caa27ca8f_24 : Rule := ⟨.encourage, "", none, "非机动车所有人或者管理人投保第三者责任险、人身伤害险和财产损失险"⟩
theorem rule_096caa27ca8f_24 (e : Evidence) (c : Claim) :
    review check_096caa27ca8f_24 e c = .matchesText ↔ applies check_096caa27ca8f_24 e c :=
  matches_iff check_096caa27ca8f_24 e c
example : tests check_096caa27ca8f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第五条（节选）　鼓励社会资本参与城市森林公园的建设、运营、利用和生态保护工作。
鼓励事项
-/
def check_e581c3678186_5 : Rule := ⟨.encourage, "", none, "社会资本参与城市森林公园的建设、运营、利用和生态保护工作"⟩
theorem rule_e581c3678186_5 (e : Evidence) (c : Claim) :
    review check_e581c3678186_5 e c = .matchesText ↔ applies check_e581c3678186_5 e c :=
  matches_iff check_e581c3678186_5 e c
example : tests check_e581c3678186_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十二条（节选）　鼓励生态核心保护区内的原有村（居）民向周边城镇、特色小镇（街区）转移。
鼓励事项
-/
def check_e581c3678186_12 : Rule := ⟨.encourage, "", none, "生态核心保护区内的原有村（居）民向周边城镇、特色小镇（街区）转移"⟩
theorem rule_e581c3678186_12 (e : Evidence) (c : Claim) :
    review check_e581c3678186_12 e c = .matchesText ↔ applies check_e581c3678186_12 e c :=
  matches_iff check_e581c3678186_12 e c
example : tests check_e581c3678186_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第二十六条（节选）　鼓励发展绿色生态农业、节水农业和休闲观光农业。
鼓励事项
-/
def check_e581c3678186_26 : Rule := ⟨.encourage, "", none, "发展绿色生态农业、节水农业和休闲观光农业"⟩
theorem rule_e581c3678186_26 (e : Evidence) (c : Claim) :
    review check_e581c3678186_26 e c = .matchesText ↔ applies check_e581c3678186_26 e c :=
  matches_iff check_e581c3678186_26 e c
example : tests check_e581c3678186_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
