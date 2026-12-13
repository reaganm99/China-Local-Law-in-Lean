import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第三条（节选）　本条例所称城市综合管理，是指市、县（区）人民政府及相关部门依法对城市公共基础设施、市容环境、环境保护、园林绿化、公共水域等公共事务和秩序进行服务和管理的活动。
定义的属类与限定语核对
-/
def check_b51ae05c5074_3 : Rule :=
  ⟨"城市综合管理", "市、县（区）人民政府及相关部门依法对城市公共基础设施、市容环境、环境保护、园林绿化、公共水域等公共事务和秩序进行服务和管理", "活动", []⟩
theorem rule_b51ae05c5074_3 (e : Evidence) :
    review check_b51ae05c5074_3 e = .matched ↔ fits check_b51ae05c5074_3 e :=
  matched_iff check_b51ae05c5074_3 e
example : tests check_b51ae05c5074_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
