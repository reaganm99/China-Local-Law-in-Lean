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


/- 《青岛市集会游行示威若干规定》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市集会游行示威若干规定».Extra18

/- 原文
第十八条　为维护正常的工作秩序，在集会、游行、示威过程中，主管机关可以在下列单位所在地附近设置临时警戒线，未经人民警察许可，不得逾越：
(一)中国共产党青岛市委员会、市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院、海军北海舰队机关、青岛警备区机关和其他要害部门；
(二)各区、县级市党政领导机关，驻地军事领导机关；
(三)市和区、县级市报社、广播电台、电视台等重要新闻单位。
-/

/- 临时警戒线的行政权限及许可。集会游行示威过程中主管机关可在法定单位附近设置临时警戒线，依法越线需人民警察许可 -/
def temporaryAssemblyBoundaryAuthorization (assemblyMarchOrDemonstration nearListedInstitution competentAuthority maintainsOrdinaryWorkOrder : Bool) : Bool :=
  assemblyMarchOrDemonstration && nearListedInstitution && competentAuthority && maintainsOrdinaryWorkOrder

theorem temporaryAssemblyBoundaryAuthorizationBoundary :
    temporaryAssemblyBoundaryAuthorization true true true true = true ∧ temporaryAssemblyBoundaryAuthorization true true true false = false := by decide

example : temporaryAssemblyBoundaryAuthorization true true true true = true := by decide
example : temporaryAssemblyBoundaryAuthorization true true true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市集会游行示威若干规定».Extra18
