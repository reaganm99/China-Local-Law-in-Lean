import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十五条（节选）　鼓励城镇污水处理后循环使用，提高再生水用户规模，扩大再生水利用范围。
政策表述与事项
-/
def check_48e279dddc45_35 : Rule := ⟨"", [.encourage], .none, "城镇污水处理后循环使用，提高再生水用户规模，扩大再生水利用范围"⟩
theorem rule_48e279dddc45_35 (e : Evidence) (cs : List Claim) :
    review check_48e279dddc45_35 e cs = .matchesText ↔ applies check_48e279dddc45_35 e cs :=
  matches_iff check_48e279dddc45_35 e cs
example : tests check_48e279dddc45_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十八条（节选）　鼓励和引导农村集体经济组织、农民用水合作组织、农民和其他社会力量进行农田水利工程建设、运营和维护，保护农田水利工程设施，节约用水，保护生态环境，其合法权益受法律保护。
政策表述与事项
-/
def check_846b11b91c01_18 : Rule := ⟨"", [.encourage, .guide], .none, "农村集体经济组织、农民用水合作组织、农民和其他社会力量进行农田水利工程建设、运营和维护，保护农田水利工程设施，节约用水，保护生态环境，其合法权益受法律保护"⟩
theorem rule_846b11b91c01_18 (e : Evidence) (cs : List Claim) :
    review check_846b11b91c01_18 e cs = .matchesText ↔ applies check_846b11b91c01_18 e cs :=
  matches_iff check_846b11b91c01_18 e cs
example : tests check_846b11b91c01_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十八条（节选）　鼓励和引导饮用水水源二级保护区内的农牧户对畜禽粪污采取沼气发酵、堆肥还田、村企联合有机肥生产等方式，因地制宜开展农牧户畜禽养殖废弃物资源化利用和污染防治。
政策表述与事项
-/
def check_53f7e8d3f7b3_18 : Rule := ⟨"", [.encourage, .guide], .none, "饮用水水源二级保护区内的农牧户对畜禽粪污采取沼气发酵、堆肥还田、村企联合有机肥生产等方式，因地制宜开展农牧户畜禽养殖废弃物资源化利用和污染防治"⟩
theorem rule_53f7e8d3f7b3_18 (e : Evidence) (cs : List Claim) :
    review check_53f7e8d3f7b3_18 e cs = .matchesText ↔ applies check_53f7e8d3f7b3_18 e cs :=
  matches_iff check_53f7e8d3f7b3_18 e cs
example : tests check_53f7e8d3f7b3_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
