import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十五条（节选）　支持单位和个人利用水晶加工、经营场所开设旅游景点、销售网点，延伸水晶产业链，推进水晶产业与休闲消费、主题旅游、文化研学等产业融合发展。
政策表述与事项
-/
def check_8bf48785989b_15 : Rule := ⟨"", [.support], .none, "单位和个人利用水晶加工、经营场所开设旅游景点、销售网点，延伸水晶产业链，推进水晶产业与休闲消费、主题旅游、文化研学等产业融合发展"⟩
theorem rule_8bf48785989b_15 (e : Evidence) (cs : List Claim) :
    review check_8bf48785989b_15 e cs = .matchesText ↔ applies check_8bf48785989b_15 e cs :=
  matches_iff check_8bf48785989b_15 e cs
example : tests check_8bf48785989b_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十七条（节选）　鼓励有条件的水晶企业自建跨境电商独立站，做强自有营销渠道。
政策表述与资格
-/
def check_8bf48785989b_17 : Rule := ⟨"", [.encourage], .qualification "有条件的", "水晶企业自建跨境电商独立站，做强自有营销渠道"⟩
theorem rule_8bf48785989b_17 (e : Evidence) (cs : List Claim) :
    review check_8bf48785989b_17 e cs = .matchesText ↔ applies check_8bf48785989b_17 e cs :=
  matches_iff check_8bf48785989b_17 e cs
example : tests check_8bf48785989b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十二条（节选）　鼓励运用数字技术复原传统水晶工艺流程，开发水晶数字藏品、非遗主题摆件等产品。
政策表述与事项
-/
def check_8bf48785989b_32 : Rule := ⟨"", [.encourage], .none, "运用数字技术复原传统水晶工艺流程，开发水晶数字藏品、非遗主题摆件等产品"⟩
theorem rule_8bf48785989b_32 (e : Evidence) (cs : List Claim) :
    review check_8bf48785989b_32 e cs = .matchesText ↔ applies check_8bf48785989b_32 e cs :=
  matches_iff check_8bf48785989b_32 e cs
example : tests check_8bf48785989b_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十四条（节选）　鼓励和支持水晶文创产品研发和创意设计，加强创意设计人才和水晶生产企业的产学研联合，扶持优秀原创产品，促进西游文化等地方特色文化，以及科技、时尚等现代元素融入水晶产品。
政策表述与事项
-/
def check_8bf48785989b_34 : Rule := ⟨"", [.encourage, .support], .none, "水晶文创产品研发和创意设计，加强创意设计人才和水晶生产企业的产学研联合，扶持优秀原创产品，促进西游文化等地方特色文化，以及科技、时尚等现代元素融入水晶产品"⟩
theorem rule_8bf48785989b_34 (e : Evidence) (cs : List Claim) :
    review check_8bf48785989b_34 e cs = .matchesText ↔ applies check_8bf48785989b_34 e cs :=
  matches_iff check_8bf48785989b_34 e cs
example : tests check_8bf48785989b_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第二十条（节选）　鼓励和引导社会主体参与乡村道路两旁、沟渠库塘沿岸以及闲置空地绿化建设。
政策表述与事项
-/
def check_93087593f13e_20 : Rule := ⟨"", [.encourage, .guide], .none, "社会主体参与乡村道路两旁、沟渠库塘沿岸以及闲置空地绿化建设"⟩
theorem rule_93087593f13e_20 (e : Evidence) (cs : List Claim) :
    review check_93087593f13e_20 e cs = .matchesText ↔ applies check_93087593f13e_20 e cs :=
  matches_iff check_93087593f13e_20 e cs
example : tests check_93087593f13e_20 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十四条（节选）　鼓励在高等学校、科研机构、社会组织、企业等具有专业化服务能力的机构和单位，开展科技资源共建共享和增值服务。
政策表述与事项
-/
def check_ee3cb8939a94_14 : Rule := ⟨"", [.encourage], .none, "在高等学校、科研机构、社会组织、企业等具有专业化服务能力的机构和单位，开展科技资源共建共享和增值服务"⟩
theorem rule_ee3cb8939a94_14 (e : Evidence) (cs : List Claim) :
    review check_ee3cb8939a94_14 e cs = .matchesText ↔ applies check_ee3cb8939a94_14 e cs :=
  matches_iff check_ee3cb8939a94_14 e cs
