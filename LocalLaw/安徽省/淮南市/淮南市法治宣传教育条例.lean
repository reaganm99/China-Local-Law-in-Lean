import Std

/- 《淮南市法治宣传教育条例》
淮南市人民代表大会常务委员会 · 施行日 2015-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市法治宣传教育条例»

/- 原文
第二十九条　司法行政部门每年委托第三方对重点单位普法责任落实情况进行评估，评估结果报同级人民政府，并向社会公布。
-/

/- 重点单位普法责任评估。司法行政部门每年委托第三方评估重点单位普法责任落实情况，并将结果报同级人民政府及向社会公布。 -/
def annualAssessmentComplete (thirdPartyCommissioned
    keyUnitsAssessed reportedToSameLevelGovernment publiclyReleased : Bool) : Bool :=
  thirdPartyCommissioned && keyUnitsAssessed && reportedToSameLevelGovernment && publiclyReleased

theorem omittingPublicationFails (commissioned assessed reported : Bool) :
    annualAssessmentComplete commissioned assessed reported false = false := by
  simp [annualAssessmentComplete]

example : annualAssessmentComplete true true true true = true := rfl
example : annualAssessmentComplete true true false true = false := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市法治宣传教育条例»
