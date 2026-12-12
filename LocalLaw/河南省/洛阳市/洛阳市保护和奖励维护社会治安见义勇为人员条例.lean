import Std

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2002-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市保护和奖励维护社会治安见义勇为人员条例»

/- 原文
第十一条　公民因见义勇为误工的，视同出勤。因见义勇为致残的，由单位或户籍所在地的民政部门按照因公（工）伤残待遇对待；致残后完全丧失劳动能力的，由户籍所在地的民政部门按上一年度当地居民人均消费性支出两倍以上的标准向其逐年发放生活费用；生活完全不能自理且家庭无人照顾的，由户籍所在地的民政部门安置供养。\
-/

/- 致残后完全丧失劳动能力时逐年发放生活费用的标准。在见义勇为致残且完全丧失劳动能力的前提下，由户籍所在地民政部门按上一年度当地居民人均消费性支出两倍以上的标准逐年发放生活费用。金额采用同一最小货币单位。 -/
def livingExpenseStandard (disabledByAct lostAllWorkCapacity : Bool)
    (priorYearExpenditure annualPayment : Nat) : Prop :=
  disabledByAct = true ∧ lostAllWorkCapacity = true ∧
    2 * priorYearExpenditure ≤ annualPayment

theorem double_expenditure_meets_standard (expenditure : Nat) :
    livingExpenseStandard true true expenditure (2 * expenditure) := by
  exact ⟨rfl, rfl, Nat.le_refl _⟩

example : livingExpenseStandard true true 12000 24000 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true true 12000 23999 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true false 12000 24000 := by
  unfold livingExpenseStandard
  decide

/- 原文
第十六条　见义勇为人员的合法权益依照本条例未得到保护的，本人及其亲属或者所在单位、村（居）民委员会可以向公安、民政、劳动和社会保障等部门提出申诉，有关部门应当自接到申诉之日起十个工作日内向申诉人作出答复。对于拒不履行本条例规定职责的单位，由市、县（市、区）人民政府责令履行，并对责任人视情节作出处理。\
-/

/- 有关部门接到申诉后向申诉人答复的期限。自接到申诉之日起计，答复至迟在第十个工作日。以已经依规定接到申诉为前提，工作日序号从一开始。 -/
def timelyComplaintReply (repliedToComplainant : Bool) (workingDay : Nat) : Prop :=
  repliedToComplainant = true ∧ 1 ≤ workingDay ∧ workingDay ≤ 10

theorem reply_on_tenth_working_day : timelyComplaintReply true 10 := by
  unfold timelyComplaintReply
  decide

example : timelyComplaintReply true 1 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply true 11 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply false 10 := by
  unfold timelyComplaintReply
  decide

end LocalLaw.«河南省».«洛阳市».«洛阳市保护和奖励维护社会治安见义勇为人员条例»
