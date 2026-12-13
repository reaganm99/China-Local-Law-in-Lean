import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十一条（节选）　鼓励农业技术推广人员在完成本职工作基础上，按照相关规定程序，采取技术入股、技术承包、技术咨询等形式为新型农业经营主体提供增值服务，并按照约定获取报酬。
政策表述与事项
-/
def check_fd0676113048_51 : Rule := ⟨"", [.encourage], .none, "农业技术推广人员在完成本职工作基础上，按照相关规定程序，采取技术入股、技术承包、技术咨询等形式为新型农业经营主体提供增值服务，并按照约定获取报酬"⟩
theorem rule_fd0676113048_51 (e : Evidence) (cs : List Claim) :
    review check_fd0676113048_51 e cs = .matchesText ↔ applies check_fd0676113048_51 e cs :=
  matches_iff check_fd0676113048_51 e cs
example : tests check_fd0676113048_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
