import Std

/- 《信阳市政务服务条例》
信阳市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2022-12-10
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市政务服务条例»

/- 原文
第十四条　推进政务服务事项就近办理。对社会保障、户籍管理、就业创业、社会救助、危（旧）房改造、市场主体登记、涉农补贴等与群众生产生活密切相关的政务服务事项，可以采取委托受理、授权办理、帮办代办等方式，向乡镇（街道）便民服务中心集中，具备条件的可以由村（社区）便民服务站代为办理。
-/

/- 第十四条村（社区）便民服务站代办。与群众生产生活密切相关的事项在具备条件时可由村（社区）便民服务站代办。 -/
def villageStationMayHandle (closelyRelated : Bool) (conditionsMet : Bool) : Bool :=
  closelyRelated && conditionsMet

theorem villageHandlingNeedsConditions (closelyRelated : Bool) (conditionsMet : Bool)
    (h : conditionsMet = false) : villageStationMayHandle closelyRelated conditionsMet = false := by
  simp [villageStationMayHandle, h]

example : villageStationMayHandle true true = true := by decide
example : villageStationMayHandle true false = false := by decide

/- 原文
第三十条　政务服务中心、便民服务中心（站）应当结合实际,为申请人提供以下便利服务:
（一）为军人、老年人、残疾人、孕妇等特殊群体优先提供绿色通道服务；
（二）为确实行动不便的群众提供上门服务;
（三）为申请人提供预约、错时、延时服务。
-/

/- 第三十条第二项的上门服务。政务服务中心、便民服务中心（站）应当结合实际，为确实行动不便的群众提供上门服务。 -/
def homeServiceApplies (serviceCenter : Bool) (mobilityLimited : Bool) : Bool :=
  serviceCenter && mobilityLimited

theorem limitedMobilityAtServiceCenter (serviceCenter : Bool) (mobilityLimited : Bool)
    (hc : serviceCenter = true) (hm : mobilityLimited = true) : homeServiceApplies serviceCenter mobilityLimited = true := by
  simp [homeServiceApplies, hc, hm]

example : homeServiceApplies true true = true := by decide
example : homeServiceApplies true false = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市政务服务条例»
