import Std

/- 《酒泉市城市建筑垃圾管理条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市城市建筑垃圾管理条例»

/- 原文
第十四条　属于下列情形的，不需要办理建筑垃圾排放许可：
（一）因抢险、救灾等特殊情况需要紧急施工的；
（二）市政零星施工、维修的；
（三）单位零星施工或者个人居住房屋装饰装修、维修的；
（四）依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工的。
-/

/- 建筑垃圾排放许可豁免。将抢险救灾等紧急施工、市政零星施工维修、单位零星施工或个人居住房屋装修维修、依法免施工许可证的所列工程分别作为豁免条件 -/
def wasteDischargePermitExempt (emergency municipalMinor unitOrHomeMinor legallyPermitFreeWork : Bool) : Bool :=
  emergency || municipalMinor || unitOrHomeMinor || legallyPermitFreeWork

theorem municipalMinorWorksAreExempt (emergency unitOrHomeMinor legallyPermitFreeWork : Bool) :
    wasteDischargePermitExempt emergency true unitOrHomeMinor legallyPermitFreeWork = true := by
  simp [wasteDischargePermitExempt]

example : wasteDischargePermitExempt false false false true = true := by decide
example : wasteDischargePermitExempt false false false false = false := by decide

/- 原文
第十七条　单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工排放建筑垃圾的，业主或者施工单位应当实行袋装化收集或者采取其他防撒漏措施，并自行清运至住房和城乡建设主管部门指定的建筑垃圾堆放点；未能自行清运的，按照下列规定处置：
（一）实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输经营资格的运输企业或者个人处置；
（二）未实行物业管理的，委托环境卫生专业服务单位或者取得建筑垃圾运输经营资格的运输企业、个人处置。
按前款规定处置建筑垃圾所产生的费用由排放建筑垃圾的单位或者个人承担。
-/

/- 所列工程不能自行清运时的委托处置方式。有物业管理时委托物业服务企业或管理人经有资格运输方处置，无物业管理时可委托环卫专业单位或有资格运输方 -/
def delegatedWasteDisposal (propertyManaged throughProperty qualifiedCarrier directSanitation directQualifiedCarrier : Bool) : Bool :=
  if propertyManaged then throughProperty && qualifiedCarrier
  else directSanitation || directQualifiedCarrier

theorem managedSiteRequiresPropertyRoute (throughProperty qualifiedCarrier sanitation carrier : Bool) :
    delegatedWasteDisposal true throughProperty qualifiedCarrier sanitation carrier =
      (throughProperty && qualifiedCarrier) := by rfl

example : delegatedWasteDisposal false false false true false = true := by decide
example : delegatedWasteDisposal true true false true true = false := by decide

/- 原文
第十九条　承运建筑垃圾的运输车辆，需要在限制、禁止通行的区域或者路段通行、停靠的，应当在实施运输前，持建筑垃圾运输合同和运输申报表向建筑垃圾运出地的交通综合执法部门申请办理通行证件。
-/

/- 建筑垃圾运输车辆进入限制或禁止通行区域路段的通行证申请。运输前向运出地交通综合执法部门申请时须持运输合同与运输申报表 -/
def restrictedTransportApplication (beforeTransport departureEnforcementAgency contract declarationForm : Bool) : Bool :=
  beforeTransport && departureEnforcementAgency && contract && declarationForm

theorem restrictedTransportNeedsDeclaration (beforeTransport agency contract : Bool) :
    restrictedTransportApplication beforeTransport agency contract false = false := by
  simp [restrictedTransportApplication]

example : restrictedTransportApplication true true true true = true := by decide
example : restrictedTransportApplication false true true true = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市城市建筑垃圾管理条例»
