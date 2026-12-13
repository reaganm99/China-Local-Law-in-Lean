import Std

/- 《呼和浩特市节约用水管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市节约用水管理条例»

/- 原文
第三十条　新建、改建、扩建的农业灌溉建设项目，在向水行政主管部门报送取水许可申请时，应当提交建设项目水资源论证报告书，不需要编制建设项目水资源论证报告书的，应当提交建设项目水资源论证表。
新建、改建、扩建的农业灌溉设施应当符合节水灌溉标准；已建成的灌溉设施不符合节水灌溉标准的，应当有计划地完成节水改造。
-/

/- 新建、改建、扩建的农业灌溉建设项目申请取水许可。报送申请时，按是否需要编制水资源论证报告书，确定提交报告书或者论证表。 -/
inductive WaterAssessmentDocument where
  | report
  | form
  deriving DecidableEq

def requiredWaterAssessment (coveredProject submittingApplication needsReport : Bool) :
    Option WaterAssessmentDocument :=
  if coveredProject && submittingApplication then
    some (if needsReport then .report else .form)
  else
    none

theorem reportRequiredOnApplication :
    requiredWaterAssessment true true true = some .report := rfl

example : requiredWaterAssessment true true false = some .form := rfl
example : requiredWaterAssessment true false true = none := rfl
example : requiredWaterAssessment false true true = none := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市节约用水管理条例»
