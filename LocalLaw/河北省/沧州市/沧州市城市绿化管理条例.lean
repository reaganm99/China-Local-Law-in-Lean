import Std

/- 《沧州市城市绿化管理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市城市绿化管理条例»

/- 原文
第三十条　市、县（市、区）城市绿化行政主管部门进行监督检查时，可以要求有关单位和个人提供与监督事项有关的文件、资料，并就监督事项涉及的问题作出解释和说明，可以根据需要进入现场进行勘测，责令有关单位和人员停止实施违法行为。
-/

/- 监督检查中的文件、资料要求。市、县（市、区）城市绿化行政主管部门开展监督检查时，可以要求有关单位或个人提供与监督事项有关的文件、资料 -/
def mayRequestInspectionRecords (competentAuthority inspectionUnderway relevantParty
    recordsRelatedToSubject : Bool) : Bool :=
  competentAuthority && inspectionUnderway && relevantParty && recordsRelatedToSubject

theorem unrelatedRecordsOutsideInspectionAuthority
    (competentAuthority inspectionUnderway relevantParty : Bool) :
    mayRequestInspectionRecords competentAuthority inspectionUnderway relevantParty false =
      false := by
  simp [mayRequestInspectionRecords]

example : mayRequestInspectionRecords true true true true = true := rfl
example : mayRequestInspectionRecords true true true false = false := rfl

/- 原文
第三十三条　违反本条例第十六条规定的，责令限期完成；逾期未完成的，由城市绿化行政执法部门处未完成绿化建设面积投资额两倍的罚款。
-/

/- 限期完成和逾期未完成的罚款。违反第十六条的责令限期完成。逾期仍未完成的，城市绿化行政执法部门处未完成绿化建设面积投资额两倍的罚款 -/
def greeningCorrectionRequired (violatedArticle16 : Bool) : Bool :=
  violatedArticle16

def greeningFine (violatedArticle16 pastDeadline incomplete : Bool)
    (unfinishedInvestment : Nat) : Option Nat :=
  if greeningCorrectionRequired violatedArticle16 && pastDeadline && incomplete then
    some (2 * unfinishedInvestment)
  else none

theorem lateNoncompletionFineIsTwiceInvestment (unfinishedInvestment : Nat) :
    greeningFine true true true unfinishedInvestment = some (2 * unfinishedInvestment) := rfl

example : greeningFine true true true 500 = some 1000 := rfl
example : greeningFine true false true 500 = none := rfl
example : greeningFine true true false 500 = none := rfl

end LocalLaw.«河北省».«沧州市».«沧州市城市绿化管理条例»
