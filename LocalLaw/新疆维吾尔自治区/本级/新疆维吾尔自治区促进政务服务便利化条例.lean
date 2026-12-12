import Std

/- 《新疆维吾尔自治区促进政务服务便利化条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区促进政务服务便利化条例»

/- 原文
第十七条　申请办理政务服务事项,申请人应当按照办事指南的要求提交相应申请材料,并对申请材料的真实性和有效性负责。通过一体化平台已经提交电子申请材料的,行政机关不得要求申请人另行提交内容相同的纸质申请材料。
行政机关能够通过数据共享获取的信息,不得要求申请人另行提供。申请人认为共享信息错误或者不齐备的,应当向行政机关提供有关材料,行政机关应当对其提供的材料予以核实。
-/

/- 同一内容的纸质材料及共享信息。线上已提交同内容电子材料或机关可取得共享信息时，分别禁止相应重复索要；申请人认为共享信息有误或不齐，应提供有关材料，机关应核实。 -/
def duplicatePaperBarred (platformSubmission sameContent : Bool) : Bool :=
  platformSubmission && sameContent

def separateInformationRequestBarred (availableBySharing : Bool) : Bool :=
  availableBySharing

def applicantMustSupplyCorrection (believesIncorrect believesIncomplete : Bool) : Bool :=
  believesIncorrect || believesIncomplete

def authorityMustVerifyCorrection (believesIncorrect believesIncomplete materialsProvided : Bool) : Bool :=
  applicantMustSupplyCorrection believesIncorrect believesIncomplete && materialsProvided

theorem duplicatePaperBanAndVerification (incorrect incomplete : Bool)
    (h : applicantMustSupplyCorrection incorrect incomplete = true) :
    duplicatePaperBarred true true = true ∧
      authorityMustVerifyCorrection incorrect incomplete true = true := by
  exact ⟨rfl, by simp [authorityMustVerifyCorrection, h]⟩

example : duplicatePaperBarred true false = false := by decide
example : separateInformationRequestBarred true = true := by decide
example : authorityMustVerifyCorrection false true true = true := by decide
example : authorityMustVerifyCorrection true false false = false := by decide

/- 原文
第十九条　行政机关对受理的政务服务申请，经审查属于即时办理的政务服务事项,申请材料齐全，符合法定形式、法定条件和标准的,应当即时办结。
除即时办结的政务服务事项外,行政机关应当在办事指南载明的期限内办结；规定期限内不能办结的,应当将延长期限及理由书面告知申请人。
行政机关对受理的政务服务申请，经审查不予批准的,应当依法作出书面决定、说明理由,并告知申请人投诉举报、行政复议、行政诉讼等救济途径。
-/

/- 已受理申请的即时办结、延期告知和不予批准。即时办理须材料齐全且符合法定形式、条件和标准；其他事项不能按指南期限办结时，书面告知延长期限和理由；审查不予批准时作书面决定，说明理由并告知救济途径。 -/
def immediateCompletionRequired
    (immediateService complete lawfulForm lawfulConditions lawfulStandards : Bool) : Bool :=
  immediateService && complete && lawfulForm && lawfulConditions && lawfulStandards

def writtenExtensionWithPeriodAndReasonsRequired
    (immediateService cannotMeetGuideDeadline : Bool) : Bool :=
  !immediateService && cannotMeetGuideDeadline

def writtenRejectionWithReasonsAndRemediesRequired (approvalDeniedOnReview : Bool) : Bool :=
  approvalDeniedOnReview

theorem immediateCaseDoesNotTriggerGuideExtension (cannotMeet : Bool) :
    immediateCompletionRequired true true true true true = true ∧
      writtenExtensionWithPeriodAndReasonsRequired true cannotMeet = false := by
  exact ⟨rfl, rfl⟩

example : immediateCompletionRequired true true false true true = false := by decide
example : writtenExtensionWithPeriodAndReasonsRequired false true = true := by decide
example : writtenRejectionWithReasonsAndRemediesRequired true = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区促进政务服务便利化条例»
