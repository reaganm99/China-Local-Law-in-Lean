import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十四条（节选）　支持自贸试验区按照国际通行船用液化天然气供受规则，开展国际航行船舶液化天然气加注业务。
政策表述与事项
-/
def check_908c937e56f6_24 : Rule := ⟨"", [.support], .none, "自贸试验区按照国际通行船用液化天然气供受规则，开展国际航行船舶液化天然气加注业务"⟩
theorem rule_908c937e56f6_24 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_24 e cs = .matchesText ↔ applies check_908c937e56f6_24 e cs :=
  matches_iff check_908c937e56f6_24 e cs
example : tests check_908c937e56f6_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十七条（节选）　支持企业加快重点市场海外仓布局，完善全球服务网络，建立自主运输销售渠道。
政策表述与事项
-/
def check_908c937e56f6_37 : Rule := ⟨"", [.support], .none, "企业加快重点市场海外仓布局，完善全球服务网络，建立自主运输销售渠道"⟩
theorem rule_908c937e56f6_37 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_37 e cs = .matchesText ↔ applies check_908c937e56f6_37 e cs :=
  matches_iff check_908c937e56f6_37 e cs
example : tests check_908c937e56f6_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十九条（节选）　支持自贸试验区建立高度开放的国际运输管理体系，形成具有国际竞争力的航运发展运作模式，建设全球智能物流枢纽。
政策表述与事项
-/
def check_908c937e56f6_39 : Rule := ⟨"", [.support], .none, "自贸试验区建立高度开放的国际运输管理体系，形成具有国际竞争力的航运发展运作模式，建设全球智能物流枢纽"⟩
theorem rule_908c937e56f6_39 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_39 e cs = .matchesText ↔ applies check_908c937e56f6_39 e cs :=
  matches_iff check_908c937e56f6_39 e cs
example : tests check_908c937e56f6_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十一条（节选）　支持自贸试验区开展国际中转、集拼、分拨业务，设立国际转口集拼中转业务仓库，建设国际中转集拼中心。
政策表述与事项
-/
def check_908c937e56f6_41 : Rule := ⟨"", [.support], .none, "自贸试验区开展国际中转、集拼、分拨业务，设立国际转口集拼中转业务仓库，建设国际中转集拼中心"⟩
theorem rule_908c937e56f6_41 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_41 e cs = .matchesText ↔ applies check_908c937e56f6_41 e cs :=
  matches_iff check_908c937e56f6_41 e cs
example : tests check_908c937e56f6_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十五条（节选）　支持杭州萧山国际机场、宁波栎社国际机场扩大航权安排，开展航空货邮国际中转业务。
政策表述与事项
-/
def check_908c937e56f6_45 : Rule := ⟨"", [.support], .none, "杭州萧山国际机场、宁波栎社国际机场扩大航权安排，开展航空货邮国际中转业务"⟩
theorem rule_908c937e56f6_45 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_45 e cs = .matchesText ↔ applies check_908c937e56f6_45 e cs :=
  matches_iff check_908c937e56f6_45 e cs
example : tests check_908c937e56f6_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十六条（节选）　支持快递物流企业在《区域全面经济伙伴关系协定》确定的区域市场和中亚、欧洲、北美等重点地区组建境外分拨体系，开展快递物流服务。
政策表述与事项
-/
def check_908c937e56f6_46 : Rule := ⟨"", [.support], .none, "快递物流企业在《区域全面经济伙伴关系协定》确定的区域市场和中亚、欧洲、北美等重点地区组建境外分拨体系，开展快递物流服务"⟩
theorem rule_908c937e56f6_46 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_46 e cs = .matchesText ↔ applies check_908c937e56f6_46 e cs :=
  matches_iff check_908c937e56f6_46 e cs
example : tests check_908c937e56f6_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十九条（节选）　支持自贸试验区与杭州城西科技创新大走廊、宁波甬江科技创新大走廊、浙中科技创新大走廊等开展协作，推动数字产业联动发展。
政策表述与事项
-/
def check_908c937e56f6_49 : Rule := ⟨"", [.support], .none, "自贸试验区与杭州城西科技创新大走廊、宁波甬江科技创新大走廊、浙中科技创新大走廊等开展协作，推动数字产业联动发展"⟩
theorem rule_908c937e56f6_49 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_49 e cs = .matchesText ↔ applies check_908c937e56f6_49 e cs :=
  matches_iff check_908c937e56f6_49 e cs
example : tests check_908c937e56f6_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十条（节选）　支持自贸试验区发展新一代信息技术、生命健康、新材料、智能制造装备等高端产业，推进先进制造业集聚、产业链协同、供应链高效。
政策表述与事项
-/
def check_908c937e56f6_50 : Rule := ⟨"", [.support], .none, "自贸试验区发展新一代信息技术、生命健康、新材料、智能制造装备等高端产业，推进先进制造业集聚、产业链协同、供应链高效"⟩
theorem rule_908c937e56f6_50 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_50 e cs = .matchesText ↔ applies check_908c937e56f6_50 e cs :=
  matches_iff check_908c937e56f6_50 e cs
example : tests check_908c937e56f6_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十六条（节选）　鼓励金融机构根据国家有关规定，在自贸试验区开展金融产品、业务、服务和风险管理等方面创新。
政策表述与事项
-/
def check_908c937e56f6_56 : Rule := ⟨"", [.encourage], .none, "金融机构根据国家有关规定，在自贸试验区开展金融产品、业务、服务和风险管理等方面创新"⟩
theorem rule_908c937e56f6_56 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_56 e cs = .matchesText ↔ applies check_908c937e56f6_56 e cs :=
  matches_iff check_908c937e56f6_56 e cs
example : tests check_908c937e56f6_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十八条（节选）　支持自贸试验区发展与油气等大宗商品贸易相关的总部经济，放宽跨国公司外汇资金集中运营管理业务准入条件。
政策表述与事项
-/
def check_908c937e56f6_58 : Rule := ⟨"", [.support], .none, "自贸试验区发展与油气等大宗商品贸易相关的总部经济，放宽跨国公司外汇资金集中运营管理业务准入条件"⟩
theorem rule_908c937e56f6_58 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_58 e cs = .matchesText ↔ applies check_908c937e56f6_58 e cs :=
  matches_iff check_908c937e56f6_58 e cs
example : tests check_908c937e56f6_58 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十九条（节选）　鼓励自贸试验区内企业通过应收账款融资服务平台对应收账款进行确认，开展应收账款、订单、仓单等质押融资业务。
政策表述与事项
-/
def check_908c937e56f6_59 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业通过应收账款融资服务平台对应收账款进行确认，开展应收账款、订单、仓单等质押融资业务"⟩
theorem rule_908c937e56f6_59 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_59 e cs = .matchesText ↔ applies check_908c937e56f6_59 e cs :=
  matches_iff check_908c937e56f6_59 e cs
example : tests check_908c937e56f6_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十条（节选）　支持在自贸试验区内设立服务石油行业、数字经济、先进制造业的专营保险公司或者分支机构，设立为保险业发展提供配套服务的保险经纪、保险代理、保险公估等保险专业中介机构。
政策表述与事项
-/
def check_908c937e56f6_60 : Rule := ⟨"", [.support], .none, "在自贸试验区内设立服务石油行业、数字经济、先进制造业的专营保险公司或者分支机构，设立为保险业发展提供配套服务的保险经纪、保险代理、保险公估等保险专业中介机构"⟩
theorem rule_908c937e56f6_60 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_60 e cs = .matchesText ↔ applies check_908c937e56f6_60 e cs :=
  matches_iff check_908c937e56f6_60 e cs
example : tests check_908c937e56f6_60 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十三条（节选）　支持自贸试验区创新人才工作体制机制，构建具有国际竞争力的人才制度体系，通过合作办学、共建人才实习实训基地等方式加强人才培养，加大吸引高层次、高技能创业创新人才力度。
政策表述与事项
-/
def check_908c937e56f6_63 : Rule := ⟨"", [.support], .none, "自贸试验区创新人才工作体制机制，构建具有国际竞争力的人才制度体系，通过合作办学、共建人才实习实训基地等方式加强人才培养，加大吸引高层次、高技能创业创新人才力度"⟩
theorem rule_908c937e56f6_63 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_63 e cs = .matchesText ↔ applies check_908c937e56f6_63 e cs :=
  matches_iff check_908c937e56f6_63 e cs
example : tests check_908c937e56f6_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十四条（节选）　鼓励自贸试验区在数据交互、业务互通、监管互认、服务共享等方面加强国际合作，推动制定和实施数据资源权益、数据产品交易、数据跨境流动分类监管、数据跨境安全等方面的标准和规则，推进数据交易中心建设。
政策表述与事项
-/
def check_908c937e56f6_64 : Rule := ⟨"", [.encourage], .none, "自贸试验区在数据交互、业务互通、监管互认、服务共享等方面加强国际合作，推动制定和实施数据资源权益、数据产品交易、数据跨境流动分类监管、数据跨境安全等方面的标准和规则，推进数据交易中心建设"⟩
theorem rule_908c937e56f6_64 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_64 e cs = .matchesText ↔ applies check_908c937e56f6_64 e cs :=
  matches_iff check_908c937e56f6_64 e cs
example : tests check_908c937e56f6_64 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十七条（节选）　支持自贸试验区建设低碳试点先行区，在绿色低碳发展、生态环境治理、国际合作等方面开展制度创新。
政策表述与事项
-/
def check_908c937e56f6_67 : Rule := ⟨"", [.support], .none, "自贸试验区建设低碳试点先行区，在绿色低碳发展、生态环境治理、国际合作等方面开展制度创新"⟩
theorem rule_908c937e56f6_67 (e : Evidence) (cs : List Claim) :
    review check_908c937e56f6_67 e cs = .matchesText ↔ applies check_908c937e56f6_67 e cs :=
  matches_iff check_908c937e56f6_67 e cs
example : tests check_908c937e56f6_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第四条（节选）　鼓励和支持义乌试验区在国际贸易重要领域和关键环节先行先试，探索改革创新。
政策表述与事项
-/
def check_f257573178d3_4 : Rule := ⟨"", [.encourage, .support], .none, "义乌试验区在国际贸易重要领域和关键环节先行先试，探索改革创新"⟩
theorem rule_f257573178d3_4 (e : Evidence) (cs : List Claim) :
    review check_f257573178d3_4 e cs = .matchesText ↔ applies check_f257573178d3_4 e cs :=
  matches_iff check_f257573178d3_4 e cs
example : tests check_f257573178d3_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十五条（节选）　支持义乌试验区建设综合保税区，探索新型区港联动开放模式。
政策表述与事项
-/
def check_f257573178d3_15 : Rule := ⟨"", [.support], .none, "义乌试验区建设综合保税区，探索新型区港联动开放模式"⟩
theorem rule_f257573178d3_15 (e : Evidence) (cs : List Claim) :
    review check_f257573178d3_15 e cs = .matchesText ↔ applies check_f257573178d3_15 e cs :=
  matches_iff check_f257573178d3_15 e cs
