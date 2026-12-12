import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第五条（节选）　鼓励外商投资，建立健全外商投资服务体系，依托郑开同城化优势承接外资优质资源。
政策表述与事项
-/
def check_d65569935e14_5 : Rule := ⟨"", [.encourage], .none, "外商投资，建立健全外商投资服务体系，依托郑开同城化优势承接外资优质资源"⟩
theorem rule_d65569935e14_5 (e : Evidence) (cs : List Claim) :
    review check_d65569935e14_5 e cs = .matchesText ↔ applies check_d65569935e14_5 e cs :=
  matches_iff check_d65569935e14_5 e cs
example : tests check_d65569935e14_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十三条（节选）　鼓励各类产业园区管理机构设立一站式服务受理点，提供企业开办、项目建设、人才服务等政策咨询和代办服务。
政策表述与事项
-/
def check_d65569935e14_13 : Rule := ⟨"", [.encourage], .none, "各类产业园区管理机构设立一站式服务受理点，提供企业开办、项目建设、人才服务等政策咨询和代办服务"⟩
theorem rule_d65569935e14_13 (e : Evidence) (cs : List Claim) :
    review check_d65569935e14_13 e cs = .matchesText ↔ applies check_d65569935e14_13 e cs :=
  matches_iff check_d65569935e14_13 e cs
example : tests check_d65569935e14_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十六条（节选）　鼓励和支持新闻媒体发挥舆论监督作用，对国家机关的管理服务行为和损害营商环境的行为进行舆论监督。
政策表述与事项
-/
def check_d65569935e14_36 : Rule := ⟨"", [.encourage, .support], .none, "新闻媒体发挥舆论监督作用，对国家机关的管理服务行为和损害营商环境的行为进行舆论监督"⟩
theorem rule_d65569935e14_36 (e : Evidence) (cs : List Claim) :
    review check_d65569935e14_36 e cs = .matchesText ↔ applies check_d65569935e14_36 e cs :=
  matches_iff check_d65569935e14_36 e cs
example : tests check_d65569935e14_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十八条（节选）　鼓励在学校、广场、公园景区、车站、图书馆、体育场（馆）等公共场所建设管道直饮水设施，并加强管理。
政策表述与事项
-/
def check_d585e90fe0a9_18 : Rule := ⟨"", [.encourage], .none, "在学校、广场、公园景区、车站、图书馆、体育场（馆）等公共场所建设管道直饮水设施，并加强管理"⟩
theorem rule_d585e90fe0a9_18 (e : Evidence) (cs : List Claim) :
    review check_d585e90fe0a9_18 e cs = .matchesText ↔ applies check_d585e90fe0a9_18 e cs :=
  matches_iff check_d585e90fe0a9_18 e cs
example : tests check_d585e90fe0a9_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十一条（节选）　鼓励和支持旅游景区、银行、商场、宾馆、医疗机构、历史文化街区、工业园区设置公共阅报栏（屏）、数字阅读设备等全民阅读设施，打造阅读新空间，提供免费阅读服务。
政策表述与事项
-/
def check_5f2e532f03ce_21 : Rule := ⟨"", [.encourage, .support], .none, "旅游景区、银行、商场、宾馆、医疗机构、历史文化街区、工业园区设置公共阅报栏（屏）、数字阅读设备等全民阅读设施，打造阅读新空间，提供免费阅读服务"⟩
theorem rule_5f2e532f03ce_21 (e : Evidence) (cs : List Claim) :
    review check_5f2e532f03ce_21 e cs = .matchesText ↔ applies check_5f2e532f03ce_21 e cs :=
  matches_iff check_5f2e532f03ce_21 e cs
example : tests check_5f2e532f03ce_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十四条（节选）　鼓励公民、法人和其他组织利用其合法收藏的文物设立博物馆，并依法办理登记手续。
政策表述与事项
-/
def check_fa2ed1f8c149_24 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织利用其合法收藏的文物设立博物馆，并依法办理登记手续"⟩
theorem rule_fa2ed1f8c149_24 (e : Evidence) (cs : List Claim) :
    review check_fa2ed1f8c149_24 e cs = .matchesText ↔ applies check_fa2ed1f8c149_24 e cs :=
  matches_iff check_fa2ed1f8c149_24 e cs
example : tests check_fa2ed1f8c149_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