example : tests check_ee3cb8939a94_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十五条（节选）　鼓励建设法律服务产业园，集聚优质司法和法律服务资源。
政策表述与事项
-/
def check_ee3cb8939a94_45 : Rule := ⟨"", [.encourage], .none, "建设法律服务产业园，集聚优质司法和法律服务资源"⟩
theorem rule_ee3cb8939a94_45 (e : Evidence) (cs : List Claim) :
    review check_ee3cb8939a94_45 e cs = .matchesText ↔ applies check_ee3cb8939a94_45 e cs :=
  matches_iff check_ee3cb8939a94_45 e cs
example : tests check_ee3cb8939a94_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十五条（节选）　鼓励集体经济组织、村民委员会或者村民小组利用闲置厂房、村办学校、公共设施、集体用房等，改建敬老院、老年活动中心等乡村养老服务设施。
政策表述与事项
-/
def check_fa42ff21b7f9_15 : Rule := ⟨"", [.encourage], .none, "集体经济组织、村民委员会或者村民小组利用闲置厂房、村办学校、公共设施、集体用房等，改建敬老院、老年活动中心等乡村养老服务设施"⟩
theorem rule_fa42ff21b7f9_15 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_15 e cs = .matchesText ↔ applies check_fa42ff21b7f9_15 e cs :=
  matches_iff check_fa42ff21b7f9_15 e cs
example : tests check_fa42ff21b7f9_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十六条（节选）　鼓励养老服务组织按照养老机构服务内容和标准，在失智、失能、半失能老年人家中，设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_fa42ff21b7f9_26 : Rule := ⟨"", [.encourage], .none, "养老服务组织按照养老机构服务内容和标准，在失智、失能、半失能老年人家中，设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务"⟩
theorem rule_fa42ff21b7f9_26 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_26 e cs = .matchesText ↔ applies check_fa42ff21b7f9_26 e cs :=
  matches_iff check_fa42ff21b7f9_26 e cs
example : tests check_fa42ff21b7f9_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第三十七条（节选）　鼓励农村敬老院在确保农村特困人员集中供养的前提下，面向社会开展养老服务，拓展日间照料、助餐助浴、培训指导等综合性养老服务，逐步向开放型、护理型、区域性农村养老服务中心转型。
政策表述与事项
-/
def check_fa42ff21b7f9_37 : Rule := ⟨"", [.encourage], .none, "农村敬老院在确保农村特困人员集中供养的前提下，面向社会开展养老服务，拓展日间照料、助餐助浴、培训指导等综合性养老服务，逐步向开放型、护理型、区域性农村养老服务中心转型"⟩
theorem rule_fa42ff21b7f9_37 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_37 e cs = .matchesText ↔ applies check_fa42ff21b7f9_37 e cs :=
  matches_iff check_fa42ff21b7f9_37 e cs
example : tests check_fa42ff21b7f9_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第三十八条（节选）　鼓励乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
政策表述与事项
-/
def check_fa42ff21b7f9_38 : Rule := ⟨"", [.encourage], .none, "乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_fa42ff21b7f9_38 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_38 e cs = .matchesText ↔ applies check_fa42ff21b7f9_38 e cs :=
  matches_iff check_fa42ff21b7f9_38 e cs
example : tests check_fa42ff21b7f9_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十七条（节选）　支持中医医疗和预防保健延伸到社区，为居家老年人服务。
政策表述与事项
-/
def check_fa42ff21b7f9_47 : Rule := ⟨"", [.support], .none, "中医医疗和预防保健延伸到社区，为居家老年人服务"⟩
theorem rule_fa42ff21b7f9_47 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_47 e cs = .matchesText ↔ applies check_fa42ff21b7f9_47 e cs :=
  matches_iff check_fa42ff21b7f9_47 e cs
