import Std

/- 《成都市科技创新中心建设条例》
成都市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
-/

namespace LocalLaw.«四川省».«成都市».«成都市科技创新中心建设条例»

/- 原文
第三条　本市按照国家、四川省的战略部署，立足新发展阶段、贯彻新发展理念、构建新发展格局、推动高质量发展，将成都建设成创新载体多元、创新主体活跃、创新能力突出、创新人才集聚、创新环境优越的具有全国影响力的科技创新中心，引领带动西部地区高质量发展，为我国建设世界科技强国、实现高水平科技自立自强提供重要支撑。
-/

/- 第三条科技创新中心的目标特征。目标包括载体多元、主体活跃、能力突出、人才集聚、环境优越及具有全国影响力 -/
def innovationTarget (diverse active capable clustered favorable national : Bool) : Bool :=
  national && diverse && active && capable && clustered && favorable

theorem innovationTarget_requiresNationalInfluence (diverse active capable clustered favorable : Bool) :
    innovationTarget diverse active capable clustered favorable false = false := by
  rfl

example : innovationTarget true true true true true true = true := by decide
example : innovationTarget true true true true true false = false := by decide

/- 原文
第十条　本市突出主体集中、区域集中、资源集中，着力构建国家科技创新中心、西部（成都）科学城、综合性国家科学中心、天府实验室创新平台体系，提升城市科技创新策源能力。
-/

/- 第十条创新平台体系。列明四类创新平台 -/
inductive InnovationPlatform where
  | nationalInnovationCenter
  | westernScienceCity
  | nationalScienceCenter
  | tianfuLaboratory
  deriving DecidableEq

def innovationPlatforms : List InnovationPlatform :=
  [.nationalInnovationCenter, .westernScienceCity, .nationalScienceCenter, .tianfuLaboratory]

theorem tianfuIsListedPlatform : InnovationPlatform.tianfuLaboratory ∈ innovationPlatforms := by
  decide

example : innovationPlatforms.length = 4 := by decide
example : innovationPlatforms.length ≠ 3 := by decide

/- 原文
第十三条　本市围绕电子信息、生命科学、生态环境等优势领域，按照国家实验室标准组建天府实验室，建设国家实验室成都基地，打造战略科技力量。
天府实验室应当坚持问题导向，加快突破关键核心技术，着力解决影响制约国家发展全局和长远利益的重大科技问题。
-/

/- 第十三条第一款平台建设职责。本市按照国家实验室标准组建天府实验室并建设国家实验室成都基地 -/
def laboratoryEstablishment (setUpToNationalStandards buildChengduBase : Bool) : Bool :=
  setUpToNationalStandards && buildChengduBase

theorem laboratoryEstablishment_requiresChengduBase (setUp : Bool) :
    laboratoryEstablishment setUp false = false := by
  cases setUp <;> rfl

example : laboratoryEstablishment true true = true := by decide
example : laboratoryEstablishment true false = false := by decide

/- 原文
第四十八条　本市有关单位和个人在推进科技创新过程中，作出的决策未能实现预期目标，但符合法律法规以及国家、四川省和本市有关规定，且勤勉尽责、未牟取非法利益的，不作负面评价，依法免除相关责任。
本市有关单位和个人承担探索性强、不确定性高的科技计划项目，未能形成预期科技成果，但已严格履行科研项目合同，未违反诚信要求的，不作负面评价，依法免除相关责任。
-/

/- 第四十八条两款容错条件。分别记录推进科技创新的决策与探索性强且不确定性高的科技计划项目的容错条件 -/
def innovationRelief
    (decisionGoalMissed compliant diligent illegalGain exploratory uncertain
      resultMissed contractFulfilled integrityBreached : Bool) : Bool :=
  (decisionGoalMissed && compliant && diligent && !illegalGain) ||
  (exploratory && uncertain && resultMissed && contractFulfilled && !integrityBreached)

theorem innovationRelief_ofProjectConditions (missed compliant diligent gain : Bool) :
    innovationRelief missed compliant diligent gain true true true true false = true := by
  simp [innovationRelief]

example : innovationRelief true true true false false false false false false = true := by decide
example : innovationRelief true true true true true true true true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市科技创新中心建设条例»
