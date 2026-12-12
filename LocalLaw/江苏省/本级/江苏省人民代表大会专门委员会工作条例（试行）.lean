import Std

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
江苏省人民代表大会 · 索引公布日 1999-02-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会专门委员会工作条例（试行）»

/- 原文
第九条　专门委员会主任委员、副主任委员和委员的人选，由省人民代表大会主席团在代表中提名，大会通过。
在省人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议在代表中提名，常务委员会会议通过，并报省人民代表大会下一次会议备案。
-/

/- 闭会期间对专门委员会部分组成人员的任免。闭会期间可以任免个别副主任委员和部分委员。主任会议在代表中提名，常务委员会会议通过，并报下一次省人民代表大会会议备案。 -/
def recessAppointmentComplete
    (eligiblePosition nominatedByChairs nomineeIsRepresentative approved filedAtNextSession : Bool) : Bool :=
  eligiblePosition && nominatedByChairs && nomineeIsRepresentative && approved && filedAtNextSession

theorem recessAppointment_requires_approval (eligible nominated representative filed : Bool) :
    recessAppointmentComplete eligible nominated representative false filed = false := by
  cases eligible <;> cases nominated <;> cases representative <;> rfl

example : recessAppointmentComplete true true true true true = true := rfl
example : recessAppointmentComplete true true true true false = false := rfl

/- 原文
第十三条　专门委员会主任委员、副主任委员不是省人民代表大会常务委员会组成人员的，列席常务委员会会议；专门委员会委员不是常务委员会组成人员的，根据需要可以列席常务委员会会议。
-/

/- 非常务委员会组成人员的列席。非常务委员会组成人员的主任委员、副主任委员列席常务委员会会议。非常务委员会组成人员的普通委员根据需要可以列席。 -/
def attendanceUnderArticle13
    (standingCommitteeMember chairOrDeputy needed : Bool) : Bool :=
  !standingCommitteeMember && (chairOrDeputy || needed)

theorem ordinaryAttendance_depends_on_need (needed : Bool) :
    attendanceUnderArticle13 false false needed = needed := by
  cases needed <;> rfl

example : attendanceUnderArticle13 false true false = true := rfl
example : attendanceUnderArticle13 false false false = false := rfl

/- 原文
第三十条　专门委员会会议由专门委员会主任委员召集和主持；主任委员因故不能出席会议的时候，可以委托一位副主任委员主持。
-/

/- 主任委员不能出席时委托主持。专门委员会主任委员因故不能出席会议时，可以委托一位副主任委员主持。 -/
def mayPresideByDelegation (chairUnable delegateIsDeputy authorizedByChair : Bool) : Bool :=
  chairUnable && delegateIsDeputy && authorizedByChair

theorem delegation_requires_chair_absence (isDeputy authorized : Bool) :
    mayPresideByDelegation false isDeputy authorized = false := rfl

example : mayPresideByDelegation true true true = true := rfl
example : mayPresideByDelegation true false true = false := rfl

/- 原文
第三十一条　专门委员会会议每两个月举行一次。必要时可以临时召集。
专门委员会会议必须有全体组成人员的过半数出席，始得举行。
-/

/- 专门委员会会议出席人数。出席人数必须超过全体组成人员半数。 -/
def meetsQuorum (total present : Nat) : Prop :=
  total < 2 * present

theorem halfAttendance_is_insufficient (present : Nat) :
    ¬ meetsQuorum (2 * present) present := by
  exact Nat.lt_irrefl (2 * present)

example : meetsQuorum 7 4 := by unfold meetsQuorum; decide
example : ¬ meetsQuorum 8 4 := by unfold meetsQuorum; decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会专门委员会工作条例（试行）»
