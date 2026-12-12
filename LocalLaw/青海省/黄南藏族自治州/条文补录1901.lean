import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十五条（节选）　鼓励电子商务平台和外卖、快递企业与环卫单位、回收企业等开展多方合作，规范回收快递包装、外卖餐盒等一次性塑料废弃物。
政策表述与事项
-/
def check_1eb94c265baf_15 : Rule := ⟨"", [.encourage], .none, "电子商务平台和外卖、快递企业与环卫单位、回收企业等开展多方合作，规范回收快递包装、外卖餐盒等一次性塑料废弃物"⟩
theorem rule_1eb94c265baf_15 (e : Evidence) (cs : List Claim) :
    review check_1eb94c265baf_15 e cs = .matchesText ↔ applies check_1eb94c265baf_15 e cs :=
  matches_iff check_1eb94c265baf_15 e cs
example : tests check_1eb94c265baf_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
