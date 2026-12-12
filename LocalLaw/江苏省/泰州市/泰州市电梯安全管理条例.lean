import Std

/- 《泰州市电梯安全管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2024-08-07，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市电梯安全管理条例»

/- 原文
第十三条　电梯安装、改造或者重大修理竣工并经监督检验合格后，施工单位将钥匙、相关技术资料和文件等移交给电梯所有权人或者使用单位的，即为交付使用。
施工单位应当在交付使用前采取措施，防止电梯被擅自使用。
-/

/- 电梯交付使用。安装、改造或者重大修理竣工并经监督检验合格后，施工单位向所有权人或者使用单位移交钥匙和相关技术资料、文件等 -/
def deliveredForUse
    (workCompleted supervisionPassed builderHandedOverKeys builderHandedOverDocuments
      recipientIsOwner recipientIsUserUnit : Bool) : Bool :=
  workCompleted && supervisionPassed && builderHandedOverKeys && builderHandedOverDocuments &&
    (recipientIsOwner || recipientIsUserUnit)

theorem deliveryRequiresSupervisionPass
    (completed keys documents owner userUnit : Bool) :
    deliveredForUse completed false keys documents owner userUnit = false := by
  cases completed <;> rfl

example : deliveredForUse true true true true false true = true := rfl
example : deliveredForUse true true true true false false = false := rfl
example : deliveredForUse true true true false true false = false := rfl

/- 原文
第二十七条　电梯存在严重事故隐患未及时消除，或者存在其他安全管理问题的，市场监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除隐患。
-/

/- 市场监督管理部门约谈权限。严重事故隐患未及时消除或者存在其他安全管理问题时，可以约谈有关单位主要负责人 -/
def mayInterviewUnitLead
    (seriousHazardExists timelyRemoved otherManagementIssue : Bool) : Bool :=
  (seriousHazardExists && !timelyRemoved) || otherManagementIssue

theorem otherManagementIssuePermitsInterview (hazard removed : Bool) :
    mayInterviewUnitLead hazard removed true = true := by
  cases hazard <;> cases removed <;> rfl

example : mayInterviewUnitLead true false false = true := rfl
example : mayInterviewUnitLead true true false = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市电梯安全管理条例»
