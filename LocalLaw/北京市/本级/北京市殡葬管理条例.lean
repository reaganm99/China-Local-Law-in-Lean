import Std

/-
《北京市殡葬管理条例》 · 1996年7月11日通过，2001年8月3日、2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
-/

namespace LocalLaw.«北京市».«殡葬管理»

/- 原文
第二十条　在公墓中安葬单人或者双人骨灰的墓穴，占地面积不得超过1平方米；安葬多人骨灰的墓穴，占地面积不得超过3平方米。

墓穴和骨灰格位的一个使用周期最长为20年，期满后可以续租。
-/

-- 第一款适用于公墓中安葬骨灰的墓穴，第二款的使用周期与续租规则留在模型范围之外。
-- 面积以平方米计，使用有理数表示。多人档对应三人及以上。
inductive BurialCapacity where
  | single
  | double
  | multiple

@[reducible]
def burialAreaWithinLimit (capacity : BurialCapacity) (area : Rat) : Prop :=
  match capacity with
  | .single | .double => area ≤ 1
  | .multiple => area ≤ 3

theorem doubleBurialAreaAtMostOne (area : Rat) :
    burialAreaWithinLimit .double area ↔ area ≤ 1 := by
  rfl

example : burialAreaWithinLimit .single (9 / 10) := by decide +kernel
example : burialAreaWithinLimit .double 1 := by decide
example : ¬ burialAreaWithinLimit .double (101 / 100) := by decide +kernel
example : burialAreaWithinLimit .multiple 3 := by decide
example : ¬ burialAreaWithinLimit .multiple (301 / 100) := by decide +kernel

end LocalLaw.«北京市».«殡葬管理»


/- 《北京市殡葬管理条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286b914c2a0d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
-/

namespace LocalLaw.«北京市».«本级».«北京市殡葬管理条例».Extra9

/- 原文
第九条　正常死亡者的遗体，凭医疗卫生机构出具的医学死亡证明火化。
非正常死亡者的遗体和无名尸体，凭公安部门出具的死亡证明火化。
-/

/- 火化所凭死亡证明。正常死亡由医疗卫生机构出具医学死亡证明，非正常死亡或无名尸由公安部门出具证明 -/
def cremationDeathCertificateAuthority (normalDeath medicalCertificate abnormalDeath unknownIdentity policeCertificate : Bool) : Bool :=
  (normalDeath && medicalCertificate) || ((abnormalDeath || unknownIdentity) && policeCertificate)

theorem cremationDeathCertificateAuthorityBoundary :
    cremationDeathCertificateAuthority true true true true true = true ∧ cremationDeathCertificateAuthority true false true true false = false := by decide

example : cremationDeathCertificateAuthority true true true true true = true := by decide
example : cremationDeathCertificateAuthority true false true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市殡葬管理条例».Extra9
