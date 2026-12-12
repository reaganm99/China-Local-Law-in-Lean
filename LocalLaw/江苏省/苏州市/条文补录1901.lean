import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十三条（节选）　鼓励社会力量合理利用历史资源发展符合保护规划的产业，从事符合产业布局规划的经营活动。
政策表述与事项
-/
def check_f0485f73fb01_33 : Rule := ⟨"", [.encourage], .none, "社会力量合理利用历史资源发展符合保护规划的产业，从事符合产业布局规划的经营活动"⟩
theorem rule_f0485f73fb01_33 (e : Evidence) (cs : List Claim) :
    review check_f0485f73fb01_33 e cs = .matchesText ↔ applies check_f0485f73fb01_33 e cs :=
  matches_iff check_f0485f73fb01_33 e cs
example : tests check_f0485f73fb01_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第六条（节选）　鼓励依法探索利用人工智能和大数据等技术，提升学生心理健康工作水平。
政策表述与事项
-/
def check_fc0418839e1d_6 : Rule := ⟨"", [.encourage], .none, "依法探索利用人工智能和大数据等技术，提升学生心理健康工作水平"⟩
theorem rule_fc0418839e1d_6 (e : Evidence) (cs : List Claim) :
    review check_fc0418839e1d_6 e cs = .matchesText ↔ applies check_fc0418839e1d_6 e cs :=
  matches_iff check_fc0418839e1d_6 e cs
example : tests check_fc0418839e1d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十六条（节选）　鼓励、支持、引导人民团体、企业事业单位以及其他组织和个人，开展有利于学生心理健康的社会活动或者提供相关服务。
政策表述与事项
-/
def check_fc0418839e1d_36 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位以及其他组织和个人，开展有利于学生心理健康的社会活动或者提供相关服务"⟩
theorem rule_fc0418839e1d_36 (e : Evidence) (cs : List Claim) :
    review check_fc0418839e1d_36 e cs = .matchesText ↔ applies check_fc0418839e1d_36 e cs :=
  matches_iff check_fc0418839e1d_36 e cs
example : tests check_fc0418839e1d_36 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十八条（节选）　鼓励红十字会、慈善总会、教育基金会等社会组织和社会力量设立学生心理健康关爱基金和关爱项目，为学生心理健康工作提供帮助。
政策表述与事项
-/
def check_fc0418839e1d_38 : Rule := ⟨"", [.encourage], .none, "红十字会、慈善总会、教育基金会等社会组织和社会力量设立学生心理健康关爱基金和关爱项目，为学生心理健康工作提供帮助"⟩
theorem rule_fc0418839e1d_38 (e : Evidence) (cs : List Claim) :
    review check_fc0418839e1d_38 e cs = .matchesText ↔ applies check_fc0418839e1d_38 e cs :=
  matches_iff check_fc0418839e1d_38 e cs
example : tests check_fc0418839e1d_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第四十九条（节选）　鼓励农村集体经济组织及其成员依法采取自营、出租、入股、合作等方式，盘活利用农村闲置住房和宅基地。
政策表述与事项
-/
def check_c2dd2bc45fb5_49 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员依法采取自营、出租、入股、合作等方式，盘活利用农村闲置住房和宅基地"⟩
theorem rule_c2dd2bc45fb5_49 (e : Evidence) (cs : List Claim) :
    review check_c2dd2bc45fb5_49 e cs = .matchesText ↔ applies check_c2dd2bc45fb5_49 e cs :=
  matches_iff check_c2dd2bc45fb5_49 e cs
example : tests check_c2dd2bc45fb5_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十三条（节选）　鼓励商业银行依法为乡村建设定制金融产品和服务，稳妥拓宽有效抵质押财产范围。
政策表述与事项
-/
def check_c2dd2bc45fb5_53 : Rule := ⟨"", [.encourage], .none, "商业银行依法为乡村建设定制金融产品和服务，稳妥拓宽有效抵质押财产范围"⟩
theorem rule_c2dd2bc45fb5_53 (e : Evidence) (cs : List Claim) :
    review check_c2dd2bc45fb5_53 e cs = .matchesText ↔ applies check_c2dd2bc45fb5_53 e cs :=
  matches_iff check_c2dd2bc45fb5_53 e cs
example : tests check_c2dd2bc45fb5_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十五条（节选）　支持通信企业布局新一代移动通信网络，加快建设跨区域、多层次算力高速直连网络。
政策表述与事项
-/
def check_0bcad175eeac_15 : Rule := ⟨"", [.support], .none, "通信企业布局新一代移动通信网络，加快建设跨区域、多层次算力高速直连网络"⟩
theorem rule_0bcad175eeac_15 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_15 e cs = .matchesText ↔ applies check_0bcad175eeac_15 e cs :=
  matches_iff check_0bcad175eeac_15 e cs
example : tests check_0bcad175eeac_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十一条（节选）　支持创新人工智能科研项目管理方式，采取揭榜挂帅、赛马制、链主制等组织模式，提升项目组织实施绩效。
政策表述与事项
-/
def check_0bcad175eeac_21 : Rule := ⟨"", [.support], .none, "创新人工智能科研项目管理方式，采取揭榜挂帅、赛马制、链主制等组织模式，提升项目组织实施绩效"⟩
theorem rule_0bcad175eeac_21 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_21 e cs = .matchesText ↔ applies check_0bcad175eeac_21 e cs :=
  matches_iff check_0bcad175eeac_21 e cs
example : tests check_0bcad175eeac_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十三条（节选）　支持企业、高等学校、科研机构等围绕人工智能应用中试，搭建行业应用共性平台，营造多场景、多任务的真实场景测试场地和仿真训练环境，提供算法验证、实景和仿真训练、人机交互测试等服务。
政策表述与事项
-/
def check_0bcad175eeac_23 : Rule := ⟨"", [.support], .none, "企业、高等学校、科研机构等围绕人工智能应用中试，搭建行业应用共性平台，营造多场景、多任务的真实场景测试场地和仿真训练环境，提供算法验证、实景和仿真训练、人机交互测试等服务"⟩
theorem rule_0bcad175eeac_23 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_23 e cs = .matchesText ↔ applies check_0bcad175eeac_23 e cs :=
  matches_iff check_0bcad175eeac_23 e cs
example : tests check_0bcad175eeac_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十六条（节选）　支持在耕种管收和农产品初加工等方面研发、推广农业智能装备，提升农业生产和加工环节的智能作业能力。
政策表述与事项
-/
def check_0bcad175eeac_36 : Rule := ⟨"", [.support], .none, "在耕种管收和农产品初加工等方面研发、推广农业智能装备，提升农业生产和加工环节的智能作业能力"⟩
theorem rule_0bcad175eeac_36 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_36 e cs = .matchesText ↔ applies check_0bcad175eeac_36 e cs :=
  matches_iff check_0bcad175eeac_36 e cs
