import Std

/- 《韶关市农村住房建设管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市农村住房建设管理条例»

/- 原文
第六条　市人民政府可以依照省人民政府的决定，在实行综合行政执法的领域，将本条例规定的由县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇、民族乡人民政府和街道办事处行使。
-/

/- 农村住房建设综合行政执法权限。核查省政府决定、综合行政执法领域及承接机关资格。 -/
def delegationConditions (provincialDecision integratedEnforcement qualifiedRecipient : Bool) : Bool := provincialDecision && integratedEnforcement && qualifiedRecipient

theorem delegationConditions_rule (provincialDecision integratedEnforcement qualifiedRecipient : Bool) (h : delegationConditions provincialDecision integratedEnforcement qualifiedRecipient = true) :
    provincialDecision = true := by
  simp [delegationConditions, Bool.and_eq_true] at h
  exact h.1.1

example : delegationConditions true true true = true := by decide
example : delegationConditions false true true = false := by decide

/- 原文
第九条　任何组织或者个人对农村住房建设管理工作依法享有监督权利，对农村宅基地使用、住房建设中的违法行为有依法举报、投诉的权利。
县（市、区）、镇、民族乡人民政府应设立举报电话、信箱和网上举报平台等，受理农村宅基地使用、住房建设等违法行为的举报和投诉。
-/

/- 举报投诉线索受理渠道。县级、镇级和民族乡人民政府设置电话、信箱和网上举报平台。 -/
def housingComplaintChannels (telephone mailbox onlinePlatform : Bool) : Bool := telephone && mailbox && onlinePlatform

theorem housingComplaintChannels_rule (telephone mailbox onlinePlatform : Bool) (h : housingComplaintChannels telephone mailbox onlinePlatform = true) :
    telephone = true := by
  simp [housingComplaintChannels, Bool.and_eq_true] at h
  exact h.1.1

example : housingComplaintChannels true true true = true := by decide
example : housingComplaintChannels false true true = false := by decide

/- 原文
第十四条　城镇集中建设区外的农村村民一户一宅建设一般符合下列要求：
（一）建筑层数不超过3层；
（二）首层不高于4.5米，其余每层不高于3.5米；
（三）建筑总面积不超过300平方米。
-/

/- 城镇集中建设区外一户一宅的一般指标。层数至多三层，首层至多四点五米，其他任何一层至多三点五米，总面积至多三百平方米。高度参数按分米计，其他楼层输入其最高值，无其他楼层时取零。 -/
def housingGeneralLimits (floors firstHeight highestOtherHeight area : Nat) : Bool :=
  decide (floors ≤ 3 ∧ firstHeight ≤ 45 ∧ highestOtherHeight ≤ 35 ∧ area ≤ 300)

theorem housing_limits_imply_floor_cap (floors firstHeight highestOtherHeight area : Nat)
    (h : housingGeneralLimits floors firstHeight highestOtherHeight area = true) :
    floors ≤ 3 := (of_decide_eq_true h).1

example : housingGeneralLimits 3 45 35 300 = true := by decide
example : housingGeneralLimits 3 45 36 300 = false := by decide

/- 原文
第三十二条　县（市、区）、镇、民族乡人民政府应当建立巡查机制，加强对农村用地建房动态巡查，及时查处宅基地使用和住房建设的违法行为。
法律责任
-/

/- 动态巡查和查处。通过建立巡查机制、开展动态巡查和及时查处核查相关职责。 -/
def housingInspectionDuties (systemEstablished ongoingInspection timelyEnforcement : Bool) : Bool := systemEstablished && ongoingInspection && timelyEnforcement

theorem housingInspectionDuties_rule (systemEstablished ongoingInspection timelyEnforcement : Bool) (h : housingInspectionDuties systemEstablished ongoingInspection timelyEnforcement = true) :
    systemEstablished = true := by
  simp [housingInspectionDuties, Bool.and_eq_true] at h
  exact h.1.1

example : housingInspectionDuties true true true = true := by decide
example : housingInspectionDuties true true false = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市农村住房建设管理条例»
