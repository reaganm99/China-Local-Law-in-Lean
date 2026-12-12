import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十三条（节选）　鼓励车站、大型商场、医疗机构、景区景点等人员密集的场所或者单位，配备母婴室等便民设施，建立志愿服务站点。
政策表述与事项
-/
def check_67b52c40a270_23 : Rule := ⟨"", [.encourage], .none, "车站、大型商场、医疗机构、景区景点等人员密集的场所或者单位，配备母婴室等便民设施，建立志愿服务站点"⟩
theorem rule_67b52c40a270_23 (e : Evidence) (cs : List Claim) :
    review check_67b52c40a270_23 e cs = .matchesText ↔ applies check_67b52c40a270_23 e cs :=
  matches_iff check_67b52c40a270_23 e cs
example : tests check_67b52c40a270_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十六条（节选）　鼓励和支持社会资本建设与运营畜禽养殖废弃物处理企业，推进畜禽养殖污染第三方处理。
政策表述与事项
-/
def check_bbfb52fcf1b7_16 : Rule := ⟨"", [.encourage, .support], .none, "社会资本建设与运营畜禽养殖废弃物处理企业，推进畜禽养殖污染第三方处理"⟩
theorem rule_bbfb52fcf1b7_16 (e : Evidence) (cs : List Claim) :
    review check_bbfb52fcf1b7_16 e cs = .matchesText ↔ applies check_bbfb52fcf1b7_16 e cs :=
  matches_iff check_bbfb52fcf1b7_16 e cs
example : tests check_bbfb52fcf1b7_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第七条（节选）　支持农村集体经济组织发展壮大集体经济，增加村集体收入，促进颐养之家发展。
政策表述与事项
-/
def check_0ea7872f2569_7 : Rule := ⟨"", [.support], .none, "农村集体经济组织发展壮大集体经济，增加村集体收入，促进颐养之家发展"⟩
theorem rule_0ea7872f2569_7 (e : Evidence) (cs : List Claim) :
    review check_0ea7872f2569_7 e cs = .matchesText ↔ applies check_0ea7872f2569_7 e cs :=
  matches_iff check_0ea7872f2569_7 e cs
example : tests check_0ea7872f2569_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
