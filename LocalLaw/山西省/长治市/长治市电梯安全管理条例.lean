import Std

/- 《长治市电梯安全管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
-/

namespace LocalLaw.«山西省».«长治市».«长治市电梯安全管理条例»

/- 原文
第十五条　电梯使用单位是指实际行使电梯使用管理权的单位，符合下列情形之一的为电梯使用单位：
（一）新安装未移交所有权人的，项目建设单位是使用单位；
（二）单一产权且自行管理的，电梯所有权人是使用单位；
（三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
（四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
（五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
除上述情形之外无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡（镇）人民政府、街道办事处承担使用单位责任。
在明确电梯使用单位之前，电梯不得投入使用。
-/

/- 出租情形的使用单位。出租单位为默认使用单位，但法律或者约定另行确定的除外 -/
def lessorIsDefaultUseEntity (rented otherLaw otherAgreement : Bool) : Bool :=
  rented && !(otherLaw || otherAgreement)

theorem rentalOverrideDisablesDefault (rented otherLaw otherAgreement : Bool)
    (h : (otherLaw || otherAgreement) = true) :
    lessorIsDefaultUseEntity rented otherLaw otherAgreement = false := by
  simp [lessorIsDefaultUseEntity, h]

example : lessorIsDefaultUseEntity true false false = true := by decide
example : lessorIsDefaultUseEntity true false true = false := by decide
example : lessorIsDefaultUseEntity true true false = false := by decide

/- 原文
第三十二条　发生电梯事故的，电梯使用单位应当立即启动应急专项预案，通知维护保养单位进行排险救援，同时保护现场，防止事故扩大，做好被困人员的安抚和救援配合工作，并按照规定及时报告电梯所在地市场监督管理部门。
除不可抗力外，电梯维护保养单位应当在接到通知后及时抵达现场实施救援，市、县（区）城区范围内抵达时间不超过三十分钟，其他地区不超过一个小时。救援结束后应当做好记录，并对电梯及时进行检修，排除故障。
接到电梯事故报告后，电梯所在地市场监督管理部门应当立即赶赴现场，调查了解情况，指导电梯使用单位、维护保养单位进行现场救援，并按照国家有关规定进行调查处理。
电梯事故造成人身伤害，已投保电梯安全责任保险的，电梯使用单位应当及时通知保险人。
-/

/- 维护保养单位抵达时限。以接到通知为起点，无不可抗力时城区适用三十分钟上限，其他地区适用六十分钟上限 -/
def rescueArrivalWithinLimit (urban forceMajeure : Bool) (minutes : Nat) : Prop :=
  forceMajeure = false → minutes ≤ (if urban then 30 else 60)

theorem urbanArrivalMeetsOtherAreaLimit (forceMajeure : Bool) (minutes : Nat)
    (h : rescueArrivalWithinLimit true forceMajeure minutes) :
    rescueArrivalWithinLimit false forceMajeure minutes := by
  intro hForce
  exact Nat.le_trans (h hForce) (by decide : 30 ≤ 60)

example : rescueArrivalWithinLimit true false 30 := by
  intro _
  decide
example : ¬ rescueArrivalWithinLimit true false 31 := by
  intro h
  exact (by decide : ¬ 31 ≤ 30) (h rfl)
example : rescueArrivalWithinLimit false false 60 := by
  intro _
  decide

end LocalLaw.«山西省».«长治市».«长治市电梯安全管理条例»