example : tests check_0bcad175eeac_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十八条（节选）　鼓励以商业综合体、步行街、景区、博物馆等场所为重点，开展人工智能产品租赁、共享、试用等新模式创新，促进商业应用和普及推广，扩容人工智能产品消费市场。
政策表述与事项
-/
def check_0bcad175eeac_38 : Rule := ⟨"", [.encourage], .none, "以商业综合体、步行街、景区、博物馆等场所为重点，开展人工智能产品租赁、共享、试用等新模式创新，促进商业应用和普及推广，扩容人工智能产品消费市场"⟩
theorem rule_0bcad175eeac_38 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_38 e cs = .matchesText ↔ applies check_0bcad175eeac_38 e cs :=
  matches_iff check_0bcad175eeac_38 e cs
example : tests check_0bcad175eeac_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十二条（节选）　支持应用人工智能开展历史文化名城名镇名村和苏州园林保护、文物修复利用、非物质文化遗产传承创新、旅游服务管理、文旅品牌定向宣传等活动，打造虚拟现实大空间、数字光影等多模态体验场景。
政策表述与事项
-/
def check_0bcad175eeac_42 : Rule := ⟨"", [.support], .none, "应用人工智能开展历史文化名城名镇名村和苏州园林保护、文物修复利用、非物质文化遗产传承创新、旅游服务管理、文旅品牌定向宣传等活动，打造虚拟现实大空间、数字光影等多模态体验场景"⟩
theorem rule_0bcad175eeac_42 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_42 e cs = .matchesText ↔ applies check_0bcad175eeac_42 e cs :=
  matches_iff check_0bcad175eeac_42 e cs
example : tests check_0bcad175eeac_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十三条（节选）　支持建设人工智能驱动的城市运行智能中枢，完善态势感知、分析研判、联动处置、监督问效的全链条智能化治理机制。
政策表述与事项
-/
def check_0bcad175eeac_43 : Rule := ⟨"", [.support], .none, "建设人工智能驱动的城市运行智能中枢，完善态势感知、分析研判、联动处置、监督问效的全链条智能化治理机制"⟩
theorem rule_0bcad175eeac_43 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_43 e cs = .matchesText ↔ applies check_0bcad175eeac_43 e cs :=
  matches_iff check_0bcad175eeac_43 e cs
example : tests check_0bcad175eeac_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十八条（节选）　鼓励保险机构开发适应人工智能产业特点的专项保险产品和服务，为相关主体防范人工智能黑箱、幻觉、算法歧视、侵权等风险提供全链条的保险保障。
政策表述与事项
-/
def check_0bcad175eeac_48 : Rule := ⟨"", [.encourage], .none, "保险机构开发适应人工智能产业特点的专项保险产品和服务，为相关主体防范人工智能黑箱、幻觉、算法歧视、侵权等风险提供全链条的保险保障"⟩
theorem rule_0bcad175eeac_48 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_48 e cs = .matchesText ↔ applies check_0bcad175eeac_48 e cs :=
  matches_iff check_0bcad175eeac_48 e cs
example : tests check_0bcad175eeac_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十二条（节选）　支持联动创新发展区、苏州片区联动创新区先行先试、复制推广自由贸易试验区的改革措施，承接省级、市级有序下放的管理事项，构建联动合作机制，加强重点改革领域的融合协同，开展差异化、特色化改革探索。
政策表述与事项
-/
def check_2395f509a9ed_12 : Rule := ⟨"", [.support], .none, "联动创新发展区、苏州片区联动创新区先行先试、复制推广自由贸易试验区的改革措施，承接省级、市级有序下放的管理事项，构建联动合作机制，加强重点改革领域的融合协同，开展差异化、特色化改革探索"⟩
theorem rule_2395f509a9ed_12 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_12 e cs = .matchesText ↔ applies check_2395f509a9ed_12 e cs :=
  matches_iff check_2395f509a9ed_12 e cs
example : tests check_2395f509a9ed_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十八条（节选）　鼓励推行产业定制地配置模式，实现用地前期开发标准化和周边配套定制化，中期准入要求标准化和配置方式定制化，后期供后管理标准化和配套服务定制化。
政策表述与事项
-/
def check_2395f509a9ed_18 : Rule := ⟨"", [.encourage], .none, "推行产业定制地配置模式，实现用地前期开发标准化和周边配套定制化，中期准入要求标准化和配置方式定制化，后期供后管理标准化和配套服务定制化"⟩
theorem rule_2395f509a9ed_18 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_18 e cs = .matchesText ↔ applies check_2395f509a9ed_18 e cs :=
  matches_iff check_2395f509a9ed_18 e cs
example : tests check_2395f509a9ed_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十三条（节选）　支持和鼓励中小科技企业加大科技创新和研究开发投入，提升科技研发能力。
政策表述与事项
-/
def check_2395f509a9ed_23 : Rule := ⟨"", [.support, .encourage], .none, "中小科技企业加大科技创新和研究开发投入，提升科技研发能力"⟩
theorem rule_2395f509a9ed_23 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_23 e cs = .matchesText ↔ applies check_2395f509a9ed_23 e cs :=
  matches_iff check_2395f509a9ed_23 e cs
example : tests check_2395f509a9ed_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十五条（节选）　鼓励金融机构发挥服务实体经济、推动绿色低碳转型功能，促进企业融资畅通和绿色金融发展。
政策表述与事项
-/
def check_2395f509a9ed_25 : Rule := ⟨"", [.encourage], .none, "金融机构发挥服务实体经济、推动绿色低碳转型功能，促进企业融资畅通和绿色金融发展"⟩
theorem rule_2395f509a9ed_25 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_25 e cs = .matchesText ↔ applies check_2395f509a9ed_25 e cs :=
  matches_iff check_2395f509a9ed_25 e cs
example : tests check_2395f509a9ed_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十二条（节选）　支持行业协会、商会加强行业自律，及时反映行业诉求，参与制定和推广实施符合高质量发展要求的行业发展标准、技术服务标准，为市场主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理以及人才评价等方面的服务。
政策表述与事项
-/
def check_2395f509a9ed_32 : Rule := ⟨"", [.support], .none, "行业协会、商会加强行业自律，及时反映行业诉求，参与制定和推广实施符合高质量发展要求的行业发展标准、技术服务标准，为市场主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理以及人才评价等方面的服务"⟩
theorem rule_2395f509a9ed_32 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_32 e cs = .matchesText ↔ applies check_2395f509a9ed_32 e cs :=
  matches_iff check_2395f509a9ed_32 e cs
