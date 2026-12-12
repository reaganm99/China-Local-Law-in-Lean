import Std

/- 《宁波市非机动车管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-06-13，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市非机动车管理条例»

/- 原文
第二十三条　非机动车驾驶人应当将非机动车停放在非机动车停车设施内；没有设置非机动车停车设施的，车辆停放不得影响道路通行和其他公共设施的使用，不得占用人行道、盲道、消防通道、疏散通道、安全出口等公共设施。
-/

/- 非机动车停放。有非机动车停车设施时应在设施内停放；没有设施时不得妨碍通行、其他公共设施使用或占用所列公共设施 -/
def permittedNonmotorParking
    (facilityAvailable withinFacility impedesTraffic impedesFacilityUse occupiesListedFacility : Bool) :
    Bool :=
  if facilityAvailable then withinFacility
  else !impedesTraffic && !impedesFacilityUse && !occupiesListedFacility

theorem occupiedPublicFacilityDisallowsParking
    (withinFacility impedesTraffic impedesFacilityUse : Bool) :
    permittedNonmotorParking false withinFacility impedesTraffic impedesFacilityUse true = false := by
  cases impedesTraffic <;> cases impedesFacilityUse <;> rfl

example : permittedNonmotorParking false false false false false = true := rfl
example : permittedNonmotorParking true false false false false = false := rfl

/- 原文
第三十八条　非机动车驾驶人违反道路通行规定，应当受到行政罚款处罚，但未发生交通事故且违法行为人自愿接受道路交通安全学习教育或者协助交通警察维护交通秩序的，经公安机关交通管理部门认定后，可以依法从轻、减轻或者不予罚款处罚。
-/

/- 罚款裁量入口。原应受罚款处罚且未发生事故时，自愿接受学习教育或协助维护交通秩序，经公安机关交通管理部门认定后，可依法从轻、减轻或者不予罚款处罚 -/
def fineDiscretionAvailable
    (otherwiseFined accident volunteersForEducation assistsTrafficOrder recognized : Bool) : Bool :=
  otherwiseFined && !accident && (volunteersForEducation || assistsTrafficOrder) && recognized

theorem accidentExcludesFineDiscretion (otherwiseFined education assistance recognized : Bool) :
    fineDiscretionAvailable otherwiseFined true education assistance recognized = false := by
  cases otherwiseFined <;> rfl

example : fineDiscretionAvailable true false false true true = true := rfl
example : fineDiscretionAvailable true false true false false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市非机动车管理条例»
