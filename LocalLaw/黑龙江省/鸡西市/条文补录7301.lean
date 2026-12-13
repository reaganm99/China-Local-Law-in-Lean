import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第三条（节选）　本条例所称城市二次供水是指城市新建、改建、扩建的民用和工业建筑物对水压要求超过城市供水管网正常服务水压，通过建设储存、加压等设施经管道供给用户和自用的供水方式。
定义的属类与限定语核对
-/
def check_8bd34c755d81_3 : Rule :=
  ⟨"城市二次供水", "城市新建、改建、扩建的民用和工业建筑物对水压要求超过城市供水管网正常服务水压，通过建设储存、加压等设施经管道供给用户和自用", "供水方式", []⟩
theorem rule_8bd34c755d81_3 (e : Evidence) :
    review check_8bd34c755d81_3 e = .matched ↔ fits check_8bd34c755d81_3 e :=
  matched_iff check_8bd34c755d81_3 e
example : tests check_8bd34c755d81_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
