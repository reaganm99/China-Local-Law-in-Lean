import Std

/- 《日喀则市城市管理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市城市管理条例»

/- 原文
第四十一条　医疗废物及其他易燃、易爆、剧毒、放射性等有毒、有害废物，应当按照有关法律法规的规定处理，不得混入生活垃圾收集站和垃圾消纳场所。
-/

/- 本条禁止混入的场所范围。以拟混入物品已被认定属于本条所列范围为外部条件。若该条件成立且目的地是生活垃圾收集站或垃圾消纳场所，则命中本条场所禁令。 -/
inductive Article41Destination where
  | householdWasteCollectionStation
  | wasteDisposalSite
  | otherSite
  deriving DecidableEq

def article41SiteProhibition (coveredItem : Bool)
    (destination : Article41Destination) : Bool :=
  match destination with
  | .householdWasteCollectionStation => coveredItem
  | .wasteDisposalSite => coveredItem
  | .otherSite => false

theorem article41_site_prohibition_iff (coveredItem : Bool)
    (destination : Article41Destination) :
    article41SiteProhibition coveredItem destination = true ↔
      coveredItem = true ∧ (destination = .householdWasteCollectionStation ∨
        destination = .wasteDisposalSite) := by
  cases coveredItem <;> cases destination <;> decide

example : article41SiteProhibition true .householdWasteCollectionStation = true := rfl
example : article41SiteProhibition true .wasteDisposalSite = true := rfl
example : article41SiteProhibition true .otherSite = false := rfl
example : article41SiteProhibition false .householdWasteCollectionStation = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市城市管理条例»
