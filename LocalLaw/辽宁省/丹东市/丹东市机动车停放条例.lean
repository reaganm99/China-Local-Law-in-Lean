import Std

/- 《丹东市机动车停放条例》
丹东市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市机动车停放条例»

/- 原文
第十二条　自然资源行政主管部门在审批建设项目时，应当加强新建大型建设项目交通影响评价，听取公安交管等有关部门的意见，防止出现新的交通拥堵节点。
-/

/- 新建大型建设项目审批程序。自然资源行政主管部门审批新建大型建设项目时，应加强交通影响评价并听取有关部门意见。 -/
def largeProjectApprovalProcedure
    (inApproval newLargeProject enhancedTrafficAssessment heardAuthorities : Bool) : Bool :=
  !(inApproval && newLargeProject) || (enhancedTrafficAssessment && heardAuthorities)

theorem missingConsultationLeavesProcedureIncomplete (assessment : Bool) :
    largeProjectApprovalProcedure true true assessment false = false := by
  simp [largeProjectApprovalProcedure]

example : largeProjectApprovalProcedure true true true true = true := by decide
example : largeProjectApprovalProcedure true true true false = false := by decide

/- 原文
第十六条　住建部门建立、完善全市统一的停车综合管理信息服务系统，采集全市停车设施信息，并向社会提供信息服务，实时公布停车设施分布位置、泊位数量、使用状况和收费标准等信息。
停车设施经营（管理）者应当按照有关规定开放数据接口，向停车综合管理信息服务系统提供停车设施及停放服务相关信息。住建部门应当与公安交管、自然资源、应急管理、市场监督管理等行政主管部门共享系统内信息。
-/

/- 第一款列举的停车信息实时公开。住建部门实时公开停车设施分布位置、泊位数量、使用状况和收费标准等信息。 -/
def listedParkingInformationPublishedLive
    (locationLive spacesLive availabilityLive feesLive : Bool) : Bool :=
  locationLive && spacesLive && availabilityLive && feesLive

theorem missingFeesLeavesDisclosureIncomplete (location spaces availability : Bool) :
    listedParkingInformationPublishedLive location spaces availability false = false := by
  simp [listedParkingInformationPublishedLive]

example : listedParkingInformationPublishedLive true true true true = true := by decide
example : listedParkingInformationPublishedLive true true true false = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市机动车停放条例»
