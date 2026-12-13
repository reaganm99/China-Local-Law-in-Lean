import Std

/- 《张掖市大气污染防治条例》
张掖市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市大气污染防治条例»

/- 原文
第四十一条　禁止生产、销售和燃放不符合质量标准的烟花爆竹。
城市人民政府应当加强对销售、运输、储存和燃放烟花爆竹的管理。
任何单位和个人不得在城市人民政府规定的禁止燃放时段和区域内燃放烟花爆竹。
-/

/- 烟花爆竹的质量限制、城市人民政府管理职责及禁燃规定。不符合质量标准的烟花爆竹禁止生产、销售和燃放。城市人民政府应加强销售、运输、储存和燃放管理。任何单位和个人在城市人民政府规定的禁止燃放时段及区域内不得燃放 -/
inductive FireworksActivity where
  | produce | sell | transport | store | discharge

def cityMustStrengthenFireworksManagement : FireworksActivity → Prop
  | .produce => False
  | .sell | .transport | .store | .discharge => True

def fireworksActivityProhibited (activity : FireworksActivity)
    (meetsQualityStandard inRestrictedPeriod inRestrictedArea : Bool) : Prop :=
  (meetsQualityStandard = false ∧
    (activity = .produce ∨ activity = .sell ∨ activity = .discharge)) ∨
  (activity = .discharge ∧ inRestrictedPeriod = true ∧ inRestrictedArea = true)

theorem dischargeProhibitedInRestrictedPeriodAndArea :
    fireworksActivityProhibited .discharge true true true := by
  exact Or.inr ⟨rfl, rfl, rfl⟩

example : fireworksActivityProhibited .sell false false false := by
  exact Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩

example : ¬ fireworksActivityProhibited .discharge true false true := by
  intro prohibited
  rcases prohibited with ⟨quality, _⟩ | ⟨_, period, _⟩
  · cases quality
  · cases period

example : cityMustStrengthenFireworksManagement .transport := by
  trivial

end LocalLaw.«甘肃省».«张掖市».«张掖市大气污染防治条例»
