import Std

/- 《镜泊湖水生态环境保护条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«镜泊湖水生态环境保护条例»

/- 原文
第十九条　牡丹江市、宁安市人民政府农业农村主管部门，应当在镜泊湖集水区域内合理布设农药包装、化肥包装、废旧农用薄膜、废弃食用菌菌包等农业废弃物回收点和贮存站，加强农业固体废物回收利用体系建设。
-/

/- 镜泊湖集水区域农业废弃物回收设施。牡丹江市、宁安市农业农村主管部门在规定区域合理布设回收点和贮存站，并加强农业固体废物回收利用体系建设。 -/
def wasteCollectionDutiesMet (collectionPointsWellPlaced storageSitesWellPlaced systemStrengthened : Bool) : Bool :=
  collectionPointsWellPlaced && storageSitesWellPlaced && systemStrengthened

theorem storageSitesRequired (collectionPointsWellPlaced systemStrengthened : Bool) :
    wasteCollectionDutiesMet collectionPointsWellPlaced false systemStrengthened = false := by
  cases collectionPointsWellPlaced <;> rfl

example : wasteCollectionDutiesMet true true true = true := by decide
example : wasteCollectionDutiesMet true false true = false := by decide
example : wasteCollectionDutiesMet true true false = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«镜泊湖水生态环境保护条例»
