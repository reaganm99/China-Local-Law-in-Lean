import Std

/- 《亳州市城市道路交通秩序管理条例》
亳州市人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市城市道路交通秩序管理条例»

/- 原文
第十一条　公安机关交通管理部门根据城市道路状况和交通流量，可以在限定时段、区域，对机动车、非机动车、行人采取限制通行、禁止通行等交通管理措施。除紧急情况外，需要采取上述措施的，应当提前向社会公告。
-/

/- 提前公告。在限时限区域的交通管理措施确有需要且情况不紧急时，应当提前向社会公告 -/
def advanceNoticeRequired (measureNeeded emergency : Bool) : Bool :=
  measureNeeded && !emergency

theorem advanceNoticeDependsOnEmergency (emergency : Bool) :
    advanceNoticeRequired true emergency = !emergency := by
  rfl

example : advanceNoticeRequired true false = true := by decide
example : advanceNoticeRequired true true = false := by decide
example : advanceNoticeRequired false false = false := by decide

/- 原文
第二十九条　违反本条例第十四条规定，未按照规定停放、临时停车妨碍其他车辆、行人通行的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场拒不改正的，处一百元罚款，可以将机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
-/

/- 妨碍通行的违规停车罚款。违反第十四条的停放或临时停车妨碍通行，且驾驶人不在现场或在现场拒不改正时，处一百元罚款 -/
def parkingFineYuan (violatesArticle14 obstructsTraffic driverPresent refusesCorrection : Bool)
    : Nat :=
  if violatesArticle14 && obstructsTraffic &&
      (!driverPresent || (driverPresent && refusesCorrection))
  then 100
  else 0

theorem noFineForPresentNonrefusingDriver :
    parkingFineYuan true true true false = 0 := by decide

example : parkingFineYuan true true false false = 100 := by decide
example : parkingFineYuan true true true true = 100 := by decide
example : parkingFineYuan true false false false = 0 := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市城市道路交通秩序管理条例»
