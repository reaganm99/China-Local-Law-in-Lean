import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十九条（节选）　支持、鼓励社会力量捐资、投资建设中小学校、幼儿园，并保障其建设用地。
政策表述与事项
-/
def check_b76a7efce8a9_19 : Rule := ⟨"", [.support, .encourage], .none, "社会力量捐资、投资建设中小学校、幼儿园，并保障其建设用地"⟩
theorem rule_b76a7efce8a9_19 (e : Evidence) (cs : List Claim) :
    review check_b76a7efce8a9_19 e cs = .matchesText ↔ applies check_b76a7efce8a9_19 e cs :=
  matches_iff check_b76a7efce8a9_19 e cs
example : tests check_b76a7efce8a9_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第二十条（节选）　鼓励、支持养老服务机构和养老服务组织通过内设医疗机构或者与医疗机构签订服务协议等方式，为失智、失能和部分失能、失独等居家老年人提供上门医疗康复护理服务。
政策表述与事项
-/
def check_9f28d338bd12_20 : Rule := ⟨"", [.encourage, .support], .none, "养老服务机构和养老服务组织通过内设医疗机构或者与医疗机构签订服务协议等方式，为失智、失能和部分失能、失独等居家老年人提供上门医疗康复护理服务"⟩
theorem rule_9f28d338bd12_20 (e : Evidence) (cs : List Claim) :
    review check_9f28d338bd12_20 e cs = .matchesText ↔ applies check_9f28d338bd12_20 e cs :=
  matches_iff check_9f28d338bd12_20 e cs
example : tests check_9f28d338bd12_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第二十六条（节选）　鼓励、支持养老机构建立社会工作制度，配备专业社会工作者和心理咨询师，定期开展专业社会工作服务和心理咨询服务。
政策表述与事项
-/
def check_9f28d338bd12_26 : Rule := ⟨"", [.encourage, .support], .none, "养老机构建立社会工作制度，配备专业社会工作者和心理咨询师，定期开展专业社会工作服务和心理咨询服务"⟩
theorem rule_9f28d338bd12_26 (e : Evidence) (cs : List Claim) :
    review check_9f28d338bd12_26 e cs = .matchesText ↔ applies check_9f28d338bd12_26 e cs :=
  matches_iff check_9f28d338bd12_26 e cs
example : tests check_9f28d338bd12_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十三条（节选）　鼓励养老机构通过设立多个服务网点，或者运营管理社区养老服务设施等形式，为周围居住的老年人提供养老服务。
政策表述与事项
-/
def check_9f28d338bd12_33 : Rule := ⟨"", [.encourage], .none, "养老机构通过设立多个服务网点，或者运营管理社区养老服务设施等形式，为周围居住的老年人提供养老服务"⟩
theorem rule_9f28d338bd12_33 (e : Evidence) (cs : List Claim) :
    review check_9f28d338bd12_33 e cs = .matchesText ↔ applies check_9f28d338bd12_33 e cs :=
  matches_iff check_9f28d338bd12_33 e cs
example : tests check_9f28d338bd12_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十条（节选）　鼓励、支持利用森林、草原、沙漠等生态资源、景观资源、食药资源和文化资源建设康养基地，开展康复疗养、健康养生、旅居养老等康养服务。
政策表述与事项
-/
def check_9f28d338bd12_40 : Rule := ⟨"", [.encourage, .support], .none, "利用森林、草原、沙漠等生态资源、景观资源、食药资源和文化资源建设康养基地，开展康复疗养、健康养生、旅居养老等康养服务"⟩
theorem rule_9f28d338bd12_40 (e : Evidence) (cs : List Claim) :
    review check_9f28d338bd12_40 e cs = .matchesText ↔ applies check_9f28d338bd12_40 e cs :=
  matches_iff check_9f28d338bd12_40 e cs
example : tests check_9f28d338bd12_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十四条（节选）　鼓励集中建设堆肥场，有效处理农村牧区养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实现垃圾减量化、资源化利用。
政策表述与事项
-/
def check_1a31f5ffe9b1_34 : Rule := ⟨"", [.encourage], .none, "集中建设堆肥场，有效处理农村牧区养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实现垃圾减量化、资源化利用"⟩
theorem rule_1a31f5ffe9b1_34 (e : Evidence) (cs : List Claim) :
    review check_1a31f5ffe9b1_34 e cs = .matchesText ↔ applies check_1a31f5ffe9b1_34 e cs :=
  matches_iff check_1a31f5ffe9b1_34 e cs
