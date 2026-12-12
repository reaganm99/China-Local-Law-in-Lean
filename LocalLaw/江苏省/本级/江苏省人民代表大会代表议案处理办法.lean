import Std

/- 《江苏省人民代表大会代表议案处理办法》
江苏省人民代表大会 · 索引公布日 2025-01-22，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会代表议案处理办法»

/- 原文
第二条　代表依法提出议案是宪法、法律赋予代表参与管理地方国家事务的权利，是执行代表职务的重要形式。
本办法所称代表议案，是指十名以上代表联名，向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。
-/

/- 代表议案的定义条件。议事原案须由至少十名代表联名，向省人大提出并属于其职权范围。 -/
def isRepresentativeMotion (signatories : Nat)
    (submittedToCongress withinCongressAuthority : Bool) : Bool :=
  decide (10 ≤ signatories) && submittedToCongress && withinCongressAuthority

theorem insufficient_signatories_exclude_representative_motion (signatories : Nat)
    (submittedToCongress withinCongressAuthority : Bool) (belowMinimum : signatories < 10) :
    isRepresentativeMotion signatories submittedToCongress withinCongressAuthority = false := by
  have notEnough : ¬ (10 ≤ signatories) := by omega
  simp [isRepresentativeMotion, notEnough]

example : isRepresentativeMotion 10 true true = true := by decide
example : isRepresentativeMotion 9 true true = false := by decide
example : isRepresentativeMotion 10 true false = false := by decide

/- 原文
第二十一条　代表议案审议结果或者处理意见的报告以及办理情况报告，应当印发下次省人民代表大会会议；除依法不予公开的外，应当通过《江苏省人民代表大会常务委员会公报》、江苏人大网等向社会公开。
-/

/- 审议、处理及办理报告的印发和公开。范围内的报告应印发下次省人大会议，并在无法定不公开情形时向社会公开。 -/
def reportObligations (lawfullyWithheld : Bool) : Bool × Bool :=
  (true, !lawfullyWithheld)

theorem lawful_nondisclosure_preserves_distribution (lawfullyWithheld : Bool)
    (exceptionApplies : lawfullyWithheld = true) :
    reportObligations lawfullyWithheld = (true, false) := by
  simp [reportObligations, exceptionApplies]

example : (reportObligations false).2 = true := by decide
example : (reportObligations true).2 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会代表议案处理办法»