example : tests check_f257573178d3_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十六条（节选）　支持义乌试验区开展市场采购进口贸易机制创新，实行海关税款担保、汇总征税，探索寄售代销贸易方式和清单管理制度。
政策表述与事项
-/
def check_f257573178d3_16 : Rule := ⟨"", [.support], .none, "义乌试验区开展市场采购进口贸易机制创新，实行海关税款担保、汇总征税，探索寄售代销贸易方式和清单管理制度"⟩
theorem rule_f257573178d3_16 (e : Evidence) (cs : List Claim) :
    review check_f257573178d3_16 e cs = .matchesText ↔ applies check_f257573178d3_16 e cs :=
  matches_iff check_f257573178d3_16 e cs
example : tests check_f257573178d3_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十二条（节选）　支持义乌试验区稳步推进资本项目可兑换、人民币跨境使用等金融改革创新，探索建立与义乌试验区相适应的本外币账户管理体系，促进跨境贸易、投资融资结算便利化。
政策表述与事项
-/
def check_f257573178d3_22 : Rule := ⟨"", [.support], .none, "义乌试验区稳步推进资本项目可兑换、人民币跨境使用等金融改革创新，探索建立与义乌试验区相适应的本外币账户管理体系，促进跨境贸易、投资融资结算便利化"⟩
theorem rule_f257573178d3_22 (e : Evidence) (cs : List Claim) :
    review check_f257573178d3_22 e cs = .matchesText ↔ applies check_f257573178d3_22 e cs :=
  matches_iff check_f257573178d3_22 e cs
example : tests check_f257573178d3_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十八条（节选）　鼓励拥有相关专利技术的单位和个人进行专利交叉许可，组建专利联盟，促进专利资源的共享和保护。
政策表述与事项
-/
def check_22d3c53fcb99_18 : Rule := ⟨"", [.encourage], .none, "拥有相关专利技术的单位和个人进行专利交叉许可，组建专利联盟，促进专利资源的共享和保护"⟩
theorem rule_22d3c53fcb99_18 (e : Evidence) (cs : List Claim) :
    review check_22d3c53fcb99_18 e cs = .matchesText ↔ applies check_22d3c53fcb99_18 e cs :=
  matches_iff check_22d3c53fcb99_18 e cs
example : tests check_22d3c53fcb99_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第三十四条（节选）　鼓励社会力量以优势中医医疗机构和中医医疗团队为依托，兴办连锁经营的名医堂，发挥名老中医专家和中医学术传承人的作用。
政策表述与事项
-/
def check_baf7d672ccde_34 : Rule := ⟨"", [.encourage], .none, "社会力量以优势中医医疗机构和中医医疗团队为依托，兴办连锁经营的名医堂，发挥名老中医专家和中医学术传承人的作用"⟩
theorem rule_baf7d672ccde_34 (e : Evidence) (cs : List Claim) :
    review check_baf7d672ccde_34 e cs = .matchesText ↔ applies check_baf7d672ccde_34 e cs :=
  matches_iff check_baf7d672ccde_34 e cs
example : tests check_baf7d672ccde_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第十八条（节选）　鼓励农村集体经济组织及其成员通过自营、出租或者租金入股等方式，盘活利用闲置住宅，发展民宿、农家乐、乡村电子商务等乡村产业。
政策表述与事项
-/
def check_5ed8b659626d_18 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员通过自营、出租或者租金入股等方式，盘活利用闲置住宅，发展民宿、农家乐、乡村电子商务等乡村产业"⟩
theorem rule_5ed8b659626d_18 (e : Evidence) (cs : List Claim) :
    review check_5ed8b659626d_18 e cs = .matchesText ↔ applies check_5ed8b659626d_18 e cs :=
  matches_iff check_5ed8b659626d_18 e cs
example : tests check_5ed8b659626d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十四条（节选）　鼓励社会资本设立专业投资机构，开展创业投资。
政策表述与事项
-/
def check_11feac31dc92_34 : Rule := ⟨"", [.encourage], .none, "社会资本设立专业投资机构，开展创业投资"⟩
theorem rule_11feac31dc92_34 (e : Evidence) (cs : List Claim) :
    review check_11feac31dc92_34 e cs = .matchesText ↔ applies check_11feac31dc92_34 e cs :=
  matches_iff check_11feac31dc92_34 e cs
example : tests check_11feac31dc92_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十九条（节选）　鼓励产业园区、行业协会、商会等组织加强与金融机构和地方金融组织的沟通合作，依法共享中小微企业经营信息与信用信息。
政策表述与事项
-/
def check_11feac31dc92_39 : Rule := ⟨"", [.encourage], .none, "产业园区、行业协会、商会等组织加强与金融机构和地方金融组织的沟通合作，依法共享中小微企业经营信息与信用信息"⟩
theorem rule_11feac31dc92_39 (e : Evidence) (cs : List Claim) :
    review check_11feac31dc92_39 e cs = .matchesText ↔ applies check_11feac31dc92_39 e cs :=
  matches_iff check_11feac31dc92_39 e cs
example : tests check_11feac31dc92_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十一条（节选）　鼓励企业合理有效利用外资和国外先进的技术、设备、管理经验，实施科技成果转化。
政策表述与事项
-/
def check_5ba7229fe39b_11 : Rule := ⟨"", [.encourage], .none, "企业合理有效利用外资和国外先进的技术、设备、管理经验，实施科技成果转化"⟩
theorem rule_5ba7229fe39b_11 (e : Evidence) (cs : List Claim) :
    review check_5ba7229fe39b_11 e cs = .matchesText ↔ applies check_5ba7229fe39b_11 e cs :=
  matches_iff check_5ba7229fe39b_11 e cs
example : tests check_5ba7229fe39b_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十四条（节选）　支持企业通过股权交易、发行股票和债券等直接融资方式，为科技成果转化项目进行融资。
政策表述与事项
-/
def check_5ba7229fe39b_24 : Rule := ⟨"", [.support], .none, "企业通过股权交易、发行股票和债券等直接融资方式，为科技成果转化项目进行融资"⟩
theorem rule_5ba7229fe39b_24 (e : Evidence) (cs : List Claim) :
    review check_5ba7229fe39b_24 e cs = .matchesText ↔ applies check_5ba7229fe39b_24 e cs :=
  matches_iff check_5ba7229fe39b_24 e cs
example : tests check_5ba7229fe39b_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第十条（节选）　鼓励银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理。
政策表述与事项
-/
def check_37a56fd84efd_10 : Rule := ⟨"", [.encourage], .none, "银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理"⟩
theorem rule_37a56fd84efd_10 (e : Evidence) (cs : List Claim) :
    review check_37a56fd84efd_10 e cs = .matchesText ↔ applies check_37a56fd84efd_10 e cs :=
  matches_iff check_37a56fd84efd_10 e cs
example : tests check_37a56fd84efd_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六条（节选）　支持示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范。
政策表述与事项
-/
def check_e6b96dfa6709_6 : Rule := ⟨"", [.support], .none, "示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范"⟩
theorem rule_e6b96dfa6709_6 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_6 e cs = .matchesText ↔ applies check_e6b96dfa6709_6 e cs :=
  matches_iff check_e6b96dfa6709_6 e cs
example : tests check_e6b96dfa6709_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第七条（节选）　鼓励企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制。
政策表述与事项
-/
def check_e6b96dfa6709_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制"⟩
theorem rule_e6b96dfa6709_7 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_7 e cs = .matchesText ↔ applies check_e6b96dfa6709_7 e cs :=
  matches_iff check_e6b96dfa6709_7 e cs
example : tests check_e6b96dfa6709_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十五条（节选）　支持示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用。
政策表述与事项
-/
def check_e6b96dfa6709_15 : Rule := ⟨"", [.support], .none, "示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用"⟩
theorem rule_e6b96dfa6709_15 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_15 e cs = .matchesText ↔ applies check_e6b96dfa6709_15 e cs :=
  matches_iff check_e6b96dfa6709_15 e cs
example : tests check_e6b96dfa6709_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十三条（节选）　支持示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化的前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展。
政策表述与事项
-/
def check_e6b96dfa6709_23 : Rule := ⟨"", [.support], .none, "示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化的前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展"⟩
theorem rule_e6b96dfa6709_23 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_23 e cs = .matchesText ↔ applies check_e6b96dfa6709_23 e cs :=
  matches_iff check_e6b96dfa6709_23 e cs
example : tests check_e6b96dfa6709_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十八条（节选）　支持示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复。
政策表述与事项
-/
def check_e6b96dfa6709_28 : Rule := ⟨"", [.support], .none, "示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复"⟩
theorem rule_e6b96dfa6709_28 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_28 e cs = .matchesText ↔ applies check_e6b96dfa6709_28 e cs :=
  matches_iff check_e6b96dfa6709_28 e cs
example : tests check_e6b96dfa6709_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十九条（节选）　支持在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平。
政策表述与事项
-/
def check_e6b96dfa6709_29 : Rule := ⟨"", [.support], .none, "在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平"⟩
theorem rule_e6b96dfa6709_29 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_29 e cs = .matchesText ↔ applies check_e6b96dfa6709_29 e cs :=
  matches_iff check_e6b96dfa6709_29 e cs
example : tests check_e6b96dfa6709_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十条（节选）　支持在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新。
政策表述与事项
-/
def check_e6b96dfa6709_30 : Rule := ⟨"", [.support], .none, "在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新"⟩
theorem rule_e6b96dfa6709_30 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_30 e cs = .matchesText ↔ applies check_e6b96dfa6709_30 e cs :=
  matches_iff check_e6b96dfa6709_30 e cs
example : tests check_e6b96dfa6709_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十一条（节选）　支持示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快建设长三角绿色认证先行区。
政策表述与事项
-/
def check_e6b96dfa6709_31 : Rule := ⟨"", [.support], .none, "示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快建设长三角绿色认证先行区"⟩
theorem rule_e6b96dfa6709_31 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_31 e cs = .matchesText ↔ applies check_e6b96dfa6709_31 e cs :=
  matches_iff check_e6b96dfa6709_31 e cs
example : tests check_e6b96dfa6709_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十二条（节选）　支持示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范；
政策表述与事项
-/
def check_e6b96dfa6709_32 : Rule := ⟨"", [.support], .none, "示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范"⟩
theorem rule_e6b96dfa6709_32 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_32 e cs = .matchesText ↔ applies check_e6b96dfa6709_32 e cs :=
  matches_iff check_e6b96dfa6709_32 e cs
example : tests check_e6b96dfa6709_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十四条（节选）　支持示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村。
政策表述与事项
-/
def check_e6b96dfa6709_34 : Rule := ⟨"", [.support], .none, "示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村"⟩
theorem rule_e6b96dfa6709_34 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_34 e cs = .matchesText ↔ applies check_e6b96dfa6709_34 e cs :=
  matches_iff check_e6b96dfa6709_34 e cs
