import Std

/- 《浙江省劳动人事争议调解仲裁条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省劳动人事争议调解仲裁条例»

/- 原文
第三十条　劳动人事争议仲裁案件审理期间，当事人达成和解协议或者申请人自愿放弃仲裁申请的，申请人可以撤回仲裁申请，仲裁庭应当准许。但是，仲裁辩论终结后申请人申请撤回仲裁申请，被申请人不同意的除外。
-/

/- 审理期间撤回仲裁申请及辩论终结后的例外。和解或自愿放弃可以触发准许撤回义务，但辩论终结后被申请人不同意的情形除外。 -/
def MustApproveWithdrawal (duringHearing settled voluntarilyAbandoned
    debateEnded respondentAgrees : Bool) : Prop :=
  duringHearing = true ∧ (settled = true ∨ voluntarilyAbandoned = true) ∧
    ¬ (debateEnded = true ∧ respondentAgrees = false)

theorem noMandatoryApprovalAfterDebateOverObjection (voluntarilyAbandoned : Bool) :
    ¬ MustApproveWithdrawal true true voluntarilyAbandoned true false := by
  intro conditions
  exact conditions.2.2 ⟨rfl, rfl⟩

example : MustApproveWithdrawal true false true false false := by
  unfold MustApproveWithdrawal
  decide

example : ¬ MustApproveWithdrawal true true true true false := by
  unfold MustApproveWithdrawal
  decide

/- 原文
第四十条　劳动者一方在十人以上并有共同请求的劳动人事争议为集体争议。
集体争议案件的劳动者一方可以推举三至五名代表人参加仲裁活动。代表人参加仲裁的行为对其所代表的劳动者发生效力，但代表人变更、放弃请求或者承认对方当事人及第三人的主张，进行和解，应当征得被代表的劳动者同意。
-/

/- 集体争议的劳动者人数、共同请求和仲裁代表人数。劳动者一方至少十人且有共同请求时属于集体争议，可以推举三至五名代表人。 -/
def IsCollectiveDispute (workers : Nat) (commonClaim : Bool) : Prop :=
  10 ≤ workers ∧ commonClaim = true

def MaySelectDelegates (workers : Nat) (commonClaim : Bool) (delegates : Nat) : Prop :=
  IsCollectiveDispute workers commonClaim ∧ 3 ≤ delegates ∧ delegates ≤ 5

theorem delegateRangeForTenWorkersWithCommonClaim (delegates : Nat) :
    MaySelectDelegates 10 true delegates ↔ 3 ≤ delegates ∧ delegates ≤ 5 := by
  constructor
  · exact fun conditions => conditions.2
  · exact fun bounds => ⟨⟨Nat.le_refl 10, rfl⟩, bounds⟩

example : MaySelectDelegates 10 true 5 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide

example : ¬ MaySelectDelegates 9 true 3 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide

example : ¬ MaySelectDelegates 10 true 6 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide

end LocalLaw.«浙江省».«本级».«浙江省劳动人事争议调解仲裁条例»
