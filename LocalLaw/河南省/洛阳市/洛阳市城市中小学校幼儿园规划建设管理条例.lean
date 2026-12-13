import Std

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ce6971c20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市城市中小学校幼儿园规划建设管理条例»

/- 原文
第八条　编制中小学校、幼儿园布局专项规划时，中小学校、幼儿园建设数量及规模，应当符合下列标准：
（一）每二万人口区域内预留一所三十六个班规模的中学建设用地；
（二）每一万人口区域内预留一所二十四个班规模的小学建设用地；
（三）每五千人口区域内预留一所六个班规模的幼儿园建设用地。
-/

/- 三类固定人口区域的预留建设用地。二万人区域预留三十六班中学用地，一万人区域预留二十四班小学用地，五千人区域预留六班幼儿园用地 -/
inductive PlanningType where
  | middleSchool | primarySchool | kindergarten
  deriving DecidableEq

def reservationStandard : PlanningType → Nat × Nat
  | .middleSchool => (20000, 36)
  | .primarySchool => (10000, 24)
  | .kindergarten => (5000, 6)

def matchesStandard (kind : PlanningType) (population classes : Nat) : Prop :=
  reservationStandard kind = (population, classes)

theorem primarySchoolReservationStandard (classes : Nat) :
    matchesStandard .primarySchool 10000 classes ↔ classes = 24 := by
  simp [matchesStandard, reservationStandard, eq_comm]

example : matchesStandard .kindergarten 5000 6 := by unfold matchesStandard; decide
example : ¬ matchesStandard .middleSchool 20000 24 := by unfold matchesStandard; decide

/- 原文
第十条　中小学校、幼儿园布局专项规划，由本级人民政府提请同级人民代表大会常务委员会批准后实施。
中小学校、幼儿园布局专项规划经批准后，应当向社会公布。
经批准的中小学校、幼儿园布局专项规划，不得擅自修改。确需修改的，应当报原审批机关批准。
-/

/- 布局专项规划的实施、公布与修订。本级政府提请同级人大常委会批准后实施，批准后向社会公布，确需修订的须经原机关批准 -/
def revisionPermitted (revisionNecessary originalAuthorityApproval : Bool) : Prop :=
  revisionNecessary = true ∧ originalAuthorityApproval = true

theorem necessaryRevisionRequiresOriginalApproval (originalAuthorityApproval : Bool) :
    revisionPermitted true originalAuthorityApproval ↔ originalAuthorityApproval = true := by
  simp [revisionPermitted]

example : revisionPermitted true true := by unfold revisionPermitted; decide
example : ¬ revisionPermitted true false := by unfold revisionPermitted; decide

/- 原文
第十九条　因城市建设，确需临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当在开工七日前书面通知中小学校、幼儿园，并采取相应的安全措施。
-/

/- 临时开挖或截断校外通行道路的书面通知。因城市建设确需临时开挖或截断通行道路的，建设单位应至少提前七日书面通知学校或幼儿园 -/
def roadNoticeCompliant (daysBeforeWork : Nat) (noticeInWriting : Bool) : Prop :=
  7 ≤ daysBeforeWork ∧ noticeInWriting = true

theorem roadNoticeRequiresSevenDays (daysBeforeWork : Nat) (noticeInWriting : Bool)
    (compliant : roadNoticeCompliant daysBeforeWork noticeInWriting) : 7 ≤ daysBeforeWork :=
  compliant.1

example : roadNoticeCompliant 7 true := by unfold roadNoticeCompliant; decide
example : ¬ roadNoticeCompliant 6 true := by unfold roadNoticeCompliant; decide

end LocalLaw.«河南省».«洛阳市».«洛阳市城市中小学校幼儿园规划建设管理条例»
