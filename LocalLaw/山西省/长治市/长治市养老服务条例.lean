import Std

/- 《长治市养老服务条例》
长治市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
-/

namespace LocalLaw.«山西省».«长治市».«长治市养老服务条例»

/- 原文
第二十六条　从事居家社区养老服务的机构应当依法经营、诚实守信、按照有关标准和规范提供服务，配备与服务项目相适应的设施设备、场所和工作人员；制定服务细则，明确服务项目、服务内容以及收费标准等，并在显著位置公示，接受相关行政主管部门、服务对象和社会公众监督。
-/

/- 居家社区养老服务机构的服务细则公示。应在显著位置公示明确服务项目、服务内容及收费标准等的服务细则 -/
def serviceRulesDisclosure (projects content rates conspicuous : Bool) : Bool :=
  projects && content && rates && conspicuous

theorem disclosureWithoutRatesFails (projects content conspicuous : Bool) :
    serviceRulesDisclosure projects content false conspicuous = false := by
  simp [serviceRulesDisclosure]

example : serviceRulesDisclosure true true true true = true := by decide
example : serviceRulesDisclosure true true true false = false := by decide

/- 原文
第四十八条　提供公众服务的企业事业单位应当尊重并支持老年人使用符合其能力和习惯的服务方式，提供的智能终端设备、移动应用程序应当具备大字体、大图标、语音提示等适老化功能；推动养老服务线上线下融合，保留并完善现场服务、现金支付等传统服务渠道；对老年人使用智能技术遇到困难的，提供现场引导、电话指导等帮助。
-/

/- 公众服务单位对老年人使用智能技术遇到困难时的帮助及传统渠道。提供现场引导、电话指导等帮助，同时保留并完善现场服务、现金支付等传统渠道 -/
def channelsAndAssistance
    (onsiteService cashPayment elderHasDigitalDifficulty assistanceProvided : Bool) : Bool :=
  onsiteService && cashPayment && (!elderHasDigitalDifficulty || assistanceProvided)

theorem traditionalChannelsDoNotDischargeAssistance :
    channelsAndAssistance true true true false = false := by decide

example : channelsAndAssistance true true true true = true := by decide
example : channelsAndAssistance true false true true = false := by decide

end LocalLaw.«山西省».«长治市».«长治市养老服务条例»