example : tests check_fa42ff21b7f9_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十九条（节选）　鼓励和支持高等学校、职业学校、技工学校和培训机构设置老年医学、中医药养生保健、康复技术、护理、老年保健与管理、社会工作等养老服务相关专业或者培训项目，培养养老服务专业人才。
政策表述与事项
-/
def check_fa42ff21b7f9_49 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、职业学校、技工学校和培训机构设置老年医学、中医药养生保健、康复技术、护理、老年保健与管理、社会工作等养老服务相关专业或者培训项目，培养养老服务专业人才"⟩
theorem rule_fa42ff21b7f9_49 (e : Evidence) (cs : List Claim) :
    review check_fa42ff21b7f9_49 e cs = .matchesText ↔ applies check_fa42ff21b7f9_49 e cs :=
  matches_iff check_fa42ff21b7f9_49 e cs
example : tests check_fa42ff21b7f9_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第七条（节选）　鼓励农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术，实现交易溯源、计量监管、价格监测等智慧经营和管理。
政策表述与事项
-/
def check_066b49700ce5_7 : Rule := ⟨"", [.encourage], .none, "农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术，实现交易溯源、计量监管、价格监测等智慧经营和管理"⟩
theorem rule_066b49700ce5_7 (e : Evidence) (cs : List Claim) :
    review check_066b49700ce5_7 e cs = .matchesText ↔ applies check_066b49700ce5_7 e cs :=
  matches_iff check_066b49700ce5_7 e cs
example : tests check_066b49700ce5_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十条（节选）　鼓励和支持公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_f27d0c44ca15_20 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_f27d0c44ca15_20 (e : Evidence) (cs : List Claim) :
    review check_f27d0c44ca15_20 e cs = .matchesText ↔ applies check_f27d0c44ca15_20 e cs :=
  matches_iff check_f27d0c44ca15_20 e cs
example : tests check_f27d0c44ca15_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十五条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传。
政策表述与事项
-/
def check_f27d0c44ca15_25 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传"⟩
theorem rule_f27d0c44ca15_25 (e : Evidence) (cs : List Claim) :
    review check_f27d0c44ca15_25 e cs = .matchesText ↔ applies check_f27d0c44ca15_25 e cs :=
  matches_iff check_f27d0c44ca15_25 e cs
example : tests check_f27d0c44ca15_25 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第二十条（节选）　鼓励花果山、连岛、海上云台山、伊甸园、潮河湾等重点景区联合推行长周期循环使用的门票和车船票销售制度，开发度假旅游产品。
政策表述与事项
-/
def check_1f5b34e1be37_20 : Rule := ⟨"", [.encourage], .none, "花果山、连岛、海上云台山、伊甸园、潮河湾等重点景区联合推行长周期循环使用的门票和车船票销售制度，开发度假旅游产品"⟩
theorem rule_1f5b34e1be37_20 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_20 e cs = .matchesText ↔ applies check_1f5b34e1be37_20 e cs :=
  matches_iff check_1f5b34e1be37_20 e cs
example : tests check_1f5b34e1be37_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第二十三条（节选）　支持机关团体、企业事业单位、学校以及培训机构利用红色旅游景区开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观。
政策表述与事项
-/
def check_1f5b34e1be37_23 : Rule := ⟨"", [.support], .none, "机关团体、企业事业单位、学校以及培训机构利用红色旅游景区开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观"⟩
theorem rule_1f5b34e1be37_23 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_23 e cs = .matchesText ↔ applies check_1f5b34e1be37_23 e cs :=
  matches_iff check_1f5b34e1be37_23 e cs
example : tests check_1f5b34e1be37_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第二十五条（节选）　鼓励有关经营主体开发和培育具有影响力的商务会展、文化交流、体育赛事、旅游节庆活动等文化体育旅游品牌，丰富旅游产品供给。
政策表述与事项
-/
def check_1f5b34e1be37_25 : Rule := ⟨"", [.encourage], .none, "有关经营主体开发和培育具有影响力的商务会展、文化交流、体育赛事、旅游节庆活动等文化体育旅游品牌，丰富旅游产品供给"⟩
theorem rule_1f5b34e1be37_25 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_25 e cs = .matchesText ↔ applies check_1f5b34e1be37_25 e cs :=
  matches_iff check_1f5b34e1be37_25 e cs
