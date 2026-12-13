import Std

/- 《山西省人民代表大会常务委员会组成人员守则》
山西省人民代表大会常务委员会 · 索引公布日 2018-08-03，施行日 2018-08-03
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会组成人员守则»

/- 原文
第十三条　在专门委员会和工作委员会任职的常委会组成人员，应当积极从事专门委员会和工作委员会的工作，遵守专门委员会和工作委员会工作规则和制度。
-/

/- 在专门委员会或工作委员会任职的常委会组成人员。任职触发积极从事工作及遵守相应规则制度两项要求 -/
def article13Compliant (special working active followsRules : Bool) : Bool :=
  !(special || working) || (active && followsRules)

theorem article13BothRequirements (active followsRules : Bool) :
    article13Compliant false true active followsRules = (active && followsRules) := rfl

example : article13Compliant true false true true = true := rfl
example : article13Compliant true false true false = false := rfl

/- 原文
第十五条　常委会组成人员在外事活动中，应当模范地遵守外事纪律，维护国家尊严和利益。
-/

/- 常委会组成人员的外事活动。在外事活动中合取要求为遵守外事纪律并维护国家尊严和利益 -/
def article15Compliant (foreignActivity observesDiscipline safeguardsDignityAndInterests : Bool) : Bool :=
  !foreignActivity || (observesDiscipline && safeguardsDignityAndInterests)

theorem article15ForeignActivityRequirements (discipline safeguards : Bool) :
    article15Compliant true discipline safeguards = (discipline && safeguards) := rfl

example : article15Compliant true true true = true := rfl
example : article15Compliant true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会组成人员守则»
