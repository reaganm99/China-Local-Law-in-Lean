import Std

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
昆明市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第二条　人大街道工委是区（市）人民代表大会常务委员会（以下简称人大常委会）在街道设立的工作机构，在区（市）人大常委会和中国共产党街道工作委员会领导下开展工作，对区（市）人大常委会负责并报告工作。
-/

/- 人大街道工委的机构性质、领导与报告关系。区（市）人大常委会在街道设立工委，会同街道党工委领导其工作，工委向人大常委会负责并报告。 -/
def committeeArrangement (setUpByStandingCommittee underStandingCommittee underPartyCommittee accountable reports : Bool) : Bool :=
  setUpByStandingCommittee && underStandingCommittee && underPartyCommittee && accountable && reports

theorem leadershipDoesNotReplaceReporting (setup council party accountable : Bool) :
    committeeArrangement setup council party accountable false = false := by
  simp [committeeArrangement]

example : committeeArrangement true true true true true = true := by decide
example : committeeArrangement true true false true true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例»