example : tests check_2395f509a9ed_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十九条（节选）　鼓励建设法律服务产业园，集聚优质司法、法律服务资源。
政策表述与事项
-/
def check_2395f509a9ed_59 : Rule := ⟨"", [.encourage], .none, "建设法律服务产业园，集聚优质司法、法律服务资源"⟩
theorem rule_2395f509a9ed_59 (e : Evidence) (cs : List Claim) :
    review check_2395f509a9ed_59 e cs = .matchesText ↔ applies check_2395f509a9ed_59 e cs :=
  matches_iff check_2395f509a9ed_59 e cs
example : tests check_2395f509a9ed_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十四条（节选）　支持低空航空器整机制造企业发展，发挥整机制造企业作为产业链核心的集聚带动作用，以大中型无人驾驶航空器、电动垂直起降航空器、新能源航空器等为重点，推动构建完整、先进、安全的航空器产品体系。
政策表述与事项
-/
def check_5960372a926a_14 : Rule := ⟨"", [.support], .none, "低空航空器整机制造企业发展，发挥整机制造企业作为产业链核心的集聚带动作用，以大中型无人驾驶航空器、电动垂直起降航空器、新能源航空器等为重点，推动构建完整、先进、安全的航空器产品体系"⟩
theorem rule_5960372a926a_14 (e : Evidence) (cs : List Claim) :
    review check_5960372a926a_14 e cs = .matchesText ↔ applies check_5960372a926a_14 e cs :=
  matches_iff check_5960372a926a_14 e cs
example : tests check_5960372a926a_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十条（节选）　支持低空经济行业协会、企业等通过举办博览会、展会、学术会议、赛事活动等，搭建低空经济产业展示、交流、合作平台，促进低空经济上中下游产业要素集聚。
政策表述与事项
-/
def check_5960372a926a_20 : Rule := ⟨"", [.support], .none, "低空经济行业协会、企业等通过举办博览会、展会、学术会议、赛事活动等，搭建低空经济产业展示、交流、合作平台，促进低空经济上中下游产业要素集聚"⟩
theorem rule_5960372a926a_20 (e : Evidence) (cs : List Claim) :
    review check_5960372a926a_20 e cs = .matchesText ↔ applies check_5960372a926a_20 e cs :=
  matches_iff check_5960372a926a_20 e cs
example : tests check_5960372a926a_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十九条（节选）　鼓励利用太湖、京杭大运河等水域和历史文化遗产等特色资源，开展航空研学、观光旅游、航拍航演、低空赛事等活动。
政策表述与事项
-/
def check_5960372a926a_39 : Rule := ⟨"", [.encourage], .none, "利用太湖、京杭大运河等水域和历史文化遗产等特色资源，开展航空研学、观光旅游、航拍航演、低空赛事等活动"⟩
theorem rule_5960372a926a_39 (e : Evidence) (cs : List Claim) :
    review check_5960372a926a_39 e cs = .matchesText ↔ applies check_5960372a926a_39 e cs :=
  matches_iff check_5960372a926a_39 e cs
example : tests check_5960372a926a_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第七条（节选）　支持智慧公交建设，推广新技术、新能源、新装备，推动云计算、物联网、人工智能、大数据等现代信息技术在公共汽车客运规划、建设、运营服务和管理方面的应用，提升公共汽车客运智能化水平。
政策表述与事项
-/
def check_b348a4d7de94_7 : Rule := ⟨"", [.support], .none, "智慧公交建设，推广新技术、新能源、新装备，推动云计算、物联网、人工智能、大数据等现代信息技术在公共汽车客运规划、建设、运营服务和管理方面的应用，提升公共汽车客运智能化水平"⟩
theorem rule_b348a4d7de94_7 (e : Evidence) (cs : List Claim) :
    review check_b348a4d7de94_7 e cs = .matchesText ↔ applies check_b348a4d7de94_7 e cs :=
  matches_iff check_b348a4d7de94_7 e cs
example : tests check_b348a4d7de94_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十三条（节选）　鼓励有条件的机关、团体、企业事业单位和沿街商店、宾馆酒店、银行、加油站等向社会免费开放厕所，设置相应指示标识。
政策表述与资格
-/
def check_de15729894bf_33 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、团体、企业事业单位和沿街商店、宾馆酒店、银行、加油站等向社会免费开放厕所，设置相应指示标识"⟩
theorem rule_de15729894bf_33 (e : Evidence) (cs : List Claim) :
    review check_de15729894bf_33 e cs = .matchesText ↔ applies check_de15729894bf_33 e cs :=
  matches_iff check_de15729894bf_33 e cs
example : tests check_de15729894bf_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十二条（节选）　鼓励金融机构依法开发多样化金融产品和服务创新，满足城市更新项目融资需求。
政策表述与事项
-/
def check_58fa8103b34b_22 : Rule := ⟨"", [.encourage], .none, "金融机构依法开发多样化金融产品和服务创新，满足城市更新项目融资需求"⟩
theorem rule_58fa8103b34b_22 (e : Evidence) (cs : List Claim) :
    review check_58fa8103b34b_22 e cs = .matchesText ↔ applies check_58fa8103b34b_22 e cs :=
  matches_iff check_58fa8103b34b_22 e cs
example : tests check_58fa8103b34b_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十七条（节选）　鼓励产业园区集中建设配套服务设施，促进共享共用。
政策表述与事项
-/
def check_58fa8103b34b_37 : Rule := ⟨"", [.encourage], .none, "产业园区集中建设配套服务设施，促进共享共用"⟩
theorem rule_58fa8103b34b_37 (e : Evidence) (cs : List Claim) :
    review check_58fa8103b34b_37 e cs = .matchesText ↔ applies check_58fa8103b34b_37 e cs :=
  matches_iff check_58fa8103b34b_37 e cs
example : tests check_58fa8103b34b_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第六条（节选）　鼓励和支持对城市绿化的科学技术研究，推广绿化新技术、新材料、新方法，推进绿化科技成果转化，提高城市绿化的科学技术和艺术水平。
政策表述与事项
-/
def check_9df9532956e3_6 : Rule := ⟨"", [.encourage, .support], .none, "对城市绿化的科学技术研究，推广绿化新技术、新材料、新方法，推进绿化科技成果转化，提高城市绿化的科学技术和艺术水平"⟩
theorem rule_9df9532956e3_6 (e : Evidence) (cs : List Claim) :
    review check_9df9532956e3_6 e cs = .matchesText ↔ applies check_9df9532956e3_6 e cs :=
  matches_iff check_9df9532956e3_6 e cs
