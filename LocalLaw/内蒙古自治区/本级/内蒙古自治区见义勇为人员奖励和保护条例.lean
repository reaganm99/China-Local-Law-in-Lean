import Std

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
内蒙古自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e0cbed1fa7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区见义勇为人员奖励和保护条例»

/- 原文
第九条　旗县级以上人民政府按照各自权限，对见义勇为人员分别进行奖励：
（一）嘉奖、记三等功的，由旗县级人民政府批准；
（二）记二等功的，由盟行政公署、设区的市人民政府批准；
（三）记一等功、授予见义勇为荣誉称号的，由自治区人民政府批准。
-/

/- 奖励等次的批准权限。旗县级人民政府批准嘉奖和记三等功，盟行政公署或者设区的市人民政府批准记二等功，自治区人民政府批准记一等功和授予荣誉称号。 -/
inductive Award where
  | commendation | thirdClassMerit | secondClassMerit | firstClassMerit | honoraryTitle

inductive ApprovalAuthority where
  | bannerCountyGovernment | leagueOffice | districtedCityGovernment | autonomousRegionGovernment

def canApprove : ApprovalAuthority → Award → Bool
  | .bannerCountyGovernment, .commendation | .bannerCountyGovernment, .thirdClassMerit => true
  | .leagueOffice, .secondClassMerit | .districtedCityGovernment, .secondClassMerit => true
  | .autonomousRegionGovernment, .firstClassMerit
  | .autonomousRegionGovernment, .honoraryTitle => true
  | _, _ => false

theorem regionalApprovalIsForSecondClassMerit (award : Award) :
    (canApprove .leagueOffice award = true ∨
      canApprove .districtedCityGovernment award = true) ↔ award = .secondClassMerit := by
  cases award <;> simp [canApprove]

example : canApprove .leagueOffice .secondClassMerit = true := rfl
example : canApprove .districtedCityGovernment .honoraryTitle = false := rfl

/- 原文
第十三条　表彰、奖励见义勇为人员应当公开进行，受表彰、奖励人员要求保密或者有关部门认为应当保密的除外。
-/

/- 公开表彰奖励的例外。表彰和奖励应当公开。本人要求保密或者有关部门认为应当保密时，适用例外。 -/
def mustRecognizePublicly (recipientRequestsConfidentiality agencyFindsConfidentialityNeeded : Bool) :
    Bool :=
  !(recipientRequestsConfidentiality || agencyFindsConfidentialityNeeded)

theorem publicRecognitionRequiresAbsenceOfBothExceptions
    (recipientRequestsConfidentiality agencyFindsConfidentialityNeeded : Bool) :
    mustRecognizePublicly recipientRequestsConfidentiality agencyFindsConfidentialityNeeded = true ↔
      recipientRequestsConfidentiality = false ∧ agencyFindsConfidentialityNeeded = false := by
  cases recipientRequestsConfidentiality <;> cases agencyFindsConfidentialityNeeded <;> decide

example : mustRecognizePublicly false false = true := rfl
example : mustRecognizePublicly true false = false := rfl
example : mustRecognizePublicly false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区见义勇为人员奖励和保护条例»
