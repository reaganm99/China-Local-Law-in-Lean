import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第二十五条（节选）　鼓励和支持太极拳发源地陈家沟建设太极小镇，开发太极文化演艺项目，打造太极文化旅游品牌。
政策表述与事项
-/
def check_0c77b42616b3_25 : Rule := ⟨"", [.encourage, .support], .none, "太极拳发源地陈家沟建设太极小镇，开发太极文化演艺项目，打造太极文化旅游品牌"⟩
theorem rule_0c77b42616b3_25 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_25 e cs = .matchesText ↔ applies check_0c77b42616b3_25 e cs :=
  matches_iff check_0c77b42616b3_25 e cs
example : tests check_0c77b42616b3_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第二十七条（节选）　鼓励、支持单位和个人依法设立非物质文化遗产展示场所、传承场所，建设非遗体验园区，展示和传承非物质文化遗产代表性项目。
政策表述与事项
-/
def check_0c77b42616b3_27 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人依法设立非物质文化遗产展示场所、传承场所，建设非遗体验园区，展示和传承非物质文化遗产代表性项目"⟩
theorem rule_0c77b42616b3_27 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_27 e cs = .matchesText ↔ applies check_0c77b42616b3_27 e cs :=
  matches_iff check_0c77b42616b3_27 e cs
example : tests check_0c77b42616b3_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十条（节选）　鼓励和支持利用绞胎瓷、山阳刺绣、黑陶、麦草画、竹艺等优秀传统文化资源，开发具有时尚性、实用性、便携性的文化创意产品，提升旅游商品的品牌效应和文化内涵。
政策表述与事项
-/
def check_0c77b42616b3_30 : Rule := ⟨"", [.encourage, .support], .none, "利用绞胎瓷、山阳刺绣、黑陶、麦草画、竹艺等优秀传统文化资源，开发具有时尚性、实用性、便携性的文化创意产品，提升旅游商品的品牌效应和文化内涵"⟩
theorem rule_0c77b42616b3_30 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_30 e cs = .matchesText ↔ applies check_0c77b42616b3_30 e cs :=
  matches_iff check_0c77b42616b3_30 e cs
example : tests check_0c77b42616b3_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十五条（节选）　鼓励和支持旅游经营者建设乡村文化体验馆、书吧、茶馆、写生基地等乡村旅游项目，丰富乡村旅游文化内涵。
政策表述与事项
-/
def check_0c77b42616b3_35 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者建设乡村文化体验馆、书吧、茶馆、写生基地等乡村旅游项目，丰富乡村旅游文化内涵"⟩
theorem rule_0c77b42616b3_35 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_35 e cs = .matchesText ↔ applies check_0c77b42616b3_35 e cs :=
  matches_iff check_0c77b42616b3_35 e cs
example : tests check_0c77b42616b3_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十八条（节选）　鼓励和支持建立农副产品交易市场、特色商店、农村电商等平台，促进旅游购物。
政策表述与事项
-/
def check_0c77b42616b3_38 : Rule := ⟨"", [.encourage, .support], .none, "建立农副产品交易市场、特色商店、农村电商等平台，促进旅游购物"⟩
theorem rule_0c77b42616b3_38 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_38 e cs = .matchesText ↔ applies check_0c77b42616b3_38 e cs :=
  matches_iff check_0c77b42616b3_38 e cs
example : tests check_0c77b42616b3_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十一条（节选）　鼓励和支持旅游经营者结合太极拳、登山、篮球等健身休闲项目和体育赛事活动，设计开发体育旅游产品。
政策表述与事项
-/
def check_0c77b42616b3_41 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者结合太极拳、登山、篮球等健身休闲项目和体育赛事活动，设计开发体育旅游产品"⟩
theorem rule_0c77b42616b3_41 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_41 e cs = .matchesText ↔ applies check_0c77b42616b3_41 e cs :=
  matches_iff check_0c77b42616b3_41 e cs
