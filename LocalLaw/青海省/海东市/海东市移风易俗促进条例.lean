import Std

/- 《海东市移风易俗促进条例》
海东市人民代表大会常务委员会 · 索引公布日 2020-06-19，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
-/

namespace LocalLaw.«青海省».«海东市».«海东市移风易俗促进条例»

/- 原文
第三十六条　对拒不执行移风易俗促进工作有关规定的，或者以暴力抗拒监督、检查的，或者打击报复监督人、举报人的，依照村规民约、居民公约或者相关法律规定处理。
-/

/- 第三十六条规定的处理触发情形。拒不执行相关规定、以暴力抗拒监督检查、打击报复监督人或举报人，任一成立即转入依村规民约、居民公约或相关法律规定处理。 -/
def handlingTriggered
    (refusesToComply violentlyResists retaliatesAgainstSupervisor
      retaliatesAgainstReporter : Bool) : Bool :=
  refusesToComply || violentlyResists || retaliatesAgainstSupervisor ||
    retaliatesAgainstReporter

theorem retaliationAgainstReporterTriggersHandling :
    handlingTriggered false false false true = true := rfl

example : handlingTriggered true false false false = true := rfl
example : handlingTriggered false true false false = true := rfl
example : handlingTriggered false false true false = true := rfl
example : handlingTriggered false false false false = false := rfl

end LocalLaw.«青海省».«海东市».«海东市移风易俗促进条例»