example : tests check_9df9532956e3_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十七条（节选）　鼓励县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处正职负责人出庭应诉。
政策表述与事项
-/
def check_e1b40d7d1d8a_17 : Rule := ⟨"", [.encourage], .none, "县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处正职负责人出庭应诉"⟩
theorem rule_e1b40d7d1d8a_17 (e : Evidence) (cs : List Claim) :
    review check_e1b40d7d1d8a_17 e cs = .matchesText ↔ applies check_e1b40d7d1d8a_17 e cs :=
  matches_iff check_e1b40d7d1d8a_17 e cs
example : tests check_e1b40d7d1d8a_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十条（节选）　鼓励整合医疗卫生和康养资源，加大医疗设施建设投入，引入优质医疗资源，探索医疗联合体和远程医疗方式，推动医养康养结合。
政策表述与事项
-/
def check_a43f45a88a07_20 : Rule := ⟨"", [.encourage], .none, "整合医疗卫生和康养资源，加大医疗设施建设投入，引入优质医疗资源，探索医疗联合体和远程医疗方式，推动医养康养结合"⟩
theorem rule_a43f45a88a07_20 (e : Evidence) (cs : List Claim) :
    review check_a43f45a88a07_20 e cs = .matchesText ↔ applies check_a43f45a88a07_20 e cs :=
  matches_iff check_a43f45a88a07_20 e cs
example : tests check_a43f45a88a07_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十四条（节选）　鼓励支持大型企业、科研院所等利用资金、技术、资源优势，积极参与太湖生态岛建设。
政策表述与事项
-/
def check_a43f45a88a07_24 : Rule := ⟨"", [.encourage, .support], .none, "大型企业、科研院所等利用资金、技术、资源优势，积极参与太湖生态岛建设"⟩
theorem rule_a43f45a88a07_24 (e : Evidence) (cs : List Claim) :
    review check_a43f45a88a07_24 e cs = .matchesText ↔ applies check_a43f45a88a07_24 e cs :=
  matches_iff check_a43f45a88a07_24 e cs
example : tests check_a43f45a88a07_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十六条（节选）　支持用人单位以单独或者联合相关单位共同举办的方式，在工作场所为职工提供福利性的三周岁以下婴幼儿照护服务。
政策表述与事项
-/
def check_d1d6580b7926_36 : Rule := ⟨"", [.support], .none, "用人单位以单独或者联合相关单位共同举办的方式，在工作场所为职工提供福利性的三周岁以下婴幼儿照护服务"⟩
theorem rule_d1d6580b7926_36 (e : Evidence) (cs : List Claim) :
    review check_d1d6580b7926_36 e cs = .matchesText ↔ applies check_d1d6580b7926_36 e cs :=
  matches_iff check_d1d6580b7926_36 e cs
example : tests check_d1d6580b7926_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第九条（节选）　本市鼓励同类型企业、产业链上下游企业以及同地区企业建立安全生产联盟，通过共享技术支撑、应急资源，研究解决共性问题等方式开展安全生产合作，促进行业、产业、区域整体安全生产水平提升。
政策表述与事项
-/
def check_a9176b608e05_9 : Rule := ⟨"本市", [.encourage], .none, "同类型企业、产业链上下游企业以及同地区企业建立安全生产联盟，通过共享技术支撑、应急资源，研究解决共性问题等方式开展安全生产合作，促进行业、产业、区域整体安全生产水平提升"⟩
theorem rule_a9176b608e05_9 (e : Evidence) (cs : List Claim) :
    review check_a9176b608e05_9 e cs = .matchesText ↔ applies check_a9176b608e05_9 e cs :=
  matches_iff check_a9176b608e05_9 e cs
example : tests check_a9176b608e05_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十二条（节选）　支持客运出租汽车经营者和行业工会组织建设，建立完善客运出租汽车经营者、行业协会和驾驶员共同参与的沟通协商机制，保障驾驶员合法权益。
政策表述与事项
-/
def check_b777bb285ffe_32 : Rule := ⟨"", [.support], .none, "客运出租汽车经营者和行业工会组织建设，建立完善客运出租汽车经营者、行业协会和驾驶员共同参与的沟通协商机制，保障驾驶员合法权益"⟩
theorem rule_b777bb285ffe_32 (e : Evidence) (cs : List Claim) :
    review check_b777bb285ffe_32 e cs = .matchesText ↔ applies check_b777bb285ffe_32 e cs :=
  matches_iff check_b777bb285ffe_32 e cs
example : tests check_b777bb285ffe_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第四条（节选）　鼓励市民参加体育健身活动，增进身心健康。
政策表述与事项
-/
def check_36d476ebea05_4 : Rule := ⟨"", [.encourage], .none, "市民参加体育健身活动，增进身心健康"⟩
theorem rule_36d476ebea05_4 (e : Evidence) (cs : List Claim) :
    review check_36d476ebea05_4 e cs = .matchesText ↔ applies check_36d476ebea05_4 e cs :=
  matches_iff check_36d476ebea05_4 e cs
example : tests check_36d476ebea05_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十七条（节选）　鼓励和支持村民委员会、居民委员会建立健全平安建设联防联控工作制度，推动将平安建设相关规定纳入村规民约、居民公约。
政策表述与事项
-/
def check_9dab65973c46_37 : Rule := ⟨"", [.encourage, .support], .none, "村民委员会、居民委员会建立健全平安建设联防联控工作制度，推动将平安建设相关规定纳入村规民约、居民公约"⟩
theorem rule_9dab65973c46_37 (e : Evidence) (cs : List Claim) :
    review check_9dab65973c46_37 e cs = .matchesText ↔ applies check_9dab65973c46_37 e cs :=
  matches_iff check_9dab65973c46_37 e cs
example : tests check_9dab65973c46_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十五条（节选）　鼓励慈善组织将慈善活动与网络平台相结合，推动项目筹款、慈善宣传、信息公开相融合，增强慈善募捐能力，健全透明、高效、规范的运行机制。
政策表述与事项
-/
def check_e5161a844eab_15 : Rule := ⟨"", [.encourage], .none, "慈善组织将慈善活动与网络平台相结合，推动项目筹款、慈善宣传、信息公开相融合，增强慈善募捐能力，健全透明、高效、规范的运行机制"⟩
theorem rule_e5161a844eab_15 (e : Evidence) (cs : List Claim) :
    review check_e5161a844eab_15 e cs = .matchesText ↔ applies check_e5161a844eab_15 e cs :=
  matches_iff check_e5161a844eab_15 e cs
example : tests check_e5161a844eab_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十八条（节选）　鼓励慈善组织围绕长三角一体化发展等国家战略，以及东西部协作、对口支援、对口合作等工作开展慈善交流活动。
政策表述与事项
-/
def check_e5161a844eab_18 : Rule := ⟨"", [.encourage], .none, "慈善组织围绕长三角一体化发展等国家战略，以及东西部协作、对口支援、对口合作等工作开展慈善交流活动"⟩
theorem rule_e5161a844eab_18 (e : Evidence) (cs : List Claim) :
    review check_e5161a844eab_18 e cs = .matchesText ↔ applies check_e5161a844eab_18 e cs :=
  matches_iff check_e5161a844eab_18 e cs
