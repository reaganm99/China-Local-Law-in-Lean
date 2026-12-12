import Std

/- 《南通市人民代表大会代表议案处理办法》
南通市人民代表大会 · 索引公布日 2026-04-14，施行日 2026-04-14
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
-/

namespace LocalLaw.«江苏省».«南通市».«南通市人民代表大会代表议案处理办法»

/- 原文
第二条　代表依法提出议案是宪法、法律赋予代表参与管理地方国家事务的权利，是执行代表职务的重要形式。
本办法所称代表议案，是指十名以上代表联名，向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。
-/

/- 代表议案的定义。将十人联名门槛与原案、提交对象和职权范围合并判断 -/
def isRepresentativeMotion (signers : Nat) (originalMotion submittedToCityCongress
    inCityCongressJurisdiction : Bool) : Bool :=
  decide (10 ≤ signers) && originalMotion && submittedToCityCongress &&
    inCityCongressJurisdiction

theorem fewerThanTenFails (signers : Nat) (h : signers < 10)
    (originalMotion submittedToCityCongress inCityCongressJurisdiction : Bool) :
    isRepresentativeMotion signers originalMotion submittedToCityCongress
      inCityCongressJurisdiction = false := by
  simp [isRepresentativeMotion, Nat.not_le_of_gt h]

example : isRepresentativeMotion 10 true true true = true := by decide
example : isRepresentativeMotion 9 true true true = false := by decide
example : isRepresentativeMotion 12 true false true = false := by decide

/- 原文
第二十三条　市人民代表大会常务委员会审议通过的代表议案审议结果或者处理意见的报告、作出的决议或者决定，以及承办单位的办理情况报告，应当印发下次市人民代表大会会议；除依法不予公开的外，应当通过《南通市人民代表大会常务委员会公报》、南通人大网等向社会公开。
-/

/- 会议印发及公开。分开判断列举材料的下次会议印发义务和依法不予公开例外 -/
inductive MotionDocument where
  | approvedReviewReport | standingCommitteeDecision | handlingReport | other

def coveredDocument : MotionDocument → Bool
  | .approvedReviewReport | .standingCommitteeDecision | .handlingReport => true
  | .other => false

def motionPublicationDuties (document : MotionDocument) (legallyWithheld : Bool) :
    Bool × Bool :=
  (coveredDocument document, coveredDocument document && !legallyWithheld)

theorem withheldReportStillCirculates (document : MotionDocument)
    (covered : coveredDocument document = true) :
    motionPublicationDuties document true = (true, false) := by
  simp [motionPublicationDuties, covered]

example : motionPublicationDuties .approvedReviewReport false = (true, true) := by decide
example : motionPublicationDuties .handlingReport true = (true, false) := by decide
example : motionPublicationDuties .other false = (false, false) := by decide

end LocalLaw.«江苏省».«南通市».«南通市人民代表大会代表议案处理办法»
