import Std

/- 《鄂尔多斯市不可移动文物保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市不可移动文物保护条例»

/- 原文
第二十三条　自然人、法人和非法人组织可以通过以下方式参与不可移动文物保护：
（一）成立志愿组织，开展志愿服务；
（二）参与不可移动文物保养维护、监控监测、检查巡查、安全保卫等；
（三）设立社会公益基金、捐赠合法财物；
（四）提供技术支持；
（五）其他有利于不可移动文物保护的方式。
-/

/- 第三项捐赠财物和第四项提供技术支持。第三项的捐赠途径要求财物合法；具备第四项的技术支持途径时，可以独立于捐赠途径参与。此处仅核对这两种途径。 -/
def selectedParticipationRoute (donatesProperty lawfulProperty providesTechnicalSupport : Bool) : Bool :=
  (donatesProperty && lawfulProperty) || providesTechnicalSupport

theorem technicalSupportIndependentOfDonation (donatesProperty : Bool) :
    selectedParticipationRoute donatesProperty false true = true := by
  cases donatesProperty <;> decide

example : selectedParticipationRoute true true false = true := by decide
example : selectedParticipationRoute true false false = false := by decide
example : selectedParticipationRoute false true false = false := by decide

/- 原文
第二十八条　市、旗区人民政府文物行政部门应当建立健全不可移动文物监督管理制度，开展日常检查和巡查，建立保护工作沟通协调、监管联动机制，会同公安、自然资源、生态环境、住房和城乡建设、水行政、农牧、林业和草原、城市管理、消防救援等相关部门和机构，开展联合行政执法，查处违法行为。
-/

/- 市、旗区人民政府文物行政部门的文物监督管理工作。按条文列举的工作核对监督管理制度、日常检查和巡查、沟通协调和监管联动、联合行政执法以及违法行为查处。 -/
def oversightChecklist (system routineInspection routinePatrol communication
    coordinatedOversight jointEnforcement investigatesViolations : Bool) : Bool :=
  system && routineInspection && routinePatrol && communication &&
    coordinatedOversight && jointEnforcement && investigatesViolations

theorem inspectionDoesNotReplacePatrol (system communication coordinatedOversight
    jointEnforcement investigatesViolations : Bool) :
    oversightChecklist system true false communication coordinatedOversight
      jointEnforcement investigatesViolations = false := by
  simp [oversightChecklist]

example : oversightChecklist true true true true true true true = true := by decide
example : oversightChecklist true true true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市不可移动文物保护条例»


/- 《鄂尔多斯市不可移动文物保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市不可移动文物保护条例».Extra3

/- 原文
第三条　不可移动文物保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，培育和践行社会主义核心价值观，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，遵循政府主导、社会参与、属地管理、分级负责的原则。
-/

/- 保护工作四项治理原则。不可移动文物保护依政府主导、社会参与、属地管理和分级负责开展。 -/
def followsProtectionGovernance (governmentLed publicParticipation territorialManagement tieredResponsibility : Bool) : Bool :=
  governmentLed && publicParticipation && territorialManagement && tieredResponsibility

theorem followsProtectionGovernance_requires_governmentLed (publicParticipation territorialManagement tieredResponsibility : Bool) : followsProtectionGovernance false publicParticipation territorialManagement tieredResponsibility = false := by
  rfl

example : followsProtectionGovernance true true true true = true := by decide
example : followsProtectionGovernance false true true true = false := by decide

/- 原文
第十四条　在文物保护单位保护范围内禁止下列行为：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）采石、采矿、开荒、采土、采砂、采伐；
（三）攀爬、踩踏、刻划、涂污、损坏文物；
（四）擅自迁移、拆除、修缮、改（扩）建不可移动文物；
（五）损毁或者擅自移动文物保护单位标志；
（六）损坏文物保护设施；
（七）储存易燃易爆、放射性、腐蚀性等危害文物保护单位安全的物品；
（八）擅自设置广告设施、修建人造景点；
（九）排放污染物，随意倾倒、焚烧垃圾或者其他废物；
（十）法律、法规规定的其他情形。
因特殊情况需要在文物保护单位的保护范围和建设控制地带进行建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批程序，并且保证文物保护单位的安全。
-/

/- 保护范围内损害文物、标志或者保护设施。保护范围内攀爬、踩踏、刻划、涂污或损坏文物，损毁或擅自移动保护单位标志，损坏保护设施，属于禁止行为。 -/
def prohibitedHeritageConduct (inProtectedArea harmsRelic destroysMarker movesMarkerWithoutPermission damagesFacility : Bool) : Bool :=
  inProtectedArea && (harmsRelic || destroysMarker || movesMarkerWithoutPermission || damagesFacility)

theorem prohibitedHeritageConduct_on_satisfied_conditions : prohibitedHeritageConduct true false false true false = true := by decide

example : prohibitedHeritageConduct true false false true false = true := by decide
example : prohibitedHeritageConduct false true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市不可移动文物保护条例».Extra3
