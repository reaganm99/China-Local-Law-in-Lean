import Std

/- 《洛阳市《文物保护法》实施细则》
洛阳市人民代表大会常务委员会 · 索引公布日 2024-04-23，施行日 2024-04-23
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则»

/- 原文
第十六条　文物保护单位中属于国家所有的纪念建筑物或古建筑（含附属建筑），未经市文物行政管理部门报上一级文物行政管理部门同意，并报原公布的人民政府批准，不得改变其管理体制和隶属关系。
-/

/- 国有纪念建筑物或古建筑的管理体制和隶属关系变更。适用对象未经上级文物部门同意或未经原公布政府批准，不得变更 -/
def managementChangeBarred (covered upperConsent originalApproval : Bool) : Prop :=
  covered = true ∧ ¬ (upperConsent = true ∧ originalApproval = true)

theorem changeRequiresBothApprovals (upperConsent originalApproval : Bool)
    (notBarred : ¬ managementChangeBarred true upperConsent originalApproval) :
    upperConsent = true ∧ originalApproval = true := by
  cases upperConsent <;> cases originalApproval <;> simp_all [managementChangeBarred]

example : managementChangeBarred true true false := by unfold managementChangeBarred; decide
example : ¬ managementChangeBarred true true true := by unfold managementChangeBarred; decide

/- 原文
第二十二条　一切考古发掘单位，均应及时向市文物行政管理部门提出发掘情况的报告，并应尽快编写发掘学术报告。发掘学术报告编出后，所有出土文物应列出清单，除根据需要经市文物行政管理部门报省文物行政管理部门批准，留下少数标本外，移交市文物行政管理部门指定的单位保管，任何单位和个人不得侵占，未经发掘单位同意，任何人不得发表尚未公开发表的文物资料。
-/

/- 发掘学术报告完成后的出土文物移交。报告编出后应向市文物部门指定单位移交，按需要经市报省批准留存的少数标本除外 -/
def transferRequired (reportCompleted retentionNeeded fewSpecimens provincialApprovalViaCity : Bool) : Prop :=
  reportCompleted = true ∧
    ¬ (retentionNeeded = true ∧ fewSpecimens = true ∧ provincialApprovalViaCity = true)

theorem unapprovedSpecimensMustBeTransferred (retentionNeeded fewSpecimens : Bool) :
    transferRequired true retentionNeeded fewSpecimens false := by
  simp [transferRequired]

example : transferRequired true true true false := by unfold transferRequired; decide
example : ¬ transferRequired true true true true := by unfold transferRequired; decide

end LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则»
