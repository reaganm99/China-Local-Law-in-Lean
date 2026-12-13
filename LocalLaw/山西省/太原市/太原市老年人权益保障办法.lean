import Std

/- 《太原市老年人权益保障办法》
太原市人民代表大会常务委员会 · 索引公布日 2018-12-05，施行日 2018-12-05
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
-/

namespace LocalLaw.«山西省».«太原市».«太原市老年人权益保障办法»

/- 原文
第九条　赡养人应当在经济上供养老年人，保证老年人的基本生活水平不低于家庭其他成员的平均基本生活水平。
-/

/- 赡养的基本生活水平下限。老年人基本生活水平不得低于家庭其他成员平均水平，以正人数和合计值表示平均水平 -/
def meetsLivingStandardFloor (elderLevel otherMembers totalOtherLevels : Nat) : Prop :=
  0 < otherMembers ∧ totalOtherLevels ≤ elderLevel * otherMembers

theorem belowLivingStandardFloor (elderLevel otherMembers totalOtherLevels : Nat)
    (below : elderLevel * otherMembers < totalOtherLevels) :
    ¬ meetsLivingStandardFloor elderLevel otherMembers totalOtherLevels := by
  intro meets
  exact (Nat.not_lt_of_ge meets.2) below

example : meetsLivingStandardFloor 5 2 10 := by
  unfold meetsLivingStandardFloor
  decide
example : ¬ meetsLivingStandardFloor 5 2 11 := by
  unfold meetsLivingStandardFloor
  decide

/- 原文
第三十一条　六十五周岁以上的老年人除享受前条规定的优待服务外，还可以享受以下待遇：
(一)免费乘坐市内公共汽车、电车和轨道交通，具体实施办法由市人民政府制定；
(二)就医免收普通门诊挂号费；
(三)免费进入旅游景区。
七十周岁以上单独居住的老年人，需要安装有线电视的，免收安装费。
-/

/- 有线电视安装费减免。七十周岁以上、单独居住且需要安装有线电视的老年人免收安装费 -/
def cableInstallationFeeWaived (age : Nat) (livesAlone needsInstallation : Bool) : Prop :=
  70 ≤ age ∧ (livesAlone && needsInstallation) = true

theorem cableInstallationFeeWaiverIff (age : Nat) (alone needs : Bool) :
    cableInstallationFeeWaived age alone needs ↔
      70 ≤ age ∧ alone = true ∧ needs = true := by
  cases alone <;> cases needs <;> simp [cableInstallationFeeWaived]

example : cableInstallationFeeWaived 70 true true := by
  unfold cableInstallationFeeWaived
  decide
example : ¬ cableInstallationFeeWaived 69 true true := by
  unfold cableInstallationFeeWaived
  decide
example : ¬ cableInstallationFeeWaived 75 false true := by
  unfold cableInstallationFeeWaived
  decide

end LocalLaw.«山西省».«太原市».«太原市老年人权益保障办法»
