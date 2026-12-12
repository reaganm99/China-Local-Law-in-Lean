import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第九条（节选）　鼓励除直接涉及公共安全和人民生命健康的领域的产品许可事项之外的，通过联合审核、一站式办理、多证合一、以备案代替发证、告知承诺制、信息共享等方式，优化证照办理流程，为乡村民宿经营者提供便捷、规范的证照办理服务。
政策表述与事项
-/
def check_f379102c28b8_9 : Rule := ⟨"", [.encourage], .none, "除直接涉及公共安全和人民生命健康的领域的产品许可事项之外的，通过联合审核、一站式办理、多证合一、以备案代替发证、告知承诺制、信息共享等方式，优化证照办理流程，为乡村民宿经营者提供便捷、规范的证照办理服务"⟩
theorem rule_f379102c28b8_9 (e : Evidence) (cs : List Claim) :
    review check_f379102c28b8_9 e cs = .matchesText ↔ applies check_f379102c28b8_9 e cs :=
  matches_iff check_f379102c28b8_9 e cs
example : tests check_f379102c28b8_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十三条（节选）　鼓励乡村民宿经营者投保安全生产责任险、人身意外伤害险、财产险等商业保险，防范经营风险。
政策表述与事项
-/
def check_f379102c28b8_13 : Rule := ⟨"", [.encourage], .none, "乡村民宿经营者投保安全生产责任险、人身意外伤害险、财产险等商业保险，防范经营风险"⟩
theorem rule_f379102c28b8_13 (e : Evidence) (cs : List Claim) :
    review check_f379102c28b8_13 e cs = .matchesText ↔ applies check_f379102c28b8_13 e cs :=
  matches_iff check_f379102c28b8_13 e cs
example : tests check_f379102c28b8_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十六条（节选）　鼓励经营者强化科技、生态赋能乡村民宿发展，设计开发智慧乡村民宿产品，为消费者提供便捷、安全的线上预订、信息查询、支付服务。
政策表述与事项
-/
def check_f379102c28b8_16 : Rule := ⟨"", [.encourage], .none, "经营者强化科技、生态赋能乡村民宿发展，设计开发智慧乡村民宿产品，为消费者提供便捷、安全的线上预订、信息查询、支付服务"⟩
theorem rule_f379102c28b8_16 (e : Evidence) (cs : List Claim) :
    review check_f379102c28b8_16 e cs = .matchesText ↔ applies check_f379102c28b8_16 e cs :=
  matches_iff check_f379102c28b8_16 e cs
example : tests check_f379102c28b8_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十四条（节选）　鼓励有条件的园区和企业建设与产业发展相配套的公共技术实验平台、检验检测服务平台，为园区企业提供分析、测试、检验、标准、认证等全链条服务。
政策表述与资格
-/
def check_7cdc6358b6c6_14 : Rule := ⟨"", [.encourage], .qualification "有条件的", "园区和企业建设与产业发展相配套的公共技术实验平台、检验检测服务平台，为园区企业提供分析、测试、检验、标准、认证等全链条服务"⟩
theorem rule_7cdc6358b6c6_14 (e : Evidence) (cs : List Claim) :
    review check_7cdc6358b6c6_14 e cs = .matchesText ↔ applies check_7cdc6358b6c6_14 e cs :=
  matches_iff check_7cdc6358b6c6_14 e cs
example : tests check_7cdc6358b6c6_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十八条（节选）　鼓励搭建高等院校、科研院所与本市企业间的产学研用对接交流平台，帮助企业引进创新项目。
政策表述与事项
-/
def check_7cdc6358b6c6_18 : Rule := ⟨"", [.encourage], .none, "搭建高等院校、科研院所与本市企业间的产学研用对接交流平台，帮助企业引进创新项目"⟩
theorem rule_7cdc6358b6c6_18 (e : Evidence) (cs : List Claim) :
    review check_7cdc6358b6c6_18 e cs = .matchesText ↔ applies check_7cdc6358b6c6_18 e cs :=
  matches_iff check_7cdc6358b6c6_18 e cs
example : tests check_7cdc6358b6c6_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十二条（节选）　支持外贸企业提高国际竞争力，积极开展对外经济合作。
政策表述与事项
-/
def check_7cdc6358b6c6_22 : Rule := ⟨"", [.support], .none, "外贸企业提高国际竞争力，积极开展对外经济合作"⟩
theorem rule_7cdc6358b6c6_22 (e : Evidence) (cs : List Claim) :
    review check_7cdc6358b6c6_22 e cs = .matchesText ↔ applies check_7cdc6358b6c6_22 e cs :=
  matches_iff check_7cdc6358b6c6_22 e cs
