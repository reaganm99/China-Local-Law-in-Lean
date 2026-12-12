import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十四条（节选）　鼓励单位和个人开展扶老、救孤、助残、优抚、恤病、助学、赈灾等慈善公益活动，依法保障慈善活动当事人的合法权益。
政策表述与事项
-/
def check_fadb820f5d6d_24 : Rule := ⟨"", [.encourage], .none, "单位和个人开展扶老、救孤、助残、优抚、恤病、助学、赈灾等慈善公益活动，依法保障慈善活动当事人的合法权益"⟩
theorem rule_fadb820f5d6d_24 (e : Evidence) (cs : List Claim) :
    review check_fadb820f5d6d_24 e cs = .matchesText ↔ applies check_fadb820f5d6d_24 e cs :=
  matches_iff check_fadb820f5d6d_24 e cs
example : tests check_fadb820f5d6d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十九条（节选）　鼓励公共场所管理者、公共交通工具经营者等利用自身资源刊播公益广告，营造文明向上的社会氛围。
政策表述与事项
-/
def check_fadb820f5d6d_29 : Rule := ⟨"", [.encourage], .none, "公共场所管理者、公共交通工具经营者等利用自身资源刊播公益广告，营造文明向上的社会氛围"⟩
theorem rule_fadb820f5d6d_29 (e : Evidence) (cs : List Claim) :
    review check_fadb820f5d6d_29 e cs = .matchesText ↔ applies check_fadb820f5d6d_29 e cs :=
  matches_iff check_fadb820f5d6d_29 e cs
example : tests check_fadb820f5d6d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