example : tests check_1f5b34e1be37_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十二条（节选）　鼓励企业利用港口、核电、医药、石化、矿山、酿酒、酿醋等资源，发展工业观光、工业遗址展示、工业科普体验等工业旅游项目。
政策表述与事项
-/
def check_1f5b34e1be37_32 : Rule := ⟨"", [.encourage], .none, "企业利用港口、核电、医药、石化、矿山、酿酒、酿醋等资源，发展工业观光、工业遗址展示、工业科普体验等工业旅游项目"⟩
theorem rule_1f5b34e1be37_32 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_32 e cs = .matchesText ↔ applies check_1f5b34e1be37_32 e cs :=
  matches_iff check_1f5b34e1be37_32 e cs
example : tests check_1f5b34e1be37_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十三条（节选）　鼓励景区、景点、公共文化服务场馆延长夜晚开放时间，开展夜间文化旅游消费体验活动。
政策表述与事项
-/
def check_1f5b34e1be37_33 : Rule := ⟨"", [.encourage], .none, "景区、景点、公共文化服务场馆延长夜晚开放时间，开展夜间文化旅游消费体验活动"⟩
theorem rule_1f5b34e1be37_33 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_33 e cs = .matchesText ↔ applies check_1f5b34e1be37_33 e cs :=
  matches_iff check_1f5b34e1be37_33 e cs
example : tests check_1f5b34e1be37_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十条（节选）　鼓励旅游经营者建设旅游电子商务平台，开发、使用网络信息查询以及预订、支付、评价等功能，提升旅游信息化服务水平。
政策表述与事项
-/
def check_1f5b34e1be37_40 : Rule := ⟨"", [.encourage], .none, "旅游经营者建设旅游电子商务平台，开发、使用网络信息查询以及预订、支付、评价等功能，提升旅游信息化服务水平"⟩
theorem rule_1f5b34e1be37_40 (e : Evidence) (cs : List Claim) :
    review check_1f5b34e1be37_40 e cs = .matchesText ↔ applies check_1f5b34e1be37_40 e cs :=
  matches_iff check_1f5b34e1be37_40 e cs
example : tests check_1f5b34e1be37_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十四条（节选）　支持残疾人辅助器具产业发展，完善辅助器具的研发、生产、供应、评估、适配、训练、维修、回收等服务体系。
政策表述与事项
-/
def check_7040f54ed273_14 : Rule := ⟨"", [.support], .none, "残疾人辅助器具产业发展，完善辅助器具的研发、生产、供应、评估、适配、训练、维修、回收等服务体系"⟩
theorem rule_7040f54ed273_14 (e : Evidence) (cs : List Claim) :
    review check_7040f54ed273_14 e cs = .matchesText ↔ applies check_7040f54ed273_14 e cs :=
  matches_iff check_7040f54ed273_14 e cs
example : tests check_7040f54ed273_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十三条（节选）　鼓励单位和个人使用可循环利用物品，减少使用或者不使用一次性消费用品。
政策表述与事项
-/
def check_27144837d422_33 : Rule := ⟨"", [.encourage], .none, "单位和个人使用可循环利用物品，减少使用或者不使用一次性消费用品"⟩
theorem rule_27144837d422_33 (e : Evidence) (cs : List Claim) :
    review check_27144837d422_33 e cs = .matchesText ↔ applies check_27144837d422_33 e cs :=
  matches_iff check_27144837d422_33 e cs
example : tests check_27144837d422_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十一条（节选）　鼓励乘客电梯配备远程监测装置，并提供符合相关标准的数据接口。
政策表述与事项
-/
def check_27f5de6fba15_11 : Rule := ⟨"", [.encourage], .none, "乘客电梯配备远程监测装置，并提供符合相关标准的数据接口"⟩
theorem rule_27f5de6fba15_11 (e : Evidence) (cs : List Claim) :
    review check_27f5de6fba15_11 e cs = .matchesText ↔ applies check_27f5de6fba15_11 e cs :=
  matches_iff check_27f5de6fba15_11 e cs
