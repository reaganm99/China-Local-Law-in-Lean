import Std

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
-/

namespace LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例»

/- 原文
第十六条　农高区应当根据国土空间规划，结合功能定位，坚持农地农用，创新土地管理和供应方式，加强土地用途管制，节约集约使用土地。
-/

/- 土地使用的规划、定位和用途。核对农高区土地使用是否符合国土空间规划和功能定位，并核对农地用途、用途管制和节约集约要求。 -/
def landUseConditions (followsPlan fitsFunction agriculturalLand agriculturalUse
    respectsUseControls efficientUse : Bool) : Bool :=
  followsPlan && fitsFunction && (!agriculturalLand || agriculturalUse) &&
    respectsUseControls && efficientUse

theorem divertedAgriculturalLandFails :
    landUseConditions true true true false true true = false := rfl

example : landUseConditions true true true true true true = true := rfl
example : landUseConditions true true true false true true = false := rfl
example : landUseConditions true true false false true true = true := rfl
example : landUseConditions false true true true true true = false := rfl

/- 原文
第四十四条　农高区实施和深化行政审批改革，创新管理服务方式，优化审批流程，完善联审联批、绿色通道、全程代办等服务措施，加强事中事后监管。
-/

/- 审批服务措施与监管。区内审批改革应涵盖联合审查审批、绿色通道、全程代办，并加强事中和事后监管。 -/
def approvalMeasuresCovered (jointReview greenChannel fullAgency duringOversight
    followUpOversight : Bool) : Bool :=
  jointReview && greenChannel && fullAgency && duringOversight && followUpOversight

theorem approvalReformNeedsFollowUp :
    approvalMeasuresCovered true true true true false = false := rfl

example : approvalMeasuresCovered true true true true true = true := rfl
example : approvalMeasuresCovered true true true true false = false := rfl
example : approvalMeasuresCovered true true false true true = false := rfl

end LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例»
