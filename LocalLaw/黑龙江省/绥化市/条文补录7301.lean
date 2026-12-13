import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第三条（节选）　本条例所称城市公园，是指城市规划区内有良好园林绿化环境和完善的配套设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育、防灾避难等功能的开放性公益场所。
定义的属类与限定语核对
-/
def check_e1337683b5ad_3 : Rule :=
  ⟨"城市公园", "城市规划区内有良好园林绿化环境和完善的配套设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育、防灾避难等功能", "开放性公益场所", []⟩
theorem rule_e1337683b5ad_3 (e : Evidence) :
    review check_e1337683b5ad_3 e = .matched ↔ fits check_e1337683b5ad_3 e :=
  matched_iff check_e1337683b5ad_3 e
example : tests check_e1337683b5ad_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