example : tests check_27f5de6fba15_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十四条（节选）　鼓励电梯维护保养单位采用信息化技术，建立无纸化维护保养记录系统，对电梯维护保养行为和维护保养质量实施过程监控，并将维护保养记录电子档案委托第三方保存。
政策表述与事项
-/
def check_27f5de6fba15_24 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位采用信息化技术，建立无纸化维护保养记录系统，对电梯维护保养行为和维护保养质量实施过程监控，并将维护保养记录电子档案委托第三方保存"⟩
theorem rule_27f5de6fba15_24 (e : Evidence) (cs : List Claim) :
    review check_27f5de6fba15_24 e cs = .matchesText ↔ applies check_27f5de6fba15_24 e cs :=
  matches_iff check_27f5de6fba15_24 e cs
example : tests check_27f5de6fba15_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十一条（节选）　鼓励知识产权权利人依法将专利权、商标专用权、著作权、与著作权有关的权利等知识产权进行海关备案，防范和制止侵权货物进出口。
政策表述与事项
-/
def check_6a915530506b_11 : Rule := ⟨"", [.encourage], .none, "知识产权权利人依法将专利权、商标专用权、著作权、与著作权有关的权利等知识产权进行海关备案，防范和制止侵权货物进出口"⟩
theorem rule_6a915530506b_11 (e : Evidence) (cs : List Claim) :
    review check_6a915530506b_11 e cs = .matchesText ↔ applies check_6a915530506b_11 e cs :=
  matches_iff check_6a915530506b_11 e cs
example : tests check_6a915530506b_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十五条（节选）　支持仲裁机构加强知识产权仲裁专业化建设，提升知识产权纠纷仲裁能力。
政策表述与事项
-/
def check_6a915530506b_15 : Rule := ⟨"", [.support], .none, "仲裁机构加强知识产权仲裁专业化建设，提升知识产权纠纷仲裁能力"⟩
theorem rule_6a915530506b_15 (e : Evidence) (cs : List Claim) :
    review check_6a915530506b_15 e cs = .matchesText ↔ applies check_6a915530506b_15 e cs :=
  matches_iff check_6a915530506b_15 e cs
example : tests check_6a915530506b_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十二条（节选）　鼓励和支持地理标志产品集群发展，推动地理标志与特色产业、乡村振兴、历史文化传承有机融合。
政策表述与事项
-/
def check_6a915530506b_32 : Rule := ⟨"", [.encourage, .support], .none, "地理标志产品集群发展，推动地理标志与特色产业、乡村振兴、历史文化传承有机融合"⟩
theorem rule_6a915530506b_32 (e : Evidence) (cs : List Claim) :
    review check_6a915530506b_32 e cs = .matchesText ↔ applies check_6a915530506b_32 e cs :=
  matches_iff check_6a915530506b_32 e cs
example : tests check_6a915530506b_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十九条（节选）　鼓励社会资本依法设立专业化知识产权运营机构，开展知识产权收储、运营、投融资等服务，促进知识产权价值实现与资产化运用。
政策表述与事项
-/
def check_6a915530506b_39 : Rule := ⟨"", [.encourage], .none, "社会资本依法设立专业化知识产权运营机构，开展知识产权收储、运营、投融资等服务，促进知识产权价值实现与资产化运用"⟩
theorem rule_6a915530506b_39 (e : Evidence) (cs : List Claim) :
    review check_6a915530506b_39 e cs = .matchesText ↔ applies check_6a915530506b_39 e cs :=
  matches_iff check_6a915530506b_39 e cs
