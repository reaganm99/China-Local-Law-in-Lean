import Std

/- 《江苏省高速公路灭火与应急救援条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
-/

namespace LocalLaw.«江苏省».«本级».«江苏省高速公路灭火与应急救援条例»

/- 原文
第十条　高速公路建设单位应当根据有关规定在建设高速公路时同步配置消防设施；已建成通车高速公路的消防设施不足或者不能适应实际需要的，由高速公路经营管理单位增建、改建、配置或者进行技术改造。高速公路越江桥梁、特长隧道在建成通车前，建设单位应当会同当地消防救援机构进行灭火与应急救援测试、演练。
设有危险化学品运输车辆和大型客货运输车辆专用停车区的高速公路服务区，应当就近配置与灭火救援相适应的消防器材、灭火药剂。
-/

/- 第一款已建成通车高速公路的消防设施。已通车且设施不足或不能适应实际需要时，经营管理单位应落实设施改善。 -/
def requiresFacilityImprovement (openToTraffic insufficient unsuitable : Bool) : Bool :=
  openToTraffic && (insufficient || unsuitable)

theorem inadequateOperationalFacilitiesRequireImprovement (insufficient : Bool) :
    requiresFacilityImprovement true insufficient true = true := by
  cases insufficient <;> decide

example : requiresFacilityImprovement true true false = true := by decide
example : requiresFacilityImprovement false true true = false := by decide
example : requiresFacilityImprovement true false false = false := by decide

/- 原文
第十四条　高速公路消防救援队的人员招录、培训考核以及消防员岗位等级、退出转岗等实行统一管理。
高速公路消防救援队应当建立符合高速公路灭火与应急救援需要的执勤战备秩序，保持二十四小时驻勤备战；在依法保证人员休息休假权利的基础上，实行弹性工作时间制。
-/

/- 第二款弹性工作时间制与休息休假、驻勤备战。消防救援队在依法保证人员休息休假权利的基础上实行弹性工作时间制，同时保持二十四小时驻勤备战。 -/
def satisfiesDutySchedule (coverageHours : Nat) (restRights flexibleHours : Bool) : Bool :=
  decide (24 ≤ coverageHours) && restRights && flexibleHours

theorem flexibleDutyPreservesRestRights (coverageHours : Nat) (restRights : Bool)
    (covered : 24 ≤ coverageHours) :
    satisfiesDutySchedule coverageHours restRights true = restRights := by
  simp [satisfiesDutySchedule, covered]

example : satisfiesDutySchedule 24 true true = true := by decide
example : satisfiesDutySchedule 23 true true = false := by decide
example : satisfiesDutySchedule 24 false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省高速公路灭火与应急救援条例»
