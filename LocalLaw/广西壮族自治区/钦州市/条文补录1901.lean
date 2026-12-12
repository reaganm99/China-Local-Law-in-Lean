import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十一条（节选）　鼓励、支持有条件的传统村落发展乡村旅游，推动重点旅游景区建设与传统村落旅游开发深度融合。
政策表述与资格
-/
def check_7e4f1afb9755_31 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "传统村落发展乡村旅游，推动重点旅游景区建设与传统村落旅游开发深度融合"⟩
theorem rule_7e4f1afb9755_31 (e : Evidence) (cs : List Claim) :
    review check_7e4f1afb9755_31 e cs = .matchesText ↔ applies check_7e4f1afb9755_31 e cs :=
  matches_iff check_7e4f1afb9755_31 e cs
example : tests check_7e4f1afb9755_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十二条（节选）　鼓励、支持利用互联网、物联网、人工智能等现代信息技术，建设传统村落数字化服务平台、数字博物馆以及开发数字化创意产品等，促进传统村落文化资源的共享、展示和传播。
政策表述与事项
-/
def check_7e4f1afb9755_32 : Rule := ⟨"", [.encourage, .support], .none, "利用互联网、物联网、人工智能等现代信息技术，建设传统村落数字化服务平台、数字博物馆以及开发数字化创意产品等，促进传统村落文化资源的共享、展示和传播"⟩
theorem rule_7e4f1afb9755_32 (e : Evidence) (cs : List Claim) :
    review check_7e4f1afb9755_32 e cs = .matchesText ↔ applies check_7e4f1afb9755_32 e cs :=
  matches_iff check_7e4f1afb9755_32 e cs
example : tests check_7e4f1afb9755_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十四条（节选）　鼓励、支持单位和个人以劳务、捐赠、投资、入股、租赁、设立基金、提供技术服务等方式，参与传统村落保护与利用。
政策表述与事项
-/
def check_7e4f1afb9755_34 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人以劳务、捐赠、投资、入股、租赁、设立基金、提供技术服务等方式，参与传统村落保护与利用"⟩
theorem rule_7e4f1afb9755_34 (e : Evidence) (cs : List Claim) :
    review check_7e4f1afb9755_34 e cs = .matchesText ↔ applies check_7e4f1afb9755_34 e cs :=
  matches_iff check_7e4f1afb9755_34 e cs
example : tests check_7e4f1afb9755_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十二条（节选）　鼓励推广立体式停车场（位）建设，提高停车场建设的土地利用效率。
政策表述与事项
-/
def check_4110ab6fce75_12 : Rule := ⟨"", [.encourage], .none, "推广立体式停车场（位）建设，提高停车场建设的土地利用效率"⟩
theorem rule_4110ab6fce75_12 (e : Evidence) (cs : List Claim) :
    review check_4110ab6fce75_12 e cs = .matchesText ↔ applies check_4110ab6fce75_12 e cs :=
  matches_iff check_4110ab6fce75_12 e cs
example : tests check_4110ab6fce75_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
