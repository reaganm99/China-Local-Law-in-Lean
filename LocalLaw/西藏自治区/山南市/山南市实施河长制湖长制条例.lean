import Std

/- 《山南市实施河长制湖长制条例》
山南市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市实施河长制湖长制条例»

/- 原文
第十二条　按照流域统一管理原则，上级河（湖）长对责任水域的下一级河（湖）长工作予以指导、监督，对目标任务完成情况进行考核。
-/

/- 责任水域的上下级河（湖）长工作关系。流域统一管理下，上级河（湖）长指导、监督责任水域的下一级河（湖）长工作，并考核目标任务完成情况。 -/
structure RiverChiefDuties where
  guideWork : Bool
  superviseWork : Bool
  assessTargetCompletion : Bool
  deriving DecidableEq

def dutiesForSubordinateChief
    (inResponsibleWater isNextLowerLevel : Bool) : RiverChiefDuties :=
  let applies := inResponsibleWater && isNextLowerLevel
  ⟨applies, applies, applies⟩

theorem allDutiesApplyToResponsibleWater
    (inResponsibleWater isNextLowerLevel : Bool)
    (hWater : inResponsibleWater = true) (hLevel : isNextLowerLevel = true) :
    dutiesForSubordinateChief inResponsibleWater isNextLowerLevel =
      ⟨true, true, true⟩ := by
  simp [dutiesForSubordinateChief, hWater, hLevel]

example : dutiesForSubordinateChief true true = ⟨true, true, true⟩ := rfl
example : dutiesForSubordinateChief false true = ⟨false, false, false⟩ := rfl
example : dutiesForSubordinateChief true false = ⟨false, false, false⟩ := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市实施河长制湖长制条例»
