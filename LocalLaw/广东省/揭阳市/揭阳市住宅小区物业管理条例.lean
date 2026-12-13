import Std

/- 《揭阳市住宅小区物业管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市住宅小区物业管理条例»

/- 原文
第七条　市场监督管理、城乡规划、发展改革、公安、应急管理、消防救援、城市管理和综合执法、交通运输、水利、生态环境、人民防空、卫生健康等相关部门，应当按照各自职责做好住宅小区物业管理活动的相关监督管理工作。
-/

/- 按职责监督管理。相关部门对属于本部门职责的住宅小区物业管理活动履行监督管理。 -/
def departmentOversightRule (propertyActivity withinDuties : Bool) : Bool :=
  propertyActivity && withinDuties
theorem departmentOversight (x : Bool) : departmentOversightRule x false = false := by
  simp [departmentOversightRule]
example : departmentOversightRule true true = true := by decide
example : departmentOversightRule true false = false := by decide

/- 原文
第三十二条　物业管理委员会由业主代表以及县（市、区）人民政府住房城乡建设主管部门、乡镇人民政府（街道办事处）、村（居）民委员会等派出代表组成，人数为九至十三人的单数。
前款规定的业主代表不少于物业管理委员会成员人数的二分之一，具体人数由乡镇人民政府（街道办事处）根据物业管理区域规模、业主户数等因素确定。业主代表人选由乡镇人民政府（街道办事处）征求业主意见，在自愿参加的业主中推荐产生。
物业管理委员会主任由乡镇人民政府（街道办事处）代表担任，副主任由村（居）民委员会代表和一名业主代表担任。
-/

/- 委员会人数及业主代表比例。总人数为九至十三人的单数，业主代表不少于成员人数的一半。 -/
def committeeSizeRule (total owners : Nat) : Bool :=
  decide (9 ≤ total ∧ total ≤ 13 ∧ total % 2 = 1 ∧ total ≤ 2 * owners ∧ owners ≤ total)
theorem committeeSize  : committeeSizeRule 10 6 = false := by
  simp [committeeSizeRule]
example : committeeSizeRule 13 7 = true := by decide
example : committeeSizeRule 13 6 = false := by decide

/- 原文
第五十九条　物业服务人应当对物业服务区域内的电梯、消防设施等易于发生安全风险的物业共用部位和共用设施设备进行日常巡查和定期养护，并采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落。
-/

/- 物业服务人对相关共用部位和设施设备的管理频次。对物业服务区域内易于发生安全风险的共用部位和设施设备，应进行日常巡查和定期养护。 -/
def routineMaintenanceRule (dailyInspection periodicMaintenance : Bool) : Bool :=
  dailyInspection && periodicMaintenance
theorem routineMaintenance (x : Bool) : routineMaintenanceRule x false = false := by
  simp [routineMaintenanceRule]
example : routineMaintenanceRule true true = true := by decide
example : routineMaintenanceRule true false = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市住宅小区物业管理条例»
