import Std

/- 《长春市社会急救医疗管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-05，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
-/

namespace LocalLaw.«吉林省».«长春市».«长春市社会急救医疗管理条例»

/- 原文
第七条　工会、共青团、妇联等人民团体，按照各自职责，依法配合或者协同做好社会急救医疗相关工作。
-/

/- 人民团体按照职责配合或者协同的义务。对属于职责范围的工作，依法配合或协同任一方式均可满足该项义务 -/
def groupDutySatisfied (withinDuties lawfulCooperation lawfulCoordination : Bool) : Bool :=
  !withinDuties || lawfulCooperation || lawfulCoordination

theorem lawfulCoordinationSatisfiesDuty :
    groupDutySatisfied true false true = true := rfl

example : groupDutySatisfied true true false = true := rfl
example : groupDutySatisfied true false false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市社会急救医疗管理条例»
