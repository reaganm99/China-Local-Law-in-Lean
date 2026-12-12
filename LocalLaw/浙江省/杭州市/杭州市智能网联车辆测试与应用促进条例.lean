import Std

/- 《杭州市智能网联车辆测试与应用促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-04-03，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市智能网联车辆测试与应用促进条例»

/- 原文
第七条　智能网联车辆道路测试、创新应用区域或者路段的具体范围，由市经济和信息化主管部门会同市交通运输、城市管理等部门和市公安机关交通管理部门初步划定，征求有关区、县（市）人民政府的意见后，报经市人民政府同意，并向社会公布。
智能网联车辆道路测试、创新应用区域或者路段的划定，应当综合考虑道路基础设施对自动驾驶功能的支持程度、现有道路通行秩序和智能网联车辆道路测试、创新应用需求。
智能网联车辆道路测试、创新应用区域或者路段应当设置必要的标识或者提示信息。
-/

/- 道路测试、创新应用区域或者路段的公布程序。以会同有关部门初划、征求有关区县（市）政府意见和市政府同意为公布的程序条件 -/
def publicationConditions (jointDraft localConsultation cityConsent : Bool) : Bool :=
  jointDraft && localConsultation && cityConsent

theorem publicationRequiresCityConsent :
    publicationConditions true true false = false := by decide

example : publicationConditions true true true = true := by decide
example : publicationConditions true false true = false := by decide

/- 原文
第三十一条　有关主管部门在智能网联车辆道路测试、创新应用监督管理工作中出现失误，符合下列条件的，对有关部门和个人不作负面评价：
（一）未违反法律、法规禁止性、义务性规定；
（二）决策程序符合法律、法规规定；
（三）勤勉尽责、未牟取私利；
（四）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 主管部门监督管理失误的评价。监管失误符合合法、程序合规、勤勉无私及三种补救情形之一时，对有关部门和个人不作负面评价 -/
def noNegativeEvaluation
    (oversightError lawful properProcedure diligent noPrivateGain
      recoveredLoss removedEffects preventedHarm : Bool) : Bool :=
  oversightError && lawful && properProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedEffects || preventedHarm)

theorem removingAdverseEffectsSuffices (recoveredLoss preventedHarm : Bool) :
    noNegativeEvaluation true true true true true recoveredLoss true preventedHarm =
      true := by
  cases recoveredLoss <;> rfl

example : noNegativeEvaluation true true true true true false false true = true := by decide
example : noNegativeEvaluation true true true true false true true true = false := by decide
example : noNegativeEvaluation true true true true true false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市智能网联车辆测试与应用促进条例»
