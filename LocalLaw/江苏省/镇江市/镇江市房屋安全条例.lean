import Std

/- 《镇江市房屋安全条例》
镇江市人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市房屋安全条例»

/- 原文
第二十六条　从事房屋安全鉴定的单位应当具有独立的法人资格，配备专业技术人员和专业设备，具备相应的技术能力，符合国家、省和市相关管理规定。
-/

/- 房屋安全鉴定单位资格。独立法人资格、专业技术人员、专业设备、相应技术能力及国家、省、市相关管理规定均为条文要求。 -/
def appraisalQualifications (independentLegalPerson technicalStaff specializedEquipment technicalCapacity national provincial municipal : Bool) : Bool :=
  independentLegalPerson && technicalStaff && specializedEquipment && technicalCapacity &&
    national && provincial && municipal

theorem missingEquipmentPrecludesCompliance :
    appraisalQualifications true true false true true true true = false := by
  decide

example : appraisalQualifications true true true true true true true = true := by decide
example : appraisalQualifications true true true true true false true = false := by decide

/- 原文
第三十八条　对鉴定为整幢危险的房屋，县级市（区）人民政府可以采取下列应急处置措施，任何单位和个人不得阻挠：
（一）划定警示区域；
（二）利用相邻的建筑物和有关设施；
（三）组织人员撤离；
（四）依法采取的其他措施。
因应急处置损坏相邻建筑物和有关设施的，由房屋所在地的县级市（区）人民政府负责组织修复或者补偿。
-/

/- 第二款应急处置损害。应急处置造成相邻建筑物或者有关设施损坏时，房屋所在地县级市（区）人民政府负责组织修复或者补偿。 -/
def localGovernmentRemedy (causedByEmergencyResponse neighboringBuildingDamaged relatedFacilityDamaged : Bool) : Bool :=
  causedByEmergencyResponse && (neighboringBuildingDamaged || relatedFacilityDamaged)

theorem relatedFacilityDamageTriggersRemedy :
    localGovernmentRemedy true false true = true := by decide

example : localGovernmentRemedy true true false = true := by decide
example : localGovernmentRemedy false true true = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市房屋安全条例»


/- 《镇江市房屋安全条例》
镇江市人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市房屋安全条例».Extra5

/- 原文
第五条　公安、财政、自然资源和规划、城市管理、农业农村、应急管理、市场监督管理、行政审批等部门，按照各自职责做好房屋安全管理工作。
教育、卫生健康、文化广电和旅游、体育、交通运输、商务、民政等部门按照各自职责，监督学校、医疗卫生机构、文体娱乐场所、景区、车站、商场、宾馆、饭店、集贸市场、养老机构、社会福利机构等公共建筑的房屋安全责任人定期进行房屋安全检查，及时消除安全隐患。
-/

/- 部门房屋安全管理职责和公共建筑行业监督职责。有关部门在其职责范围内开展房屋安全管理。行业主管部门按职责监督公共建筑房屋安全责任人定期检查和及时消除隐患。两个监督事项均须覆盖。 -/
def dischargesAssignedHouseSafetyManagement
    (withinDepartmentRemit performsHouseSafetyManagement : Bool) : Bool :=
  !withinDepartmentRemit || performsHouseSafetyManagement

example : dischargesAssignedHouseSafetyManagement true true = true := by decide
example : dischargesAssignedHouseSafetyManagement true false = false := by decide

def dischargesPublicBuildingOversight
    (withinDepartmentRemit publicBuilding overseesPeriodicChecks overseesTimelyRemoval : Bool) :
    Bool :=
  !(withinDepartmentRemit && publicBuilding) ||
    (overseesPeriodicChecks && overseesTimelyRemoval)

theorem inspectionAloneLeavesDutyUncovered :
    dischargesPublicBuildingOversight true true true false = false := by decide

example : dischargesPublicBuildingOversight true true true true = true := by decide
example : dischargesPublicBuildingOversight true true false true = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市房屋安全条例».Extra5
