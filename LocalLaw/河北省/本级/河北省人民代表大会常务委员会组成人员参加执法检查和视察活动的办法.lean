import Std

/- 《河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612817486e57dc
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法»

/- 原文
第二条　常委会组成人员参加常委会的执法检查和视察活动，应当按照常委会年度执法检查和视察计划、通知的要求，学习有关法律、法规，并收集和研究实施情况资料，为参加执法检查和视察做必要的准备。
-/

/- 组成人员参加活动前的准备事项。参加常委会执法检查或视察前，应依年度计划和通知学习有关法律法规，并收集和研究实施情况资料。 -/
def preparationComplete (studied collected researched : Bool) : Bool :=
  studied && collected && researched

theorem studyingAndCollectingWithoutResearchIsInsufficient :
    preparationComplete true true false = false := rfl

example : preparationComplete true true true = true := rfl
example : preparationComplete true false true = false := rfl

/- 原文
第三条　常委会组成人员可以根据常委会年度执法检查和视察计划，提出拟参加某项活动的要求，由常委会相关工作委员会按照有关执法检查工作程序的规定负责协调安排，列入执法检查和视察活动方案。
-/

/- 组成人员提出参加要求后的协调和列入方案。组成人员可以根据年度计划提出参加要求，由相关工作委员会按规定程序协调安排并列入活动方案。 -/
def requestedParticipationArranged (requested coordinated included : Bool) : Bool :=
  requested && coordinated && included

theorem coordinationWithoutInclusionIsInsufficient :
    requestedParticipationArranged true true false = false := rfl

example : requestedParticipationArranged true true true = true := rfl
example : requestedParticipationArranged true false true = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法»