example : tests check_e6b96dfa6709_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十五条（节选）　支持示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展。
政策表述与事项
-/
def check_e6b96dfa6709_35 : Rule := ⟨"", [.support], .none, "示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展"⟩
theorem rule_e6b96dfa6709_35 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_35 e cs = .matchesText ↔ applies check_e6b96dfa6709_35 e cs :=
  matches_iff check_e6b96dfa6709_35 e cs
example : tests check_e6b96dfa6709_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十七条（节选）　支持高等学校、研究开发机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合；
政策表述与事项
-/
def check_e6b96dfa6709_37 : Rule := ⟨"", [.support], .none, "高等学校、研究开发机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合"⟩
theorem rule_e6b96dfa6709_37 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_37 e cs = .matchesText ↔ applies check_e6b96dfa6709_37 e cs :=
  matches_iff check_e6b96dfa6709_37 e cs
example : tests check_e6b96dfa6709_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十八条（节选）　支持示范区科技创新载体建设，加大知识创新型总部培育和基地建设；
政策表述与事项
-/
def check_e6b96dfa6709_38 : Rule := ⟨"", [.support], .none, "示范区科技创新载体建设，加大知识创新型总部培育和基地建设"⟩
theorem rule_e6b96dfa6709_38 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_38 e cs = .matchesText ↔ applies check_e6b96dfa6709_38 e cs :=
  matches_iff check_e6b96dfa6709_38 e cs
example : tests check_e6b96dfa6709_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十二条（节选）　支持在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审。
政策表述与事项
-/
def check_e6b96dfa6709_42 : Rule := ⟨"", [.support], .none, "在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审"⟩
theorem rule_e6b96dfa6709_42 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_42 e cs = .matchesText ↔ applies check_e6b96dfa6709_42 e cs :=
  matches_iff check_e6b96dfa6709_42 e cs
example : tests check_e6b96dfa6709_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十三条（节选）　支持示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新。
政策表述与事项
-/
def check_e6b96dfa6709_43 : Rule := ⟨"", [.support], .none, "示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新"⟩
theorem rule_e6b96dfa6709_43 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_43 e cs = .matchesText ↔ applies check_e6b96dfa6709_43 e cs :=
  matches_iff check_e6b96dfa6709_43 e cs
example : tests check_e6b96dfa6709_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十四条（节选）　支持示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖－黄浦江、嘉兴－吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地。
政策表述与事项
-/
def check_e6b96dfa6709_44 : Rule := ⟨"", [.support], .none, "示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖－黄浦江、嘉兴－吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地"⟩
theorem rule_e6b96dfa6709_44 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_44 e cs = .matchesText ↔ applies check_e6b96dfa6709_44 e cs :=
  matches_iff check_e6b96dfa6709_44 e cs
example : tests check_e6b96dfa6709_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十五条（节选）　鼓励、支持单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化。
政策表述与事项
-/
def check_e6b96dfa6709_45 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化"⟩
theorem rule_e6b96dfa6709_45 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_45 e cs = .matchesText ↔ applies check_e6b96dfa6709_45 e cs :=
  matches_iff check_e6b96dfa6709_45 e cs
example : tests check_e6b96dfa6709_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十六条（节选）　支持在示范区开展江南水乡文化相关文艺作品和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌。
政策表述与事项
-/
def check_e6b96dfa6709_46 : Rule := ⟨"", [.support], .none, "在示范区开展江南水乡文化相关文艺作品和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌"⟩
theorem rule_e6b96dfa6709_46 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_46 e cs = .matchesText ↔ applies check_e6b96dfa6709_46 e cs :=
  matches_iff check_e6b96dfa6709_46 e cs
example : tests check_e6b96dfa6709_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十七条（节选）　支持示范区拓展民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区。
政策表述与事项
-/
def check_e6b96dfa6709_47 : Rule := ⟨"", [.support], .none, "示范区拓展民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区"⟩
theorem rule_e6b96dfa6709_47 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_47 e cs = .matchesText ↔ applies check_e6b96dfa6709_47 e cs :=
  matches_iff check_e6b96dfa6709_47 e cs
example : tests check_e6b96dfa6709_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十八条（节选）　支持示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率。
政策表述与事项
-/
def check_e6b96dfa6709_48 : Rule := ⟨"", [.support], .none, "示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率"⟩
theorem rule_e6b96dfa6709_48 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_48 e cs = .matchesText ↔ applies check_e6b96dfa6709_48 e cs :=
  matches_iff check_e6b96dfa6709_48 e cs
example : tests check_e6b96dfa6709_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十九条（节选）　支持示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库。
政策表述与事项
-/
def check_e6b96dfa6709_49 : Rule := ⟨"", [.support], .none, "示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库"⟩
theorem rule_e6b96dfa6709_49 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_49 e cs = .matchesText ↔ applies check_e6b96dfa6709_49 e cs :=
  matches_iff check_e6b96dfa6709_49 e cs
example : tests check_e6b96dfa6709_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十条（节选）　支持在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办服务事项统一，推行医保电子凭证一码通。
政策表述与事项
-/
def check_e6b96dfa6709_50 : Rule := ⟨"", [.support], .none, "在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办服务事项统一，推行医保电子凭证一码通"⟩
theorem rule_e6b96dfa6709_50 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_50 e cs = .matchesText ↔ applies check_e6b96dfa6709_50 e cs :=
  matches_iff check_e6b96dfa6709_50 e cs
example : tests check_e6b96dfa6709_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十一条（节选）　支持在示范区加强养老服务合作，建设康养基地，推动实现养老服务补贴和长期护理保险异地结算，为异地养老提供便利。
政策表述与事项
-/
def check_e6b96dfa6709_51 : Rule := ⟨"", [.support], .none, "在示范区加强养老服务合作，建设康养基地，推动实现养老服务补贴和长期护理保险异地结算，为异地养老提供便利"⟩
theorem rule_e6b96dfa6709_51 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_51 e cs = .matchesText ↔ applies check_e6b96dfa6709_51 e cs :=
  matches_iff check_e6b96dfa6709_51 e cs
example : tests check_e6b96dfa6709_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十二条（节选）　支持在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实行同城化服务。
政策表述与事项
-/
def check_e6b96dfa6709_52 : Rule := ⟨"", [.support], .none, "在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实行同城化服务"⟩
theorem rule_e6b96dfa6709_52 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_52 e cs = .matchesText ↔ applies check_e6b96dfa6709_52 e cs :=
  matches_iff check_e6b96dfa6709_52 e cs
example : tests check_e6b96dfa6709_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十三条（节选）　支持在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享；
政策表述与事项
-/
def check_e6b96dfa6709_53 : Rule := ⟨"", [.support], .none, "在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享"⟩
theorem rule_e6b96dfa6709_53 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_53 e cs = .matchesText ↔ applies check_e6b96dfa6709_53 e cs :=
  matches_iff check_e6b96dfa6709_53 e cs
example : tests check_e6b96dfa6709_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十五条（节选）　支持示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制。
政策表述与事项
-/
def check_e6b96dfa6709_55 : Rule := ⟨"", [.support], .none, "示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制"⟩
theorem rule_e6b96dfa6709_55 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_55 e cs = .matchesText ↔ applies check_e6b96dfa6709_55 e cs :=
  matches_iff check_e6b96dfa6709_55 e cs
example : tests check_e6b96dfa6709_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十六条（节选）　支持示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用。
政策表述与事项
-/
def check_e6b96dfa6709_56 : Rule := ⟨"", [.support], .none, "示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用"⟩
theorem rule_e6b96dfa6709_56 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_56 e cs = .matchesText ↔ applies check_e6b96dfa6709_56 e cs :=
  matches_iff check_e6b96dfa6709_56 e cs
example : tests check_e6b96dfa6709_56 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十七条（节选）　支持本省行政机关与上海市、江苏省有关行政机关在示范区加强行政执法协同，建立健全跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作。
政策表述与事项
-/
def check_e6b96dfa6709_57 : Rule := ⟨"", [.support], .none, "本省行政机关与上海市、江苏省有关行政机关在示范区加强行政执法协同，建立健全跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作"⟩
theorem rule_e6b96dfa6709_57 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_57 e cs = .matchesText ↔ applies check_e6b96dfa6709_57 e cs :=
  matches_iff check_e6b96dfa6709_57 e cs
example : tests check_e6b96dfa6709_57 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十二条（节选）　支持在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、审判交流、信息共享等方面加强协作，协同开展社区矫正等工作。
政策表述与事项
-/
def check_e6b96dfa6709_62 : Rule := ⟨"", [.support], .none, "在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、审判交流、信息共享等方面加强协作，协同开展社区矫正等工作"⟩
theorem rule_e6b96dfa6709_62 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_62 e cs = .matchesText ↔ applies check_e6b96dfa6709_62 e cs :=
  matches_iff check_e6b96dfa6709_62 e cs
example : tests check_e6b96dfa6709_62 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十三条（节选）　支持在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求。
政策表述与事项
-/
def check_e6b96dfa6709_63 : Rule := ⟨"", [.support], .none, "在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求"⟩
theorem rule_e6b96dfa6709_63 (e : Evidence) (cs : List Claim) :
    review check_e6b96dfa6709_63 e cs = .matchesText ↔ applies check_e6b96dfa6709_63 e cs :=
  matches_iff check_e6b96dfa6709_63 e cs
example : tests check_e6b96dfa6709_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第七条（节选）　鼓励各单位建立信用管理和教育制度，组织签署入职信用承诺书，开展信用知识培训和诚信创建活动，培育单位信用文化。
政策表述与事项
-/
def check_9254a041d75b_7 : Rule := ⟨"", [.encourage], .none, "各单位建立信用管理和教育制度，组织签署入职信用承诺书，开展信用知识培训和诚信创建活动，培育单位信用文化"⟩
theorem rule_9254a041d75b_7 (e : Evidence) (cs : List Claim) :
    review check_9254a041d75b_7 e cs = .matchesText ↔ applies check_9254a041d75b_7 e cs :=
  matches_iff check_9254a041d75b_7 e cs
example : tests check_9254a041d75b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十四条（节选）　鼓励和引导仲裁机构完善内部治理机制，优化仲裁程序，推进在线仲裁服务，优质高效解决当事人合同纠纷和其他财产权益纠纷。
政策表述与事项
-/
def check_27f7e175cdb4_24 : Rule := ⟨"", [.encourage, .guide], .none, "仲裁机构完善内部治理机制，优化仲裁程序，推进在线仲裁服务，优质高效解决当事人合同纠纷和其他财产权益纠纷"⟩
theorem rule_27f7e175cdb4_24 (e : Evidence) (cs : List Claim) :
    review check_27f7e175cdb4_24 e cs = .matchesText ↔ applies check_27f7e175cdb4_24 e cs :=
  matches_iff check_27f7e175cdb4_24 e cs
