import Std

/- 《温州市教育设施规划建设管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
-/

namespace LocalLaw.«浙江省».«温州市».«温州市教育设施规划建设管理条例»

/- 原文
第二十四条　在教育设施或其规划用地周边选址建设的其他建设项目，可能影响教育设施正常使用的，自然资源和规划主管部门在核发建设项目用地预审与选址意见书或者确定规划条件前，应当及时征求教育设施使用单位、相关教育主管部门的意见。
前款规定的建设项目确将影响教育设施正常使用的，建设单位应当与教育设施使用单位、教育主管部门先行协商解决。涉及教育设施改建的，按照不低于原建设标准组织实施。
-/

/- 教育设施周边项目的征求意见程序。周边其他建设项目可能影响教育设施正常使用的，应在核发用地预审与选址意见书或确定规划条件前征求两个单位的意见。 -/
def consultationCompliant (nearby mayAffect consultedUserBefore consultedAuthorityBefore : Bool) : Bool :=
  !(nearby && mayAffect) || (consultedUserBefore && consultedAuthorityBefore)

theorem consultation_requires_education_authority (consultedUserBefore : Bool) :
    consultationCompliant true true consultedUserBefore false = false := by
  cases consultedUserBefore <;> decide

example : consultationCompliant true true true true = true := by decide
example : consultationCompliant true true true false = false := by decide
example : consultationCompliant true false false false = true := by decide

/- 原文
第二十五条　除按照规定停止办学的外，教育设施确需依法拆除或者调整为其他用途的，应当先行采取整体搬迁、临时过渡、就近分流等方式妥善安置学生，并保障正常的教学秩序。
-/

/- 依法拆除教育设施或者改变用途前的学生安置。确需依法拆除或改变用途时，除按规定停止办学外，应先妥善安置学生并保障正常教学秩序。 -/
def relocationCompliant (dismantle repurpose lawfullyNecessary ceasedUnderRules
    priorPlacement teachingContinuity : Bool) : Bool :=
  !((dismantle || repurpose) && lawfullyNecessary && !ceasedUnderRules) ||
    (priorPlacement && teachingContinuity)

theorem relocation_requires_teaching_continuity (dismantle repurpose : Bool)
    (changeRequested : (dismantle || repurpose) = true) :
    relocationCompliant dismantle repurpose true false true false = false := by
  simp [relocationCompliant, changeRequested]

example : relocationCompliant true false true false true true = true := by decide
example : relocationCompliant false true true false true false = false := by decide
example : relocationCompliant true false true true false false = true := by decide

end LocalLaw.«浙江省».«温州市».«温州市教育设施规划建设管理条例»
