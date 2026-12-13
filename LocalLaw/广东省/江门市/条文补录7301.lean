import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第二条（节选）　本条例所称山体保护，是指对山体的地质地貌、自然景观、人文景观等方面进行保护的活动。
定义的属类与限定语核对
-/
def check_9579775e6cac_2 : Rule :=
  ⟨"山体保护", "对山体的地质地貌、自然景观、人文景观等方面进行保护", "活动", []⟩
theorem rule_9579775e6cac_2 (e : Evidence) :
    review check_9579775e6cac_2 e = .matched ↔ fits check_9579775e6cac_2 e :=
  matched_iff check_9579775e6cac_2 e
example : tests check_9579775e6cac_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三条（节选）　本条例所称户外广告设施，是指在建筑物、构筑物外部空间，道路以及各类公共场地等载体上，采用各种形式设置，用于发布商业广告和公益广告的设施。
定义的属类与限定语核对
-/
def check_4b2525276af1_3 : Rule :=
  ⟨"户外广告设施", "在建筑物、构筑物外部空间，道路以及各类公共场地等载体上，采用各种形式设置，用于发布商业广告和公益广告", "设施", []⟩
theorem rule_4b2525276af1_3 (e : Evidence) :
    review check_4b2525276af1_3 e = .matched ↔ fits check_4b2525276af1_3 e :=
  matched_iff check_4b2525276af1_3 e
example : tests check_4b2525276af1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
