import Std

/- 《大庆市数据条例》
大庆市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市数据条例»

/- 原文
第四十七条　任何组织、个人有权对违法个人信息处理活动、非法处理或者非法交易数据等行为向有关部门投诉、举报，收到投诉、举报的部门应当依法及时处理，并将处理结果告知投诉、举报人。
-/

/- 投诉举报处理程序。有关部门收到该条所涉投诉或举报，应依法及时处理并告知投诉人或举报人处理结果 -/
def dataComplaintProcedureSatisfied
    (complaintReceived reportReceived promptLawfulHandling outcomeCommunicated : Bool) : Bool :=
  !(complaintReceived || reportReceived) || (promptLawfulHandling && outcomeCommunicated)

theorem complaintHandlingRequiresNotice :
    dataComplaintProcedureSatisfied true false true false = false := by decide

example : dataComplaintProcedureSatisfied false true true true = true := by decide
example : dataComplaintProcedureSatisfied false true false true = false := by decide

/- 原文
第五十条　公共管理和服务机构及其工作人员在数据流通交易、应用创新等先行先试工作中出现失误偏差，或者未能实现预期目标，但其工作符合国家和省确定的改革方向，决策程序符合规定，实施程序不违反法律法规的规定，且勤勉尽责、未谋取私利、未损害公共利益的，可以从轻、减轻处理或者免于追究责任。
-/

/- 公共管理和服务机构及其工作人员先行先试的责任处理。先行先试出现失误偏差或未达到预期目标时，满足改革方向、程序、尽责、私利及公共利益条件的，可以从轻、减轻或免予追责 -/
def mayReduceExperimentalResponsibility
    (mistake goalMissed reformAligned decisionCompliant implementationLawful
      diligent noPrivateGain noPublicHarm : Bool) : Bool :=
  (mistake || goalMissed) && reformAligned && decisionCompliant && implementationLawful &&
    diligent && noPrivateGain && noPublicHarm

theorem experimentalReliefRequiresNoPublicHarm (a b c d e f g : Bool) :
    mayReduceExperimentalResponsibility a b c d e f g false = false := by
  simp [mayReduceExperimentalResponsibility]

example : mayReduceExperimentalResponsibility false true true true true true true true = true := by decide
example : mayReduceExperimentalResponsibility true false true true true true false true = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市数据条例»