example : tests check_27f7e175cdb4_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十四条（节选）　鼓励在路基外侧设置骑行道、游步道等设施，推进美丽乡村建设。
政策表述与事项
-/
def check_d18ec3078464_14 : Rule := ⟨"", [.encourage], .none, "在路基外侧设置骑行道、游步道等设施，推进美丽乡村建设"⟩
theorem rule_d18ec3078464_14 (e : Evidence) (cs : List Claim) :
    review check_d18ec3078464_14 e cs = .matchesText ↔ applies check_d18ec3078464_14 e cs :=
  matches_iff check_d18ec3078464_14 e cs
example : tests check_d18ec3078464_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二十七条（节选）　鼓励在土地承包经营权确权登记颁证的基础上，采用土地承包经营权入股的方式，发展土地股份合作，实行适度规模经营。
政策表述与事项
-/
def check_5d5bd3105c82_27 : Rule := ⟨"", [.encourage], .none, "在土地承包经营权确权登记颁证的基础上，采用土地承包经营权入股的方式，发展土地股份合作，实行适度规模经营"⟩
theorem rule_5d5bd3105c82_27 (e : Evidence) (cs : List Claim) :
    review check_5d5bd3105c82_27 e cs = .matchesText ↔ applies check_5d5bd3105c82_27 e cs :=
  matches_iff check_5d5bd3105c82_27 e cs
example : tests check_5d5bd3105c82_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第四条（节选）　鼓励华侨发挥融通中外、联系广泛的优势，参与和服务国家发展战略，在对外开放、合作交流和民间友好往来中，发挥桥梁和纽带作用。
政策表述与事项
-/
def check_eeb3a9097f59_4 : Rule := ⟨"", [.encourage], .none, "华侨发挥融通中外、联系广泛的优势，参与和服务国家发展战略，在对外开放、合作交流和民间友好往来中，发挥桥梁和纽带作用"⟩
theorem rule_eeb3a9097f59_4 (e : Evidence) (cs : List Claim) :
    review check_eeb3a9097f59_4 e cs = .matchesText ↔ applies check_eeb3a9097f59_4 e cs :=
  matches_iff check_eeb3a9097f59_4 e cs
example : tests check_eeb3a9097f59_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十三条（节选）　鼓励和引导华侨在信息、环保、健康、旅游、时尚、金融、高端装备制造和文化等领域创新创业。
政策表述与事项
-/
def check_eeb3a9097f59_13 : Rule := ⟨"", [.encourage, .guide], .none, "华侨在信息、环保、健康、旅游、时尚、金融、高端装备制造和文化等领域创新创业"⟩
theorem rule_eeb3a9097f59_13 (e : Evidence) (cs : List Claim) :
    review check_eeb3a9097f59_13 e cs = .matchesText ↔ applies check_eeb3a9097f59_13 e cs :=
  matches_iff check_eeb3a9097f59_13 e cs
example : tests check_eeb3a9097f59_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十条（节选）　鼓励运用数字化技术，为县、乡两级人民代表大会代表的选举工作提供便利。
政策表述与事项
-/
def check_9ec180083ac7_10 : Rule := ⟨"", [.encourage], .none, "运用数字化技术，为县、乡两级人民代表大会代表的选举工作提供便利"⟩
theorem rule_9ec180083ac7_10 (e : Evidence) (cs : List Claim) :
    review check_9ec180083ac7_10 e cs = .matchesText ↔ applies check_9ec180083ac7_10 e cs :=
  matches_iff check_9ec180083ac7_10 e cs
example : tests check_9ec180083ac7_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第七条（节选）　鼓励和引导台湾同胞投资者在现代农业、生产性服务业和信息、环境保护、健康、旅游、时尚、金融、高端装备制造、文化、养老产业等领域投资创业。
政策表述与事项
-/
def check_68e78f9bb642_7 : Rule := ⟨"", [.encourage, .guide], .none, "台湾同胞投资者在现代农业、生产性服务业和信息、环境保护、健康、旅游、时尚、金融、高端装备制造、文化、养老产业等领域投资创业"⟩
theorem rule_68e78f9bb642_7 (e : Evidence) (cs : List Claim) :
    review check_68e78f9bb642_7 e cs = .matchesText ↔ applies check_68e78f9bb642_7 e cs :=
  matches_iff check_68e78f9bb642_7 e cs
example : tests check_68e78f9bb642_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第八条（节选）　鼓励台湾高层次人才及其创新创业团队带技术、成果、项目来本省投资创业，对符合国家和省规定条件的高层次人才，按照有关规定给予相应工作条件和生活待遇。
政策表述与事项
-/
def check_68e78f9bb642_8 : Rule := ⟨"", [.encourage], .none, "台湾高层次人才及其创新创业团队带技术、成果、项目来本省投资创业，对符合国家和省规定条件的高层次人才，按照有关规定给予相应工作条件和生活待遇"⟩
theorem rule_68e78f9bb642_8 (e : Evidence) (cs : List Claim) :
    review check_68e78f9bb642_8 e cs = .matchesText ↔ applies check_68e78f9bb642_8 e cs :=
  matches_iff check_68e78f9bb642_8 e cs
example : tests check_68e78f9bb642_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第九条（节选）　支持符合条件的台湾同胞投资项目纳入省重大产业项目库，并按照规定给予新增建设用地计划指标奖励；
政策表述与资格
-/
def check_68e78f9bb642_9 : Rule := ⟨"", [.support], .qualification "符合条件的", "台湾同胞投资项目纳入省重大产业项目库，并按照规定给予新增建设用地计划指标奖励"⟩
theorem rule_68e78f9bb642_9 (e : Evidence) (cs : List Claim) :
    review check_68e78f9bb642_9 e cs = .matchesText ↔ applies check_68e78f9bb642_9 e cs :=
  matches_iff check_68e78f9bb642_9 e cs
example : tests check_68e78f9bb642_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十三条（节选）　支持台湾同胞投资企业按照国家和省有关规定参与政府投资的重大工程建设，并给予相关优惠政策。
政策表述与事项
-/
def check_68e78f9bb642_13 : Rule := ⟨"", [.support], .none, "台湾同胞投资企业按照国家和省有关规定参与政府投资的重大工程建设，并给予相关优惠政策"⟩
theorem rule_68e78f9bb642_13 (e : Evidence) (cs : List Claim) :
    review check_68e78f9bb642_13 e cs = .matchesText ↔ applies check_68e78f9bb642_13 e cs :=
  matches_iff check_68e78f9bb642_13 e cs
example : tests check_68e78f9bb642_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十四条（节选）　支持台湾同胞投资企业在本省设立区域总部，并按照有关规定在企业资金管理、出入境、人才引进等方面给予便利。
政策表述与事项
-/
def check_68e78f9bb642_14 : Rule := ⟨"", [.support], .none, "台湾同胞投资企业在本省设立区域总部，并按照有关规定在企业资金管理、出入境、人才引进等方面给予便利"⟩
theorem rule_68e78f9bb642_14 (e : Evidence) (cs : List Claim) :
    review check_68e78f9bb642_14 e cs = .matchesText ↔ applies check_68e78f9bb642_14 e cs :=
  matches_iff check_68e78f9bb642_14 e cs
example : tests check_68e78f9bb642_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十九条（节选）　鼓励和支持高等学校、社会科学研究机构加强与国内外研究力量合作，围绕经济社会发展重大问题和学术理论前沿开展学术交流。
政策表述与事项
-/
def check_847150fa57fb_19 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、社会科学研究机构加强与国内外研究力量合作，围绕经济社会发展重大问题和学术理论前沿开展学术交流"⟩
theorem rule_847150fa57fb_19 (e : Evidence) (cs : List Claim) :
    review check_847150fa57fb_19 e cs = .matchesText ↔ applies check_847150fa57fb_19 e cs :=
  matches_iff check_847150fa57fb_19 e cs
example : tests check_847150fa57fb_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十一条（节选）　鼓励进城落户的农村村民，依法自愿有偿退出宅基地。
政策表述与事项
-/
def check_e17812b3f9ad_61 : Rule := ⟨"", [.encourage], .none, "进城落户的农村村民，依法自愿有偿退出宅基地"⟩
theorem rule_e17812b3f9ad_61 (e : Evidence) (cs : List Claim) :
    review check_e17812b3f9ad_61 e cs = .matchesText ↔ applies check_e17812b3f9ad_61 e cs :=
  matches_iff check_e17812b3f9ad_61 e cs
example : tests check_e17812b3f9ad_61 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十八条（节选）　支持云计算、大数据、人工智能、区块链等新兴科技在金融服务和金融监督管理领域的运用，推动金融科技产品、服务和商业模式的合规创新，建立健全与创新相适应的监督管理制度和新型金融风险防控机制。
政策表述与事项
-/
def check_2aa226d2ee0f_38 : Rule := ⟨"", [.support], .none, "云计算、大数据、人工智能、区块链等新兴科技在金融服务和金融监督管理领域的运用，推动金融科技产品、服务和商业模式的合规创新，建立健全与创新相适应的监督管理制度和新型金融风险防控机制"⟩
theorem rule_2aa226d2ee0f_38 (e : Evidence) (cs : List Claim) :
    review check_2aa226d2ee0f_38 e cs = .matchesText ↔ applies check_2aa226d2ee0f_38 e cs :=
  matches_iff check_2aa226d2ee0f_38 e cs
example : tests check_2aa226d2ee0f_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第四十一条（节选）　鼓励地方金融组织依法建立行业自律组织，实行自律管理。
政策表述与事项
-/
def check_2aa226d2ee0f_41 : Rule := ⟨"", [.encourage], .none, "地方金融组织依法建立行业自律组织，实行自律管理"⟩
theorem rule_2aa226d2ee0f_41 (e : Evidence) (cs : List Claim) :
    review check_2aa226d2ee0f_41 e cs = .matchesText ↔ applies check_2aa226d2ee0f_41 e cs :=
  matches_iff check_2aa226d2ee0f_41 e cs
example : tests check_2aa226d2ee0f_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十五条（节选）　鼓励有条件的城市设立城市公共环境艺术交流中心、创作基地，开展多种艺术交流活动，加强城市公共环境艺术创作人才培育。
政策表述与资格
-/
def check_13650b78b3d6_25 : Rule := ⟨"", [.encourage], .qualification "有条件的", "城市设立城市公共环境艺术交流中心、创作基地，开展多种艺术交流活动，加强城市公共环境艺术创作人才培育"⟩
theorem rule_13650b78b3d6_25 (e : Evidence) (cs : List Claim) :
    review check_13650b78b3d6_25 e cs = .matchesText ↔ applies check_13650b78b3d6_25 e cs :=
  matches_iff check_13650b78b3d6_25 e cs
example : tests check_13650b78b3d6_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十九条（节选）　鼓励、支持钢铁、水泥、生活垃圾焚烧等重点行业和燃煤锅炉实施全流程超低排放改造，减少大气污染物的排放。
政策表述与事项
-/
def check_54f0da2e9810_29 : Rule := ⟨"", [.encourage, .support], .none, "钢铁、水泥、生活垃圾焚烧等重点行业和燃煤锅炉实施全流程超低排放改造，减少大气污染物的排放"⟩
theorem rule_54f0da2e9810_29 (e : Evidence) (cs : List Claim) :
    review check_54f0da2e9810_29 e cs = .matchesText ↔ applies check_54f0da2e9810_29 e cs :=
  matches_iff check_54f0da2e9810_29 e cs