example : tests check_7cdc6358b6c6_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十五条（节选）　鼓励采用传统工艺、传统技术、传统材料，保持传统建筑原有的平面布局、空间特征和建筑特色。
政策表述与事项
-/
def check_1e79e6de61e2_15 : Rule := ⟨"", [.encourage], .none, "采用传统工艺、传统技术、传统材料，保持传统建筑原有的平面布局、空间特征和建筑特色"⟩
theorem rule_1e79e6de61e2_15 (e : Evidence) (cs : List Claim) :
    review check_1e79e6de61e2_15 e cs = .matchesText ↔ applies check_1e79e6de61e2_15 e cs :=
  matches_iff check_1e79e6de61e2_15 e cs
example : tests check_1e79e6de61e2_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十九条（节选）　鼓励利用传统建筑开设村史馆、博物馆、陈列馆、工作室、公共文化空间、非物质文化遗产传习基地、传统工艺作坊、传统商铺等，展示历史文化遗产，促进优秀传统文化创造性传承、创新性利用。
政策表述与事项
-/
def check_1e79e6de61e2_19 : Rule := ⟨"", [.encourage], .none, "利用传统建筑开设村史馆、博物馆、陈列馆、工作室、公共文化空间、非物质文化遗产传习基地、传统工艺作坊、传统商铺等，展示历史文化遗产，促进优秀传统文化创造性传承、创新性利用"⟩
theorem rule_1e79e6de61e2_19 (e : Evidence) (cs : List Claim) :
    review check_1e79e6de61e2_19 e cs = .matchesText ↔ applies check_1e79e6de61e2_19 e cs :=
  matches_iff check_1e79e6de61e2_19 e cs
example : tests check_1e79e6de61e2_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十条（节选）　鼓励和支持传统村落较为集中的区域，开展集中连片保护区的整体保护和合理利用，创建传统村落集中连片保护利用示范县（市、区）。
政策表述与事项
-/
def check_1e79e6de61e2_20 : Rule := ⟨"", [.encourage, .support], .none, "传统村落较为集中的区域，开展集中连片保护区的整体保护和合理利用，创建传统村落集中连片保护利用示范县（市、区）"⟩
theorem rule_1e79e6de61e2_20 (e : Evidence) (cs : List Claim) :
    review check_1e79e6de61e2_20 e cs = .matchesText ↔ applies check_1e79e6de61e2_20 e cs :=
  matches_iff check_1e79e6de61e2_20 e cs
example : tests check_1e79e6de61e2_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十二条（节选）　鼓励村民开展传统民俗文化活动，推动传统村落非物质文化遗产活态传承、保护和开发利用。
政策表述与事项
-/
def check_1e79e6de61e2_22 : Rule := ⟨"", [.encourage], .none, "村民开展传统民俗文化活动，推动传统村落非物质文化遗产活态传承、保护和开发利用"⟩
theorem rule_1e79e6de61e2_22 (e : Evidence) (cs : List Claim) :
    review check_1e79e6de61e2_22 e cs = .matchesText ↔ applies check_1e79e6de61e2_22 e cs :=
  matches_iff check_1e79e6de61e2_22 e cs
example : tests check_1e79e6de61e2_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十条（节选）　鼓励物业服务企业提供维修、家政等便民服务，并与业主协商制定统一的价格标准，在物业管理区域内显著位置公示。
政策表述与事项
-/
def check_469875f9e9c1_20 : Rule := ⟨"", [.encourage], .none, "物业服务企业提供维修、家政等便民服务，并与业主协商制定统一的价格标准，在物业管理区域内显著位置公示"⟩
theorem rule_469875f9e9c1_20 (e : Evidence) (cs : List Claim) :
    review check_469875f9e9c1_20 e cs = .matchesText ↔ applies check_469875f9e9c1_20 e cs :=
  matches_iff check_469875f9e9c1_20 e cs