example : tests check_1a31f5ffe9b1_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十四条（节选）　鼓励天然气开发单位集气站采用放空火炬气回收再利用工艺，减少碳排放。
政策表述与事项
-/
def check_f22cbfba19cb_14 : Rule := ⟨"", [.encourage], .none, "天然气开发单位集气站采用放空火炬气回收再利用工艺，减少碳排放"⟩
theorem rule_f22cbfba19cb_14 (e : Evidence) (cs : List Claim) :
    review check_f22cbfba19cb_14 e cs = .matchesText ↔ applies check_f22cbfba19cb_14 e cs :=
  matches_iff check_f22cbfba19cb_14 e cs
example : tests check_f22cbfba19cb_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十三条（节选）　鼓励和支持单位、个人按照防沙治沙规划，合理开发利用库布其沙漠毛乌素沙地资源。
政策表述与事项
-/
def check_d1405020d9d6_23 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人按照防沙治沙规划，合理开发利用库布其沙漠毛乌素沙地资源"⟩
theorem rule_d1405020d9d6_23 (e : Evidence) (cs : List Claim) :
    review check_d1405020d9d6_23 e cs = .matchesText ↔ applies check_d1405020d9d6_23 e cs :=
  matches_iff check_d1405020d9d6_23 e cs
example : tests check_d1405020d9d6_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十四条（节选）　鼓励通过人工嫁接等技术改良林木品种，提升林木质量与综合效能。
政策表述与事项
-/
def check_d1405020d9d6_24 : Rule := ⟨"", [.encourage], .none, "通过人工嫁接等技术改良林木品种，提升林木质量与综合效能"⟩
theorem rule_d1405020d9d6_24 (e : Evidence) (cs : List Claim) :
    review check_d1405020d9d6_24 e cs = .matchesText ↔ applies check_d1405020d9d6_24 e cs :=
  matches_iff check_d1405020d9d6_24 e cs
example : tests check_d1405020d9d6_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十六条（节选）　鼓励和引导市场主体投资碳汇造林，积极融入全国碳交易市场，参与全国碳排放权、国家核证自愿减排量交易，开发体现碳汇价值的生态产品。
政策表述与事项
-/
def check_d1405020d9d6_26 : Rule := ⟨"", [.encourage, .guide], .none, "市场主体投资碳汇造林，积极融入全国碳交易市场，参与全国碳排放权、国家核证自愿减排量交易，开发体现碳汇价值的生态产品"⟩
theorem rule_d1405020d9d6_26 (e : Evidence) (cs : List Claim) :
    review check_d1405020d9d6_26 e cs = .matchesText ↔ applies check_d1405020d9d6_26 e cs :=
  matches_iff check_d1405020d9d6_26 e cs
example : tests check_d1405020d9d6_26 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十七条（节选）　鼓励和引导农牧民参与沙漠沙地治理项目，将项目实施与生态保护、生态惠民、产业培育等有机结合，建立健全农牧民利益联结机制。
政策表述与事项
-/
def check_d1405020d9d6_27 : Rule := ⟨"", [.encourage, .guide], .none, "农牧民参与沙漠沙地治理项目，将项目实施与生态保护、生态惠民、产业培育等有机结合，建立健全农牧民利益联结机制"⟩
theorem rule_d1405020d9d6_27 (e : Evidence) (cs : List Claim) :
    review check_d1405020d9d6_27 e cs = .matchesText ↔ applies check_d1405020d9d6_27 e cs :=
  matches_iff check_d1405020d9d6_27 e cs
example : tests check_d1405020d9d6_27 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十条（节选）　倡导助人为乐，在他人出现困难时提供力所能及的帮助。
政策表述与事项
-/
def check_23258f84f155_20 : Rule := ⟨"", [.advocate], .none, "助人为乐，在他人出现困难时提供力所能及的帮助"⟩
theorem rule_23258f84f155_20 (e : Evidence) (cs : List Claim) :
    review check_23258f84f155_20 e cs = .matchesText ↔ applies check_23258f84f155_20 e cs :=
  matches_iff check_23258f84f155_20 e cs
example : tests check_23258f84f155_20 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十三条（节选）　倡导全社会关爱空巢老人、失智老人、留守儿童、失独家庭、残疾人等社会群体。
政策表述与事项
-/
def check_23258f84f155_23 : Rule := ⟨"", [.advocate], .none, "全社会关爱空巢老人、失智老人、留守儿童、失独家庭、残疾人等社会群体"⟩
theorem rule_23258f84f155_23 (e : Evidence) (cs : List Claim) :
    review check_23258f84f155_23 e cs = .matchesText ↔ applies check_23258f84f155_23 e cs :=
  matches_iff check_23258f84f155_23 e cs
