import Std

/- 《汉中市电动车管理条例》
汉中市人民代表大会常务委员会 · 索引公布日 2022-11-14，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市电动车管理条例»

/- 原文
第一条　为了规范电动车管理，维护道路交通秩序，预防和减少交通事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》《陕西省实施\<中华人民共和国道路交通安全法\>办法》等法律法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。将预防和减少交通事故列入立法目的。 -/
def servesAccidentPreventionGoal (preventsAccidents reducesAccidents : Bool) : Bool :=
  preventsAccidents || reducesAccidents

theorem preventionServesGoal : servesAccidentPreventionGoal true false = true := by decide

example : servesAccidentPreventionGoal true false = true := preventionServesGoal
example : servesAccidentPreventionGoal false false = false := by decide

/- 原文
第十四条　驾驶电动自行车、非国标电动自行车（互联网租赁电动自行车除外）上路行驶，应当携带行驶证；驾驶其他电动车上道路行驶，应当携带行驶证、驾驶证。
-/

/- 其他电动车上路证件。驾驶其他电动车上道路须同时携带行驶证和驾驶证。 -/
def otherVehicleDocuments (vehiclePermit driverLicense : Bool) : Bool :=
  vehiclePermit && driverLicense

theorem vehiclePermitAloneInsufficient : otherVehicleDocuments true false = false := by decide

example : otherVehicleDocuments true false = false := vehiclePermitAloneInsufficient
example : otherVehicleDocuments true true = true := by decide

/- 原文
第十五条　驾驶电动车上道路行驶时，应当遵守下列道路通行规定：
（一）在指定位置悬挂号牌并保持清晰、完整，不得故意遮挡、污损，不得转借、涂改，不得伪造、变造或者使用其他电动车的号牌、行驶证;
（二）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
（三）遵守通行路段、通行时间的管理规定；
（四）保持制动器、后视镜、夜间照明灯、反光装置等安全设施性能状况良好；
（五）转弯时让直行车辆和行人优先通行；
（六）转弯时，应当开启转向灯，没有转向灯的，应当在确保安全的前提下转弯；遇有雾、霾、雨等低能见度或者夜间行驶，应当开启照明装置；
（七）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；
（八）电动自行车、非国标电动自行车应当在非机动车道行驶，在没有划设非机动车道的道路上应当靠车行道的右侧行驶。电动三轮车、电动四轮车应当在最右侧机动车道行驶；
（九）因非机动车道被占用无法在本车道内行驶的电动自行车,可以在受阻的路段借用相邻的机动车道行驶，并在驶过被占用路段后迅速驶回非机动车道；
（十）电动自行车、非国标电动自行车在非机动车道内行驶时速不得超过十五公里，其他电动车按限速标志、标线行驶；
（十一）法律、法规关于机动车、非机动车道路通行的其他规定。
-/

/- 第十项非机动车道电动自行车限速。电动自行车和非国标电动自行车在非机动车道内时速不得超过十五公里。 -/
def cycleLaneSpeedAllowed (kmPerHour : Nat) : Bool :=
  decide (kmPerHour ≤ 15)

theorem fifteenPermitted : cycleLaneSpeedAllowed 15 = true := by decide

example : cycleLaneSpeedAllowed 15 = true := fifteenPermitted
example : cycleLaneSpeedAllowed 16 = false := by decide

/- 原文
第十六条　驾驶电动车禁止下列行为：
（一）逆向行驶;
（二）从事载客营运；
（三）手中持物、单手扶持行驶或者使用电子设备等影响安全驾驶的行为；
（四）醉酒驾驶电动自行车，饮酒后驾驶其他电动车；
（五）服用国家管制的精神药品或者麻醉药品后驾驶电动车；
（六）驾驶拼装、改装的或者加装影响行驶安全装置的电动车；
（七）驾驶时扶身并行或者互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全行为；
（八）法律、法规禁止的其他行为。
-/

/- 第一项和第二项。禁止逆向行驶或从事载客营运。 -/
def listedDrivingProhibition (wrongWay passengerBusiness : Bool) : Bool :=
  wrongWay || passengerBusiness

theorem passengerBusinessProhibited : listedDrivingProhibition false true = true := by decide

example : listedDrivingProhibition false true = true := passengerBusinessProhibited
example : listedDrivingProhibition false false = false := by decide

/- 原文
第二十条　电动车停放、充电时，不得有下列行为：
（一）在民用建筑的公共门厅、疏散通道、楼梯间、安全出口等公共区域停放或者充电；
（二）违反消防安全规定在居家、宿舍、办公楼内等非集中充电的室内场所为电动车充电;
（三）违反用电安全要求，私拉电线和插座充电；
（四）圈占、遮挡消火栓或者占用防火间距；
（五）占用、堵塞、封闭消防通道、疏散通道、安全出口、消防车通道等专用通道；
（六）其他违反消防安全规定的行为。
违反前款规定的，由公安机关或者消防救援机构按照各自职责依法予以查处。
-/

/- 查处机关。公安机关和消防救援机构按各自职责查处违反本条的行为。 -/
def parkingChargingEnforcement (police fireRescue withinDuties violation : Bool) : Bool :=
  (police || fireRescue) && withinDuties && violation

theorem policeWithinDutiesEnforces : parkingChargingEnforcement true false true true = true := by decide

example : parkingChargingEnforcement true false true true = true := policeWithinDutiesEnforces
example : parkingChargingEnforcement true false false true = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市电动车管理条例»
