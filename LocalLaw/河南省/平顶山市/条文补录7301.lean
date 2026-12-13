import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第三条（节选）　本条例所称城市公共汽车客运，是指在市、县（市）、石龙区人民政府确定的区域内，利用公共汽车，按照核定的线路、站点、时间、票价运营，为社会公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_010104d99d63_3 : Rule :=
  ⟨"城市公共汽车客运", "在市、县（市）、石龙区人民政府确定的区域内，利用公共汽车，按照核定的线路、站点、时间、票价运营，为社会公众提供基本出行服务", "活动", []⟩
theorem rule_010104d99d63_3 (e : Evidence) :
    review check_010104d99d63_3 e = .matched ↔ fits check_010104d99d63_3 e :=
  matched_iff check_010104d99d63_3 e
example : tests check_010104d99d63_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
