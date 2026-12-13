import Std

/- 《孝感市住宅小区物业管理条例》
孝感市人民代表大会常务委员会 · 索引公布日 2021-04-29，施行日 2021-04-29
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市住宅小区物业管理条例»

/- 原文
第十九条　建立全市统一的物业服务招投标平台，为建设单位或者业主大会选聘物业服务企业提供服务和指导。
-/

/- 全市统一平台的服务对象。全市统一物业服务招投标平台为建设单位或业主大会选聘物业服务企业提供服务和指导。 -/
def propertyTenderPlatformRule (developer ownersAssembly selectingProvider : Bool) : Bool := (developer || ownersAssembly) && selectingProvider

theorem propertyTenderPlatform : propertyTenderPlatformRule false true true = true := by
  decide

example : propertyTenderPlatformRule true false true = true := by decide
example : propertyTenderPlatformRule false true false = false := by decide

/- 原文
第二十六条　物业服务企业应当按照物业服务合同约定提供相应服务，并遵守下列规定：
（一）符合国家有关标准和技术规范；
（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
（三）定期听取业主、物业使用人的意见和建议，改进和完善服务；
（四）未经本人同意或者非因法定事由，不得向其他单位和个人透露业主、物业使用人信息；
（五）做好门卫、巡逻、车辆停放、房屋装饰装修、安防监控、消防控制值守等秩序维护和安全防范工作；
（六）配合供水、供电、供气、通信、有线电视等专业经营单位开展服务；
（七）配合做好社区管理、社区服务的相关工作;
（八）执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作；
（九）法律、法规规定和物业服务合同约定的其他义务。
-/

/- 第三项定期听取意见及改进服务。物业服务企业应定期听取业主、物业使用人的意见和建议，并改进和完善服务。 -/
def propertyFeedbackRule (regularlyListens improvesServices : Bool) : Bool := regularlyListens && improvesServices

theorem propertyFeedback : propertyFeedbackRule true false = false := by
  decide

example : propertyFeedbackRule true true = true := by decide
example : propertyFeedbackRule false true = false := by decide

/- 原文
第二十七条　物业服务企业可以将住宅小区内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业服务一并委托给他人。
电梯、安防监控、消防等涉及人身、财产安全以及其他有特定要求的设施设备，物业服务企业应当委托专业机构进行维修、养护。
-/

/- 第一款专项委托和全部服务委托的界限。可以将专项服务委托给专业性服务企业，不得一并委托区域内全部物业服务。 -/
def specializedPropertyDelegationRule (specializedService professionalProvider allServices : Bool) : Bool := specializedService && professionalProvider && !allServices

theorem specializedPropertyDelegation : specializedPropertyDelegationRule true true true = false := by
  decide

example : specializedPropertyDelegationRule true true false = true := by decide
example : specializedPropertyDelegationRule true false false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市住宅小区物业管理条例»
