import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三条（节选）　本条例所称城市管理，是指对城市规划建设、市政公用设施、市容环境卫生、城市绿化、物业管理、公共空间、环境保护、道路交通、安全与应急等公共事务和秩序实施管理、服务的活动。
定义的属类与限定语核对
-/
def check_b173d151d448_3 : Rule :=
  ⟨"城市管理", "对城市规划建设、市政公用设施、市容环境卫生、城市绿化、物业管理、公共空间、环境保护、道路交通、安全与应急等公共事务和秩序实施管理、服务", "活动", []⟩
theorem rule_b173d151d448_3 (e : Evidence) :
    review check_b173d151d448_3 e = .matched ↔ fits check_b173d151d448_3 e :=
  matched_iff check_b173d151d448_3 e
example : tests check_b173d151d448_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
