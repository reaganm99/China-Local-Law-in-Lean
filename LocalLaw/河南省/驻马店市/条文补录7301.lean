import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第三条（节选）　本条例所称集中用餐，是指中小学校幼儿园通过食堂供餐或者从校外供餐单位订餐等形式，集中向学生和教职工提供食品的行为。
定义的属类与限定语核对
-/
def check_1074fba9df06_3 : Rule :=
  ⟨"集中用餐", "中小学校幼儿园通过食堂供餐或者从校外供餐单位订餐等形式，集中向学生和教职工提供食品", "行为", []⟩
theorem rule_1074fba9df06_3 (e : Evidence) :
    review check_1074fba9df06_3 e = .matched ↔ fits check_1074fba9df06_3 e :=
  matched_iff check_1074fba9df06_3 e
example : tests check_1074fba9df06_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
