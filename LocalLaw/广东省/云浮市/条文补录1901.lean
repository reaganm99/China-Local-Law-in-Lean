import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十二条（节选）　鼓励和支持车站、公园、广场、旅游景区、银行、商场、宾馆、医疗机构、青少年活动中心、历史风貌街区、工业园区等场所，设置公共阅报栏（屏）、数字阅读设备等全民阅读服务设施，打造阅读新空间，免费提供阅读服务。
政策表述与事项
-/
def check_e2026add92f2_12 : Rule := ⟨"", [.encourage, .support], .none, "车站、公园、广场、旅游景区、银行、商场、宾馆、医疗机构、青少年活动中心、历史风貌街区、工业园区等场所，设置公共阅报栏（屏）、数字阅读设备等全民阅读服务设施，打造阅读新空间，免费提供阅读服务"⟩
theorem rule_e2026add92f2_12 (e : Evidence) (cs : List Claim) :
    review check_e2026add92f2_12 e cs = .matchesText ↔ applies check_e2026add92f2_12 e cs :=
  matches_iff check_e2026add92f2_12 e cs
example : tests check_e2026add92f2_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十三条（节选）　鼓励出版发行单位、网络运营商、移动通讯运营商等创新技术手段，开发和推广应用面向青少年、老年人、视障人士等群体的无障碍数字阅读工具和平台。
政策表述与事项
-/
def check_e2026add92f2_13 : Rule := ⟨"", [.encourage], .none, "出版发行单位、网络运营商、移动通讯运营商等创新技术手段，开发和推广应用面向青少年、老年人、视障人士等群体的无障碍数字阅读工具和平台"⟩
theorem rule_e2026add92f2_13 (e : Evidence) (cs : List Claim) :
    review check_e2026add92f2_13 e cs = .matchesText ↔ applies check_e2026add92f2_13 e cs :=
  matches_iff check_e2026add92f2_13 e cs
example : tests check_e2026add92f2_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十八条（节选）　鼓励和支持公共图书馆与博物馆、文化馆（站）、美术馆、青少年宫等各类型公共文化机构加强交流合作，联合开展阅读推广活动。
政策表述与事项
-/
def check_e2026add92f2_18 : Rule := ⟨"", [.encourage, .support], .none, "公共图书馆与博物馆、文化馆（站）、美术馆、青少年宫等各类型公共文化机构加强交流合作，联合开展阅读推广活动"⟩
theorem rule_e2026add92f2_18 (e : Evidence) (cs : List Claim) :
    review check_e2026add92f2_18 e cs = .matchesText ↔ applies check_e2026add92f2_18 e cs :=
  matches_iff check_e2026add92f2_18 e cs
example : tests check_e2026add92f2_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十条（节选）　鼓励和支持企业事业单位和其他社会力量建立社会应急救援队伍，并在应急管理部门统一指挥下有序开展救援工作。
政策表述与事项
-/
def check_a3bfdf7b4694_30 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位和其他社会力量建立社会应急救援队伍，并在应急管理部门统一指挥下有序开展救援工作"⟩
theorem rule_a3bfdf7b4694_30 (e : Evidence) (cs : List Claim) :
    review check_a3bfdf7b4694_30 e cs = .matchesText ↔ applies check_a3bfdf7b4694_30 e cs :=
  matches_iff check_a3bfdf7b4694_30 e cs
example : tests check_a3bfdf7b4694_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十条（节选）　鼓励高等院校、中小学校与磨刀山遗址保护管理机构合作，开展模拟考古、研学等文化教育教学实践活动，发挥公共文化服务和社会教育功能。
政策表述与事项
-/
def check_ff5339fdfd24_10 : Rule := ⟨"", [.encourage], .none, "高等院校、中小学校与磨刀山遗址保护管理机构合作，开展模拟考古、研学等文化教育教学实践活动，发挥公共文化服务和社会教育功能"⟩
theorem rule_ff5339fdfd24_10 (e : Evidence) (cs : List Claim) :
    review check_ff5339fdfd24_10 e cs = .matchesText ↔ applies check_ff5339fdfd24_10 e cs :=
  matches_iff check_ff5339fdfd24_10 e cs
example : tests check_ff5339fdfd24_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十四条（节选）　鼓励利用磨刀山遗址出土文物及其研究成果，在确保文物安全的前提下，开展与磨刀山遗址相关的文化交流、文艺创作和文化创意产品开发，丰富文化体验场景，促进文化遗产资源社会共享和活化利用。
政策表述与事项
-/
def check_ff5339fdfd24_24 : Rule := ⟨"", [.encourage], .none, "利用磨刀山遗址出土文物及其研究成果，在确保文物安全的前提下，开展与磨刀山遗址相关的文化交流、文艺创作和文化创意产品开发，丰富文化体验场景，促进文化遗产资源社会共享和活化利用"⟩
theorem rule_ff5339fdfd24_24 (e : Evidence) (cs : List Claim) :
    review check_ff5339fdfd24_24 e cs = .matchesText ↔ applies check_ff5339fdfd24_24 e cs :=
  matches_iff check_ff5339fdfd24_24 e cs
example : tests check_ff5339fdfd24_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十四条（节选）　鼓励生产经营者对郁南无核黄皮鲜果进行分级销售，推行优质优价，提升郁南无核黄皮市场竞争力。
政策表述与事项
-/
def check_1f38f23d24cc_24 : Rule := ⟨"", [.encourage], .none, "生产经营者对郁南无核黄皮鲜果进行分级销售，推行优质优价，提升郁南无核黄皮市场竞争力"⟩
theorem rule_1f38f23d24cc_24 (e : Evidence) (cs : List Claim) :
    review check_1f38f23d24cc_24 e cs = .matchesText ↔ applies check_1f38f23d24cc_24 e cs :=
  matches_iff check_1f38f23d24cc_24 e cs
example : tests check_1f38f23d24cc_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
