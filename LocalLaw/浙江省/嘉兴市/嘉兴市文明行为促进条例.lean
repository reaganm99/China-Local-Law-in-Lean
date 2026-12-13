import Std

/- 《嘉兴市文明行为促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市文明行为促进条例»

/- 原文
第十条　禁止下列不文明行为：
（一）从建筑物、车辆上向外抛撒垃圾以及其他废弃物；
（二）行人通过路口或者横穿道路时浏览手持电子设备、嬉闹；
（三）不按公共停车泊位标识方向停放或者越线停放机动车；
（四）妨碍他人使用机动车公共充电桩；\
（五）机动车进入绿道，残疾人机动轮椅车以外的非机动车进入步行绿道；
（六）在医院、图书馆、博物馆、影剧院等需要保持安静的公共场所喧哗；
（七）在法律、法规以及规章规定的禁止吸烟区域和市、县（市、区）人民政府划定的禁止吸烟区域吸烟；
（八）在城市住宅小区公共区域堆放物品；
（九）在城市绿地内攀爬树木。
-/

/- 第五项的绿道车辆通行禁止。机动车进入绿道属于禁止行为，非机动车进入步行绿道时适用残疾人机动轮椅车例外 -/
inductive GreenwayVehicle where
  | motor
  | nonmotor (poweredWheelchairForDisabledPeople : Bool)

def greenwayEntryProhibited (vehicle : GreenwayVehicle) (pedestrianGreenway : Bool) : Bool :=
  match vehicle with
  | .motor => true
  | .nonmotor wheelchair => pedestrianGreenway && !wheelchair

theorem nonmotor_vehicle_pedestrian_greenway_exception (wheelchair : Bool) :
    greenwayEntryProhibited (.nonmotor wheelchair) true = true ↔ wheelchair = false := by
  cases wheelchair <;> decide

example : greenwayEntryProhibited (.nonmotor false) true = true := by decide

example : greenwayEntryProhibited (.nonmotor true) true = false := by decide

/- 原文
第十三条　市、县（市、区）人民政府及其有关工作部门应当科学规划、合理布局，建设完善下列设施：
（一）公共交通工具、交通标志标线、电子监控等交通设施；
（二）人行横道、过街天桥、地下通道、停车泊位等市政设施；
（三）公共厕所、生活垃圾分类处置和污水收集处理等环卫设施；
（四）盲道、缘石坡道等无障碍设施；
（五）其他与文明行为促进工作有关的设施。
前款规定的设施，管理方应当加强日常检查，保证设施完好、整洁有序。
-/

/- 第二款所列设施管理义务。设施属于第一款所列范围时，管理方须加强日常检查，并保证设施完好、整洁有序 -/
def facilityManagementSatisfied
    (covered strengthenedInspection intact cleanAndOrderly : Bool) : Bool :=
  !covered || (strengthenedInspection && intact && cleanAndOrderly)

theorem inspection_does_not_cure_disrepair (cleanAndOrderly : Bool) :
    facilityManagementSatisfied true true false cleanAndOrderly = false := by
  rfl

example : facilityManagementSatisfied true true true true = true := by decide

example : facilityManagementSatisfied true false true true = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市文明行为促进条例»


/- 《嘉兴市文明行为促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市文明行为促进条例».Extra8

/- 原文
第八条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织）的行为。
-/

/- 捐献鼓励范围。鼓励无偿献血以及自愿捐献造血干细胞、遗体、人体器官或组织。 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | body | humanOrganOrTissue | other
  deriving DecidableEq

def encouragesDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .humanOrganOrTissue => voluntary
  | .other => false

theorem organDonationEncouragementIff (unpaid voluntary : Bool) :
    encouragesDonation .humanOrganOrTissue unpaid voluntary = true ↔ voluntary = true := by
  rfl

example : encouragesDonation .blood true true = true := by decide
example : encouragesDonation .blood false true = false := by decide
example : encouragesDonation .body true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市文明行为促进条例».Extra8
