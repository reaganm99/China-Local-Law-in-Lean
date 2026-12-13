import Std

/- 《青岛市集会游行示威若干规定》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市集会游行示威若干规定»

/- 原文
第三条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局、县级市公安局。游行、示威路线经过本市两个以上区、县级市的，主管机关是青岛市公安局。
-/

/- 主管机关的地域分工。通常由举行地的区公安分局或县级市公安局主管，跨两个以上区或县级市的游行、示威由市公安局主管。 -/
inductive CompetentAuthority where
  | local | municipal
  deriving DecidableEq

def competentAuthority (marchOrDemonstration : Bool) (districts : Nat) : CompetentAuthority :=
  if marchOrDemonstration && decide (2 ≤ districts) then .municipal else .local

theorem crossDistrictCompetence (districts : Nat) (h : 2 ≤ districts) :
    competentAuthority true districts = .municipal := by
  simp [competentAuthority, h]

example : competentAuthority true 1 = .local := by decide
example : competentAuthority true 2 = .municipal := by decide

end LocalLaw.«山东省».«青岛市».«青岛市集会游行示威若干规定»
