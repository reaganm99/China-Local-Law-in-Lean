import Std

/- 《天津市全民健身条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
-/

namespace LocalLaw.«天津市».«天津市全民健身条例»

/- 原文
第二十七条　市和区人民政府应当将本行政区域内公共体育场地设施的建设纳入本级国民经济和社会发展规划、国土空间规划，未经法定程序不得变更。
市和区人民政府及规划资源部门应当按照国家有关规定将公共体育场地设施建设预留地纳入国土空间规划。任何单位或者个人不得侵占公共体育场地设施建设预留地或者改变其用途。因特殊情况需要调整公共体育场地设施建设预留地的，应当依法调整国土空间规划，以不少于原有面积的标准重新确定。
-/

/- 公共体育场地设施建设预留地的特殊调整。特殊情况需要调整时，应依法调整国土空间规划，重新确定的面积不得少于原有面积。 -/
def reservedLandAdjustmentComplies (specialNeed planningUpdatedLawfully : Bool)
    (originalArea replacementArea : Nat) : Prop :=
  specialNeed = true ∧ planningUpdatedLawfully = true ∧ originalArea ≤ replacementArea

theorem smallerAreaFailsAdjustment (originalArea replacementArea : Nat)
    (h : replacementArea < originalArea) :
    ¬ reservedLandAdjustmentComplies true true originalArea replacementArea := by
  intro complies
  exact (Nat.not_le_of_gt h) complies.2.2

example : reservedLandAdjustmentComplies true true 100 100 := by
  unfold reservedLandAdjustmentComplies
  decide
example : ¬ reservedLandAdjustmentComplies true true 100 99 := by
  unfold reservedLandAdjustmentComplies
  decide
example : ¬ reservedLandAdjustmentComplies true false 100 101 := by
  unfold reservedLandAdjustmentComplies
  decide

/- 原文
第三十条　公共体育场地设施应当根据其功能、特点，按照国家和本市有关规定向公众免费或者低收费开放。公共体育场地设施管理单位应当公开向社会开放的办法，因维修等原因暂停开放的，应当提前七日向公众公示。
向社会开放的公共体育场地设施管理单位应当对未成年人、老年人、残疾人等实行优惠。
鼓励公共体育场地设施免费向学校开放使用，为学校举办体育运动会提供服务保障。
-/

/- 因维修等原因暂停开放的公示期限。公共体育场地设施因维修等原因暂停开放，管理单位应至少提前七日向公众公示。 -/
def suspensionNoticeComplies (suspendsForMaintenanceOrSimilar publiclyAnnounced : Bool)
    (daysBefore : Nat) : Prop :=
  suspendsForMaintenanceOrSimilar = true → publiclyAnnounced = true ∧ 7 ≤ daysBefore

theorem sixDaysNoticeFallsShort (publiclyAnnounced : Bool) :
    ¬ suspensionNoticeComplies true publiclyAnnounced 6 := by
  intro complies
  exact (by decide : ¬ 7 ≤ 6) (complies rfl).2

example : suspensionNoticeComplies true true 7 := by
  unfold suspensionNoticeComplies
  decide
example : ¬ suspensionNoticeComplies true false 8 := by
  unfold suspensionNoticeComplies
  decide

end LocalLaw.«天津市».«天津市全民健身条例»
