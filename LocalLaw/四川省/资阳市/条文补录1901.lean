import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第七条（节选）　鼓励新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用。
政策表述与事项
-/
def check_e2b28ad575cd_7 : Rule := ⟨"", [.encourage], .none, "新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用"⟩
theorem rule_e2b28ad575cd_7 (e : Evidence) (cs : List Claim) :
    review check_e2b28ad575cd_7 e cs = .matchesText ↔ applies check_e2b28ad575cd_7 e cs :=
  matches_iff check_e2b28ad575cd_7 e cs
example : tests check_e2b28ad575cd_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十七条（节选）　鼓励、支持市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制。
政策表述与事项
-/
def check_e2b28ad575cd_17 : Rule := ⟨"", [.encourage, .support], .none, "市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制"⟩
theorem rule_e2b28ad575cd_17 (e : Evidence) (cs : List Claim) :
    review check_e2b28ad575cd_17 e cs = .matchesText ↔ applies check_e2b28ad575cd_17 e cs :=
  matches_iff check_e2b28ad575cd_17 e cs
example : tests check_e2b28ad575cd_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十五条（节选）　鼓励和支持市场开办者、场内经营者依法成立自治管理组织，建立共建共享、多元共治的农贸市场管理模式。
政策表述与事项
-/
def check_7783ed141a44_25 : Rule := ⟨"", [.encourage, .support], .none, "市场开办者、场内经营者依法成立自治管理组织，建立共建共享、多元共治的农贸市场管理模式"⟩
theorem rule_7783ed141a44_25 (e : Evidence) (cs : List Claim) :
    review check_7783ed141a44_25 e cs = .matchesText ↔ applies check_7783ed141a44_25 e cs :=
  matches_iff check_7783ed141a44_25 e cs
example : tests check_7783ed141a44_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十七条（节选）　鼓励企业事业单位和其他生产经营者将其大气污染防治设施，委托具有相应资质的第三方专业机构建设、运行或者维护。
政策表述与事项
-/
def check_575e05332953_17 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他生产经营者将其大气污染防治设施，委托具有相应资质的第三方专业机构建设、运行或者维护"⟩
theorem rule_575e05332953_17 (e : Evidence) (cs : List Claim) :
    review check_575e05332953_17 e cs = .matchesText ↔ applies check_575e05332953_17 e cs :=
  matches_iff check_575e05332953_17 e cs
example : tests check_575e05332953_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十九条（节选）　鼓励各类既有的商业、民用和公共建筑设施，逐步配套完善电动汽车充电设施。
政策表述与事项
-/
def check_575e05332953_19 : Rule := ⟨"", [.encourage], .none, "各类既有的商业、民用和公共建筑设施，逐步配套完善电动汽车充电设施"⟩
theorem rule_575e05332953_19 (e : Evidence) (cs : List Claim) :
    review check_575e05332953_19 e cs = .matchesText ↔ applies check_575e05332953_19 e cs :=
  matches_iff check_575e05332953_19 e cs
example : tests check_575e05332953_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第七条（节选）　鼓励通过提供志愿服务、举办公益性宣传教育活动等方式，参与安岳石刻的保护和文化传承。
政策表述与方式
-/
def check_6ddd552e21a3_7 : Rule := ⟨"", [.encourage], .method "通过提供志愿服务、举办公益性宣传教育活动等方式", "参与安岳石刻的保护和文化传承"⟩
theorem rule_6ddd552e21a3_7 (e : Evidence) (cs : List Claim) :
    review check_6ddd552e21a3_7 e cs = .matchesText ↔ applies check_6ddd552e21a3_7 e cs :=
  matches_iff check_6ddd552e21a3_7 e cs
example : tests check_6ddd552e21a3_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十二条（节选）　支持博物馆、图书馆、文化馆等展示、宣传石刻文化，促进石刻文化走进大众文化生活。
政策表述与事项
-/
def check_6ddd552e21a3_22 : Rule := ⟨"", [.support], .none, "博物馆、图书馆、文化馆等展示、宣传石刻文化，促进石刻文化走进大众文化生活"⟩
theorem rule_6ddd552e21a3_22 (e : Evidence) (cs : List Claim) :
    review check_6ddd552e21a3_22 e cs = .matchesText ↔ applies check_6ddd552e21a3_22 e cs :=
  matches_iff check_6ddd552e21a3_22 e cs
example : tests check_6ddd552e21a3_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十三条（节选）　鼓励公民、法人或者其他组织依托安岳石刻资源，开发、经营石刻文化创意产品。
政策表述与事项
-/
def check_6ddd552e21a3_23 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织依托安岳石刻资源，开发、经营石刻文化创意产品"⟩
theorem rule_6ddd552e21a3_23 (e : Evidence) (cs : List Claim) :
    review check_6ddd552e21a3_23 e cs = .matchesText ↔ applies check_6ddd552e21a3_23 e cs :=
  matches_iff check_6ddd552e21a3_23 e cs
example : tests check_6ddd552e21a3_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十九条（节选）　鼓励村（居）民委员会利用公益性岗位，协助开展河湖管理保护工作。
政策表述与事项
-/
def check_5ac08cec1af6_19 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会利用公益性岗位，协助开展河湖管理保护工作"⟩
theorem rule_5ac08cec1af6_19 (e : Evidence) (cs : List Claim) :
    review check_5ac08cec1af6_19 e cs = .matchesText ↔ applies check_5ac08cec1af6_19 e cs :=
  matches_iff check_5ac08cec1af6_19 e cs
example : tests check_5ac08cec1af6_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
