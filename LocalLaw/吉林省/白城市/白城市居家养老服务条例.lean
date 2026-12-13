import Std

/- 《白城市居家养老服务条例》
白城市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
-/

namespace LocalLaw.«吉林省».«白城市».«白城市居家养老服务条例»

/- 原文
第十二条　居家养老服务用房应当方便老年人出入和活动，老年人居室和休息室不应设置在地下室、半地下室。
-/

/- 老年人居室和休息室的楼层设置。居室和休息室均不应设在地下室或半地下室。 -/
inductive CareRoomPurpose where
  | olderAdultLiving | olderAdultRest | other

inductive CareRoomFloor where
  | basement | semiBasement | other

def restrictedCareRoomPlacement : CareRoomPurpose → CareRoomFloor → Bool
  | .olderAdultLiving, .basement | .olderAdultLiving, .semiBasement
  | .olderAdultRest, .basement | .olderAdultRest, .semiBasement => true
  | _, _ => false

theorem olderAdultRoomsSubjectToFloorRestriction
    (purpose : CareRoomPurpose) (floor : CareRoomFloor)
    (hPurpose : purpose = .olderAdultLiving ∨ purpose = .olderAdultRest)
    (hFloor : floor = .basement ∨ floor = .semiBasement) :
    restrictedCareRoomPlacement purpose floor = true := by
  rcases hPurpose with rfl | rfl <;> rcases hFloor with rfl | rfl <;> rfl

example : restrictedCareRoomPlacement .olderAdultRest .semiBasement = true := rfl
example : restrictedCareRoomPlacement .olderAdultLiving .other = false := rfl

end LocalLaw.«吉林省».«白城市».«白城市居家养老服务条例»
