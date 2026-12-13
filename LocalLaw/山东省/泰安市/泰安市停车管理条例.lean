import Std

/- 《泰安市停车管理条例》
泰安市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市停车管理条例»

/- 原文
第二十四条　停车设施经营管理者应当遵守下列规定：
1.  在显著位置设置停车设施标志牌，标明停车设施位置、名称、停车类型、车（泊）位数量、收费依据、收费标准、监督电话、优惠及免费政策等；
（二）制定完善的安全管理、车辆停放、设施养护、环境卫生等管理制度以及应对突发事件的应急预案；
（三）做好停车设施日常管理和维护工作，保持停车设施设备完整齐全、正常使用；
（四）维护停车设施内车辆停放和行驶秩序；
（五）加强停车设施安全管理，确保消防车通道通畅，发现载有爆炸性、毒害性、放射性、腐蚀性等危险物质的可疑车辆进入，采取相应措施，及时向公安机关报告；
（六）按照规定标准收费并出具合法票据；
（七）无正当理由不得拒绝提供车辆停放服务；
（八）不得以任何形式将道路停车泊位提供给单位或者个人固定使用；
（九）道路停车泊位工作人员应当佩戴统一的服务标识；
（十）法律、法规规定的其他事项。
-/

/- 第六项收费与票据义务。核对停车设施经营管理者是否按照规定标准收费并出具合法票据。 -/
def fulfillsChargeDuties (standardRate lawfulReceipt : Bool) : Bool :=
  standardRate && lawfulReceipt

theorem lawfulReceiptRequired : fulfillsChargeDuties true false = false := rfl

example : fulfillsChargeDuties true true = true := rfl
example : fulfillsChargeDuties false true = false := rfl

/- 原文
第三十五条　违反本条例第三十条第一款、第二款第（一）（二）项规定，擅自设置、撤除、占用、挪用停车泊位的，或者擅自在城市道路以外的公共区域设置固定或者可移动障碍物阻碍机动车停放或者通行的，以及在未取得所有权或者专属使用权的停车位上设置地桩、地锁或者其他障碍物的，由公安机关责令限期改正，可以处五百元的罚款。
-/

/- 责令限期改正和五百元罚款裁量。对本条所列任一情形，由公安机关责令限期改正，可以并处五百元罚款。 -/
def measuresForParkingViolation (covered : Bool) : Bool × Option Nat :=
  if covered then (true, some 500) else (false, none)

theorem coveredViolationTriggersOrderAndPermitsFine :
    measuresForParkingViolation true = (true, some 500) := rfl

example : (measuresForParkingViolation true).2 = some 500 := rfl
example : measuresForParkingViolation false = (false, none) := rfl

/- 原文
第三十六条　违反本条例第三十条第二款第（三）（四）规定，擅自占用公共停车场从事经营活动的，或者擅自占用道路以外的公共区域从事停车收费活动的，由公安机关责令限期改正；逾期不改正的，自责令改正之日起，按照占用的停车位数，处每一停车位每日一百元的罚款。
-/

/- 逾期未改的停车位按日罚款。在适用本条且逾期未改正时，按自责令改正之日起的计罚日数及占用停车位数，以每位每日一百元计罚。 -/
def overdueParkingFine (overdue : Bool) (occupiedSpaces daysSinceOrder : Nat) : Nat :=
  if overdue then occupiedSpaces * daysSinceOrder * 100 else 0

theorem timelyCorrectionAvoidsDailyFine (occupiedSpaces daysSinceOrder : Nat) :
    overdueParkingFine false occupiedSpaces daysSinceOrder = 0 := rfl

example : overdueParkingFine true 3 5 = 1500 := rfl
example : overdueParkingFine false 3 5 = 0 := rfl

end LocalLaw.«山东省».«泰安市».«泰安市停车管理条例»
