import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十二条（节选）　鼓励物业服务人开展业务培训，加强行业自律，促进诚信经营，提高物业服务标准化水平。
政策表述与事项
-/
def check_b6f896f333dd_22 : Rule := ⟨"", [.encourage], .none, "物业服务人开展业务培训，加强行业自律，促进诚信经营，提高物业服务标准化水平"⟩
theorem rule_b6f896f333dd_22 (e : Evidence) (cs : List Claim) :
    review check_b6f896f333dd_22 e cs = .matchesText ↔ applies check_b6f896f333dd_22 e cs :=
  matches_iff check_b6f896f333dd_22 e cs
example : tests check_b6f896f333dd_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第七条（节选）　鼓励科研院所、高等学校与企业等合作，为科技成果转化与利用提供技术集成、推广等服务。
政策表述与事项
-/
def check_9b3688ca4533_7 : Rule := ⟨"", [.encourage], .none, "科研院所、高等学校与企业等合作，为科技成果转化与利用提供技术集成、推广等服务"⟩
theorem rule_9b3688ca4533_7 (e : Evidence) (cs : List Claim) :
    review check_9b3688ca4533_7 e cs = .matchesText ↔ applies check_9b3688ca4533_7 e cs :=
  matches_iff check_9b3688ca4533_7 e cs
example : tests check_9b3688ca4533_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十三条（节选）　鼓励依法利用河流、湖泊、草原、森林、湿地等开展生态旅游、乡村旅游，促进生态旅游业发展。
政策表述与事项
-/
def check_9b3688ca4533_43 : Rule := ⟨"", [.encourage], .none, "依法利用河流、湖泊、草原、森林、湿地等开展生态旅游、乡村旅游，促进生态旅游业发展"⟩
theorem rule_9b3688ca4533_43 (e : Evidence) (cs : List Claim) :
    review check_9b3688ca4533_43 e cs = .matchesText ↔ applies check_9b3688ca4533_43 e cs :=
  matches_iff check_9b3688ca4533_43 e cs
example : tests check_9b3688ca4533_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十四条（节选）　倡导公民绿色消费，践行文明、低碳、节俭的生活方式，自觉履行生态保护义务。
政策表述与事项
-/
def check_9b3688ca4533_44 : Rule := ⟨"", [.advocate], .none, "公民绿色消费，践行文明、低碳、节俭的生活方式，自觉履行生态保护义务"⟩
theorem rule_9b3688ca4533_44 (e : Evidence) (cs : List Claim) :
    review check_9b3688ca4533_44 e cs = .matchesText ↔ applies check_9b3688ca4533_44 e cs :=
  matches_iff check_9b3688ca4533_44 e cs
example : tests check_9b3688ca4533_44 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作。
政策表述与事项
-/
def check_42c965811658_8 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作"⟩
theorem rule_42c965811658_8 (e : Evidence) (cs : List Claim) :
    review check_42c965811658_8 e cs = .matchesText ↔ applies check_42c965811658_8 e cs :=
  matches_iff check_42c965811658_8 e cs
example : tests check_42c965811658_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
