import Std

/- 《商丘市淮海战役红色资源保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2025-04-24，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市淮海战役红色资源保护条例»

/- 原文
第九条　市、县（市、区）人民政府文化和旅游（文物）部门应当会同退役军人事务、党史地方志、档案等部门组织开展淮海战役红色资源专项调查和征集、抢救工作，以淮海战役总前委旧址（张菜园）、淮海战役陈官庄地区歼灭战烈士陵园、张公店战斗旧址、张公店烈士陵园等为重点，进行记录、整理、建档，拟定淮海战役红色资源名录的建议名单，组织开展论证评审，报同级人民政府核定公布，并报上一级文化和旅游（文物）部门备案。
-/

/- 淮海战役红色资源名录的准备与核定。文旅文物部门会同相关部门开展调查、征集、抢救及记录整理建档，拟定建议名单并组织评审，报同级政府核定公布，报上一级文旅文物部门备案。 -/
def redResourceListSteps (jointInvestigation collected rescued recorded organized archived proposed reviewed localApproval publicized higherFiling : Bool) : Bool :=
  jointInvestigation && collected && rescued && recorded && organized && archived &&
    proposed && reviewed && localApproval && publicized && higherFiling

theorem upperLevelFilingRequired :
    redResourceListSteps true true true true true true true true true true false = false := rfl

example : redResourceListSteps true true true true true true true true true true true = true := rfl
example : redResourceListSteps true true true true true true true false true true true = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘市淮海战役红色资源保护条例»
