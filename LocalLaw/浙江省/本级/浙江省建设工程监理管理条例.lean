import Std

/- 《浙江省建设工程监理管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省建设工程监理管理条例»

/- 原文
第十三条　国家和省规定必须实行招标投标的建设工程，业主应当采取招标投标的方式选择监理单位。其他建设工程是否采取招标投标的方式选择监理单位，由业主自行决定。
-/

/- 监理单位选择。依法必须招标时要求以招标投标方式选择；其他工程可以自行决定。 -/
def tenderSelectionComplies (tenderRequired usedTender : Bool) : Bool :=
  !tenderRequired || usedTender
theorem mandatoryTenderCannotBeSkipped (usedTender : Bool) :
    tenderSelectionComplies true usedTender = usedTender := by
  cases usedTender <;> rfl

example : tenderSelectionComplies false false = true := by decide
example : tenderSelectionComplies true false = false := by decide

/- 原文
第十九条　施工阶段实行监理的建设工程，业主对施工单位的工程建设指令应当通过总监理工程师发布。业主的指令违反法律、法规或者强制性技术标准的，总监理工程师有权拒绝执行。
业主支付工程进度款，应当经总监理工程师签认。
建设工程所需的原材料、构配件和设备，在使用前应当经监理工程师签认。
按照规定应当经监理工程师签认的工序，未经监理工程师签认，施工单位不得进行下一道工序的施工。监理工程师对质量合格的工序，应当按照有关规定及时签认。
-/

/- 施工阶段监理的签认。施工阶段监理中，进度款支付须经总监理工程师签认，所需材料、构配件和设备使用前须经监理工程师签认，需要签认的工序须签认后才可进入下道施工。 -/
def constructionSignoffs
    (paysProgress chiefSigned usesInputs inputsSigned startsNext needsStepSignoff stepSigned : Bool) : Bool :=
  (!paysProgress || chiefSigned) &&
  (!usesInputs || inputsSigned) &&
  (!startsNext || !needsStepSignoff || stepSigned)
theorem unsignedRequiredStepBlocksContinuation (pays chief uses inputs : Bool) :
    constructionSignoffs pays chief uses inputs true true false = false := by
  simp [constructionSignoffs]

example : constructionSignoffs true true true true true false false = true := by decide
example : constructionSignoffs true true true false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省建设工程监理管理条例»
