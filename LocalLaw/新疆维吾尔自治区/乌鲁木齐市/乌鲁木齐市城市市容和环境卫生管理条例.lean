import Std

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6783950a6079
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市市容和环境卫生管理条例»

/- 原文
第七条　城市市容环境卫生监察人员执行公务时，应佩戴标志、持证上岗。
-/

/- 市容环境卫生监察人员执行公务。执行公务须佩戴标志并持证上岗。 -/
def onDutyRequirementsMet (onDuty badge credential : Bool) : Bool :=
  !onDuty || (badge && credential)

theorem credentialAloneIsInsufficient :
    onDutyRequirementsMet true false true = false := rfl

example : onDutyRequirementsMet true true true = true := rfl
example : onDutyRequirementsMet true true false = false := rfl

/- 原文
第三十一条　街道办事处或者公共场所经营、管理单位设置的卫生监督员，受市市容环境卫生行政管理部门的委托，可对违反本条例第二十七条的行为予以处罚。
卫生监督员应佩戴标志，持证上岗。
-/

/- 卫生监督员的受托处罚权限与上岗要求。规定主体设置的卫生监督员受市主管部门委托，可处罚违反第二十七条的行为，并须佩戴标志、持证上岗。 -/
def mayPenalize (properAppointment cityEntrustment article27Violation : Bool) : Bool :=
  properAppointment && cityEntrustment && article27Violation

def identificationMet (badge credential : Bool) : Bool :=
  badge && credential

theorem entrustmentIsRequired (properAppointment article27Violation : Bool) :
    mayPenalize properAppointment false article27Violation = false := by
  cases properAppointment <;> rfl

example : mayPenalize true true true = true := rfl
example : mayPenalize true true false = false := rfl
example : identificationMet true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市市容和环境卫生管理条例»
