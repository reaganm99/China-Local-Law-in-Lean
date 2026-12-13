import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十八条（节选）　本条例所称的重大会展活动，是指在本市举办的规模大、影响广、辐射带动作用强的品牌会展活动和符合本市产业发展方向、具有发展潜力的会展活动。
定义的属类与限定语核对
-/
def check_f2fc287c1390_38 : Rule :=
  ⟨"重大会展活动", "在本市举办的规模大、影响广、辐射带动作用强的品牌会展活动和符合本市产业发展方向、具有发展潜力", "会展活动", []⟩
theorem rule_f2fc287c1390_38 (e : Evidence) :
    review check_f2fc287c1390_38 e = .matched ↔ fits check_f2fc287c1390_38 e :=
  matched_iff check_f2fc287c1390_38 e
example : tests check_f2fc287c1390_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二条（节选）　本条例所称的城市绿化，是指在城市规划区和县城规划区范围内栽种植物和利用自然条件以改善城市生态、保护环境，为居民提供游憩场地和美化城市景观的活动。
定义的属类与限定语核对
-/
def check_4dd4e4997210_2 : Rule :=
  ⟨"城市绿化", "在城市规划区和县城规划区范围内栽种植物和利用自然条件以改善城市生态、保护环境，为居民提供游憩场地和美化城市景观", "活动", []⟩
theorem rule_4dd4e4997210_2 (e : Evidence) :
    review check_4dd4e4997210_2 e = .matched ↔ fits check_4dd4e4997210_2 e :=
  matched_iff check_4dd4e4997210_2 e
example : tests check_4dd4e4997210_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
