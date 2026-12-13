import Std

/- 《保定市接诉即办工作条例》
保定市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
-/

namespace LocalLaw.«河北省».«保定市».«保定市接诉即办工作条例»

/- 原文
第十六条　市热线工作机构应当根据诉求情况分类处理并如实记录：
（一）能够即时答复的，即时答复诉求人；
（二）不能即时答复且属于受理范围的，即时派发诉求工单至承办单位；
（三）不属于受理范围的，应当告知诉求人并说明理由；
（四）不属于政务服务事项范围的诉求，转交有关部门办理；
（五）应当通过110、119、120、122等紧急热线处理的事项，即时转至相应紧急热线。
-/

/- 第（二）项即时派单。不能即时答复且属于受理范围时，即时派发诉求工单至承办单位 -/
def immediateDispatch (canAnswerImmediately withinAcceptanceScope : Bool) : Bool :=
  !canAnswerImmediately && withinAcceptanceScope

theorem dispatchRequiresBothConditions (canAnswerImmediately withinAcceptanceScope : Bool)
    (dispatch : immediateDispatch canAnswerImmediately withinAcceptanceScope = true) :
    canAnswerImmediately = false ∧ withinAcceptanceScope = true := by
  cases canAnswerImmediately <;> cases withinAcceptanceScope <;>
    simp_all [immediateDispatch]

example : immediateDispatch false true = true := by decide
example : immediateDispatch true true = false := by decide
example : immediateDispatch false false = false := by decide

/- 原文
第二十六条　诉求人对办理情况或者办理结果不满意的，由承办单位按照下列规定进行处理：
（一）存在应办未办情况的，补充办理；
（二）由于超出法律法规规定、受到政策等客观条件限制、诉求人期望过高等原因导致差评的，承办单位应当向诉求人耐心解释、积极引导、争取理解。
-/

/- 承办单位补充办理与解释职责。不满意且存在应办未办情况时补充办理，有列明类型原因导致差评时应解释、引导并争取理解 -/
def dissatisfactionResponse (dissatisfied overdueObligation qualifyingCauseOfPoorReview : Bool) :
    Bool × Bool :=
  (dissatisfied && overdueObligation, dissatisfied && qualifyingCauseOfPoorReview)

theorem explanationDoesNotDependOnOmission (overdueObligation : Bool) :
    dissatisfactionResponse true overdueObligation true = (overdueObligation, true) := by
  cases overdueObligation <;> decide

example : dissatisfactionResponse true false true = (false, true) := by decide
example : dissatisfactionResponse true true false = (true, false) := by decide
example : dissatisfactionResponse false true false = (false, false) := by decide

end LocalLaw.«河北省».«保定市».«保定市接诉即办工作条例»


/- 《保定市接诉即办工作条例》
保定市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
-/

namespace LocalLaw.«河北省».«保定市».«保定市接诉即办工作条例».Extra9

/- 原文
第九条　本市积极参与建立京津冀热线联动机制，对与群众生活密切相关的诉求提供服务。
-/

/- 热线联动与服务范围。本市积极参与建立京津冀热线联动机制，对与群众生活密切相关的诉求提供服务。 -/
def hotlineDuties (closelyRelatedToDailyLife : Bool) : Bool × Bool :=
  (true, closelyRelatedToDailyLife)

theorem relatedClaimGetsService : hotlineDuties true = (true, true) := rfl

example : (hotlineDuties true).2 = true := by decide
example : (hotlineDuties false).2 = false := by decide

end LocalLaw.«河北省».«保定市».«保定市接诉即办工作条例».Extra9