example : tests check_e5161a844eab_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十八条（节选）　鼓励金融机构进行慈善类金融产品创新，为慈善财产提供保值增值服务，优化服务方式和流程，为慈善捐赠提供便捷服务。
政策表述与事项
-/
def check_e5161a844eab_28 : Rule := ⟨"", [.encourage], .none, "金融机构进行慈善类金融产品创新，为慈善财产提供保值增值服务，优化服务方式和流程，为慈善捐赠提供便捷服务"⟩
theorem rule_e5161a844eab_28 (e : Evidence) (cs : List Claim) :
    review check_e5161a844eab_28 e cs = .matchesText ↔ applies check_e5161a844eab_28 e cs :=
  matches_iff check_e5161a844eab_28 e cs
example : tests check_e5161a844eab_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第八条（节选）　鼓励单位和个人通过参加志愿服务等形式，参与房屋使用安全的宣传教育等活动，配合做好房屋使用安全管理工作。
政策表述与事项
-/
def check_5d58f81c4c83_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过参加志愿服务等形式，参与房屋使用安全的宣传教育等活动，配合做好房屋使用安全管理工作"⟩
theorem rule_5d58f81c4c83_8 (e : Evidence) (cs : List Claim) :
    review check_5d58f81c4c83_8 e cs = .matchesText ↔ applies check_5d58f81c4c83_8 e cs :=
  matches_iff check_5d58f81c4c83_8 e cs
example : tests check_5d58f81c4c83_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十七条（节选）　支持企业、高等学校、科研机构开展数字化装备和软件研发，推动企业实施数字化改造，实现研发设计、生产制造、经营管理、运维服务等全流程数据采集。
政策表述与事项
-/
def check_d4fabcc0b2f3_17 : Rule := ⟨"", [.support], .none, "企业、高等学校、科研机构开展数字化装备和软件研发，推动企业实施数字化改造，实现研发设计、生产制造、经营管理、运维服务等全流程数据采集"⟩
theorem rule_d4fabcc0b2f3_17 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_17 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_17 e cs :=
  matches_iff check_d4fabcc0b2f3_17 e cs
example : tests check_d4fabcc0b2f3_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十条（节选）　鼓励自然人聚合来源于多个途径的其个人数据，并在保障安全、基于授权的前提下，参与数据创新应用，实现个人数据价值。
政策表述与事项
-/
def check_d4fabcc0b2f3_20 : Rule := ⟨"", [.encourage], .none, "自然人聚合来源于多个途径的其个人数据，并在保障安全、基于授权的前提下，参与数据创新应用，实现个人数据价值"⟩
theorem rule_d4fabcc0b2f3_20 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_20 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_20 e cs :=
  matches_iff check_d4fabcc0b2f3_20 e cs
example : tests check_d4fabcc0b2f3_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十九条（节选）　引导社会主体利用数字孪生城市资源、参与数字孪生城市建设。
政策表述与事项
-/
def check_d4fabcc0b2f3_29 : Rule := ⟨"", [.guide], .none, "社会主体利用数字孪生城市资源、参与数字孪生城市建设"⟩
theorem rule_d4fabcc0b2f3_29 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_29 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_29 e cs :=
  matches_iff check_d4fabcc0b2f3_29 e cs
example : tests check_d4fabcc0b2f3_29 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十五条（节选）　支持数据交易服务机构有序发展，为数据交易提供数据资产、数据合规性、算法审查、数据质量等第三方评估以及交易撮合、交易代理、专业咨询、数据经纪、数据交付等专业服务。
政策表述与事项
-/
def check_d4fabcc0b2f3_35 : Rule := ⟨"", [.support], .none, "数据交易服务机构有序发展，为数据交易提供数据资产、数据合规性、算法审查、数据质量等第三方评估以及交易撮合、交易代理、专业咨询、数据经纪、数据交付等专业服务"⟩
theorem rule_d4fabcc0b2f3_35 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_35 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_35 e cs :=
  matches_iff check_d4fabcc0b2f3_35 e cs
example : tests check_d4fabcc0b2f3_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十一条（节选）　鼓励重点领域、重点产业融合数据、算法、算力和应用场景，建设综合性应用集成创新平台。
政策表述与事项
-/
def check_d4fabcc0b2f3_41 : Rule := ⟨"", [.encourage], .none, "重点领域、重点产业融合数据、算法、算力和应用场景，建设综合性应用集成创新平台"⟩
theorem rule_d4fabcc0b2f3_41 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_41 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_41 e cs :=
  matches_iff check_d4fabcc0b2f3_41 e cs
example : tests check_d4fabcc0b2f3_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十三条（节选）　鼓励自然人、法人和非法人组织建立重要系统和重要数据的容灾备份机制，定期开展数据恢复性测试。
政策表述与事项
-/
def check_d4fabcc0b2f3_63 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织建立重要系统和重要数据的容灾备份机制，定期开展数据恢复性测试"⟩
theorem rule_d4fabcc0b2f3_63 (e : Evidence) (cs : List Claim) :
    review check_d4fabcc0b2f3_63 e cs = .matchesText ↔ applies check_d4fabcc0b2f3_63 e cs :=
  matches_iff check_d4fabcc0b2f3_63 e cs
example : tests check_d4fabcc0b2f3_63 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十七条（节选）　鼓励符合条件的工业企业开发工业旅游，打造工业旅游特色品牌。
政策表述与资格
-/
def check_9154d71e5356_17 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "工业企业开发工业旅游，打造工业旅游特色品牌"⟩
theorem rule_9154d71e5356_17 (e : Evidence) (cs : List Claim) :
    review check_9154d71e5356_17 e cs = .matchesText ↔ applies check_9154d71e5356_17 e cs :=
  matches_iff check_9154d71e5356_17 e cs
example : tests check_9154d71e5356_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十一条（节选）　支持在智能车联网产业发展、基础设施建设、应用场景推广等方面自主创新、协同创新、先行先试，学习借鉴智能车联网发展先行地区的创新举措，营造开放包容的政策环境。
政策表述与事项
-/
def check_e722230d3549_11 : Rule := ⟨"", [.support], .none, "在智能车联网产业发展、基础设施建设、应用场景推广等方面自主创新、协同创新、先行先试，学习借鉴智能车联网发展先行地区的创新举措，营造开放包容的政策环境"⟩
theorem rule_e722230d3549_11 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_11 e cs = .matchesText ↔ applies check_e722230d3549_11 e cs :=
  matches_iff check_e722230d3549_11 e cs
