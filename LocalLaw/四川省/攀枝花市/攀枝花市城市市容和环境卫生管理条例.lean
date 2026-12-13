import Std

/- 《攀枝花市城市市容和环境卫生管理条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市城市市容和环境卫生管理条例»

/- 原文
第四条　城市市容和环境卫生管理工作坚持政府统筹、分级负责、属地管理、公众参与、社会监督的原则，构建共建共治共享的城市市容和环境卫生治理格局。
-/

/- 政府统筹、分级负责、属地管理、公众参与、社会监督。城市市容和环境卫生管理工作坚持五项并列原则。 -/
def sanitationGovernance (governmentCoordination levelResponsibility territorialAdministration publicParticipation socialOversight : Bool) : Bool :=
  governmentCoordination && levelResponsibility && territorialAdministration && publicParticipation && socialOversight

theorem sanitationGovernanceRule (governmentCoordination levelResponsibility territorialAdministration publicParticipation : Bool) :
    sanitationGovernance governmentCoordination levelResponsibility territorialAdministration publicParticipation false = false := by
  simp [sanitationGovernance, Bool.and_false]

example : sanitationGovernance true true true true true = true := by decide
example : sanitationGovernance true true true true false = false := by decide

/- 原文
第二十一条　本条例所称户外广告设置，是指利用下列载体，以文字、图像、电子显示装置、灯光照投、实物实体造型等表达方式，在户外公共空间设立广告设施的行为：
（一）建（构）筑物及其附着地块、附属设施；
（二）城市道路、公共绿地、广场、水域等公共开敞空间；
（三）书报亭、地名标志物、信息亭、电话亭、客运出租汽车停靠站点牌、公共汽车候车亭和停靠站点牌（桩）等市政设施；
（四）机动车、城市河湖船舶等移动载体；
（五）条幅、旗帜、充气式装置；
（六）其他可以承载户外广告的载体。
-/

/- 户外广告设置的概念。户外广告设置是在户外公共空间以广告表达方式利用可承载广告的载体设立广告设施。 -/
def outdoorAdvertising (outdoorPublicSpace eligibleCarrier advertisingExpression installsAdFacility : Bool) : Bool :=
  outdoorPublicSpace && eligibleCarrier && advertisingExpression && installsAdFacility

theorem outdoorAdvertisingRule (eligibleCarrier advertisingExpression installsAdFacility : Bool) :
    outdoorAdvertising false eligibleCarrier advertisingExpression installsAdFacility = false := by
  simp [outdoorAdvertising]

example : outdoorAdvertising true true true true = true := by decide
example : outdoorAdvertising false true true true = false := by decide

/- 原文
第三十八条　建筑垃圾消纳场不得受纳工业垃圾、生活垃圾和有毒有害垃圾，应当设置封闭围挡，出入口路面应当硬化处理，设置车辆清洗设施、设备，实施分区作业，采取喷淋等有效措施，防治扬尘污染。
-/

/- 建筑垃圾消纳场不得接收的垃圾。建筑垃圾消纳场禁止接收工业垃圾、生活垃圾及有毒有害垃圾。 -/
def disposalIntakeProhibited (industrial domestic toxicOrHarmful : Bool) : Bool :=
  industrial || domestic || toxicOrHarmful

theorem disposalIntakeProhibitedRule (industrial domestic : Bool) :
    disposalIntakeProhibited industrial domestic true = true := by
  simp [disposalIntakeProhibited]

example : disposalIntakeProhibited false false true = true := by decide
example : disposalIntakeProhibited false false false = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市城市市容和环境卫生管理条例»