example : tests check_6a915530506b_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第九条（节选）　鼓励学校结合自身教学计划，组织学生就石刻保护相关知识开展学习实践活动。
政策表述与事项
-/
def check_8d82ef973d90_9 : Rule := ⟨"", [.encourage], .none, "学校结合自身教学计划，组织学生就石刻保护相关知识开展学习实践活动"⟩
theorem rule_8d82ef973d90_9 (e : Evidence) (cs : List Claim) :
    review check_8d82ef973d90_9 e cs = .matchesText ↔ applies check_8d82ef973d90_9 e cs :=
  matches_iff check_8d82ef973d90_9 e cs
example : tests check_8d82ef973d90_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十条（节选）　鼓励和支持各类市场主体以独资、合资、合作等方式，参与港口码头等经营性设施的开发、建设、运营。
政策表述与事项
-/
def check_b1fcfe8310a3_10 : Rule := ⟨"", [.encourage, .support], .none, "各类市场主体以独资、合资、合作等方式，参与港口码头等经营性设施的开发、建设、运营"⟩
theorem rule_b1fcfe8310a3_10 (e : Evidence) (cs : List Claim) :
    review check_b1fcfe8310a3_10 e cs = .matchesText ↔ applies check_b1fcfe8310a3_10 e cs :=
  matches_iff check_b1fcfe8310a3_10 e cs
example : tests check_b1fcfe8310a3_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十二条（节选）　支持石化产业基地与国内外高等院校和科研机构建立人才联合培养机制，推动产学研对接，为石化产业高质量发展培养人才。
政策表述与事项
-/
def check_b1fcfe8310a3_12 : Rule := ⟨"", [.support], .none, "石化产业基地与国内外高等院校和科研机构建立人才联合培养机制，推动产学研对接，为石化产业高质量发展培养人才"⟩
theorem rule_b1fcfe8310a3_12 (e : Evidence) (cs : List Claim) :
    review check_b1fcfe8310a3_12 e cs = .matchesText ↔ applies check_b1fcfe8310a3_12 e cs :=
  matches_iff check_b1fcfe8310a3_12 e cs
example : tests check_b1fcfe8310a3_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十四条（节选）　支持石化产业基地开展新型用地试点，推进实施工业用地标准地、定制地等土地出让方式改革。
政策表述与事项
-/
def check_b1fcfe8310a3_14 : Rule := ⟨"", [.support], .none, "石化产业基地开展新型用地试点，推进实施工业用地标准地、定制地等土地出让方式改革"⟩
theorem rule_b1fcfe8310a3_14 (e : Evidence) (cs : List Claim) :
    review check_b1fcfe8310a3_14 e cs = .matchesText ↔ applies check_b1fcfe8310a3_14 e cs :=
  matches_iff check_b1fcfe8310a3_14 e cs
example : tests check_b1fcfe8310a3_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十一条（节选）　鼓励实施废弃物资源综合利用项目，建设与石化产业基地配套的固体废弃物处理等一体化设施。
政策表述与事项
-/
def check_b1fcfe8310a3_31 : Rule := ⟨"", [.encourage], .none, "实施废弃物资源综合利用项目，建设与石化产业基地配套的固体废弃物处理等一体化设施"⟩
theorem rule_b1fcfe8310a3_31 (e : Evidence) (cs : List Claim) :
    review check_b1fcfe8310a3_31 e cs = .matchesText ↔ applies check_b1fcfe8310a3_31 e cs :=
  matches_iff check_b1fcfe8310a3_31 e cs
example : tests check_b1fcfe8310a3_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第四十一条（节选）　鼓励徐圩新区管理机构创新选人用人机制，按照规定实行聘任制、竞争上岗制、绩效考核制。
政策表述与事项
-/
def check_b1fcfe8310a3_41 : Rule := ⟨"", [.encourage], .none, "徐圩新区管理机构创新选人用人机制，按照规定实行聘任制、竞争上岗制、绩效考核制"⟩
theorem rule_b1fcfe8310a3_41 (e : Evidence) (cs : List Claim) :
    review check_b1fcfe8310a3_41 e cs = .matchesText ↔ applies check_b1fcfe8310a3_41 e cs :=
  matches_iff check_b1fcfe8310a3_41 e cs
example : tests check_b1fcfe8310a3_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
