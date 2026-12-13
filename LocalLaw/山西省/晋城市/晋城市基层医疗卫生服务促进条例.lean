import Std

/- 《晋城市基层医疗卫生服务促进条例》
晋城市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市基层医疗卫生服务促进条例»

/- 原文
第三十六条　鼓励二级以上医院与县（市、区）级医院、基层医疗卫生机构组建医疗联合体，鼓励区域内专科医院与基层医疗卫生机构建立专科联盟合作体系。
-/

/- 第一项组建医疗联合体。按医院等级及两类合作机构判断鼓励情形 -/
def encouragedMedicalUnion (hospitalLevel : Nat) (hasCountyHospital hasPrimaryInstitution : Bool) : Bool :=
  decide (2 ≤ hospitalLevel) && hasCountyHospital && hasPrimaryInstitution

theorem levelOneOutsideUnionEncouragement (hasCountyHospital hasPrimaryInstitution : Bool) :
    encouragedMedicalUnion 1 hasCountyHospital hasPrimaryInstitution = false := by
  rfl

example : encouragedMedicalUnion 2 true true = true := by decide
example : encouragedMedicalUnion 3 false true = false := by decide

/- 原文
第四十三条　鼓励公民、法人和其他组织对基层医疗卫生工作进行社会监督。任何组织和个人对违反本条例规定的行为，有权向市、县（市、区）人民政府卫生健康主管部门和其他有关部门投诉、举报。
市、县（市、区）人民政府卫生健康主管部门应当加强基层医疗卫生服务投诉举报平台建设，拓宽投诉举报渠道，依法及时核查和处理，主动向举报人反馈相关处理情况或者处理意见，并对举报人的个人信息保密。
-/

/- 第二款举报处理。处理包括及时依法核处、反馈处理情况或者意见及对个人信息保密 -/
def adequateReportHandling (timelyLawfulHandling feedbackOnStatus feedbackOnOpinion confidential : Bool) : Bool :=
  timelyLawfulHandling && (feedbackOnStatus || feedbackOnOpinion) && confidential

theorem missingFeedbackFailsReportHandling (handled confidential : Bool) :
    adequateReportHandling handled false false confidential = false := by
  cases handled <;> rfl

example : adequateReportHandling true false true true = true := by decide
example : adequateReportHandling true true false false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市基层医疗卫生服务促进条例»
