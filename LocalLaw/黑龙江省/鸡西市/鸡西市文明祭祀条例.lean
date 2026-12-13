import Std

/- 《鸡西市文明祭祀条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明祭祀条例»

/- 原文
第九条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
禁止焚烧、抛撒的区域由市、县（市、区）人民政府根据实际情况依法合理划定，并向社会公布；根据社会发展情况作出调整。
-/

/- 依法划定的禁止区域内祭祀用品行为。禁止区域内焚烧或抛撒祭祀用品均属本条禁止行为 -/
def ceremonialActProhibited (inProhibitedArea burning scattering : Bool) : Bool :=
  inProhibitedArea && (burning || scattering)

theorem scatteringProhibitedInDesignatedArea (burning : Bool) :
    ceremonialActProhibited true burning true = true := by
  cases burning <;> rfl

example : ceremonialActProhibited true true false = true := rfl
example : ceremonialActProhibited false true true = false := rfl

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明祭祀条例»
