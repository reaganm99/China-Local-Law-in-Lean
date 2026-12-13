import Std

/- 《许昌市城市市容和环境卫生管理条例》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市城市市容和环境卫生管理条例»

/- 原文
第十一条　实行“门前三包”责任制。临街两侧的单位、门店、住户负责搞好各自门前所属（辖）的卫生、绿化和秩序。
-/

/- 临街单位、门店、住户门前三包。临街的单位、门店和住户负责各自门前所属或所辖范围内的卫生、绿化与秩序。 -/
def frontageDutiesMet (coveredActor streetFront ownFrontage hygiene greenery order : Bool) :
    Bool :=
  !(coveredActor && streetFront && ownFrontage) || (hygiene && greenery && order)

theorem storefrontDutiesAreJoint (hygiene greenery order : Bool) :
    frontageDutiesMet true true true hygiene greenery order =
      (hygiene && greenery && order) := by
  simp [frontageDutiesMet]

example : frontageDutiesMet true true true true true true = true := by decide
example : frontageDutiesMet true true true true false true = false := by decide
example : frontageDutiesMet true true false false false false = true := by decide

/- 原文
第二十九条　城市生活垃圾逐步推行分类投放、分类收集、分类运输、分类处理。
建筑垃圾、工业固体废物和医疗废物等危险废物，应当单独收集、运输、处理，不得混入生活垃圾。
-/

/- 建筑垃圾和工业固体废物的分流。建筑垃圾和工业固体废物须单独收集、运输、处理，且不得混入生活垃圾。 -/
inductive WasteKind where
  | construction
  | industrialSolid
  | household

def separateWasteRuleMet (kind : WasteKind)
    (separateCollection separateTransport separateTreatment mixedIntoHousehold : Bool) :
    Bool :=
  match kind with
  | .construction | .industrialSolid =>
    separateCollection && separateTransport && separateTreatment && !mixedIntoHousehold
  | .household => true

theorem mixedConstructionWasteFails :
    separateWasteRuleMet .construction true true true true = false := by decide

example : separateWasteRuleMet .industrialSolid true true true false = true := by decide
example : separateWasteRuleMet .industrialSolid true false true false = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市城市市容和环境卫生管理条例»