example : tests check_54f0da2e9810_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十三条（节选）　鼓励依托沿线的名人故居、会馆商号、传统村落、工业遗址、考古遗址等，开展大运河遗产的展示和宣传。
政策表述与事项
-/
def check_eba578d8fae2_23 : Rule := ⟨"", [.encourage], .none, "依托沿线的名人故居、会馆商号、传统村落、工业遗址、考古遗址等，开展大运河遗产的展示和宣传"⟩
theorem rule_eba578d8fae2_23 (e : Evidence) (cs : List Claim) :
    review check_eba578d8fae2_23 e cs = .matchesText ↔ applies check_eba578d8fae2_23 e cs :=
  matches_iff check_eba578d8fae2_23 e cs
example : tests check_eba578d8fae2_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十七条（节选）　鼓励依托历史街区、码头古渡等景观，开发诗画江南游、古越风情游、丝绸文化游等特色旅游，推广传承戏曲、书法、茶叶、丝绸、青瓷、湖笔、黄酒等特色文化。
政策表述与事项
-/
def check_eba578d8fae2_27 : Rule := ⟨"", [.encourage], .none, "依托历史街区、码头古渡等景观，开发诗画江南游、古越风情游、丝绸文化游等特色旅游，推广传承戏曲、书法、茶叶、丝绸、青瓷、湖笔、黄酒等特色文化"⟩
theorem rule_eba578d8fae2_27 (e : Evidence) (cs : List Claim) :
    review check_eba578d8fae2_27 e cs = .matchesText ↔ applies check_eba578d8fae2_27 e cs :=
  matches_iff check_eba578d8fae2_27 e cs
example : tests check_eba578d8fae2_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十三条（节选）　支持在新经济组织、新社会组织、新就业群体等新兴领域中根据从业女性数量、结构分布、行业特点等因素，单独或者联合建立妇女组织。
政策表述与事项
-/
def check_a5c2b52a8d2a_13 : Rule := ⟨"", [.support], .none, "在新经济组织、新社会组织、新就业群体等新兴领域中根据从业女性数量、结构分布、行业特点等因素，单独或者联合建立妇女组织"⟩
theorem rule_a5c2b52a8d2a_13 (e : Evidence) (cs : List Claim) :
    review check_a5c2b52a8d2a_13 e cs = .matchesText ↔ applies check_a5c2b52a8d2a_13 e cs :=
  matches_iff check_a5c2b52a8d2a_13 e cs
example : tests check_a5c2b52a8d2a_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十三条（节选）　鼓励幼儿园因地制宜，就地取材，自制符合安全、卫生、环境保护要求的玩具、教具。
政策表述与事项
-/
def check_0c1cdcfae74b_33 : Rule := ⟨"", [.encourage], .none, "幼儿园因地制宜，就地取材，自制符合安全、卫生、环境保护要求的玩具、教具"⟩
theorem rule_0c1cdcfae74b_33 (e : Evidence) (cs : List Claim) :
    review check_0c1cdcfae74b_33 e cs = .matchesText ↔ applies check_0c1cdcfae74b_33 e cs :=
  matches_iff check_0c1cdcfae74b_33 e cs
example : tests check_0c1cdcfae74b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十六条（节选）　鼓励机关、学校、企业事业单位、社会团体和其他组织的体育设施向社会开放，提高体育设施的利用率。
政策表述与事项
-/
def check_f0cabe18ee21_16 : Rule := ⟨"", [.encourage], .none, "机关、学校、企业事业单位、社会团体和其他组织的体育设施向社会开放，提高体育设施的利用率"⟩
theorem rule_f0cabe18ee21_16 (e : Evidence) (cs : List Claim) :
    review check_f0cabe18ee21_16 e cs = .matchesText ↔ applies check_f0cabe18ee21_16 e cs :=
  matches_iff check_f0cabe18ee21_16 e cs
example : tests check_f0cabe18ee21_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第五条（节选）　鼓励和支持引进先进的农业技术，促进国内外农业技术的交流与合作。
政策表述与事项
-/
def check_f05d2daff2d5_5 : Rule := ⟨"", [.encourage, .support], .none, "引进先进的农业技术，促进国内外农业技术的交流与合作"⟩
theorem rule_f05d2daff2d5_5 (e : Evidence) (cs : List Claim) :
    review check_f05d2daff2d5_5 e cs = .matchesText ↔ applies check_f05d2daff2d5_5 e cs :=
  matches_iff check_f05d2daff2d5_5 e cs
example : tests check_f05d2daff2d5_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第三十一条（节选）　鼓励企业事业单位和其他组织为慈善活动提供场所和其他便利条件，并减免相关费用。
政策表述与事项
-/
def check_1d33ab4920b9_31 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他组织为慈善活动提供场所和其他便利条件，并减免相关费用"⟩
theorem rule_1d33ab4920b9_31 (e : Evidence) (cs : List Claim) :
    review check_1d33ab4920b9_31 e cs = .matchesText ↔ applies check_1d33ab4920b9_31 e cs :=
  matches_iff check_1d33ab4920b9_31 e cs
example : tests check_1d33ab4920b9_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二十三条（节选）　鼓励用能单位采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、分布式能源、余热余压利用、洁净煤以及先进的用能监测和控制等技术。
政策表述与事项
-/
def check_c8c53797ea94_23 : Rule := ⟨"", [.encourage], .none, "用能单位采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、分布式能源、余热余压利用、洁净煤以及先进的用能监测和控制等技术"⟩
theorem rule_c8c53797ea94_23 (e : Evidence) (cs : List Claim) :
    review check_c8c53797ea94_23 e cs = .matchesText ↔ applies check_c8c53797ea94_23 e cs :=
  matches_iff check_c8c53797ea94_23 e cs
example : tests check_c8c53797ea94_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第四十条（节选）　鼓励金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务。
政策表述与事项
-/
def check_c8c53797ea94_40 : Rule := ⟨"", [.encourage], .none, "金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务"⟩
theorem rule_c8c53797ea94_40 (e : Evidence) (cs : List Claim) :
    review check_c8c53797ea94_40 e cs = .matchesText ↔ applies check_c8c53797ea94_40 e cs :=
  matches_iff check_c8c53797ea94_40 e cs
example : tests check_c8c53797ea94_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十八条（节选）　鼓励有关部门和单位根据平安建设要求，结合本行业、本系统的实际情况，组织开展有特色的平安建设活动。
政策表述与事项
-/
def check_444d655d7443_48 : Rule := ⟨"", [.encourage], .none, "有关部门和单位根据平安建设要求，结合本行业、本系统的实际情况，组织开展有特色的平安建设活动"⟩
theorem rule_444d655d7443_48 (e : Evidence) (cs : List Claim) :
    review check_444d655d7443_48 e cs = .matchesText ↔ applies check_444d655d7443_48 e cs :=
  matches_iff check_444d655d7443_48 e cs
example : tests check_444d655d7443_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十六条（节选）　支持具备条件的开发区管理机构创新选人用人机制，探索建立与岗位职责、工作业绩、实际贡献挂钩的薪酬制度。
政策表述与资格
-/
def check_5c1378a6bab0_16 : Rule := ⟨"", [.support], .qualification "具备条件的", "开发区管理机构创新选人用人机制，探索建立与岗位职责、工作业绩、实际贡献挂钩的薪酬制度"⟩
theorem rule_5c1378a6bab0_16 (e : Evidence) (cs : List Claim) :
    review check_5c1378a6bab0_16 e cs = .matchesText ↔ applies check_5c1378a6bab0_16 e cs :=
  matches_iff check_5c1378a6bab0_16 e cs
example : tests check_5c1378a6bab0_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第二十四条（节选）　支持开发区内企业有序布局海外生产流通设施，开展产业链、供应链国际合作。
政策表述与事项
-/
def check_5c1378a6bab0_24 : Rule := ⟨"", [.support], .none, "开发区内企业有序布局海外生产流通设施，开展产业链、供应链国际合作"⟩
theorem rule_5c1378a6bab0_24 (e : Evidence) (cs : List Claim) :
    review check_5c1378a6bab0_24 e cs = .matchesText ↔ applies check_5c1378a6bab0_24 e cs :=
  matches_iff check_5c1378a6bab0_24 e cs
example : tests check_5c1378a6bab0_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第十条（节选）　鼓励快递经营企业在社区、住宅小区、村庄设置智能快递柜，提供快递末端服务。
政策表述与事项
-/
def check_8621638f3179_10 : Rule := ⟨"", [.encourage], .none, "快递经营企业在社区、住宅小区、村庄设置智能快递柜，提供快递末端服务"⟩
theorem rule_8621638f3179_10 (e : Evidence) (cs : List Claim) :
    review check_8621638f3179_10 e cs = .matchesText ↔ applies check_8621638f3179_10 e cs :=
  matches_iff check_8621638f3179_10 e cs
example : tests check_8621638f3179_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十五条（节选）　鼓励快递经营企业使用新能源或者清洁能源车辆，推广应用节水、节能等新技术设备，降低资源消耗。
政策表述与事项
-/
def check_8621638f3179_25 : Rule := ⟨"", [.encourage], .none, "快递经营企业使用新能源或者清洁能源车辆，推广应用节水、节能等新技术设备，降低资源消耗"⟩
theorem rule_8621638f3179_25 (e : Evidence) (cs : List Claim) :
    review check_8621638f3179_25 e cs = .matchesText ↔ applies check_8621638f3179_25 e cs :=
  matches_iff check_8621638f3179_25 e cs
example : tests check_8621638f3179_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第八条（节选）　鼓励技术经纪人依法开展业务活动，并依法保护技术经纪人的合法权益。
政策表述与事项
-/
def check_ab5d506e1e08_8 : Rule := ⟨"", [.encourage], .none, "技术经纪人依法开展业务活动，并依法保护技术经纪人的合法权益"⟩
theorem rule_ab5d506e1e08_8 (e : Evidence) (cs : List Claim) :
    review check_ab5d506e1e08_8 e cs = .matchesText ↔ applies check_ab5d506e1e08_8 e cs :=
  matches_iff check_ab5d506e1e08_8 e cs
example : tests check_ab5d506e1e08_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第九条（节选）　鼓励相关部门通过社会保障卡加载更多业务应用功能，逐步扩大应用领域。
政策表述与事项
-/
def check_5b730631ccdc_9 : Rule := ⟨"", [.encourage], .none, "相关部门通过社会保障卡加载更多业务应用功能，逐步扩大应用领域"⟩
theorem rule_5b730631ccdc_9 (e : Evidence) (cs : List Claim) :
    review check_5b730631ccdc_9 e cs = .matchesText ↔ applies check_5b730631ccdc_9 e cs :=
  matches_iff check_5b730631ccdc_9 e cs
