import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十条（节选）　倡导、鼓励就地取材和就简就便使用竹木制品、藤草制品、纸袋布袋等可降解绿色环保包装物，减少塑料袋等一次性塑料制品的使用。
政策表述与事项
-/
def check_1b92b0c33d88_20 : Rule := ⟨"", [.advocate, .encourage], .none, "就地取材和就简就便使用竹木制品、藤草制品、纸袋布袋等可降解绿色环保包装物，减少塑料袋等一次性塑料制品的使用"⟩
theorem rule_1b92b0c33d88_20 (e : Evidence) (cs : List Claim) :
    review check_1b92b0c33d88_20 e cs = .matchesText ↔ applies check_1b92b0c33d88_20 e cs :=
  matches_iff check_1b92b0c33d88_20 e cs
example : tests check_1b92b0c33d88_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十四条（节选）　鼓励和引导单位和个人在隆里古城依法开设博物馆、陈列馆等公共文化场所。
政策表述与事项
-/
def check_7f70057ee054_24 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人在隆里古城依法开设博物馆、陈列馆等公共文化场所"⟩
theorem rule_7f70057ee054_24 (e : Evidence) (cs : List Claim) :
    review check_7f70057ee054_24 e cs = .matchesText ↔ applies check_7f70057ee054_24 e cs :=
  matches_iff check_7f70057ee054_24 e cs
example : tests check_7f70057ee054_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
