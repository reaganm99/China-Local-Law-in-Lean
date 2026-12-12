import Std

/- 《南通市人才发展促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2018-02-05，施行日 2018-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
-/

namespace LocalLaw.«江苏省».«南通市».«南通市人才发展促进条例»

/- 原文
第二十条　对企业专业技术人员的职称评价，应当注重实绩。对应用型人才的职称评价，不将论文等作为限制性条件。
畅通海外人才（含外籍人才）职称评审渠道，在本市企业工作的海外人才，可以参照本地专业技术人才标准，按照实际工作经历直接申报相应职称。
-/

/- 海外人才直接申报职称。在本市企业工作的海外人才（含外籍人才）可按实际工作经历直接申报相应职称，可参照本地专业技术人才标准 -/
def eligibleForOverseasDirectApplication
    (overseasTalent worksForLocalEnterprise appliesBasedOnActualExperience : Bool) : Bool :=
  overseasTalent && worksForLocalEnterprise && appliesBasedOnActualExperience

theorem overseasDirectApplication (overseasTalent worksForLocalEnterprise actualExperience : Bool) :
    eligibleForOverseasDirectApplication overseasTalent worksForLocalEnterprise actualExperience = true ↔
      overseasTalent = true ∧ worksForLocalEnterprise = true ∧ actualExperience = true := by
  simp [eligibleForOverseasDirectApplication, Bool.and_eq_true, and_assoc]

example : eligibleForOverseasDirectApplication true true true = true := by decide
example : eligibleForOverseasDirectApplication true false true = false := by decide

/- 原文
第二十二条　技工院校毕业生参加企事业单位招聘、确定工资起点标准、职称评定、职位晋升和参加专业技术资格考试，按照有关规定参照普通高等院校、中等职业学校同学历层次毕业生同等对待。
-/

/- 技工院校毕业生同等对待。在列明的五类事项中，按有关规定参照普通高等院校、中等职业学校同学历层次毕业生同等对待 -/
inductive GraduateMatter where
  | recruitment | startingWage | titleEvaluation | promotion | technicalQualificationExam | other
  deriving DecidableEq

def technicalSchoolEqualTreatment
    (technicalSchoolGraduate sameEducationLevel applicableProvisions : Bool)
    (matter : GraduateMatter) : Bool :=
  technicalSchoolGraduate && sameEducationLevel && applicableProvisions &&
    decide (matter ≠ .other)

theorem equalTreatmentForTitleEvaluation (graduate sameLevel provisions : Bool) :
    technicalSchoolEqualTreatment graduate sameLevel provisions .titleEvaluation = true ↔
      graduate = true ∧ sameLevel = true ∧ provisions = true := by
  simp [technicalSchoolEqualTreatment, Bool.and_eq_true, and_assoc]

example : technicalSchoolEqualTreatment true true true .promotion = true := by decide
example : technicalSchoolEqualTreatment true false true .recruitment = false := by decide
example : technicalSchoolEqualTreatment true true true .other = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市人才发展促进条例»
