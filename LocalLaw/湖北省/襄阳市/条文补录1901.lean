import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第三十一条（节选）　鼓励和支持生活垃圾处理的科技创新，促进生活垃圾处理先进技术、工艺的研究开发与转化应用，提高生活垃圾再利用和资源化的科技水平。
政策表述与事项
-/
def check_c79171b821f6_31 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理的科技创新，促进生活垃圾处理先进技术、工艺的研究开发与转化应用，提高生活垃圾再利用和资源化的科技水平"⟩
theorem rule_c79171b821f6_31 (e : Evidence) (cs : List Claim) :
    review check_c79171b821f6_31 e cs = .matchesText ↔ applies check_c79171b821f6_31 e cs :=
  matches_iff check_c79171b821f6_31 e cs
example : tests check_c79171b821f6_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十八条（节选）　鼓励单位和个人开展助残助学、扶弱济困、赈灾救灾、紧急救助、环境保护等公益活动，保障公益活动当事人的合法权益。
政策表述与事项
-/
def check_67eb48eeb82e_18 : Rule := ⟨"", [.encourage], .none, "单位和个人开展助残助学、扶弱济困、赈灾救灾、紧急救助、环境保护等公益活动，保障公益活动当事人的合法权益"⟩
theorem rule_67eb48eeb82e_18 (e : Evidence) (cs : List Claim) :
    review check_67eb48eeb82e_18 e cs = .matchesText ↔ applies check_67eb48eeb82e_18 e cs :=
  matches_iff check_67eb48eeb82e_18 e cs
example : tests check_67eb48eeb82e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十三条（节选）　支持法律规定的机关和有关组织对污染长渠遗产水环境、破坏长渠遗产水生态等损害社会公共利益的行为，依法提起公益诉讼。
政策表述与事项
-/
def check_43be02072cd9_23 : Rule := ⟨"", [.support], .none, "法律规定的机关和有关组织对污染长渠遗产水环境、破坏长渠遗产水生态等损害社会公共利益的行为，依法提起公益诉讼"⟩
theorem rule_43be02072cd9_23 (e : Evidence) (cs : List Claim) :
    review check_43be02072cd9_23 e cs = .matchesText ↔ applies check_43be02072cd9_23 e cs :=
  matches_iff check_43be02072cd9_23 e cs
example : tests check_43be02072cd9_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十三条（节选）　鼓励和支持自然人、法人和非法人组织，依法成立非物质文化遗产研究机构，整理、翻译、出版非物质文化遗产原始文献、典籍、资料等，设立展示和传承场所，举办公益性非物质文化遗产展示活动。
政策表述与事项
-/
def check_0211900403ca_13 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织，依法成立非物质文化遗产研究机构，整理、翻译、出版非物质文化遗产原始文献、典籍、资料等，设立展示和传承场所，举办公益性非物质文化遗产展示活动"⟩
theorem rule_0211900403ca_13 (e : Evidence) (cs : List Claim) :
    review check_0211900403ca_13 e cs = .matchesText ↔ applies check_0211900403ca_13 e cs :=
  matches_iff check_0211900403ca_13 e cs
example : tests check_0211900403ca_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十五条（节选）　鼓励本市的非物质文化遗产代表性传承人、保护单位跨区域设立传承场所，与外地进行交流合作，协同开展传承实践。
政策表述与事项
-/
def check_0211900403ca_15 : Rule := ⟨"", [.encourage], .none, "本市的非物质文化遗产代表性传承人、保护单位跨区域设立传承场所，与外地进行交流合作，协同开展传承实践"⟩
theorem rule_0211900403ca_15 (e : Evidence) (cs : List Claim) :
    review check_0211900403ca_15 e cs = .matchesText ↔ applies check_0211900403ca_15 e cs :=
  matches_iff check_0211900403ca_15 e cs
example : tests check_0211900403ca_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