example : tests check_23258f84f155_23 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十五条（节选）　倡导全民阅读、全民健身、绿色出行、绿色消费、健康生活。
政策表述与事项
-/
def check_23258f84f155_25 : Rule := ⟨"", [.advocate], .none, "全民阅读、全民健身、绿色出行、绿色消费、健康生活"⟩
theorem rule_23258f84f155_25 (e : Evidence) (cs : List Claim) :
    review check_23258f84f155_25 e cs = .matchesText ↔ applies check_23258f84f155_25 e cs :=
  matches_iff check_23258f84f155_25 e cs
example : tests check_23258f84f155_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第七条（节选）　鼓励新闻媒体、智能网联汽车相关企业和社会组织开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好环境。
政策表述与事项
-/
def check_f34818534d4b_7 : Rule := ⟨"", [.encourage], .none, "新闻媒体、智能网联汽车相关企业和社会组织开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好环境"⟩
theorem rule_f34818534d4b_7 (e : Evidence) (cs : List Claim) :
    review check_f34818534d4b_7 e cs = .matchesText ↔ applies check_f34818534d4b_7 e cs :=
  matches_iff check_f34818534d4b_7 e cs
example : tests check_f34818534d4b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十二条（节选）　鼓励智能网联汽车产业链各类参与主体建立数据开发利用合作机制，开发数据服务产品，提供市场化、社会化的应用和服务。
政策表述与事项
-/
def check_f34818534d4b_12 : Rule := ⟨"", [.encourage], .none, "智能网联汽车产业链各类参与主体建立数据开发利用合作机制，开发数据服务产品，提供市场化、社会化的应用和服务"⟩
theorem rule_f34818534d4b_12 (e : Evidence) (cs : List Claim) :
    review check_f34818534d4b_12 e cs = .matchesText ↔ applies check_f34818534d4b_12 e cs :=
  matches_iff check_f34818534d4b_12 e cs
example : tests check_f34818534d4b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十五条（节选）　鼓励智能网联汽车企业与新能源发电企业开展绿电交易，提升绿电消费比例，推动产业绿色低碳发展。
政策表述与事项
-/
def check_f34818534d4b_15 : Rule := ⟨"", [.encourage], .none, "智能网联汽车企业与新能源发电企业开展绿电交易，提升绿电消费比例，推动产业绿色低碳发展"⟩
theorem rule_f34818534d4b_15 (e : Evidence) (cs : List Claim) :
    review check_f34818534d4b_15 e cs = .matchesText ↔ applies check_f34818534d4b_15 e cs :=
  matches_iff check_f34818534d4b_15 e cs
example : tests check_f34818534d4b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十二条（节选）　支持智能网联重型载货汽车企业利用全市大宗物流场景和路侧数据资源，建设智能网联重型载货汽车大模型，提高智能网联重型载货汽车安全性、运输效率和场景适配性。
政策表述与事项
-/
def check_f34818534d4b_22 : Rule := ⟨"", [.support], .none, "智能网联重型载货汽车企业利用全市大宗物流场景和路侧数据资源，建设智能网联重型载货汽车大模型，提高智能网联重型载货汽车安全性、运输效率和场景适配性"⟩
theorem rule_f34818534d4b_22 (e : Evidence) (cs : List Claim) :
    review check_f34818534d4b_22 e cs = .matchesText ↔ applies check_f34818534d4b_22 e cs :=
  matches_iff check_f34818534d4b_22 e cs
example : tests check_f34818534d4b_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十条（节选）　鼓励和支持各类产业园区建设标准厂房，为民营经济组织提供生产经营场地。
政策表述与事项
-/
def check_031a5ec38e46_10 : Rule := ⟨"", [.encourage, .support], .none, "各类产业园区建设标准厂房，为民营经济组织提供生产经营场地"⟩
theorem rule_031a5ec38e46_10 (e : Evidence) (cs : List Claim) :
    review check_031a5ec38e46_10 e cs = .matchesText ↔ applies check_031a5ec38e46_10 e cs :=
  matches_iff check_031a5ec38e46_10 e cs
