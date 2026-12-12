import Std

/- 《泰州市标准化条例》
泰州市人民代表大会常务委员会 · 索引公布日 2020-01-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市标准化条例»

/- 原文
第七条　为满足本市自然条件、风俗习惯等特殊技术要求，经省标准化行政主管部门批准，市标准化行政主管部门可以制定泰州市地方标准（以下简称市地方标准）。
市地方标准为推荐性标准。
-/

/- 泰州市标准化行政主管部门制定市地方标准的许可条件。将服务于本市特殊技术要求与省标准化行政主管部门批准分别抽象为布尔值，二者均具备时可以制定市地方标准。 -/
def mayFormulateCityStandard (meetsLocalTechnicalPurpose provincialApproval : Bool) : Bool :=
  meetsLocalTechnicalPurpose && provincialApproval

theorem cityStandardNeedsProvincialApproval (meetsLocalTechnicalPurpose : Bool) :
    mayFormulateCityStandard meetsLocalTechnicalPurpose false = false := by
  cases meetsLocalTechnicalPurpose <;> decide

example : mayFormulateCityStandard true true = true := by decide
example : mayFormulateCityStandard true false = false := by decide
example : mayFormulateCityStandard false true = false := by decide

/- 原文
第二十条　取得良好经济社会效益的市地方标准、企业标准、团体标准，可以由标准化行政主管部门和有关行政主管部门推荐申请转化为江苏省地方标准、行业标准或者国家标准。
-/

/- 具备良好经济社会效益的标准申请转化的推荐范围。将标准类别和目标类别分别建模。标准化行政主管部门和有关行政主管部门可以推荐取得良好经济社会效益的市地方标准、企业标准或团体标准申请转化为江苏省地方标准、行业标准或国家标准。模型判定推荐对象与目标范围，不判定转化结果。 -/
inductive ConversionStandardOrigin where
  | cityLocal | enterprise | group | other

inductive ConversionStandardTarget where
  | jiangsuLocal | industry | national | other

def eligibleForConversionRecommendation (origin : ConversionStandardOrigin)
    (target : ConversionStandardTarget) (goodBenefits : Bool) : Bool :=
  match origin, target with
  | .other, _ | _, .other => false
  | _, _ => goodBenefits

theorem conversionRecommendationRequiresBenefits (origin : ConversionStandardOrigin)
    (target : ConversionStandardTarget) :
    eligibleForConversionRecommendation origin target false = false := by
  cases origin <;> cases target <;> decide

example : eligibleForConversionRecommendation .enterprise .industry true = true := by decide
example : eligibleForConversionRecommendation .group .national false = false := by decide
example : eligibleForConversionRecommendation .cityLocal .other true = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市标准化条例»
