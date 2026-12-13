import Std

/- 《菏泽市物业管理条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-01-21
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市物业管理条例»

/- 原文
第十六条　建设单位应当在物业主管部门、街道办事处或者乡镇人民政府的监督下，按照规定向前期物业服务人移交物业服务用房和下列资料：
1.  规划竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收交接单等竣工验收资料；
（二）共用设施设备安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业的使用、维护、管理必需的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的清单，并书面承诺补交的具体时限。
-/

/- 物业交接资料缺项补交。资料未全部移交时，建设单位须列出缺项并书面承诺具体补交时限。 -/
def missingRecordsProcedure (allRecords listed writtenDeadline : Bool) : Bool :=
  allRecords || (listed && writtenDeadline)

theorem incompleteHandoverNeedsCommitment (listed : Bool) : missingRecordsProcedure false listed false = false := by
  simp [missingRecordsProcedure]

example : missingRecordsProcedure false true true = true := by decide
example : missingRecordsProcedure false false true = false := by decide

/- 原文
第二十二条　物业服务人与业主委员会办理交接时，交接各方应当对物业服务区域内电梯、消防、监控等共用设施设备的使用维护现状进行确认。
-/

/- 交接时共用设施现状确认。物业服务人与业主委员会办理交接时，各方均确认共用设施设备的使用维护现状。 -/
def commonFacilitiesConfirmation (handover serviceProvider committee : Bool) : Bool :=
  !handover || (serviceProvider && committee)

theorem handoverRequiresCommitteeConfirmation (serviceProvider : Bool) : commonFacilitiesConfirmation true serviceProvider false = false := by
  simp [commonFacilitiesConfirmation]

example : commonFacilitiesConfirmation true true true = true := by decide
example : commonFacilitiesConfirmation true false true = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市物业管理条例»
