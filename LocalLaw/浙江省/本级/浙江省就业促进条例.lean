import Std

/- 《浙江省就业促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-05-31，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省就业促进条例»

/- 原文
第五十五条　对提供公益性岗位安置就业困难人员的用人单位，设区的市、县（市、区）人力资源社会保障部门应当根据实际安置人数给予岗位补贴。岗位补贴标准参照当地最低工资标准。
-/

/- 公益性岗位补贴。用人单位实际通过公益性岗位安置就业困难人员时，设区的市或县级人力资源社会保障部门按实际安置人数给予岗位补贴，标准参照当地最低工资标准。 -/
def jobSubsidyApplies (publicServicePosts : Bool) (placedEligibleWorkers : Nat) : Bool :=
  publicServicePosts && (0 < placedEligibleWorkers)

theorem noPlacement_noSubsidy (publicServicePosts : Bool) :
    jobSubsidyApplies publicServicePosts 0 = false := by
  cases publicServicePosts <;> decide

example : jobSubsidyApplies true 3 = true := by decide
example : jobSubsidyApplies true 0 = false := by decide
example : jobSubsidyApplies false 3 = false := by decide

/- 原文
第七十条　县级以上人民政府对所属部门和下一级人民政府未按照要求落实促进就业责任的，予以约谈，责令改进工作。
各级人民政府、有关部门及工作人员在促进就业工作中，不履行或者不正确履行本条例规定的职责造成危害后果，或者存在其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法予以处理。
-/

/- 就业促进责任约谈。县级以上人民政府对所属部门或下一级人民政府未按要求落实促进就业责任的情形予以约谈并责令改进。 -/
inductive EmploymentOversightTarget where
  | subordinateDepartment | nextLevelGovernment | other

def correctiveMeetingRequired (countyOrAbove : Bool) (target : EmploymentOversightTarget)
    (dutyFulfilled : Bool) : Bool :=
  countyOrAbove && !dutyFulfilled &&
    (match target with
     | .subordinateDepartment | .nextLevelGovernment => true
     | .other => false)

theorem fulfilledDuty_noCorrectiveMeeting (countyOrAbove : Bool)
    (target : EmploymentOversightTarget) :
    correctiveMeetingRequired countyOrAbove target true = false := by
  cases countyOrAbove <;> cases target <;> decide

example : correctiveMeetingRequired true .nextLevelGovernment false = true := by decide
example : correctiveMeetingRequired true .other false = false := by decide
example : correctiveMeetingRequired false .subordinateDepartment false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省就业促进条例»
