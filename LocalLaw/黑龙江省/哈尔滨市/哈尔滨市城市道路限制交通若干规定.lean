import Std

/- 《哈尔滨市城市道路限制交通若干规定》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2023-06-30，施行日 2023-06-30
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路限制交通若干规定»

/- 原文
第三条　本规定所称限制交通，是指市公安交通管理部门依法对机动车、非机动车、行人采取的疏导、限制通行、禁止通行等交通管理措施。
-/

/- 限制交通的定义。市公安交通管理部门依法对机动车、非机动车和行人采取疏导、限制通行、禁止通行等措施。 -/
inductive TrafficSubject where
  | motorVehicle | nonMotorVehicle | pedestrian | outsideListedSubjects

inductive TrafficAction where
  | diversion | restrictedPassage | prohibitedPassage | otherTrafficMeasure

def countsAsTrafficRestriction (subject : TrafficSubject) (action : TrafficAction)
    (cityTrafficPolice lawful comparableMeasure : Bool) : Bool :=
  cityTrafficPolice && lawful &&
    (match subject with | .outsideListedSubjects => false | _ => true) &&
    (match action with | .otherTrafficMeasure => comparableMeasure | _ => true)

theorem nonMotorPassageRestriction :
    countsAsTrafficRestriction .nonMotorVehicle .restrictedPassage true true false = true := rfl

example : countsAsTrafficRestriction .pedestrian .diversion true true false = true := by decide
example : countsAsTrafficRestriction .motorVehicle .prohibitedPassage true false false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路限制交通若干规定»
