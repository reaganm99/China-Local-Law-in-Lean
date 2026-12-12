import Std

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-05-20，施行日 2018-05-20
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会组成人员守则»

/- 原文
第八条　常委会组成人员应当参加常委会组织的各项活动，除自治区党政主要领导安排的重要活动、参加中组部安排的学习和经批准的出国学习外，应当服从常委会工作安排，主动做好常委会安排的各项工作。
-/

/- 常委会组成人员服从工作安排义务的明列例外。例外为自治区党政主要领导安排的重要活动、中组部安排的学习或经批准的出国学习。 -/
def article8WorkArrangementException (majorActivity centralStudy overseasStudyApproved : Bool) : Bool :=
  majorActivity || centralStudy || overseasStudyApproved
theorem article8_unapproved_study :
    article8WorkArrangementException false false false = false := by decide
example : article8WorkArrangementException false false true = true := by decide
example : article8WorkArrangementException false true false = true := by decide
example : article8WorkArrangementException false false false = false := by decide

/- 原文
第十七条　常委会组成人员不能正常履行职责，一年内累计两次不能出席常委会会议的，由常委会主任或者主任委托的副主任进行约谈；未经批准缺席常委会会议一次或者一年内累计三次未出席常委会会议，应当按程序辞去常委会组成人员职务。
常委会组成人员未经批准缺席分组会议、联组会议一次或者一年内累计未参加分组会议、联组会议的次数达到开会次数三分之一的，也应当按程序辞去常委会组成人员职务。
-/

/- 缺席会议触发的辞职条件。常委会会议或分组、联组会议一次未经批准缺席即可触发。年度内常委会会议缺席累计三次，或者分组、联组会议累计缺席达到开会次数三分之一且实际有开会时，也触发。 -/
def article17MustResign
    (unapprovedFull unapprovedGroup : Bool) (fullAbsent groupAbsent groupHeld : Nat) : Bool :=
  unapprovedFull || unapprovedGroup || decide (3 ≤ fullAbsent) ||
    decide (0 < groupHeld ∧ groupHeld ≤ 3 * groupAbsent)
theorem article17_one_third_boundary (missed : Nat) (h : 0 < missed) :
    article17MustResign false false 0 missed (3 * missed) = true := by
  have positive : 0 < 3 * missed := by omega
  simp [article17MustResign, positive]
example : article17MustResign false false 0 2 6 = true := by decide
example : article17MustResign false false 2 2 7 = false := by decide
example : article17MustResign false true 0 1 20 = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会组成人员守则»