example : tests check_469875f9e9c1_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十一条（节选）　支持矿山开采企业从源头减少尾矿产生量，大力推进绿色勘查和绿色开采，有序推进绿色矿山建设。
政策表述与事项
-/
def check_2460bbe74fb5_11 : Rule := ⟨"", [.support], .none, "矿山开采企业从源头减少尾矿产生量，大力推进绿色勘查和绿色开采，有序推进绿色矿山建设"⟩
theorem rule_2460bbe74fb5_11 (e : Evidence) (cs : List Claim) :
    review check_2460bbe74fb5_11 e cs = .matchesText ↔ applies check_2460bbe74fb5_11 e cs :=
  matches_iff check_2460bbe74fb5_11 e cs
example : tests check_2460bbe74fb5_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十四条（节选）　鼓励单位和个人充分考虑资源节约、环境保护、循环利用等因素，优先购买和使用节能节水节材产品、固体废物综合利用产品和可重复使用产品。
政策表述与事项
-/
def check_2460bbe74fb5_14 : Rule := ⟨"", [.encourage], .none, "单位和个人充分考虑资源节约、环境保护、循环利用等因素，优先购买和使用节能节水节材产品、固体废物综合利用产品和可重复使用产品"⟩
theorem rule_2460bbe74fb5_14 (e : Evidence) (cs : List Claim) :
    review check_2460bbe74fb5_14 e cs = .matchesText ↔ applies check_2460bbe74fb5_14 e cs :=
  matches_iff check_2460bbe74fb5_14 e cs
example : tests check_2460bbe74fb5_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十五条（节选）　引导公众减少一次性塑料制品使用，推广应用可循环、易回收、可降解的替代产品。
政策表述与事项
-/
def check_2460bbe74fb5_15 : Rule := ⟨"", [.guide], .none, "公众减少一次性塑料制品使用，推广应用可循环、易回收、可降解的替代产品"⟩
theorem rule_2460bbe74fb5_15 (e : Evidence) (cs : List Claim) :
    review check_2460bbe74fb5_15 e cs = .matchesText ↔ applies check_2460bbe74fb5_15 e cs :=
  matches_iff check_2460bbe74fb5_15 e cs
example : tests check_2460bbe74fb5_15 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十八条（节选）　支持循环产业发展，合理布局循环利用产业园区，培育和引进相关企业。
政策表述与事项
-/
def check_2460bbe74fb5_18 : Rule := ⟨"", [.support], .none, "循环产业发展，合理布局循环利用产业园区，培育和引进相关企业"⟩
theorem rule_2460bbe74fb5_18 (e : Evidence) (cs : List Claim) :
    review check_2460bbe74fb5_18 e cs = .matchesText ↔ applies check_2460bbe74fb5_18 e cs :=
  matches_iff check_2460bbe74fb5_18 e cs
example : tests check_2460bbe74fb5_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织，以多种方式参与黄梅戏保护、传承、宣传、交流与合作。
政策表述与事项
-/
def check_73100aae5da5_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织，以多种方式参与黄梅戏保护、传承、宣传、交流与合作"⟩
theorem rule_73100aae5da5_7 (e : Evidence) (cs : List Claim) :
    review check_73100aae5da5_7 e cs = .matchesText ↔ applies check_73100aae5da5_7 e cs :=
  matches_iff check_73100aae5da5_7 e cs
example : tests check_73100aae5da5_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十一条（节选）　支持黄梅戏创作生产，挖掘整理优秀传统剧目，加强现实题材创作，提升黄梅戏原创能力。
政策表述与事项
-/
def check_73100aae5da5_11 : Rule := ⟨"", [.support], .none, "黄梅戏创作生产，挖掘整理优秀传统剧目，加强现实题材创作，提升黄梅戏原创能力"⟩
theorem rule_73100aae5da5_11 (e : Evidence) (cs : List Claim) :
    review check_73100aae5da5_11 e cs = .matchesText ↔ applies check_73100aae5da5_11 e cs :=
  matches_iff check_73100aae5da5_11 e cs
example : tests check_73100aae5da5_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十五条（节选）　鼓励通过新媒体开设、制作栏目节目，宣传推广黄梅戏作品、传播普及黄梅戏知识。
政策表述与事项
-/
def check_73100aae5da5_15 : Rule := ⟨"", [.encourage], .none, "通过新媒体开设、制作栏目节目，宣传推广黄梅戏作品、传播普及黄梅戏知识"⟩
theorem rule_73100aae5da5_15 (e : Evidence) (cs : List Claim) :
    review check_73100aae5da5_15 e cs = .matchesText ↔ applies check_73100aae5da5_15 e cs :=
  matches_iff check_73100aae5da5_15 e cs
example : tests check_73100aae5da5_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
