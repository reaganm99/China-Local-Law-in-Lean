import Std

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2017-01-18，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国农业技术推广法》办法»

/- 原文
第十三条　地方各级国家农业技术推广机构的专业技术人员应当具有相应的专业技术水平，符合岗位职责要求。
除国家另有规定外，地方各级国家农业技术推广机构新聘用人员应当面向社会公开招聘。招聘的专业技术人员应当具有有关专业大专以上学历。
-/

/- 推广机构公开招聘及学历条件。地方各级国家农业技术推广机构新聘人员，除国家另有规定外应公开招聘；招聘的专业技术人员须具有有关专业大专以上学历。 -/
def recruitmentRequirementsMet
    (nationalException publicRecruitment professionalRole relevantCollegeDegree : Bool) : Bool :=
  (nationalException || publicRecruitment) && (!professionalRole || relevantCollegeDegree)

theorem recruitmentExceptionRetainsEducation (publicRecruitment relevantCollegeDegree : Bool) :
    recruitmentRequirementsMet true publicRecruitment true relevantCollegeDegree =
      relevantCollegeDegree := rfl

example : recruitmentRequirementsMet false true true true = true := rfl
example : recruitmentRequirementsMet false false true true = false := rfl
example : recruitmentRequirementsMet true false true false = false := rfl

/- 原文
第二十九条　地方各级人民政府应当按照下列途径筹集农业技术推广专项资金，实行专款专用：
（一）财政拨款；
（二）农业发展基金中提取一定比例的资金；
（三）各类组织提供的贷款、捐赠等。
省级财政对重大农业技术推广给予补助。
-/

/- 专项资金筹集渠道与专款专用。财政拨款、农业发展基金按比例提取、各类组织贷款或捐赠等为列明的筹资途径，资金实行专款专用。 -/
inductive FundingChannel where
  | budgetAppropriation
  | agriculturalFundShare
  | organizationalFinancing
  | other

def listedChannelWithDedicatedUse (channel : FundingChannel) (dedicatedUse : Bool) : Bool :=
  match channel with
  | .budgetAppropriation | .agriculturalFundShare | .organizationalFinancing => dedicatedUse
  | .other => false

theorem diversionFailsDedicatedUse (channel : FundingChannel) :
    listedChannelWithDedicatedUse channel false = false := by
  cases channel <;> rfl

example : listedChannelWithDedicatedUse .budgetAppropriation true = true := rfl
example : listedChannelWithDedicatedUse .agriculturalFundShare false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国农业技术推广法》办法»
