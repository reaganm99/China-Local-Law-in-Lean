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