example : tests check_e722230d3549_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十三条（节选）　支持智能车联网全产业链发展，重点培育自动驾驶软件算法、车载操作系统等汽车软件和感知通信技术，壮大智能网联汽车零部件产业规模，推动整车集成技术创新，提升智能车联网设施设备和集成运营服务发展水平。
政策表述与事项
-/
def check_e722230d3549_13 : Rule := ⟨"", [.support], .none, "智能车联网全产业链发展，重点培育自动驾驶软件算法、车载操作系统等汽车软件和感知通信技术，壮大智能网联汽车零部件产业规模，推动整车集成技术创新，提升智能车联网设施设备和集成运营服务发展水平"⟩
theorem rule_e722230d3549_13 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_13 e cs = .matchesText ↔ applies check_e722230d3549_13 e cs :=
  matches_iff check_e722230d3549_13 e cs
example : tests check_e722230d3549_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十四条（节选）　鼓励和支持智能车联网产业与集成电路、人工智能、数字金融、现代物流服务、工业软件、新能源等产业融合发展，发挥集群优势，形成多元融合的产品和服务。
政策表述与事项
-/
def check_e722230d3549_14 : Rule := ⟨"", [.encourage, .support], .none, "智能车联网产业与集成电路、人工智能、数字金融、现代物流服务、工业软件、新能源等产业融合发展，发挥集群优势，形成多元融合的产品和服务"⟩
theorem rule_e722230d3549_14 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_14 e cs = .matchesText ↔ applies check_e722230d3549_14 e cs :=
  matches_iff check_e722230d3549_14 e cs
example : tests check_e722230d3549_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十五条（节选）　支持智能车联网龙头企业牵头组建创新联合体，聚焦产业核心环节和重点领域，开展前沿技术和跨行业融合技术攻关。
政策表述与事项
-/
def check_e722230d3549_15 : Rule := ⟨"", [.support], .none, "智能车联网龙头企业牵头组建创新联合体，聚焦产业核心环节和重点领域，开展前沿技术和跨行业融合技术攻关"⟩
theorem rule_e722230d3549_15 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_15 e cs = .matchesText ↔ applies check_e722230d3549_15 e cs :=
  matches_iff check_e722230d3549_15 e cs
example : tests check_e722230d3549_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十七条（节选）　鼓励企业、高等学校、科研机构加大智能车联网技术研发投入，推动形成具有自主知识产权的产品和服务。
政策表述与事项
-/
def check_e722230d3549_17 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构加大智能车联网技术研发投入，推动形成具有自主知识产权的产品和服务"⟩
theorem rule_e722230d3549_17 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_17 e cs = .matchesText ↔ applies check_e722230d3549_17 e cs :=
  matches_iff check_e722230d3549_17 e cs
example : tests check_e722230d3549_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第四十二条（节选）　鼓励保险机构开发覆盖智能车联网设计、制造、测试、销售、应用、数据与算法服务等全生命周期、全链条的保险产品，为智能车联网企业提供信用保险、保证保险、知识产权保险、责任保险等保险服务。
政策表述与事项
-/
def check_e722230d3549_42 : Rule := ⟨"", [.encourage], .none, "保险机构开发覆盖智能车联网设计、制造、测试、销售、应用、数据与算法服务等全生命周期、全链条的保险产品，为智能车联网企业提供信用保险、保证保险、知识产权保险、责任保险等保险服务"⟩
theorem rule_e722230d3549_42 (e : Evidence) (cs : List Claim) :
    review check_e722230d3549_42 e cs = .matchesText ↔ applies check_e722230d3549_42 e cs :=
  matches_iff check_e722230d3549_42 e cs
example : tests check_e722230d3549_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十七条（节选）　鼓励单位和个人向综合档案馆捐赠、寄存其所有的重要档案，以及反映本市市情、史情和本市作者出版的各类书刊、音像制品等公开出版物。
政策表述与事项
-/
def check_3bcc3d766935_27 : Rule := ⟨"", [.encourage], .none, "单位和个人向综合档案馆捐赠、寄存其所有的重要档案，以及反映本市市情、史情和本市作者出版的各类书刊、音像制品等公开出版物"⟩
theorem rule_3bcc3d766935_27 (e : Evidence) (cs : List Claim) :
    review check_3bcc3d766935_27 e cs = .matchesText ↔ applies check_3bcc3d766935_27 e cs :=
  matches_iff check_3bcc3d766935_27 e cs
example : tests check_3bcc3d766935_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十六条（节选）　鼓励搜集、研究治水兴水的成就和经验，挖掘整理、传承和弘扬相关的非物质文化遗产。
政策表述与事项
-/
def check_11feb2690c8f_26 : Rule := ⟨"", [.encourage], .none, "搜集、研究治水兴水的成就和经验，挖掘整理、传承和弘扬相关的非物质文化遗产"⟩
theorem rule_11feb2690c8f_26 (e : Evidence) (cs : List Claim) :
    review check_11feb2690c8f_26 e cs = .matchesText ↔ applies check_11feb2690c8f_26 e cs :=
  matches_iff check_11feb2690c8f_26 e cs
example : tests check_11feb2690c8f_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十二条（节选）　鼓励洞庭山碧螺春茶制茶大师、代表性传承人建立工作室、茶叶传习（培训）中心等，开展授徒、教学、传播、交流等人才培养和文化传承活动。
政策表述与事项
-/
def check_00c0b51e63f3_22 : Rule := ⟨"", [.encourage], .none, "洞庭山碧螺春茶制茶大师、代表性传承人建立工作室、茶叶传习（培训）中心等，开展授徒、教学、传播、交流等人才培养和文化传承活动"⟩
theorem rule_00c0b51e63f3_22 (e : Evidence) (cs : List Claim) :
    review check_00c0b51e63f3_22 e cs = .matchesText ↔ applies check_00c0b51e63f3_22 e cs :=
  matches_iff check_00c0b51e63f3_22 e cs
example : tests check_00c0b51e63f3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十三条（节选）　鼓励建设洞庭山碧螺春茶文化场所，积极开展茶事、茶艺、茶史展示活动，深入挖掘、整理、传播洞庭山碧螺春茶文化，加强茶文化对外宣传与交流。
政策表述与事项
-/
def check_00c0b51e63f3_23 : Rule := ⟨"", [.encourage], .none, "建设洞庭山碧螺春茶文化场所，积极开展茶事、茶艺、茶史展示活动，深入挖掘、整理、传播洞庭山碧螺春茶文化，加强茶文化对外宣传与交流"⟩
theorem rule_00c0b51e63f3_23 (e : Evidence) (cs : List Claim) :
    review check_00c0b51e63f3_23 e cs = .matchesText ↔ applies check_00c0b51e63f3_23 e cs :=
  matches_iff check_00c0b51e63f3_23 e cs
