import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第六条（节选）　鼓励和支持旅游行业协会、商会对其会员实行诚信等级管理，建立行业诚信档案，促进旅游经营者诚信经营。
政策表述与事项
-/
def check_3511dabcf897_6 : Rule := ⟨"", [.encourage, .support], .none, "旅游行业协会、商会对其会员实行诚信等级管理，建立行业诚信档案，促进旅游经营者诚信经营"⟩
theorem rule_3511dabcf897_6 (e : Evidence) (cs : List Claim) :
    review check_3511dabcf897_6 e cs = .matchesText ↔ applies check_3511dabcf897_6 e cs :=
  matches_iff check_3511dabcf897_6 e cs
example : tests check_3511dabcf897_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十条（节选）　鼓励、支持社会资本依法通过租赁、承包、合作、入股等方式，对旅游资源丰富的乡村实施整体开发，投资建设民宿客栈、乡村酒店、休闲农庄、田园综合体等项目，开发乡村旅游产品。
政策表述与事项
-/
def check_3511dabcf897_30 : Rule := ⟨"", [.encourage, .support], .none, "社会资本依法通过租赁、承包、合作、入股等方式，对旅游资源丰富的乡村实施整体开发，投资建设民宿客栈、乡村酒店、休闲农庄、田园综合体等项目，开发乡村旅游产品"⟩
theorem rule_3511dabcf897_30 (e : Evidence) (cs : List Claim) :
    review check_3511dabcf897_30 e cs = .matchesText ↔ applies check_3511dabcf897_30 e cs :=
  matches_iff check_3511dabcf897_30 e cs
example : tests check_3511dabcf897_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十八条（节选）　鼓励、支持旅游经营者建设和推广旅游电子商务平台，开发、使用网络信息查询、预订、支付、评价等功能，提升旅游服务的信息化水平。
政策表述与事项
-/
def check_3511dabcf897_38 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者建设和推广旅游电子商务平台，开发、使用网络信息查询、预订、支付、评价等功能，提升旅游服务的信息化水平"⟩
theorem rule_3511dabcf897_38 (e : Evidence) (cs : List Claim) :
    review check_3511dabcf897_38 e cs = .matchesText ↔ applies check_3511dabcf897_38 e cs :=
  matches_iff check_3511dabcf897_38 e cs
example : tests check_3511dabcf897_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第八条（节选）　鼓励和支持古树名木保护的科学研究和技术推广应用，充分挖掘古树名木的历史、文化、生态、科研价值。
政策表述与事项
-/
def check_2a9fef91f002_8 : Rule := ⟨"", [.encourage, .support], .none, "古树名木保护的科学研究和技术推广应用，充分挖掘古树名木的历史、文化、生态、科研价值"⟩
theorem rule_2a9fef91f002_8 (e : Evidence) (cs : List Claim) :
    review check_2a9fef91f002_8 e cs = .matchesText ↔ applies check_2a9fef91f002_8 e cs :=
  matches_iff check_2a9fef91f002_8 e cs
example : tests check_2a9fef91f002_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十九条（节选）　鼓励和引导乡村既有建筑按照规划要求改造建筑风貌。
政策表述与事项
-/
def check_bad13381ab3a_19 : Rule := ⟨"", [.encourage, .guide], .none, "乡村既有建筑按照规划要求改造建筑风貌"⟩
theorem rule_bad13381ab3a_19 (e : Evidence) (cs : List Claim) :
    review check_bad13381ab3a_19 e cs = .matchesText ↔ applies check_bad13381ab3a_19 e cs :=
  matches_iff check_bad13381ab3a_19 e cs
example : tests check_bad13381ab3a_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十七条（节选）　鼓励成年公民面对不法行为和重大险情时，勇于保护国家、集体利益和人民群众的生命财产安全。
政策表述与事项
-/
def check_6ec67b33b8f9_17 : Rule := ⟨"", [.encourage], .none, "成年公民面对不法行为和重大险情时，勇于保护国家、集体利益和人民群众的生命财产安全"⟩
theorem rule_6ec67b33b8f9_17 (e : Evidence) (cs : List Claim) :
    review check_6ec67b33b8f9_17 e cs = .matchesText ↔ applies check_6ec67b33b8f9_17 e cs :=
  matches_iff check_6ec67b33b8f9_17 e cs
example : tests check_6ec67b33b8f9_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
