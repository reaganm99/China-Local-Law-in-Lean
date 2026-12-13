import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第七条（节选）　鼓励茶叶生产经营主体按照安全、绿色、有机的农业规范标准管理茶园，提高茶园管理科学化、集约化、机械化、智能化水平。
政策表述与事项
-/
def check_da81aaf6bfe0_7 : Rule := ⟨"", [.encourage], .none, "茶叶生产经营主体按照安全、绿色、有机的农业规范标准管理茶园，提高茶园管理科学化、集约化、机械化、智能化水平"⟩
theorem rule_da81aaf6bfe0_7 (e : Evidence) (cs : List Claim) :
    review check_da81aaf6bfe0_7 e cs = .matchesText ↔ applies check_da81aaf6bfe0_7 e cs :=
  matches_iff check_da81aaf6bfe0_7 e cs
example : tests check_da81aaf6bfe0_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