example : tests check_0c77b42616b3_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十三条（节选）　鼓励和支持中国焦作国际太极拳交流大赛、云台山旅游节、焦作红叶节等旅游节会提高专业化、市场化水平，培育具有国际影响力的品牌节会。
政策表述与事项
-/
def check_0c77b42616b3_43 : Rule := ⟨"", [.encourage, .support], .none, "中国焦作国际太极拳交流大赛、云台山旅游节、焦作红叶节等旅游节会提高专业化、市场化水平，培育具有国际影响力的品牌节会"⟩
theorem rule_0c77b42616b3_43 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_43 e cs = .matchesText ↔ applies check_0c77b42616b3_43 e cs :=
  matches_iff check_0c77b42616b3_43 e cs
example : tests check_0c77b42616b3_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十四条（节选）　鼓励、支持依托自然和文化遗产、古村落、博物馆、科技馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地。
政策表述与事项
-/
def check_0c77b42616b3_44 : Rule := ⟨"", [.encourage, .support], .none, "依托自然和文化遗产、古村落、博物馆、科技馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地"⟩
theorem rule_0c77b42616b3_44 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_44 e cs = .matchesText ↔ applies check_0c77b42616b3_44 e cs :=
  matches_iff check_0c77b42616b3_44 e cs
example : tests check_0c77b42616b3_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十三条（节选）　鼓励、支持社会资本投资和建设高端酒店，完善城市旅游接待功能。
政策表述与事项
-/
def check_0c77b42616b3_53 : Rule := ⟨"", [.encourage, .support], .none, "社会资本投资和建设高端酒店，完善城市旅游接待功能"⟩
theorem rule_0c77b42616b3_53 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_53 e cs = .matchesText ↔ applies check_0c77b42616b3_53 e cs :=
  matches_iff check_0c77b42616b3_53 e cs
example : tests check_0c77b42616b3_53 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十四条（节选）　鼓励和支持旅游经营者依托焦作特色旅游资源，设计开发主题突出、交通便捷、服务要素齐全的跨区域旅游线路和产品。
政策表述与事项
-/
def check_0c77b42616b3_54 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者依托焦作特色旅游资源，设计开发主题突出、交通便捷、服务要素齐全的跨区域旅游线路和产品"⟩
theorem rule_0c77b42616b3_54 (e : Evidence) (cs : List Claim) :
    review check_0c77b42616b3_54 e cs = .matchesText ↔ applies check_0c77b42616b3_54 e cs :=
  matches_iff check_0c77b42616b3_54 e cs
example : tests check_0c77b42616b3_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十五条（节选）　鼓励和支持养老服务机构按照规范的服务内容和标准，在有需求的老年人家中设置家庭养老床位，提供专业化、标准化、智慧化养老服务。
政策表述与事项
-/
def check_fcbba564cc12_15 : Rule := ⟨"", [.encourage, .support], .none, "养老服务机构按照规范的服务内容和标准，在有需求的老年人家中设置家庭养老床位，提供专业化、标准化、智慧化养老服务"⟩
theorem rule_fcbba564cc12_15 (e : Evidence) (cs : List Claim) :
    review check_fcbba564cc12_15 e cs = .matchesText ↔ applies check_fcbba564cc12_15 e cs :=
  matches_iff check_fcbba564cc12_15 e cs
example : tests check_fcbba564cc12_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十七条（节选）　鼓励和支持居家社区养老服务设施设置老年食堂和助餐点，通过财政补助、慈善捐赠、集体自筹、家庭分担等渠道筹措运营资金，为有需求的老年人提供就餐、送餐服务。
政策表述与事项
-/
def check_fcbba564cc12_17 : Rule := ⟨"", [.encourage, .support], .none, "居家社区养老服务设施设置老年食堂和助餐点，通过财政补助、慈善捐赠、集体自筹、家庭分担等渠道筹措运营资金，为有需求的老年人提供就餐、送餐服务"⟩
theorem rule_fcbba564cc12_17 (e : Evidence) (cs : List Claim) :
    review check_fcbba564cc12_17 e cs = .matchesText ↔ applies check_fcbba564cc12_17 e cs :=
  matches_iff check_fcbba564cc12_17 e cs
