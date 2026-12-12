import Std

/- 《河北省专利条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
-/

namespace LocalLaw.«河北省».«本级».«河北省专利条例»

/- 原文
第二十条　除法律另有规定外，任何单位和个人未经专利权人许可不得实施其专利。
任何单位和个人不得假冒专利。
任何单位和个人不得为专利侵权、假冒专利行为提供资金、场所、生产设备以及运输、销售、广告、印刷等生产经营的便利条件。
-/

/- 专利实施与假冒禁令。未经许可实施专利且无法律例外，或者假冒专利，或者为专利侵权、假冒行为提供生产经营便利，符合本条所列禁令的条件 -/
def patentConductProhibited (implements permitted statutoryException counterfeits
    facilitatesInfringement facilitatesCounterfeiting : Bool) : Bool :=
  (implements && !permitted && !statutoryException) || counterfeits ||
    facilitatesInfringement || facilitatesCounterfeiting

theorem article20_counterfeit_despite_implementation_exception
    (implements permitted facilitatesInfringement facilitatesCounterfeiting : Bool) :
    patentConductProhibited implements permitted true true
      facilitatesInfringement facilitatesCounterfeiting = true := by
  simp [patentConductProhibited]

example : patentConductProhibited true false false false false false = true := by decide
example : patentConductProhibited true false true false false false = false := by decide
example : patentConductProhibited false false true false true false = true := by decide

/- 原文
第二十五条　专利侵权纠纷的当事人请求管理专利工作的部门处理的，可以依法向行为发生地或者被请求人所在地的管理专利工作的部门提出，并符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人；
（三）有具体的请求事项、事实和理由；
（四）当事人未向人民法院就该专利侵权纠纷提起诉讼；
（五）属于管理专利工作的部门的管辖范围；
（六）提交请求书及相关证明材料。
-/

/- 专利侵权纠纷行政处理请求。提交地点为行为发生地或者被请求人所在地，并同时满足请求人资格、明确被请求人、具体请求事项与事实理由、未就同一纠纷提起诉讼、部门有管辖权、提交请求书及证明材料等条件 -/
def patentHandlingRequestMeetsConditions
    (atConductLocation atRespondentLocation isPatentHolder isInterestedParty
      clearRespondent specificRequest statedFacts statedReasons alreadySued
      withinJurisdiction requestSubmitted evidenceSubmitted : Bool) : Bool :=
  (atConductLocation || atRespondentLocation) && (isPatentHolder || isInterestedParty) &&
    clearRespondent && specificRequest && statedFacts && statedReasons &&
    !alreadySued && withinJurisdiction && requestSubmitted && evidenceSubmitted

theorem article25_prior_litigation_blocks_request
    (atConductLocation atRespondentLocation isPatentHolder isInterestedParty
      clearRespondent specificRequest statedFacts statedReasons withinJurisdiction
      requestSubmitted evidenceSubmitted : Bool) :
    patentHandlingRequestMeetsConditions atConductLocation atRespondentLocation
      isPatentHolder isInterestedParty clearRespondent specificRequest statedFacts
      statedReasons true withinJurisdiction requestSubmitted evidenceSubmitted = false := by
  simp [patentHandlingRequestMeetsConditions]

example : patentHandlingRequestMeetsConditions true false false true
    true true true true false true true true = true := by decide
example : patentHandlingRequestMeetsConditions true false false true
    true true true true false true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省专利条例»
