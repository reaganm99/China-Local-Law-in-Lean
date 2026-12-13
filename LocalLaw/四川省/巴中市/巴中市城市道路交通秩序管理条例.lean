import Std

/- 《巴中市城市道路交通秩序管理条例》
巴中市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市城市道路交通秩序管理条例»

/- 原文
第二十四条　市、县级人民政府公安机关交通管理部门可以确定并提前向社会公告限制或者禁止进入城市中心城区行驶的车辆、区域和时段，在禁入路口设置明显标志并明示绕行路线；在允许通行区域和时段，应当保障城市配送等车辆通行便利。
-/

/- 中心城区通行限制公告的内容。选用中心城区车辆通行限制时，提前向社会公告的事项包括车辆、区域和时段。 -/
def advanceAnnouncementCoversRestrictionsRule (advance publicNotice identifiesVehicles identifiesArea identifiesPeriod : Bool) : Bool :=
  advance && publicNotice && identifiesVehicles && identifiesArea && identifiesPeriod

theorem advanceAnnouncementCoversRestrictions (advance : Bool) (h : advance = true) : advanceAnnouncementCoversRestrictionsRule advance true true true true = true := by
  simp [advanceAnnouncementCoversRestrictionsRule, *]

example : advanceAnnouncementCoversRestrictionsRule true true true true true = true := by decide
example : advanceAnnouncementCoversRestrictionsRule true true true true false = false := by decide

/- 原文
第二十八条　公交专用道在规定时间内，除下列车辆可以通行外，其他车辆不得通行：
（一）城市公共汽车；
（二）执行紧急任务的警车、消防车、救护车、工程救险车；
（三）实施道路清障施救作业的车辆；
（四）符合《校车安全管理条例》规定的校车；
（五）核定载客人数二十人以上的载客汽车；
（六）其他依法可以通行的车辆。
-/

/- 公交专用道载客汽车通行例外。在公交专用道规定时间内，载客汽车核定载客人数达到二十人即满足第五项通行例外。 -/
def passengerCarMeetsBusLaneCapacityRule (passengerVehicle : Bool) (approvedSeats : Nat) : Bool :=
  passengerVehicle && decide (20 ≤ approvedSeats)

theorem passengerCarMeetsBusLaneCapacity (approvedSeats : Nat) (h : 20 ≤ approvedSeats) : passengerCarMeetsBusLaneCapacityRule true approvedSeats = true := by
  simp [passengerCarMeetsBusLaneCapacityRule, *]

example : passengerCarMeetsBusLaneCapacityRule true 20 = true := by decide
example : passengerCarMeetsBusLaneCapacityRule true 19 = false := by decide

/- 原文
第三十九条　市、县级人民政府公安机关交通管理部门可以在城市公共汽车上安装自动抓拍设备，对违反规定占用公交专用道或者公交站点等交通违法行为进行抓拍取证。
-/

/- 交通违法取证授权的机关。该条取证授权的主体为市、县级人民政府公安机关交通管理部门。 -/
def trafficEvidenceCollectingAuthorityRule (municipal county policeTrafficDepartment : Bool) : Bool :=
  (municipal || county) && policeTrafficDepartment

theorem trafficEvidenceCollectingAuthority (county : Bool) : trafficEvidenceCollectingAuthorityRule true county true = true := by
  simp [trafficEvidenceCollectingAuthorityRule, *]

example : trafficEvidenceCollectingAuthorityRule false true true = true := by decide
example : trafficEvidenceCollectingAuthorityRule true false false = false := by decide

/- 原文
第五十八条　本条例所称城市道路是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施，以及虽在单位管辖范围但允许社会机动车通行的地方，包括广场、公共停车场等用于公众通行的场所。
-/

/- 单位管辖场所纳入城市道路的条件。单位管辖且允许社会机动车通行的场所纳入条例的城市道路范围。 -/
def publicMotorTrafficOnUnitPremisesRule (underUnitJurisdiction openToPublicMotorTraffic : Bool) : Bool :=
  underUnitJurisdiction && openToPublicMotorTraffic

theorem publicMotorTrafficOnUnitPremises (permitted : Bool) (h : permitted = true) : publicMotorTrafficOnUnitPremisesRule true permitted = true := by
  simp [publicMotorTrafficOnUnitPremisesRule, *]

example : publicMotorTrafficOnUnitPremisesRule true true = true := by decide
example : publicMotorTrafficOnUnitPremisesRule true false = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市城市道路交通秩序管理条例»
