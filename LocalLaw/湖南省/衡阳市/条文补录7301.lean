import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第三条（节选）　本条例所称农业生产经营组织，是指农村集体经济组织、农民专业合作经济组织、农业企业和其他从事农业生产经营的组织。
定义的属类与限定语核对
-/
def check_d9b303518fd9_3 : Rule :=
  ⟨"农业生产经营组织", "农村集体经济组织、农民专业合作经济组织、农业企业和其他从事农业生产经营", "组织", []⟩
theorem rule_d9b303518fd9_3 (e : Evidence) :
    review check_d9b303518fd9_3 e = .matched ↔ fits check_d9b303518fd9_3 e :=
  matched_iff check_d9b303518fd9_3 e
example : tests check_d9b303518fd9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
