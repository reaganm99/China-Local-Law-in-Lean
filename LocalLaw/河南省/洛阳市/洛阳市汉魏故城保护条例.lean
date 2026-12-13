import Std

/- 《洛阳市汉魏故城保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2006-08-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市汉魏故城保护条例»

/- 原文
第四条　汉魏故城保护区域分为保护范围和建设控制地带。
汉魏故城保护范围，东至偃师市首阳山镇白村至后张村间外郭城城墙外50米南北一线；西至洛龙区白马寺镇齐郭村与分金沟村间的长分沟西沿南北一线；北至孟津县平乐镇上屯村外郭城残垣北50米东西一线；南至偃师市佃庄镇王圪垱村南东西一线界桩以内的区域。
汉魏故城建设控制地带为保护范围外延200米的带状区域。
-/

/- 汉魏故城保护区域和控制地带。以条文四至界线内的认定结果为输入，保护范围外延二百米内的区域归入建设控制地带。 -/
inductive SiteProtectionZone where
  | protectedExtent | constructionControlBelt | outside
  deriving DecidableEq
def classifySiteProtectionZone (withinBoundaries : Bool) (outerDistanceMeters : Nat) :
    SiteProtectionZone :=
  if withinBoundaries then .protectedExtent
  else if outerDistanceMeters ≤ 200 then .constructionControlBelt
  else .outside
theorem outerControlBoundary (distance : Nat) (beyond : 200 < distance) :
    classifySiteProtectionZone false distance = .outside := by
  have notWithin : ¬ distance ≤ 200 := Nat.not_le_of_gt beyond
  simp [classifySiteProtectionZone, notWithin]
example : classifySiteProtectionZone false 200 = .constructionControlBelt := by decide
example : classifySiteProtectionZone false 201 = .outside := by decide
example : classifySiteProtectionZone true 0 = .protectedExtent := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市汉魏故城保护条例»
