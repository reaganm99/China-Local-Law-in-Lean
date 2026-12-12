import Std

/- 《广西壮族自治区文明行为促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区文明行为促进条例»

/- 原文
第六十七条　违反本条例规定，乱涂、乱画、乱刻，随意张贴、喷涂广告，由城市管理部门责令清除，处五十元以上五百元以下罚款。其他法律法规另有处罚规定的,从其规定。
-/

/- 乱涂画刻及广告行为的本条罚款区间。发生条文列举行为且其他法律法规无另行处罚规定时，本条适用五十元至五百元的闭区间。 -/
def articleFine (listedConduct otherPenalty : Bool) (amount : Nat) : Bool :=
  listedConduct && !otherPenalty && (decide (50 ≤ amount) && decide (amount ≤ 500))

theorem fineAmountWithinBounds (conduct other : Bool) (amount : Nat)
    (h : articleFine conduct other amount = true) : 50 ≤ amount ∧ amount ≤ 500 := by
  have conditions : (conduct = true ∧ other = false) ∧ (50 ≤ amount ∧ amount ≤ 500) := by
    simpa [articleFine, Bool.and_eq_true] using h
  exact conditions.2

example : articleFine true false 50 = true := by decide
example : articleFine true false 500 = true := by decide
example : articleFine true false 501 = false := by decide
example : articleFine true true 50 = false := by decide

/- 原文
第七十二条　因不文明行为受到罚款处罚的，行为人可以向行政执法部门申请参加社会服务，经相关行政执法部门同意并完成相应社会服务的，可以减免罚款。
-/

/- 以社会服务申请减免罚款。因不文明行为被罚款，经相关行政执法部门同意并完成相应服务的，可以减免罚款。 -/
def mayReduceFine (finedForUncivilConduct approved completed : Bool) : Bool :=
  finedForUncivilConduct && approved && completed

theorem incompleteServicePrecludesRelief (fined approved : Bool) :
    mayReduceFine fined approved false = false := by
  simp [mayReduceFine]

example : mayReduceFine true true true = true := by decide
example : mayReduceFine true false true = false := by decide
example : mayReduceFine true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区文明行为促进条例»
