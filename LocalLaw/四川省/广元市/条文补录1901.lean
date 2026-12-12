import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十五条（节选）　鼓励市场主体与高等院校、科研机构开展联合创新攻关，创办科技企业孵化器、众创空间和技术转移机构等科技服务机构，促进科技成果转化。
政策表述与事项
-/
def check_d8e580e6f49d_15 : Rule := ⟨"", [.encourage], .none, "市场主体与高等院校、科研机构开展联合创新攻关，创办科技企业孵化器、众创空间和技术转移机构等科技服务机构，促进科技成果转化"⟩
theorem rule_d8e580e6f49d_15 (e : Evidence) (cs : List Claim) :
    review check_d8e580e6f49d_15 e cs = .matchesText ↔ applies check_d8e580e6f49d_15 e cs :=
  matches_iff check_d8e580e6f49d_15 e cs
example : tests check_d8e580e6f49d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
