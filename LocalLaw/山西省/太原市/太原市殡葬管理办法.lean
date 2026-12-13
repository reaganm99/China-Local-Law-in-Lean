import Std

/- 《太原市殡葬管理办法》
太原市人民代表大会常务委员会 · 施行日 1996-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
-/

namespace LocalLaw.«山西省».«太原市».«太原市殡葬管理办法»

/- 原文
第二十二条　信教群众在丧事活动中举行宗教仪式，应当在县级以上人民政府批准的场所内进行。
-/

/- 宗教仪式的场所条件。信教群众在丧事活动中举行宗教仪式，应使用县级以上人民政府批准的场所 -/
inductive VenueApproval where
  | none
  | townshipGovernment
  | countyOrHigherGovernment
  deriving DecidableEq

def satisfiesRiteVenueRule (religiousRiteAtFuneral : Bool) (approval : VenueApproval) : Bool :=
  !religiousRiteAtFuneral || decide (approval = .countyOrHigherGovernment)

theorem coveredRiteRequiresCountyOrHigherApproval (approval : VenueApproval) :
    satisfiesRiteVenueRule true approval = true ↔ approval = .countyOrHigherGovernment := by
  cases approval <;> decide

example : satisfiesRiteVenueRule true .countyOrHigherGovernment = true := by decide
example : satisfiesRiteVenueRule true .townshipGovernment = false := by decide

/- 原文
第三十一条　被处罚人对处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
-/

/- 处罚救济方式。被处罚人对处罚决定不服的，可以依法申请行政复议或提起行政诉讼 -/
inductive PenaltyRemedy where
  | administrativeReconsideration
  | administrativeLitigation
  deriving DecidableEq

def remediesListedByArticle31 (penalized contestsDecision : Bool) : List PenaltyRemedy :=
  if penalized && contestsDecision then
    [.administrativeReconsideration, .administrativeLitigation]
  else []

theorem contestingPenaltyListsBothRemedies (penalized contestsDecision : Bool)
    (hPenalized : penalized = true) (hContests : contestsDecision = true) :
    PenaltyRemedy.administrativeReconsideration ∈ remediesListedByArticle31 penalized contestsDecision ∧
    PenaltyRemedy.administrativeLitigation ∈ remediesListedByArticle31 penalized contestsDecision := by
  subst penalized
  subst contestsDecision
  decide

example : PenaltyRemedy.administrativeLitigation ∈ remediesListedByArticle31 true true := by decide
example : PenaltyRemedy.administrativeReconsideration ∉ remediesListedByArticle31 true false := by decide

end LocalLaw.«山西省».«太原市».«太原市殡葬管理办法»
