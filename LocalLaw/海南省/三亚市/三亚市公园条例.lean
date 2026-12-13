import Std

/- 《三亚市公园条例》
三亚市人民代表大会常务委员会 · 索引公布日 2020-04-29，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市公园条例»

/- 原文
第三条　本条例所称公园，是指具有良好的园林环境和相应的配套设施，具备改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和防灾避险等功能，并向公众开放的公共场所，包括综合公园、专类公园（儿童公园、植物园、动物园等）、带状公园（含滨海、滨河公园等）、社区公园和街旁游园等。
-/

/- 公园定义。模型覆盖园林环境、配套设施、条文所述功能和公众开放。 -/
def parkDefinition (openToPublic landscaping supportingFacilities specifiedFunctions : Bool) : Bool :=
  openToPublic && landscaping && supportingFacilities && specifiedFunctions

theorem parkDefinitionRequiresOpenToPublic (openToPublic landscaping supportingFacilities specifiedFunctions : Bool)
    (h : parkDefinition openToPublic landscaping supportingFacilities specifiedFunctions = true) : openToPublic = true := by
  cases openToPublic <;> simp [parkDefinition] at h ⊢

example : parkDefinition true true true true = true := by decide
example : parkDefinition false true true true = false := by decide

/- 原文
第四条　公园事业发展坚持政府主导、社会参与、统一规划、规范建设、科学管理、合理利用的原则。
-/

/- 发展原则。公园事业发展同时遵循政府主导、社会参与、统一规划、规范建设、科学管理和合理利用。 -/
def parkDevelopment (governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse : Bool) : Bool :=
  governmentLeadership && publicParticipation && unifiedPlanning && regulatedConstruction && scientificManagement && reasonableUse

theorem parkDevelopmentRequiresGovernmentLeadership (governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse : Bool)
    (h : parkDevelopment governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse = true) : governmentLeadership = true := by
  cases governmentLeadership <;> simp [parkDevelopment] at h ⊢

example : parkDevelopment true true true true true true = true := by decide
example : parkDevelopment false true true true true true = false := by decide

/- 原文
第八条　任何单位和个人都有保护公园的义务，对违反本条例的行为有制止、投诉和举报的权利。
2.  规划和建设
-/

/- 公园保护及监督。共同保护义务适用于单位和个人，对违反条例行为有制止、投诉和举报的权利。 -/
inductive ParkParticipant where
  | organization | individual

def parkPublicOversight (_ : ParkParticipant) (ordinanceViolated : Bool) :
    Bool × Bool × Bool × Bool :=
  (true, ordinanceViolated, ordinanceViolated, ordinanceViolated)

theorem protectionDutyIndependentOfViolation (participant : ParkParticipant) (violation : Bool) :
    (parkPublicOversight participant violation).1 = true := rfl

example : parkPublicOversight .individual true = (true, true, true, true) := by decide
example : parkPublicOversight .organization false ≠ (true, true, true, true) := by decide

/- 原文
第十六条　公益性项目需要开发利用公园地下空间的，应当依法办理审批手续。开发活动不得影响植物正常生长和公园公共服务功能。
严格控制公园地下空间的商业性开发。
3.  保护和管理
-/

/- 公园地下空间。公益性项目审批、植物正常生长和公园公共服务功能三项作为公益开发约束。 -/
def publicInterestUndergroundDevelopment (approved plantGrowthRetained parkServiceRetained : Bool) : Bool :=
  approved && plantGrowthRetained && parkServiceRetained

theorem approvalDoesNotSufficeForParkDevelopment (plants : Bool) :
    publicInterestUndergroundDevelopment true plants false = false := by
  simp [publicInterestUndergroundDevelopment]

example : publicInterestUndergroundDevelopment true true true = true := by decide
example : publicInterestUndergroundDevelopment false true true = false := by decide

/- 原文
第十八条　公园管理服务机构（单位）应当采取以下安全管理措施，保障游人生命财产安全：
（一）制定安全管理制度和应急预案；
（二）配备安全管理人员，定期进行应急演练；
（三）规范设置安全标志，定期维护安全设施；
（四）科学设定游园容量，合理控制游人数量；
（五）做好防风、防雷、防汛等安全防范工作。
-/

/- 公园管理职责。将制度预案、人员演练、标识维护、容量管理及相关灾害防范记录为管理条件。 -/
def parkSafetyManagement (managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness : Bool) : Bool :=
  managementPlan && staffAndDrills && signsAndMaintenance && visitorCapacity && hazardPreparedness

theorem parkSafetyManagementRequiresManagementPlan (managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness : Bool)
    (h : parkSafetyManagement managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness = true) : managementPlan = true := by
  cases managementPlan <;> simp [parkSafetyManagement] at h ⊢

example : parkSafetyManagement true true true true true = true := by decide
example : parkSafetyManagement false true true true true = false := by decide

/- 原文
第十九条　公园管理服务机构（单位）应当按照园林植物栽植养护技术规程，加强对园林植物的养护和管理，并符合下列要求：
（一）保持绿化植被长势良好；
（二）及时清除死树枯枝、残花败叶、杂草等；
（三）加强植物病虫害防治；
（四）古树名木保护措施到位，管理规范。
-/

/- 植物养护管理节选。建模长势、清除死树枯枝等及古树名木保护，不建模植物病虫害防治与技术规程。 -/
def routinePlantCare (healthyVegetation timelyDebrisRemoval oldTreeProtection : Bool) : Bool :=
  healthyVegetation && timelyDebrisRemoval && oldTreeProtection

