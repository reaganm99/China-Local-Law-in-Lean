import Std

/- 《铜陵市生活垃圾分类管理条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市生活垃圾分类管理条例»

/- 原文
第二十九条　生活垃圾应当采取下列方式进行分类处置：
（一）可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置；
（二）有害垃圾由具有危险废物处置资质的单位进行无害化处置；
（三）厨余垃圾由具有处置资质的单位采用生化处理等方式进行资源化利用、无害化处置；
（四）其他垃圾由具有处置资质的单位采用焚烧等方式进行无害化处置。
-/

/- 第一项可回收物的处置主体和方式。由再生资源回收利用企业或者资源综合利用企业采用循环利用方式处置。 -/
def recyclableDisposal (recyclingEnterprise integratedUseEnterprise circularUse : Bool) : Bool :=
  (recyclingEnterprise || integratedUseEnterprise) && circularUse

theorem recyclableDisposalByEitherEnterprise
    (recyclingEnterprise integratedUseEnterprise circularUse : Bool)
    (eligible : recyclingEnterprise = true ∨ integratedUseEnterprise = true)
    (usesCircularMethod : circularUse = true) :
    recyclableDisposal recyclingEnterprise integratedUseEnterprise circularUse = true := by
  rcases eligible with first | second
  · simp [recyclableDisposal, first, usesCircularMethod]
  · simp [recyclableDisposal, second, usesCircularMethod]

example : recyclableDisposal false true true = true := by decide
example : recyclableDisposal true false false = false := by decide
example : recyclableDisposal false false true = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市生活垃圾分类管理条例»
