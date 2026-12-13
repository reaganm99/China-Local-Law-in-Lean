import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第十七条（节选）　支持建立区域性、有特色、规范化的零工市场，为灵活就业人员和用工主体信息交流、现场对接、即时到岗、权益维护等提供便利服务；
政策表述与事项
-/
def check_4ca68e2d3199_17 : Rule := ⟨"", [.support], .none, "建立区域性、有特色、规范化的零工市场，为灵活就业人员和用工主体信息交流、现场对接、即时到岗、权益维护等提供便利服务"⟩
theorem rule_4ca68e2d3199_17 (e : Evidence) (cs : List Claim) :
    review check_4ca68e2d3199_17 e cs = .matchesText ↔ applies check_4ca68e2d3199_17 e cs :=
  matches_iff check_4ca68e2d3199_17 e cs
example : tests check_4ca68e2d3199_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
