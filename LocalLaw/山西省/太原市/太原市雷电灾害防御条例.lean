import Std

/- 《太原市雷电灾害防御条例》
太原市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
-/

namespace LocalLaw.«山西省».«太原市».«太原市雷电灾害防御条例»

/- 原文
第十三条　新建、改建、扩建建（构）筑物场所或者设施的防雷装置，应当与主体工程同时设计、同时施工、同时投入使用。
-/

/- 新建、改建或扩建项目的防雷装置与主体工程的进度关系。以三个独立布尔值核验设计、施工和投入使用各阶段是否同时 -/
def lightningWorkSynchronized (designTogether buildTogether commissionTogether : Bool) : Bool :=
  designTogether && buildTogether && commissionTogether

theorem synchronizationFailsOnDifferentCommissioning (designTogether buildTogether : Bool) :
    lightningWorkSynchronized designTogether buildTogether false = false := by
  cases designTogether <;> cases buildTogether <;> rfl

example : lightningWorkSynchronized true true true = true := rfl
example : lightningWorkSynchronized true false true = false := rfl

/- 原文
第二十一条　防雷检测单位在检测中发现防雷装置存在安全隐患的，应当及时通知被检测单位，并向相应防雷管理机构报告。
-/

/- 防雷检测发现装置存在安全隐患后的沟通义务。发现隐患时同时核验是否及时通知被检测单位及是否向相应机构报告 -/
def hazardResponseSatisfied (hazardFound notifiedInspectedPartyPromptly reportedToAuthority : Bool) : Bool :=
  !hazardFound || (notifiedInspectedPartyPromptly && reportedToAuthority)

theorem hazardResponseFailsWithoutReport (notifiedInspectedPartyPromptly : Bool) :
    hazardResponseSatisfied true notifiedInspectedPartyPromptly false = false := by
  cases notifiedInspectedPartyPromptly <;> rfl

example : hazardResponseSatisfied true true true = true := rfl
example : hazardResponseSatisfied true false true = false := rfl
example : hazardResponseSatisfied false false false = true := rfl

end LocalLaw.«山西省».«太原市».«太原市雷电灾害防御条例»


/- 《太原市雷电灾害防御条例》
太原市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
-/

namespace LocalLaw.«山西省».«太原市».«太原市雷电灾害防御条例».Extra16

/- 原文
第十六条　房屋建筑、市政基础设施、公路、水路、铁路、民航、水利、电力、核电、通信等建设工程的主管部门，负责相应领域内建设工程的防雷管理。
-/

/- 全文。所列工程主管部门管理本领域建设工程防雷。 -/
def lightningDepartmentDuty16 (competentDepartment constructionProject withinAssignedSector : Bool) : Bool := competentDepartment && constructionProject && withinAssignedSector
theorem lightningDepartmentDuty16Positive : lightningDepartmentDuty16 true true true = true := rfl
example : lightningDepartmentDuty16 true true true = true := rfl
example : lightningDepartmentDuty16 true true false = false := rfl

/- 原文
第十七条　建设工程设计、施工、监理、检测单位以及业主单位等承担防雷工程质量安全责任。
-/

/- 全文。建设防雷工程质量安全责任由法定参与单位承担。 -/
def lightningProjectResponsibility17 (designer contractor supervisor tester owner lightningQualitySafety : Bool) : Bool := (designer || contractor || supervisor || tester || owner) && lightningQualitySafety
theorem lightningProjectResponsibility17Positive : lightningProjectResponsibility17 false false false false true true = true := rfl
example : lightningProjectResponsibility17 false false false false true true = true := rfl
example : lightningProjectResponsibility17 false false false false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市雷电灾害防御条例».Extra16
