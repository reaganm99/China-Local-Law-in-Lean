import Std

/- 《达州市物业管理条例》
达州市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
-/

namespace LocalLaw.«四川省».«达州市».«达州市物业管理条例»

/- 原文
第十六条　业主委员会是业主大会的执行机构，由业主大会选举产生，五人至十五人单数组成，每届任期三年至五年，具体人数和任期由业主大会决定。业主委员会成员出现空缺时，设有候补委员的，由候补委员依次递补。
-/

/- 业主委员会组成与任期。委员人数五人至十五人且为单数，任期三年至五年。 -/
def committeeSizeAndTerm (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 15 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5)
theorem committee_accepts_five_members_five_years :
    committeeSizeAndTerm 5 5 = true := by decide
example : committeeSizeAndTerm 15 3 = true := by decide
example : committeeSizeAndTerm 6 3 = false := by decide
example : committeeSizeAndTerm 15 6 = false := by decide

/- 原文
第二十一条　除法律法规规定的公示事项外，业主委员会应当及时在物业服务区域显著位置和通过互联网方式公示业主委员会的履职情况，并将相关资料存档。
业主可以查阅业主大会会议和业主委员会履职相关资料，并有权就公示内容及相关物业服务事项向业主委员会提出询问，业主委员会应当及时予以答复。
-/

/- 履职公示及归档。及时在物业服务区域显著位置并通过互联网公示履职情况，相关资料存档。 -/
def dutyDisclosureCompliance (timely prominent online archived : Bool) : Bool :=
  timely && prominent && online && archived
theorem offline_only_is_insufficient (timely archived : Bool) :
    dutyDisclosureCompliance timely true false archived = false := by
  cases timely <;> rfl
example : dutyDisclosureCompliance true true true true = true := rfl
example : dutyDisclosureCompliance true true true false = false := rfl

end LocalLaw.«四川省».«达州市».«达州市物业管理条例»