example : tests check_031a5ec38e46_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十一条（节选）　鼓励和支持民营经济组织建立研发机构，加大对新技术、新产品、新工艺的投入力度，参与重大科技项目攻关，提升科技创新能力和核心竞争力。
政策表述与事项
-/
def check_031a5ec38e46_11 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织建立研发机构，加大对新技术、新产品、新工艺的投入力度，参与重大科技项目攻关，提升科技创新能力和核心竞争力"⟩
theorem rule_031a5ec38e46_11 (e : Evidence) (cs : List Claim) :
    review check_031a5ec38e46_11 e cs = .matchesText ↔ applies check_031a5ec38e46_11 e cs :=
  matches_iff check_031a5ec38e46_11 e cs
example : tests check_031a5ec38e46_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十八条（节选）　鼓励和支持用水单位与节水服务组织以合同形式，开展节水咨询、检测、评估、认证、融资、改造、运营等服务。
政策表述与事项
-/
def check_50b22565abb8_48 : Rule := ⟨"", [.encourage, .support], .none, "用水单位与节水服务组织以合同形式，开展节水咨询、检测、评估、认证、融资、改造、运营等服务"⟩
theorem rule_50b22565abb8_48 (e : Evidence) (cs : List Claim) :
    review check_50b22565abb8_48 e cs = .matchesText ↔ applies check_50b22565abb8_48 e cs :=
  matches_iff check_50b22565abb8_48 e cs
example : tests check_50b22565abb8_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第九条（节选）　鼓励电梯使用管理单位和维护保养单位建立电梯远程监测系统，对电梯运行情况实施远程监测，提高故障预警、事故防范和应急救援能力。
政策表述与事项
-/
def check_7071c553e9c2_9 : Rule := ⟨"", [.encourage], .none, "电梯使用管理单位和维护保养单位建立电梯远程监测系统，对电梯运行情况实施远程监测，提高故障预警、事故防范和应急救援能力"⟩
theorem rule_7071c553e9c2_9 (e : Evidence) (cs : List Claim) :
    review check_7071c553e9c2_9 e cs = .matchesText ↔ applies check_7071c553e9c2_9 e cs :=
  matches_iff check_7071c553e9c2_9 e cs
example : tests check_7071c553e9c2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十四条（节选）　鼓励和引导阿尔巴斯绒山羊生产经营者投保养殖商业保险，建立养殖业保险和病死羊无害化处理联动机制，提高养殖风险防控能力。
政策表述与事项
-/
def check_64b1d751ff19_24 : Rule := ⟨"", [.encourage, .guide], .none, "阿尔巴斯绒山羊生产经营者投保养殖商业保险，建立养殖业保险和病死羊无害化处理联动机制，提高养殖风险防控能力"⟩
theorem rule_64b1d751ff19_24 (e : Evidence) (cs : List Claim) :
    review check_64b1d751ff19_24 e cs = .matchesText ↔ applies check_64b1d751ff19_24 e cs :=
  matches_iff check_64b1d751ff19_24 e cs
example : tests check_64b1d751ff19_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十六条（节选）　鼓励阿尔巴斯绒山羊生产经营者依法成立商会、协会等行业组织，加强行业自律管理，维护行业公平竞争，开展对外交流合作，提供信息咨询服务。
政策表述与事项
-/
def check_64b1d751ff19_26 : Rule := ⟨"", [.encourage], .none, "阿尔巴斯绒山羊生产经营者依法成立商会、协会等行业组织，加强行业自律管理，维护行业公平竞争，开展对外交流合作，提供信息咨询服务"⟩
theorem rule_64b1d751ff19_26 (e : Evidence) (cs : List Claim) :
    review check_64b1d751ff19_26 e cs = .matchesText ↔ applies check_64b1d751ff19_26 e cs :=
  matches_iff check_64b1d751ff19_26 e cs
example : tests check_64b1d751ff19_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十七条（节选）　鼓励各类组织和个人挖掘阿尔巴斯绒山羊历史文化价值，开展学术研讨、文艺创作、各类竞赛等活动，开发优秀、健康、文明的阿尔巴斯绒山羊民俗和饮食文化，促进优质阿尔巴斯绒山羊推广。
政策表述与事项
-/
def check_64b1d751ff19_27 : Rule := ⟨"", [.encourage], .none, "各类组织和个人挖掘阿尔巴斯绒山羊历史文化价值，开展学术研讨、文艺创作、各类竞赛等活动，开发优秀、健康、文明的阿尔巴斯绒山羊民俗和饮食文化，促进优质阿尔巴斯绒山羊推广"⟩
theorem rule_64b1d751ff19_27 (e : Evidence) (cs : List Claim) :
    review check_64b1d751ff19_27 e cs = .matchesText ↔ applies check_64b1d751ff19_27 e cs :=
  matches_iff check_64b1d751ff19_27 e cs
example : tests check_64b1d751ff19_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