example : tests check_00c0b51e63f3_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十三条（节选）　鼓励在用乘客电梯加装远程监测装置、视频监控设施，电梯机房内加装空气调节器等环境温度控制设施、设备。
政策表述与事项
-/
def check_e4260a4354b5_13 : Rule := ⟨"", [.encourage], .none, "在用乘客电梯加装远程监测装置、视频监控设施，电梯机房内加装空气调节器等环境温度控制设施、设备"⟩
theorem rule_e4260a4354b5_13 (e : Evidence) (cs : List Claim) :
    review check_e4260a4354b5_13 e cs = .matchesText ↔ applies check_e4260a4354b5_13 e cs :=
  matches_iff check_e4260a4354b5_13 e cs
example : tests check_e4260a4354b5_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十四条（节选）　鼓励和支持文化文物单位加强知识产权的保护、创造和数字化转化，开放文化文物资源，依法通过合作、授权、独立开发等途径开发文化创意产品，探索文化创意产业发展模式。
政策表述与事项
-/
def check_8b84fdd07b63_24 : Rule := ⟨"", [.encourage, .support], .none, "文化文物单位加强知识产权的保护、创造和数字化转化，开放文化文物资源，依法通过合作、授权、独立开发等途径开发文化创意产品，探索文化创意产业发展模式"⟩
theorem rule_8b84fdd07b63_24 (e : Evidence) (cs : List Claim) :
    review check_8b84fdd07b63_24 e cs = .matchesText ↔ applies check_8b84fdd07b63_24 e cs :=
  matches_iff check_8b84fdd07b63_24 e cs
example : tests check_8b84fdd07b63_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十七条（节选）　支持和引导高等学校、科研院所设立知识产权管理机构，以市场为导向，加强基础研究和原始创新，深化产学研合作，形成高价值专利。
政策表述与事项
-/
def check_8b84fdd07b63_27 : Rule := ⟨"", [.support, .guide], .none, "高等学校、科研院所设立知识产权管理机构，以市场为导向，加强基础研究和原始创新，深化产学研合作，形成高价值专利"⟩
theorem rule_8b84fdd07b63_27 (e : Evidence) (cs : List Claim) :
    review check_8b84fdd07b63_27 e cs = .matchesText ↔ applies check_8b84fdd07b63_27 e cs :=
  matches_iff check_8b84fdd07b63_27 e cs
example : tests check_8b84fdd07b63_27 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十条（节选）　鼓励依法设立知识产权基金，推动社会资本参与知识产权运用转化项目的投资、融资等活动。
政策表述与事项
-/
def check_8b84fdd07b63_30 : Rule := ⟨"", [.encourage], .none, "依法设立知识产权基金，推动社会资本参与知识产权运用转化项目的投资、融资等活动"⟩
theorem rule_8b84fdd07b63_30 (e : Evidence) (cs : List Claim) :
    review check_8b84fdd07b63_30 e cs = .matchesText ↔ applies check_8b84fdd07b63_30 e cs :=
  matches_iff check_8b84fdd07b63_30 e cs
example : tests check_8b84fdd07b63_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十九条（节选）　本市支持企业围绕市场需求和中长期发展目标，建设工程技术研究中心、工程研究中心、企业技术中心、院士工作站、博士后工作站等研发机构。
政策表述与事项
-/
def check_89dce6e46fe9_29 : Rule := ⟨"本市", [.support], .none, "企业围绕市场需求和中长期发展目标，建设工程技术研究中心、工程研究中心、企业技术中心、院士工作站、博士后工作站等研发机构"⟩
theorem rule_89dce6e46fe9_29 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_29 e cs = .matchesText ↔ applies check_89dce6e46fe9_29 e cs :=
  matches_iff check_89dce6e46fe9_29 e cs
example : tests check_89dce6e46fe9_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十一条（节选）　本市支持龙头企业、科技领军企业牵头与高等学校、科研机构以及其他组织组建创新联合体，承担重大科技项目，合作开展产业关键共性技术攻关。
政策表述与事项
-/
def check_89dce6e46fe9_31 : Rule := ⟨"本市", [.support], .none, "龙头企业、科技领军企业牵头与高等学校、科研机构以及其他组织组建创新联合体，承担重大科技项目，合作开展产业关键共性技术攻关"⟩
theorem rule_89dce6e46fe9_31 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_31 e cs = .matchesText ↔ applies check_89dce6e46fe9_31 e cs :=
  matches_iff check_89dce6e46fe9_31 e cs
example : tests check_89dce6e46fe9_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十五条（节选）　支持高等学校、科研机构、企业等创新主体建立市场化的人才发现和引进机制，加强战略性科技人才储备。
政策表述与事项
-/
def check_89dce6e46fe9_35 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业等创新主体建立市场化的人才发现和引进机制，加强战略性科技人才储备"⟩
theorem rule_89dce6e46fe9_35 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_35 e cs = .matchesText ↔ applies check_89dce6e46fe9_35 e cs :=
  matches_iff check_89dce6e46fe9_35 e cs
example : tests check_89dce6e46fe9_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十四条（节选）　本市鼓励商业银行设立科技支行、科技金融专营机构，完善科技信贷管理机制，推出多种专属科技信贷产品，开展信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等融资业务。
政策表述与事项
-/
def check_89dce6e46fe9_44 : Rule := ⟨"本市", [.encourage], .none, "商业银行设立科技支行、科技金融专营机构，完善科技信贷管理机制，推出多种专属科技信贷产品，开展信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等融资业务"⟩
theorem rule_89dce6e46fe9_44 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_44 e cs = .matchesText ↔ applies check_89dce6e46fe9_44 e cs :=
  matches_iff check_89dce6e46fe9_44 e cs
example : tests check_89dce6e46fe9_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十七条（节选）　本市支持保险机构依法开展科技保险业务，创新保险产品和服务，开展科技研发项目、首台（套）重大技术装备、新材料首批次应用、数据安全以及知识产权等保险服务，形成覆盖科技企业研发、生产、销售等各环节的保险保障。
政策表述与事项
-/
def check_89dce6e46fe9_47 : Rule := ⟨"本市", [.support], .none, "保险机构依法开展科技保险业务，创新保险产品和服务，开展科技研发项目、首台（套）重大技术装备、新材料首批次应用、数据安全以及知识产权等保险服务，形成覆盖科技企业研发、生产、销售等各环节的保险保障"⟩
theorem rule_89dce6e46fe9_47 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_47 e cs = .matchesText ↔ applies check_89dce6e46fe9_47 e cs :=
  matches_iff check_89dce6e46fe9_47 e cs