example : tests check_5b730631ccdc_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十五条（节选）　鼓励社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务。
政策表述与事项
-/
def check_5b730631ccdc_15 : Rule := ⟨"", [.encourage], .none, "社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务"⟩
theorem rule_5b730631ccdc_15 (e : Evidence) (cs : List Claim) :
    review check_5b730631ccdc_15 e cs = .matchesText ↔ applies check_5b730631ccdc_15 e cs :=
  matches_iff check_5b730631ccdc_15 e cs
example : tests check_5b730631ccdc_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十六条（节选）　鼓励各地根据本地实际，积极开展长三角一卡通服务管理探索创新。
政策表述与事项
-/
def check_5b730631ccdc_16 : Rule := ⟨"", [.encourage], .none, "各地根据本地实际，积极开展长三角一卡通服务管理探索创新"⟩
theorem rule_5b730631ccdc_16 (e : Evidence) (cs : List Claim) :
    review check_5b730631ccdc_16 e cs = .matchesText ↔ applies check_5b730631ccdc_16 e cs :=
  matches_iff check_5b730631ccdc_16 e cs
example : tests check_5b730631ccdc_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第十七条（节选）　鼓励发展高科技旅游项目，推动人工智能、云计算、区块链等技术在旅游领域应用，研究开发旅游智能工具和设施设备，推广交互式、沉浸式等数字化旅游产品。
政策表述与事项
-/
def check_41aaf2065c3f_17 : Rule := ⟨"", [.encourage], .none, "发展高科技旅游项目，推动人工智能、云计算、区块链等技术在旅游领域应用，研究开发旅游智能工具和设施设备，推广交互式、沉浸式等数字化旅游产品"⟩
theorem rule_41aaf2065c3f_17 (e : Evidence) (cs : List Claim) :
    review check_41aaf2065c3f_17 e cs = .matchesText ↔ applies check_41aaf2065c3f_17 e cs :=
  matches_iff check_41aaf2065c3f_17 e cs
example : tests check_41aaf2065c3f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第八条（节选）　鼓励企业实施技术改造，开展废弃物资源化利用。
政策表述与事项
-/
def check_cd402b52b1fa_8 : Rule := ⟨"", [.encourage], .none, "企业实施技术改造，开展废弃物资源化利用"⟩
theorem rule_cd402b52b1fa_8 (e : Evidence) (cs : List Claim) :
    review check_cd402b52b1fa_8 e cs = .matchesText ↔ applies check_cd402b52b1fa_8 e cs :=
  matches_iff check_cd402b52b1fa_8 e cs
example : tests check_cd402b52b1fa_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十七条（节选）　鼓励社会团体通过自律公约等方式，推动团体标准的实施。
政策表述与事项
-/
def check_93dc882ded32_27 : Rule := ⟨"", [.encourage], .none, "社会团体通过自律公约等方式，推动团体标准的实施"⟩
theorem rule_93dc882ded32_27 (e : Evidence) (cs : List Claim) :
    review check_93dc882ded32_27 e cs = .matchesText ↔ applies check_93dc882ded32_27 e cs :=
  matches_iff check_93dc882ded32_27 e cs
example : tests check_93dc882ded32_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十四条（节选）　鼓励社会团体、企业委托第三方机构对社会团体、企业的标准化工作进行评价，对企业执行的团体标准、企业标准的技术指标水平、实施情况进行评估。
政策表述与事项
-/
def check_93dc882ded32_34 : Rule := ⟨"", [.encourage], .none, "社会团体、企业委托第三方机构对社会团体、企业的标准化工作进行评价，对企业执行的团体标准、企业标准的技术指标水平、实施情况进行评估"⟩
theorem rule_93dc882ded32_34 (e : Evidence) (cs : List Claim) :
    review check_93dc882ded32_34 e cs = .matchesText ↔ applies check_93dc882ded32_34 e cs :=
  matches_iff check_93dc882ded32_34 e cs
example : tests check_93dc882ded32_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十六条（节选）　鼓励通过消化吸收和突破，形成一批拥有自主知识产权的技术标准。
政策表述与事项
-/
def check_93dc882ded32_36 : Rule := ⟨"", [.encourage], .none, "通过消化吸收和突破，形成一批拥有自主知识产权的技术标准"⟩
theorem rule_93dc882ded32_36 (e : Evidence) (cs : List Claim) :
    review check_93dc882ded32_36 e cs = .matchesText ↔ applies check_93dc882ded32_36 e cs :=
  matches_iff check_93dc882ded32_36 e cs
example : tests check_93dc882ded32_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第四十条（节选）　省人民政府支持建立长三角区域标准统一管理制度，探索建立区域一体化标准体系，在农产品冷链物流、环境联防联治、生态补偿、基本公共服务、信用体系和公共数据等领域，先行开展区域统一标准试点，推进地区间标准互认和采信。
政策表述与事项
-/
def check_93dc882ded32_40 : Rule := ⟨"省人民政府", [.support], .none, "建立长三角区域标准统一管理制度，探索建立区域一体化标准体系，在农产品冷链物流、环境联防联治、生态补偿、基本公共服务、信用体系和公共数据等领域，先行开展区域统一标准试点，推进地区间标准互认和采信"⟩
theorem rule_93dc882ded32_40 (e : Evidence) (cs : List Claim) :
    review check_93dc882ded32_40 e cs = .matchesText ↔ applies check_93dc882ded32_40 e cs :=
  matches_iff check_93dc882ded32_40 e cs
example : tests check_93dc882ded32_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第五条（节选）　鼓励和支持档案科学研究、技术创新，推进档案科创平台建设，推动人工智能、大数据、区块链等现代信息技术和科技成果在档案收集、整理、保护、利用等方面的转化和应用，提升档案工作信息化、数字化、智能化水平。
政策表述与事项
-/
def check_d499ecdbddb1_5 : Rule := ⟨"", [.encourage, .support], .none, "档案科学研究、技术创新，推进档案科创平台建设，推动人工智能、大数据、区块链等现代信息技术和科技成果在档案收集、整理、保护、利用等方面的转化和应用，提升档案工作信息化、数字化、智能化水平"⟩
theorem rule_d499ecdbddb1_5 (e : Evidence) (cs : List Claim) :
    review check_d499ecdbddb1_5 e cs = .matchesText ↔ applies check_d499ecdbddb1_5 e cs :=
  matches_iff check_d499ecdbddb1_5 e cs
example : tests check_d499ecdbddb1_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十二条（节选）　鼓励和支持珍贵特色档案文献申报省级、国家级、世界级记忆名录，促进档案文化的传承和发展。
政策表述与事项
-/
def check_d499ecdbddb1_32 : Rule := ⟨"", [.encourage, .support], .none, "珍贵特色档案文献申报省级、国家级、世界级记忆名录，促进档案文化的传承和发展"⟩
theorem rule_d499ecdbddb1_32 (e : Evidence) (cs : List Claim) :
    review check_d499ecdbddb1_32 e cs = .matchesText ↔ applies check_d499ecdbddb1_32 e cs :=
  matches_iff check_d499ecdbddb1_32 e cs
example : tests check_d499ecdbddb1_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十三条（节选）　鼓励单位和个人投资开发林业，建立人工商品林基地。
政策表述与事项
-/
def check_1c112990b7c6_13 : Rule := ⟨"", [.encourage], .none, "单位和个人投资开发林业，建立人工商品林基地"⟩
theorem rule_1c112990b7c6_13 (e : Evidence) (cs : List Claim) :
    review check_1c112990b7c6_13 e cs = .matchesText ↔ applies check_1c112990b7c6_13 e cs :=
  matches_iff check_1c112990b7c6_13 e cs
example : tests check_1c112990b7c6_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十八条（节选）　支持有条件的临空经济区申报建设综合保税区，培育跨境电子商务以及国际贸易结算等开放型经济业态。
政策表述与资格
-/
def check_a1ecc1898a52_38 : Rule := ⟨"", [.support], .qualification "有条件的", "临空经济区申报建设综合保税区，培育跨境电子商务以及国际贸易结算等开放型经济业态"⟩
theorem rule_a1ecc1898a52_38 (e : Evidence) (cs : List Claim) :
    review check_a1ecc1898a52_38 e cs = .matchesText ↔ applies check_a1ecc1898a52_38 e cs :=
  matches_iff check_a1ecc1898a52_38 e cs
example : tests check_a1ecc1898a52_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第二十条（节选）　鼓励农业经营企业和农业合作经营组织加强节水灌溉设施建设，推进大中型灌区节水改造，推广先进节水技术，发展节水高效现代农业。
政策表述与事项
-/
def check_9a4be0f5e2d3_20 : Rule := ⟨"", [.encourage], .none, "农业经营企业和农业合作经营组织加强节水灌溉设施建设，推进大中型灌区节水改造，推广先进节水技术，发展节水高效现代农业"⟩
theorem rule_9a4be0f5e2d3_20 (e : Evidence) (cs : List Claim) :
    review check_9a4be0f5e2d3_20 e cs = .matchesText ↔ applies check_9a4be0f5e2d3_20 e cs :=
  matches_iff check_9a4be0f5e2d3_20 e cs
example : tests check_9a4be0f5e2d3_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第二十二条（节选）　鼓励工业企业推进循环用水、中水回用等节水改造，采用先进节水工艺和技术，建设节水型企业。
政策表述与事项
-/
def check_9a4be0f5e2d3_22 : Rule := ⟨"", [.encourage], .none, "工业企业推进循环用水、中水回用等节水改造，采用先进节水工艺和技术，建设节水型企业"⟩
theorem rule_9a4be0f5e2d3_22 (e : Evidence) (cs : List Claim) :
    review check_9a4be0f5e2d3_22 e cs = .matchesText ↔ applies check_9a4be0f5e2d3_22 e cs :=
  matches_iff check_9a4be0f5e2d3_22 e cs
example : tests check_9a4be0f5e2d3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第四十二条（节选）　鼓励企业、高等院校、科研机构、检验检测机构、认证机构等建立绿色技术验证平台，为绿色技术创新和转化应用提供定制试制、检验检测、认证评价等服务。
政策表述与事项
-/
def check_6b589c75caf0_42 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构、检验检测机构、认证机构等建立绿色技术验证平台，为绿色技术创新和转化应用提供定制试制、检验检测、认证评价等服务"⟩
theorem rule_6b589c75caf0_42 (e : Evidence) (cs : List Claim) :
    review check_6b589c75caf0_42 e cs = .matchesText ↔ applies check_6b589c75caf0_42 e cs :=
  matches_iff check_6b589c75caf0_42 e cs
