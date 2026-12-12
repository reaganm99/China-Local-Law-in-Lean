import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十六条（节选）　鼓励和支持保税物流中心高质量运营，保障国际物流通道运行，促进跨境贸易自由化、便利化。
政策表述与事项
-/
def check_8dd29563165c_26 : Rule := ⟨"", [.encourage, .support], .none, "保税物流中心高质量运营，保障国际物流通道运行，促进跨境贸易自由化、便利化"⟩
theorem rule_8dd29563165c_26 (e : Evidence) (cs : List Claim) :
    review check_8dd29563165c_26 e cs = .matchesText ↔ applies check_8dd29563165c_26 e cs :=
  matches_iff check_8dd29563165c_26 e cs
example : tests check_8dd29563165c_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十七条（节选）　鼓励和支持市场开办者和经营者利用信息化、智能化手段采集和记录所销售的食品信息，建立健全食品安全追溯体系，并公示食品来源等信息。
政策表述与事项
-/
def check_28c996611771_17 : Rule := ⟨"", [.encourage, .support], .none, "市场开办者和经营者利用信息化、智能化手段采集和记录所销售的食品信息，建立健全食品安全追溯体系，并公示食品来源等信息"⟩
theorem rule_28c996611771_17 (e : Evidence) (cs : List Claim) :
    review check_28c996611771_17 e cs = .matchesText ↔ applies check_28c996611771_17 e cs :=
  matches_iff check_28c996611771_17 e cs
example : tests check_28c996611771_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十九条（节选）　鼓励单位、家庭和个人通过线上、线下交易等方式，促进闲置物品再利用。
政策表述与事项
-/
def check_d0bb90d4f38e_19 : Rule := ⟨"", [.encourage], .none, "单位、家庭和个人通过线上、线下交易等方式，促进闲置物品再利用"⟩
theorem rule_d0bb90d4f38e_19 (e : Evidence) (cs : List Claim) :
    review check_d0bb90d4f38e_19 e cs = .matchesText ↔ applies check_d0bb90d4f38e_19 e cs :=
  matches_iff check_d0bb90d4f38e_19 e cs
example : tests check_d0bb90d4f38e_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
