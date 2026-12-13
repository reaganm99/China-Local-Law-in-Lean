import Std

/- 《辽阳市城市市容和环境卫生管理条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2018-02-01，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市城市市容和环境卫生管理条例»

/- 原文
第二十八条　居住区内的公共设施应当规范设置，保持整洁完好。不得在墙面、楼道、邮箱、报栏、电线杆、变电箱等设施上乱张贴、涂写、刻画。
违反前款规定的，责令限期改正、采取补救措施，处一百元以上一千元以下罚款。
3.  环境卫生管理
-/

/- 居住区内设施上的乱张贴、涂写、刻画。在居住区内设施上实施所列行为的，责令限期改正、采取补救措施，并处一百元以上一千元以下罚款。 -/
def fineForResidentialFacilityMarking
    (inResidentialArea onFacility listedConduct : Bool) (amount : Nat) : Prop :=
  inResidentialArea = true ∧ onFacility = true ∧ listedConduct = true ∧
    100 ≤ amount ∧ amount ≤ 1000

theorem fineRangeForResidentialFacilityMarking
    (inResidentialArea onFacility listedConduct : Bool) (amount : Nat)
    (residential : inResidentialArea = true) (facility : onFacility = true)
    (conduct : listedConduct = true) :
    fineForResidentialFacilityMarking inResidentialArea onFacility listedConduct amount ↔
      100 ≤ amount ∧ amount ≤ 1000 := by
  simp [fineForResidentialFacilityMarking, residential, facility, conduct]

example : fineForResidentialFacilityMarking true true true 1000 := by
  unfold fineForResidentialFacilityMarking
  decide

example : ¬ fineForResidentialFacilityMarking true true true 1001 := by
  unfold fineForResidentialFacilityMarking
  decide

example : ¬ fineForResidentialFacilityMarking false true true 100 := by
  unfold fineForResidentialFacilityMarking
  decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市城市市容和环境卫生管理条例»