example : tests check_6b589c75caf0_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第四十六条（节选）　鼓励金融机构建立符合绿色低碳转型需求的金融服务模式，按照规定将环境、社会和治理风险评估结果作为授信决策、承保管理的重要依据，将生态环境信息披露等因素纳入客户评级体系。
政策表述与事项
-/
def check_6b589c75caf0_46 : Rule := ⟨"", [.encourage], .none, "金融机构建立符合绿色低碳转型需求的金融服务模式，按照规定将环境、社会和治理风险评估结果作为授信决策、承保管理的重要依据，将生态环境信息披露等因素纳入客户评级体系"⟩
theorem rule_6b589c75caf0_46 (e : Evidence) (cs : List Claim) :
    review check_6b589c75caf0_46 e cs = .matchesText ↔ applies check_6b589c75caf0_46 e cs :=
  matches_iff check_6b589c75caf0_46 e cs
example : tests check_6b589c75caf0_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第二十二条（节选）　鼓励通过建设郊野公园、城市公园、湿地生态体验地、湿地科普基地等方式，对小微湿地进行保护和利用。
政策表述与方式
-/
def check_bb778b941e24_22 : Rule := ⟨"", [.encourage], .method "通过建设郊野公园、城市公园、湿地生态体验地、湿地科普基地等方式", "对小微湿地进行保护和利用"⟩
theorem rule_bb778b941e24_22 (e : Evidence) (cs : List Claim) :
    review check_bb778b941e24_22 e cs = .matchesText ↔ applies check_bb778b941e24_22 e cs :=
  matches_iff check_bb778b941e24_22 e cs
example : tests check_bb778b941e24_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十二条（节选）　鼓励、引导企业、社会组织等通过开展碳汇交易、开发绿色金融产品等市场化方式参与湿地生态保护补偿。
政策表述与事项
-/
def check_bb778b941e24_32 : Rule := ⟨"", [.encourage, .guide], .none, "企业、社会组织等通过开展碳汇交易、开发绿色金融产品等市场化方式参与湿地生态保护补偿"⟩
theorem rule_bb778b941e24_32 (e : Evidence) (cs : List Claim) :
    review check_bb778b941e24_32 e cs = .matchesText ↔ applies check_bb778b941e24_32 e cs :=
  matches_iff check_bb778b941e24_32 e cs
example : tests check_bb778b941e24_32 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第四十六条（节选）　支持创建生态产品区域公用品牌和区域特色农产品品牌，建立品牌培育、推广、激励、保护等机制，完善质量追溯制度，提升生态产品价值。
政策表述与事项
-/
def check_2f965052cd82_46 : Rule := ⟨"", [.support], .none, "创建生态产品区域公用品牌和区域特色农产品品牌，建立品牌培育、推广、激励、保护等机制，完善质量追溯制度，提升生态产品价值"⟩
theorem rule_2f965052cd82_46 (e : Evidence) (cs : List Claim) :
    review check_2f965052cd82_46 e cs = .matchesText ↔ applies check_2f965052cd82_46 e cs :=
  matches_iff check_2f965052cd82_46 e cs
example : tests check_2f965052cd82_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十二条（节选）　鼓励企业、社会团体节约使用和重复利用办公用品，减少使用一次性用品。
政策表述与事项
-/
def check_8356279fe0f8_22 : Rule := ⟨"", [.encourage], .none, "企业、社会团体节约使用和重复利用办公用品，减少使用一次性用品"⟩
theorem rule_8356279fe0f8_22 (e : Evidence) (cs : List Claim) :
    review check_8356279fe0f8_22 e cs = .matchesText ↔ applies check_8356279fe0f8_22 e cs :=
  matches_iff check_8356279fe0f8_22 e cs
example : tests check_8356279fe0f8_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十五条（节选）　引导和鼓励再生资源回收龙头企业以连锁经营、授权经营等方式，建立布局合理、交售方便、收购有序的回收网络，提高集约化、规模化水平。
政策表述与事项
-/
def check_8356279fe0f8_25 : Rule := ⟨"", [.guide, .encourage], .none, "再生资源回收龙头企业以连锁经营、授权经营等方式，建立布局合理、交售方便、收购有序的回收网络，提高集约化、规模化水平"⟩
theorem rule_8356279fe0f8_25 (e : Evidence) (cs : List Claim) :
    review check_8356279fe0f8_25 e cs = .matchesText ↔ applies check_8356279fe0f8_25 e cs :=
  matches_iff check_8356279fe0f8_25 e cs
example : tests check_8356279fe0f8_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十六条（节选）　鼓励机关、团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐、文化、健身、娱乐等服务。
政策表述与事项
-/
def check_cc537830a43c_16 : Rule := ⟨"", [.encourage], .none, "机关、团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐、文化、健身、娱乐等服务"⟩
theorem rule_cc537830a43c_16 (e : Evidence) (cs : List Claim) :
    review check_cc537830a43c_16 e cs = .matchesText ↔ applies check_cc537830a43c_16 e cs :=
  matches_iff check_cc537830a43c_16 e cs
example : tests check_cc537830a43c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十条（节选）　鼓励村集体经济组织出资新建住房、收购改建空置住房，提供给农村住房救助对象居住。
政策表述与事项
-/
def check_f99aa438d81a_30 : Rule := ⟨"", [.encourage], .none, "村集体经济组织出资新建住房、收购改建空置住房，提供给农村住房救助对象居住"⟩
theorem rule_f99aa438d81a_30 (e : Evidence) (cs : List Claim) :
    review check_f99aa438d81a_30 e cs = .matchesText ↔ applies check_f99aa438d81a_30 e cs :=
  matches_iff check_f99aa438d81a_30 e cs
example : tests check_f99aa438d81a_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十八条（节选）　鼓励和支持科技工作者、医务工作者、教师、高等院校学生、传媒工作者等人员注册成为科技志愿者，开展科普志愿服务。
政策表述与事项
-/
def check_3d9c7892e2ec_38 : Rule := ⟨"", [.encourage, .support], .none, "科技工作者、医务工作者、教师、高等院校学生、传媒工作者等人员注册成为科技志愿者，开展科普志愿服务"⟩
theorem rule_3d9c7892e2ec_38 (e : Evidence) (cs : List Claim) :
    review check_3d9c7892e2ec_38 e cs = .matchesText ↔ applies check_3d9c7892e2ec_38 e cs :=
  matches_iff check_3d9c7892e2ec_38 e cs
example : tests check_3d9c7892e2ec_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十三条（节选）　鼓励高等院校、科研机构、企业事业单位设立科普岗位，确定科普工作人员。
政策表述与事项
-/
def check_3d9c7892e2ec_43 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、企业事业单位设立科普岗位，确定科普工作人员"⟩
theorem rule_3d9c7892e2ec_43 (e : Evidence) (cs : List Claim) :
    review check_3d9c7892e2ec_43 e cs = .matchesText ↔ applies check_3d9c7892e2ec_43 e cs :=
  matches_iff check_3d9c7892e2ec_43 e cs
example : tests check_3d9c7892e2ec_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十八条（节选）　鼓励和支持社会力量通过建设科普设施、设立科普基金、捐赠等多种形式投入科普事业，推动建立科普多元化投入机制。
政策表述与事项
-/
def check_3d9c7892e2ec_48 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过建设科普设施、设立科普基金、捐赠等多种形式投入科普事业，推动建立科普多元化投入机制"⟩
theorem rule_3d9c7892e2ec_48 (e : Evidence) (cs : List Claim) :
    review check_3d9c7892e2ec_48 e cs = .matchesText ↔ applies check_3d9c7892e2ec_48 e cs :=
  matches_iff check_3d9c7892e2ec_48 e cs
example : tests check_3d9c7892e2ec_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十九条（节选）　支持和引导企业利用自身技术、设施和服务优势，开展科普产品研发和创新，推动科普成果转化和产业化发展。
政策表述与事项
-/
def check_3d9c7892e2ec_49 : Rule := ⟨"", [.support, .guide], .none, "企业利用自身技术、设施和服务优势，开展科普产品研发和创新，推动科普成果转化和产业化发展"⟩
theorem rule_3d9c7892e2ec_49 (e : Evidence) (cs : List Claim) :
    review check_3d9c7892e2ec_49 e cs = .matchesText ↔ applies check_3d9c7892e2ec_49 e cs :=
  matches_iff check_3d9c7892e2ec_49 e cs
example : tests check_3d9c7892e2ec_49 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第十七条（节选）　支持科学技术研究开发机构（以下简称研究开发机构）、高等学校、企业开展面向国家战略和经济发展需求的技术攻关项目，取得原创科技成果和自主知识产权。
政策表述与事项
-/
def check_84498656d85e_17 : Rule := ⟨"", [.support], .none, "科学技术研究开发机构（以下简称研究开发机构）、高等学校、企业开展面向国家战略和经济发展需求的技术攻关项目，取得原创科技成果和自主知识产权"⟩
theorem rule_84498656d85e_17 (e : Evidence) (cs : List Claim) :
    review check_84498656d85e_17 e cs = .matchesText ↔ applies check_84498656d85e_17 e cs :=
  matches_iff check_84498656d85e_17 e cs
example : tests check_84498656d85e_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第四十六条（节选）　鼓励研究开发机构、高等学校等的科学技术人员按照国家有关规定，在职创办企业或者离岗创业。
政策表述与事项
-/
def check_84498656d85e_46 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等学校等的科学技术人员按照国家有关规定，在职创办企业或者离岗创业"⟩
theorem rule_84498656d85e_46 (e : Evidence) (cs : List Claim) :
    review check_84498656d85e_46 e cs = .matchesText ↔ applies check_84498656d85e_46 e cs :=
  matches_iff check_84498656d85e_46 e cs
example : tests check_84498656d85e_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第六十五条（节选）　鼓励社会资本设立科技创新基金，投资高新技术产业、战略性新兴产业、未来产业等科技创新类产业项目，促进科技成果转化应用。
政策表述与事项
-/
def check_84498656d85e_65 : Rule := ⟨"", [.encourage], .none, "社会资本设立科技创新基金，投资高新技术产业、战略性新兴产业、未来产业等科技创新类产业项目，促进科技成果转化应用"⟩
theorem rule_84498656d85e_65 (e : Evidence) (cs : List Claim) :
    review check_84498656d85e_65 e cs = .matchesText ↔ applies check_84498656d85e_65 e cs :=
  matches_iff check_84498656d85e_65 e cs
example : tests check_84498656d85e_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四十二条（节选）　鼓励红色资源所有人、使用人运用互联网、大数据等现代信息技术，开设网上展馆，推出云展览、云直播等多样化展示活动，增强知识性、互动性、体验性。
政策表述与事项
-/
def check_a0a93f3d2fce_42 : Rule := ⟨"", [.encourage], .none, "红色资源所有人、使用人运用互联网、大数据等现代信息技术，开设网上展馆，推出云展览、云直播等多样化展示活动，增强知识性、互动性、体验性"⟩
theorem rule_a0a93f3d2fce_42 (e : Evidence) (cs : List Claim) :
    review check_a0a93f3d2fce_42 e cs = .matchesText ↔ applies check_a0a93f3d2fce_42 e cs :=
  matches_iff check_a0a93f3d2fce_42 e cs
