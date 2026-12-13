import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三条（节选）　本条例所称城市管理，是指对城市规划建设、市政公用设施、市容环境卫生、园林绿化、污染防治等公共事务和秩序实施管理、服务的活动。
定义的属类与限定语核对
-/
def check_cbe634df6daf_3 : Rule :=
  ⟨"城市管理", "对城市规划建设、市政公用设施、市容环境卫生、园林绿化、污染防治等公共事务和秩序实施管理、服务", "活动", []⟩
theorem rule_cbe634df6daf_3 (e : Evidence) :
    review check_cbe634df6daf_3 e = .matched ↔ fits check_cbe634df6daf_3 e :=
  matched_iff check_cbe634df6daf_3 e
example : tests check_cbe634df6daf_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
