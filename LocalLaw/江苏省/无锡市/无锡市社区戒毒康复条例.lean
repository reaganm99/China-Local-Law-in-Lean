import Std

/- 《无锡市社区戒毒康复条例》
无锡市人民代表大会常务委员会 · 索引公布日 2015-07-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市社区戒毒康复条例»

/- 原文
第九条　镇人民政府、街道办事处应当成立社区戒毒康复工作领导小组，确定社区戒毒康复工作机构和专职工作人员，并根据登记在册的吸毒人员数量，按照规定配备社区戒毒康复社会工作者。
-/

/- 镇人民政府和街道办事处的组织及人员配置。成立领导小组；确定工作机构和专职人员；依登记人数及有关规定配备社会工作者 -/
def article9StaffingComplete (requiredByRegister : Nat → Nat → Bool)
    (registeredCount assignedWorkers : Nat)
    (leadershipGroup workOffice fullTimeStaff : Bool) : Bool :=
  leadershipGroup && workOffice && fullTimeStaff &&
    requiredByRegister registeredCount assignedWorkers

theorem staffingCompleteIffSocialWorkersComply
    (requiredByRegister : Nat → Nat → Bool) (registeredCount assignedWorkers : Nat) :
    article9StaffingComplete requiredByRegister registeredCount assignedWorkers
      true true true = true ↔ requiredByRegister registeredCount assignedWorkers = true := by
  simp [article9StaffingComplete]

example : article9StaffingComplete (fun registered workers => decide (registered ≤ workers))
    3 3 true true true = true := by decide

example : article9StaffingComplete (fun _ _ => true) 3 3 true false true = false := by decide

/- 原文
第三十一条　各级人民政府、街道办事处应当运用集中就业安置、分散就业安置、提供公益岗位、鼓励自主创业等方式，为社区戒毒康复人员提供就业机会，并根据社区戒毒康复人员情况进行就业培训。
-/

/- 就业机会和就业培训。以集中或分散安置、公益岗位、鼓励创业等方式提供就业机会，并根据人员情况开展培训 -/
def article31EmploymentServices
    (opportunitiesThroughSupport trainingSuitedToPerson : Bool) : Bool :=
  opportunitiesThroughSupport && trainingSuitedToPerson

theorem employmentServicesRequireTailoredTraining (trainingSuitedToPerson : Bool) :
    article31EmploymentServices true trainingSuitedToPerson = true ↔
      trainingSuitedToPerson = true := by
  simp [article31EmploymentServices]

example : article31EmploymentServices true true = true := by decide

example : article31EmploymentServices true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市社区戒毒康复条例»