example : tests check_89dce6e46fe9_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十条（节选）　引导企业完善知识产权制度，设立知识产权管理部门，加强知识产权人才培养，提高企业知识产权管理能力和水平。
政策表述与事项
-/
def check_89dce6e46fe9_50 : Rule := ⟨"", [.guide], .none, "企业完善知识产权制度，设立知识产权管理部门，加强知识产权人才培养，提高企业知识产权管理能力和水平"⟩
theorem rule_89dce6e46fe9_50 (e : Evidence) (cs : List Claim) :
    review check_89dce6e46fe9_50 e cs = .matchesText ↔ applies check_89dce6e46fe9_50 e cs :=
  matches_iff check_89dce6e46fe9_50 e cs
example : tests check_89dce6e46fe9_50 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第七条（节选）　倡导市民树立终身学习理念，提高终身学习能力，养成终身学习习惯。
政策表述与事项
-/
def check_20e22f94e454_7 : Rule := ⟨"", [.advocate], .none, "市民树立终身学习理念，提高终身学习能力，养成终身学习习惯"⟩
theorem rule_20e22f94e454_7 (e : Evidence) (cs : List Claim) :
    review check_20e22f94e454_7 e cs = .matchesText ↔ applies check_20e22f94e454_7 e cs :=
  matches_iff check_20e22f94e454_7 e cs
example : tests check_20e22f94e454_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十三条（节选）　鼓励终身学习长江三角洲区域一体化协同发展，建立全方位、多层次、项目化、常态化的交流合作机制，共享优质教育资源，扩大受益覆盖面，优化终身学习服务。
政策表述与事项
-/
def check_20e22f94e454_23 : Rule := ⟨"", [.encourage], .none, "终身学习长江三角洲区域一体化协同发展，建立全方位、多层次、项目化、常态化的交流合作机制，共享优质教育资源，扩大受益覆盖面，优化终身学习服务"⟩
theorem rule_20e22f94e454_23 (e : Evidence) (cs : List Claim) :
    review check_20e22f94e454_23 e cs = .matchesText ↔ applies check_20e22f94e454_23 e cs :=
  matches_iff check_20e22f94e454_23 e cs
example : tests check_20e22f94e454_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十条（节选）　鼓励医疗卫生、应急救援等专业机构向市民宣传普及疾病防治、优生优育、卫生健康、互助急救、防灾救灾、安全生产等知识，提供公益性的专业咨询服务。
政策表述与事项
-/
def check_20e22f94e454_30 : Rule := ⟨"", [.encourage], .none, "医疗卫生、应急救援等专业机构向市民宣传普及疾病防治、优生优育、卫生健康、互助急救、防灾救灾、安全生产等知识，提供公益性的专业咨询服务"⟩
theorem rule_20e22f94e454_30 (e : Evidence) (cs : List Claim) :
    review check_20e22f94e454_30 e cs = .matchesText ↔ applies check_20e22f94e454_30 e cs :=
  matches_iff check_20e22f94e454_30 e cs
example : tests check_20e22f94e454_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十三条（节选）　鼓励社会力量依法举办老年教育机构，扩大优质老年教育资源供给。
政策表述与事项
-/
def check_20e22f94e454_33 : Rule := ⟨"", [.encourage], .none, "社会力量依法举办老年教育机构，扩大优质老年教育资源供给"⟩
theorem rule_20e22f94e454_33 (e : Evidence) (cs : List Claim) :
    review check_20e22f94e454_33 e cs = .matchesText ↔ applies check_20e22f94e454_33 e cs :=
  matches_iff check_20e22f94e454_33 e cs
example : tests check_20e22f94e454_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十六条（节选）　鼓励创新终身学习载体和形式，创建品牌学习活动项目，充分利用互联网、移动通讯等方式提供学习资源，开展团队学习、体验学习、在线学习，方便市民灵活自主学习。
政策表述与事项
-/
def check_20e22f94e454_36 : Rule := ⟨"", [.encourage], .none, "创新终身学习载体和形式，创建品牌学习活动项目，充分利用互联网、移动通讯等方式提供学习资源，开展团队学习、体验学习、在线学习，方便市民灵活自主学习"⟩
theorem rule_20e22f94e454_36 (e : Evidence) (cs : List Claim) :
    review check_20e22f94e454_36 e cs = .matchesText ↔ applies check_20e22f94e454_36 e cs :=
  matches_iff check_20e22f94e454_36 e cs
example : tests check_20e22f94e454_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第七条（节选）　鼓励公民、法人和其他组织参与轨道交通建设、运营和综合开发，其合法权益受法律保护。
政策表述与事项
-/
def check_b805f67a0e0e_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与轨道交通建设、运营和综合开发，其合法权益受法律保护"⟩
theorem rule_b805f67a0e0e_7 (e : Evidence) (cs : List Claim) :
    review check_b805f67a0e0e_7 e cs = .matchesText ↔ applies check_b805f67a0e0e_7 e cs :=
  matches_iff check_b805f67a0e0e_7 e cs
example : tests check_b805f67a0e0e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十三条（节选）　鼓励发展农村客运，推进城乡客运一体化。
政策表述与事项
-/
def check_03489d847355_13 : Rule := ⟨"", [.encourage], .none, "发展农村客运，推进城乡客运一体化"⟩
theorem rule_03489d847355_13 (e : Evidence) (cs : List Claim) :
    review check_03489d847355_13 e cs = .matchesText ↔ applies check_03489d847355_13 e cs :=
  matches_iff check_03489d847355_13 e cs
example : tests check_03489d847355_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十四条（节选）　鼓励机动车维修经营者实行专业化、连锁经营，促进机动车维修业合理分工和协调发展。
政策表述与事项
-/
def check_03489d847355_24 : Rule := ⟨"", [.encourage], .none, "机动车维修经营者实行专业化、连锁经营，促进机动车维修业合理分工和协调发展"⟩
theorem rule_03489d847355_24 (e : Evidence) (cs : List Claim) :
    review check_03489d847355_24 e cs = .matchesText ↔ applies check_03489d847355_24 e cs :=
  matches_iff check_03489d847355_24 e cs
example : tests check_03489d847355_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十四条（节选）　鼓励、支持和引导公民、法人和其他组织以捐赠、资助、奖励、提供商业保险、设立基金等形式，参与非物质文化遗产的保护。
政策表述与事项
-/
def check_188240b1d970_24 : Rule := ⟨"", [.encourage, .support, .guide], .none, "公民、法人和其他组织以捐赠、资助、奖励、提供商业保险、设立基金等形式，参与非物质文化遗产的保护"⟩
theorem rule_188240b1d970_24 (e : Evidence) (cs : List Claim) :
    review check_188240b1d970_24 e cs = .matchesText ↔ applies check_188240b1d970_24 e cs :=
  matches_iff check_188240b1d970_24 e cs
example : tests check_188240b1d970_24 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