theorem routinePlantCareRequiresHealthyVegetation (healthyVegetation timelyDebrisRemoval oldTreeProtection : Bool)
    (h : routinePlantCare healthyVegetation timelyDebrisRemoval oldTreeProtection = true) : healthyVegetation = true := by
  cases healthyVegetation <;> simp [routinePlantCare] at h ⊢

example : routinePlantCare true true true = true := by decide
example : routinePlantCare false true true = false := by decide

/- 原文
第二十六条　公园应当根据规划和交通需要设置游人集散场地和机动车辆、非机动车辆停放场所。车辆不得进入公园非停车场区域，但下列车辆除外:
（一）老、幼、病、残者专用的非机动车辆;
（二）正在执行公务的公安、消防、救护、抢险等车辆;
（三）驻园单位公务车辆；
（四）执行环卫、园林等园内管理任务的车辆；
（五）园内专用蓄电池观光车辆；
（六）公园管理服务机构（单位）允许进入的其他车辆。
允许进入公园的车辆应当按照规定行驶和停放，注意安全。
-/

/- 车辆入园限制。停车区域以外，仅条文列举的车辆类别或获公园管理机构许可的其他车辆可进入。 -/
inductive ParkVehicle where
  | mobilityAid | publicDuty | residentAgencyDuty | parkOperations | parkTour | other
  deriving DecidableEq

def vehicleMayEnterArea (parkingArea managerPermission : Bool) (vehicle : ParkVehicle) : Bool :=
  parkingArea || decide (vehicle ≠ .other) || managerPermission

theorem ordinaryVehicleBarredOutsideParking :
    vehicleMayEnterArea false false .other = false := by decide

example : vehicleMayEnterArea false false .parkOperations = true := by decide
example : vehicleMayEnterArea false true .other = true := by decide
example : vehicleMayEnterArea false false .other = false := by decide

/- 原文
第二十九条　进入公园的游人应当遵守公园管理规章制度，文明游园，爱护公物，保护环境。
公园内禁止下列行为:
1.  偷盗、践踏、损毁树木花草，损坏设施设备；
2.  非法捕捞水生动植物，伤害、捕捉园内动物，擅自放生野生动物；
3.  在公园禁止区域内游泳、垂钓、宿营等；
4.  擅自流动兜售物品；
5.  擅自在建（构）筑物、公共设施、路面、树木上涂写、喷涂、张贴、吊挂物品等；
6.  随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔果皮、纸屑等废弃物；
7.  翻越围墙、栏杆、绿篱，擅自攀登、移动围栏、亭、廊、雕塑、标牌及其他公园设施；
8.  在公园内采石、取土或者焚烧；
9.  擅自在公园内烧烤、燃放孔明灯；
10. 在公园内燃放烟花爆竹；
11. 倾倒垃圾、有害废渣废水、油类或者堆放杂物；
12. 其他损害公园绿化和设施、影响园容和秩序的行为。
```{=html}
<!-- --
```
4.  法律责任
-/

/- 游园行为限制节选。建模违规摆卖、未经许可涂写张贴、乱扔废物、损坏设施及倾倒废物等规定。 -/
def parkVisitorConductBarred (unauthorizedVending unauthorizedPosting littering
    facilityDamage wasteDumping : Bool) : Bool :=
  unauthorizedVending || unauthorizedPosting || littering || facilityDamage || wasteDumping

theorem unauthorizedVendingBarred (posting littering damage dumping : Bool) :
    parkVisitorConductBarred true posting littering damage dumping = true := by
  simp [parkVisitorConductBarred]

example : parkVisitorConductBarred false false false false true = true := by decide
example : parkVisitorConductBarred false false false false false = false := by decide

/- 原文
第三十八条　本条例规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
-/

/- 相对集中行政处罚权。对于已确定集中行使处罚权的行政违法事项，由综合行政执法部门处理。 -/
inductive ParkEnforcement where
  | ordinaryDepartment | comprehensiveEnforcement
  deriving DecidableEq

def parkEnforcementAuthority (concentrated : Bool) : ParkEnforcement :=
  if concentrated then .comprehensiveEnforcement else .ordinaryDepartment

theorem noConcentrationPreservesParkAuthority :
    parkEnforcementAuthority false = .ordinaryDepartment := by decide

example : parkEnforcementAuthority true = .comprehensiveEnforcement := by decide
example : parkEnforcementAuthority true ≠ .ordinaryDepartment := by decide

/- 原文
第三十九条　公园管理服务机构（单位）、 园林绿化主管部门和其他负有公园监督管理职责的部门及其工作人员在公园规划、建设、保护和管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
5.  附则
-/

/- 履职处分。覆盖公园有关主体在公园规划建设保护管理中滥用职权、玩忽职守、徇私舞弊或弄虚作假。 -/
def parkDiscipline (coveredActor parkDuty abuse neglect favoritism falsification : Bool) : Bool :=
  coveredActor && parkDuty && (abuse || neglect || favoritism || falsification)

theorem parkManagementFalsificationTriggersDiscipline (abuse neglect favoritism : Bool) :
    parkDiscipline true true abuse neglect favoritism true = true := by simp [parkDiscipline]

example : parkDiscipline true true true false false false = true := by decide
example : parkDiscipline false true false true false false = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市公园条例»