example : tests check_fcbba564cc12_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十一条（节选）　支持开展智慧健康养老应用试点示范，推动智慧健康与养老产业发展，促进人工智能、物联网、云计算、大数据等新一代信息技术和智能硬件等产品在养老服务领域深度应用。
政策表述与事项
-/
def check_fcbba564cc12_21 : Rule := ⟨"", [.support], .none, "开展智慧健康养老应用试点示范，推动智慧健康与养老产业发展，促进人工智能、物联网、云计算、大数据等新一代信息技术和智能硬件等产品在养老服务领域深度应用"⟩
theorem rule_fcbba564cc12_21 (e : Evidence) (cs : List Claim) :
    review check_fcbba564cc12_21 e cs = .matchesText ↔ applies check_fcbba564cc12_21 e cs :=
  matches_iff check_fcbba564cc12_21 e cs
example : tests check_fcbba564cc12_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十三条（节选）　鼓励和引导相关企业、行业依法培育以康养产业为主体的养老服务产业。
政策表述与事项
-/
def check_fcbba564cc12_23 : Rule := ⟨"", [.encourage, .guide], .none, "相关企业、行业依法培育以康养产业为主体的养老服务产业"⟩
theorem rule_fcbba564cc12_23 (e : Evidence) (cs : List Claim) :
    review check_fcbba564cc12_23 e cs = .matchesText ↔ applies check_fcbba564cc12_23 e cs :=
  matches_iff check_fcbba564cc12_23 e cs
example : tests check_fcbba564cc12_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十四条（节选）　鼓励和支持怀药生产经营者参加国内外展销会、交易会、博览会等，开展品牌建设与宣传，提升企业产品、品牌的知名度和影响力。
政策表述与事项
-/
def check_5e700f32e097_14 : Rule := ⟨"", [.encourage, .support], .none, "怀药生产经营者参加国内外展销会、交易会、博览会等，开展品牌建设与宣传，提升企业产品、品牌的知名度和影响力"⟩
theorem rule_5e700f32e097_14 (e : Evidence) (cs : List Claim) :
    review check_5e700f32e097_14 e cs = .matchesText ↔ applies check_5e700f32e097_14 e cs :=
  matches_iff check_5e700f32e097_14 e cs
example : tests check_5e700f32e097_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十三条（节选）　鼓励利用城乡社区综合服务设施等场所，为村（居）民婚丧嫁娶等提供普惠性社会服务。
政策表述与事项
-/
def check_0adaa575d7d1_23 : Rule := ⟨"", [.encourage], .none, "利用城乡社区综合服务设施等场所，为村（居）民婚丧嫁娶等提供普惠性社会服务"⟩
theorem rule_0adaa575d7d1_23 (e : Evidence) (cs : List Claim) :
    review check_0adaa575d7d1_23 e cs = .matchesText ↔ applies check_0adaa575d7d1_23 e cs :=
  matches_iff check_0adaa575d7d1_23 e cs
example : tests check_0adaa575d7d1_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十条（节选）　鼓励和支持社会资本参与，充分利用城市地上和地下空间资源，加快公共停车设施建设。
政策表述与事项
-/
def check_207f9aafe634_20 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与，充分利用城市地上和地下空间资源，加快公共停车设施建设"⟩
theorem rule_207f9aafe634_20 (e : Evidence) (cs : List Claim) :
    review check_207f9aafe634_20 e cs = .matchesText ↔ applies check_207f9aafe634_20 e cs :=
  matches_iff check_207f9aafe634_20 e cs
example : tests check_207f9aafe634_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十七条（节选）　鼓励单位和个人通过互联网平台，开展与太极拳相关的展示展演、线上教学和课程开发等活动，培育发展媒体传播新业态。
政策表述与事项
-/
def check_39c6edf11b33_27 : Rule := ⟨"", [.encourage], .none, "单位和个人通过互联网平台，开展与太极拳相关的展示展演、线上教学和课程开发等活动，培育发展媒体传播新业态"⟩
theorem rule_39c6edf11b33_27 (e : Evidence) (cs : List Claim) :
    review check_39c6edf11b33_27 e cs = .matchesText ↔ applies check_39c6edf11b33_27 e cs :=
  matches_iff check_39c6edf11b33_27 e cs
example : tests check_39c6edf11b33_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
