import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第三条（节选）　本办法所称餐饮业，是指通过即时加工制作、商业销售或者服务性劳动等方式，向消费者提供食品和消费场所及设施的食品生产经营行业。
定义的属类与限定语核对
-/
def check_314e030b4cd6_3 : Rule :=
  ⟨"餐饮业", "通过即时加工制作、商业销售或者服务性劳动等方式，向消费者提供食品和消费场所及设施", "食品生产经营行业", []⟩
theorem rule_314e030b4cd6_3 (e : Evidence) :
    review check_314e030b4cd6_3 e = .matched ↔ fits check_314e030b4cd6_3 e :=
  matched_iff check_314e030b4cd6_3 e
example : tests check_314e030b4cd6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
