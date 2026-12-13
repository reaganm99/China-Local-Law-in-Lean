import Std

/- 《松原市农村人居环境治理条例》
松原市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
-/

namespace LocalLaw.«吉林省».«松原市».«松原市农村人居环境治理条例»

/- 原文
第二十四条　任何单位和个人不得有影响垃圾治理的下列行为：
（一）在非指定地点堆放、弃置、倾倒垃圾；
（二）城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋或者跨行政区域倾倒、填埋；
（三）擅自拆除、迁移、改建、停用、损毁农村生活垃圾收集、转运、处置设施、场所或者改变其用途；
（四）其他影响垃圾治理的行为。
-/

/- 第一、三项。非指定地点的堆放、弃置或倾倒，以及擅自变更农村生活垃圾设施或场所均触发禁令。 -/
def bannedWasteConduct (designatedSite wastePilingDiscardingOrDumping
    authorization ruralWasteFacilityChange : Bool) : Prop :=
  (designatedSite = false ∧ wastePilingDiscardingOrDumping = true) ∨
    (authorization = false ∧ ruralWasteFacilityChange = true)

theorem designatedSiteDoesNotExcuseUnauthorizedFacilityChange
    (wastePilingDiscardingOrDumping authorization ruralWasteFacilityChange : Bool)
    (unauthorized : authorization = false) (facilityChange : ruralWasteFacilityChange = true) :
    bannedWasteConduct true wastePilingDiscardingOrDumping authorization
      ruralWasteFacilityChange :=
  Or.inr ⟨unauthorized, facilityChange⟩

example : bannedWasteConduct false true true false := by
  unfold bannedWasteConduct
  decide

example : bannedWasteConduct true false false true := by
  unfold bannedWasteConduct
  decide

example : ¬ bannedWasteConduct true true true true := by
  unfold bannedWasteConduct
  decide

end LocalLaw.«吉林省».«松原市».«松原市农村人居环境治理条例»
