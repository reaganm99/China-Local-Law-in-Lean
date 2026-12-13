import Std

/- 《安康市街道居民议事工作规定》
安康市人民代表大会常务委员会 · 索引公布日 2026-03-30，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
-/

namespace LocalLaw.«陕西省».«安康市».«安康市街道居民议事工作规定»

/- 原文
第三条　本规定所称街道居民议事，是指县（市、区）人大常委会街道工作委员会（以下简称人大街道工委）组织成立街道居民议事会，通过召开居民议事会会议等方式，围绕本街道经济社会发展、民生服务保障、生态环境保护、基层社会治理等事项开展的居民议事活动。
-/

/- 街道居民议事定义。人大街道工委组织成立街道居民议事会，通过议事会议等方式讨论本街道相关事项。 -/
def residentDeliberation (formedByWorkCommittee throughDeliberation localAffairs : Bool) : Bool :=
  formedByWorkCommittee && throughDeliberation && localAffairs

theorem committeeFormationRequired (throughDeliberation localAffairs : Bool) :
    residentDeliberation false throughDeliberation localAffairs = false := by
  simp [residentDeliberation]

example : residentDeliberation true true true = true := by decide
example : residentDeliberation true true false = false := by decide

/- 原文
第十一条　街道居民议事会成员的议事期限一般为五年。
-/

/- 成员一般议事期限。以年为单位记录通常期限五年。 -/
def ordinaryDeliberationTerm (years : Nat) : Bool :=
  years == 5

theorem ordinaryTermIffFive (years : Nat) :
    ordinaryDeliberationTerm years = true ↔ years = 5 := by
  simp [ordinaryDeliberationTerm]

example : ordinaryDeliberationTerm 5 = true := by decide
example : ordinaryDeliberationTerm 4 = false := by decide

/- 原文
第十三条　人大街道工委应当围绕涉及街道居民切身利益的公共事务及需要解决的实际问题等，广泛征集街道居民议事会议题，研究确定是否列入街道居民议事会或者专项议事活动议题并以适当形式公开。
-/

/- 街道居民议事议题征集与公开。围绕切身利益公共事务、实际问题等广泛征集，经研究确定是否列入议题，并以适当形式公开。 -/
def agendaProcedureComplete (relevant broadlySolicited decided disclosed : Bool) : Bool :=
  relevant && broadlySolicited && decided && disclosed

theorem agendaDecisionRequiresDisclosure (relevant : Bool) :
    agendaProcedureComplete relevant true true false = false := by
  simp [agendaProcedureComplete]

example : agendaProcedureComplete true true true true = true := by decide
example : agendaProcedureComplete true true false true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市街道居民议事工作规定»
