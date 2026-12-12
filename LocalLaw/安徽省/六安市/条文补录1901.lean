import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第七条（节选）　鼓励、引导金融机构加大对民营企业、中小微企业的信贷投放，合理增加中长期贷款、信用贷款等，落实无还本续贷政策。
政策表述与事项
-/
def check_48e94eece620_7 : Rule := ⟨"", [.encourage, .guide], .none, "金融机构加大对民营企业、中小微企业的信贷投放，合理增加中长期贷款、信用贷款等，落实无还本续贷政策"⟩
theorem rule_48e94eece620_7 (e : Evidence) (cs : List Claim) :
    review check_48e94eece620_7 e cs = .matchesText ↔ applies check_48e94eece620_7 e cs :=
  matches_iff check_48e94eece620_7 e cs
example : tests check_48e94eece620_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十三条（节选）　鼓励在公共交通工具上采取播放音视频、发放宣传资料等适当方式，对文明行为进行宣传。
政策表述与事项
-/
def check_31e7b31fb763_33 : Rule := ⟨"", [.encourage], .none, "在公共交通工具上采取播放音视频、发放宣传资料等适当方式，对文明行为进行宣传"⟩
theorem rule_31e7b31fb763_33 (e : Evidence) (cs : List Claim) :
    review check_31e7b31fb763_33 e cs = .matchesText ↔ applies check_31e7b31fb763_33 e cs :=
  matches_iff check_31e7b31fb763_33 e cs
example : tests check_31e7b31fb763_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第六条（节选）　鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营。
政策表述与事项
-/
def check_fd6373e643ed_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营"⟩
theorem rule_fd6373e643ed_6 (e : Evidence) (cs : List Claim) :
    review check_fd6373e643ed_6 e cs = .matchesText ↔ applies check_fd6373e643ed_6 e cs :=
  matches_iff check_fd6373e643ed_6 e cs
example : tests check_fd6373e643ed_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第七条（节选）　鼓励设立心理工作室，为当事人提供心理辅导、情绪疏解、家庭关系调适等心理疏导服务。
政策表述与事项
-/
def check_9f4c4a6d8c16_7 : Rule := ⟨"", [.encourage], .none, "设立心理工作室，为当事人提供心理辅导、情绪疏解、家庭关系调适等心理疏导服务"⟩
theorem rule_9f4c4a6d8c16_7 (e : Evidence) (cs : List Claim) :
    review check_9f4c4a6d8c16_7 e cs = .matchesText ↔ applies check_9f4c4a6d8c16_7 e cs :=
  matches_iff check_9f4c4a6d8c16_7 e cs
example : tests check_9f4c4a6d8c16_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十四条（节选）　鼓励学术研究机构以及社会组织和个人对革命遗址遗迹及其所承载的革命文化开展学术研究，进行文艺创作和交流传播。
政策表述与事项
-/
def check_11cf1ac2f1c6_24 : Rule := ⟨"", [.encourage], .none, "学术研究机构以及社会组织和个人对革命遗址遗迹及其所承载的革命文化开展学术研究，进行文艺创作和交流传播"⟩
theorem rule_11cf1ac2f1c6_24 (e : Evidence) (cs : List Claim) :
    review check_11cf1ac2f1c6_24 e cs = .matchesText ↔ applies check_11cf1ac2f1c6_24 e cs :=
  matches_iff check_11cf1ac2f1c6_24 e cs
example : tests check_11cf1ac2f1c6_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
