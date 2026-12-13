import Std

/- 《朔州市电动自行车管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-01-22，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市电动自行车管理条例»

/- 原文
第十八条　电动自行车所有权发生转移，当事人办理转移登记的，应当向公安机关交通管理部门交验车辆，并提交下列材料：
（一）原车辆所有人和现车辆所有人的身份证明；
（二）原车辆的号牌、行驶证；
（三）车辆所有权转移的有关证明、凭证。
实行过渡期管理的电动自行车不得转移登记。
-/

/- 转移登记限制与手续。转移登记须非过渡期管理，并交验车辆、提交双方身份证明、原号牌行驶证及权属转移证明凭证 -/
def transferRequirements (transition inspected identities originalDocuments ownershipEvidence : Bool) : Prop :=
  transition = false ∧ inspected = true ∧ identities = true ∧
    originalDocuments = true ∧ ownershipEvidence = true

theorem transitionBlocksTransfer (inspected identities originalDocuments ownershipEvidence : Bool) :
    ¬ transferRequirements true inspected identities originalDocuments ownershipEvidence := by
  intro requirements
  have impossible := requirements.1
  cases impossible

example : transferRequirements false true true true true := by unfold transferRequirements; decide
example : ¬ transferRequirements true true true true true := by unfold transferRequirements; decide
example : ¬ transferRequirements false true true false true := by unfold transferRequirements; decide

/- 原文
第二十六条　电动自行车在公共场所停放，应当有序停放在非机动车停放区域内；没有设置非机动车停放区域的，电动自行车停放不得占用盲道和人行道、不得妨碍其他车辆和行人通行、不得影响市容环境。
-/

/- 公共场所停放。有停放区须在区内有序停放，无停放区须满足通道、通行和市容要求 -/
def publicParking (hasZone orderlyInZone blocksWalkway impedesTraffic affectsAppearance : Bool) : Prop :=
  if hasZone then orderlyInZone = true
  else blocksWalkway = false ∧ impedesTraffic = false ∧ affectsAppearance = false

theorem blockedWalkwayViolates (orderlyInZone impedesTraffic affectsAppearance : Bool) :
    ¬ publicParking false orderlyInZone true impedesTraffic affectsAppearance := by
  simp [publicParking]

example : publicParking true true false false false := by unfold publicParking; decide
example : ¬ publicParking true false false false false := by unfold publicParking; decide
example : publicParking false false false false false := by unfold publicParking; decide
example : ¬ publicParking false false false true false := by unfold publicParking; decide

end LocalLaw.«山西省».«朔州市».«朔州市电动自行车管理条例»