example : tests check_a0a93f3d2fce_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第四十二条（节选）　鼓励企业、高等院校、科研机构、检验检测机构、认证机构等建立绿色技术验证平台，为绿色技术创新和转化应用提供定制试制、检验检测、认证评价等服务。
政策表述与事项
-/
def check_d7b78ac9e847_42 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构、检验检测机构、认证机构等建立绿色技术验证平台，为绿色技术创新和转化应用提供定制试制、检验检测、认证评价等服务"⟩
theorem rule_d7b78ac9e847_42 (e : Evidence) (cs : List Claim) :
    review check_d7b78ac9e847_42 e cs = .matchesText ↔ applies check_d7b78ac9e847_42 e cs :=
  matches_iff check_d7b78ac9e847_42 e cs
example : tests check_d7b78ac9e847_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第四十六条（节选）　鼓励金融机构建立符合绿色低碳转型需求的金融服务模式，按照规定将环境、社会和治理风险评估结果作为授信决策、承保管理的重要依据，将生态环境信息披露等因素纳入客户评级体系。
政策表述与事项
-/
def check_d7b78ac9e847_46 : Rule := ⟨"", [.encourage], .none, "金融机构建立符合绿色低碳转型需求的金融服务模式，按照规定将环境、社会和治理风险评估结果作为授信决策、承保管理的重要依据，将生态环境信息披露等因素纳入客户评级体系"⟩
theorem rule_d7b78ac9e847_46 (e : Evidence) (cs : List Claim) :
    review check_d7b78ac9e847_46 e cs = .matchesText ↔ applies check_d7b78ac9e847_46 e cs :=
  matches_iff check_d7b78ac9e847_46 e cs
example : tests check_d7b78ac9e847_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十四条（节选）　鼓励农村民用建筑因地制宜，采用乡土材料和传统工艺，推广应用建筑墙体保温和太阳能光热、光伏等绿色建筑技术。
政策表述与事项
-/
def check_1084ab218d70_34 : Rule := ⟨"", [.encourage], .none, "农村民用建筑因地制宜，采用乡土材料和传统工艺，推广应用建筑墙体保温和太阳能光热、光伏等绿色建筑技术"⟩
theorem rule_1084ab218d70_34 (e : Evidence) (cs : List Claim) :
    review check_1084ab218d70_34 e cs = .matchesText ↔ applies check_1084ab218d70_34 e cs :=
  matches_iff check_1084ab218d70_34 e cs
example : tests check_1084ab218d70_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第六条（节选）　鼓励成立道路运输相关行业协会，发挥行业协会在维护道路运输市场秩序、保障道路运输安全和促进道路运输业发展等方面的作用。
政策表述与事项
-/
def check_d5b278273081_6 : Rule := ⟨"", [.encourage], .none, "成立道路运输相关行业协会，发挥行业协会在维护道路运输市场秩序、保障道路运输安全和促进道路运输业发展等方面的作用"⟩
theorem rule_d5b278273081_6 (e : Evidence) (cs : List Claim) :
    review check_d5b278273081_6 e cs = .matchesText ↔ applies check_d5b278273081_6 e cs :=
  matches_iff check_d5b278273081_6 e cs
example : tests check_d5b278273081_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十八条（节选）　鼓励出租车客运经营者实行员工化经营模式，依法与驾驶人员签订劳动合同。
政策表述与事项
-/
def check_d5b278273081_28 : Rule := ⟨"", [.encourage], .none, "出租车客运经营者实行员工化经营模式，依法与驾驶人员签订劳动合同"⟩
theorem rule_d5b278273081_28 (e : Evidence) (cs : List Claim) :
    review check_d5b278273081_28 e cs = .matchesText ↔ applies check_d5b278273081_28 e cs :=
  matches_iff check_d5b278273081_28 e cs
example : tests check_d5b278273081_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十二条（节选）　鼓励发展货物配送和快递服务等货物运输，保障居民生活和生产的需要。
政策表述与事项
-/
def check_d5b278273081_32 : Rule := ⟨"", [.encourage], .none, "发展货物配送和快递服务等货物运输，保障居民生活和生产的需要"⟩
theorem rule_d5b278273081_32 (e : Evidence) (cs : List Claim) :
    review check_d5b278273081_32 e cs = .matchesText ↔ applies check_d5b278273081_32 e cs :=
  matches_iff check_d5b278273081_32 e cs
example : tests check_d5b278273081_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第八条（节选）　鼓励和支持社会力量通过捐赠、志愿服务等方式，参与院前医疗急救工作。
政策表述与事项
-/
def check_eadb481e1c82_8 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过捐赠、志愿服务等方式，参与院前医疗急救工作"⟩
theorem rule_eadb481e1c82_8 (e : Evidence) (cs : List Claim) :
    review check_eadb481e1c82_8 e cs = .matchesText ↔ applies check_eadb481e1c82_8 e cs :=
  matches_iff check_eadb481e1c82_8 e cs
example : tests check_eadb481e1c82_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十四条（节选）　鼓励、支持教育机构将非物质文化遗产纳入教育内容，开展普及优秀非物质文化遗产知识的活动，建立传承教学基地，培养非物质文化遗产传承人才。
政策表述与事项
-/
def check_27d97e437ab1_24 : Rule := ⟨"", [.encourage, .support], .none, "教育机构将非物质文化遗产纳入教育内容，开展普及优秀非物质文化遗产知识的活动，建立传承教学基地，培养非物质文化遗产传承人才"⟩
theorem rule_27d97e437ab1_24 (e : Evidence) (cs : List Claim) :
    review check_27d97e437ab1_24 e cs = .matchesText ↔ applies check_27d97e437ab1_24 e cs :=
  matches_iff check_27d97e437ab1_24 e cs
example : tests check_27d97e437ab1_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十条（节选）　鼓励单位和个人兴办专题博物馆、展示室等，展示非物质文化遗产。
政策表述与事项
-/
def check_27d97e437ab1_30 : Rule := ⟨"", [.encourage], .none, "单位和个人兴办专题博物馆、展示室等，展示非物质文化遗产"⟩
theorem rule_27d97e437ab1_30 (e : Evidence) (cs : List Claim) :
    review check_27d97e437ab1_30 e cs = .matchesText ↔ applies check_27d97e437ab1_30 e cs :=
  matches_iff check_27d97e437ab1_30 e cs
example : tests check_27d97e437ab1_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十八条（节选）　鼓励建立非物质文化遗产合理利用的基地，科学合理开发利用非物质文化遗产资源，促进非物质文化遗产适度运用于文化、旅游等相关产业发展。
政策表述与事项
-/
def check_27d97e437ab1_38 : Rule := ⟨"", [.encourage], .none, "建立非物质文化遗产合理利用的基地，科学合理开发利用非物质文化遗产资源，促进非物质文化遗产适度运用于文化、旅游等相关产业发展"⟩
theorem rule_27d97e437ab1_38 (e : Evidence) (cs : List Claim) :
    review check_27d97e437ab1_38 e cs = .matchesText ↔ applies check_27d97e437ab1_38 e cs :=
  matches_iff check_27d97e437ab1_38 e cs
example : tests check_27d97e437ab1_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十四条（节选）　鼓励发展与高新技术企业和高新技术成果转化相关的科技中介服务机构，为高新技术企业提供多样化的科技成果转化服务。
政策表述与事项
-/
def check_1eb9bd6134b5_14 : Rule := ⟨"", [.encourage], .none, "发展与高新技术企业和高新技术成果转化相关的科技中介服务机构，为高新技术企业提供多样化的科技成果转化服务"⟩
theorem rule_1eb9bd6134b5_14 (e : Evidence) (cs : List Claim) :
    review check_1eb9bd6134b5_14 e cs = .matchesText ↔ applies check_1eb9bd6134b5_14 e cs :=
  matches_iff check_1eb9bd6134b5_14 e cs
example : tests check_1eb9bd6134b5_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第二十四条（节选）　鼓励和支持省内外企业、科研机构、高等院校及其他投资主体创办科技企业孵化器、众创空间，培育科技型中小企业。
政策表述与事项
-/
def check_1eb9bd6134b5_24 : Rule := ⟨"", [.encourage, .support], .none, "省内外企业、科研机构、高等院校及其他投资主体创办科技企业孵化器、众创空间，培育科技型中小企业"⟩
theorem rule_1eb9bd6134b5_24 (e : Evidence) (cs : List Claim) :
    review check_1eb9bd6134b5_24 e cs = .matchesText ↔ applies check_1eb9bd6134b5_24 e cs :=
  matches_iff check_1eb9bd6134b5_24 e cs
example : tests check_1eb9bd6134b5_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第三十三条（节选）　鼓励、支持和引导个体经济健康发展，维护个体工商户合法权益，发挥个体经济在繁荣经济、增加就业、方便群众生活等方面的作用。
政策表述与事项
-/
def check_968e59c30dc9_33 : Rule := ⟨"", [.encourage, .support, .guide], .none, "个体经济健康发展，维护个体工商户合法权益，发挥个体经济在繁荣经济、增加就业、方便群众生活等方面的作用"⟩
theorem rule_968e59c30dc9_33 (e : Evidence) (cs : List Claim) :
    review check_968e59c30dc9_33 e cs = .matchesText ↔ applies check_968e59c30dc9_33 e cs :=
  matches_iff check_968e59c30dc9_33 e cs
example : tests check_968e59c30dc9_33 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第三十七条（节选）　鼓励国有企业、大中型企业与农民建立紧密型利益联结机制，发展现代种养、休闲农业、乡村旅游、餐饮民宿等乡村产业，与农村集体经济组织、农户建立保底收益、按股分红等机制，促进农村产业升级和农民增收。
政策表述与事项
-/
def check_968e59c30dc9_37 : Rule := ⟨"", [.encourage], .none, "国有企业、大中型企业与农民建立紧密型利益联结机制，发展现代种养、休闲农业、乡村旅游、餐饮民宿等乡村产业，与农村集体经济组织、农户建立保底收益、按股分红等机制，促进农村产业升级和农民增收"⟩
theorem rule_968e59c30dc9_37 (e : Evidence) (cs : List Claim) :
    review check_968e59c30dc9_37 e cs = .matchesText ↔ applies check_968e59c30dc9_37 e cs :=
  matches_iff check_968e59c30dc9_37 e cs
example : tests check_968e59c30dc9_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第七十五条（节选）　鼓励和支持有条件的地区和有关单位开展示范区建设专项改革试点，及时总结普遍性经验并按照程序推广。
政策表述与资格
-/
def check_968e59c30dc9_75 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "地区和有关单位开展示范区建设专项改革试点，及时总结普遍性经验并按照程序推广"⟩
theorem rule_968e59c30dc9_75 (e : Evidence) (cs : List Claim) :
    review check_968e59c30dc9_75 e cs = .matchesText ↔ applies check_968e59c30dc9_75 e cs :=
  matches_iff check_968e59c30dc9_75 e cs
example : tests check_968e59c30dc9_75 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
