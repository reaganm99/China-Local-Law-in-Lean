import Std

/- 《南平市文明行为促进条例》
南平市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
-/

namespace LocalLaw.«福建省».«南平市».«南平市文明行为促进条例»

/- 原文
第四十五条　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚。
-/

/- 不文明行为的行政处罚。违反条例实施不文明行为且主动消除或减轻危害后果的，依法从轻或减轻行政处罚 -/
def triggersPenaltyMitigation (violatingConduct eliminatedHarm reducedHarm : Bool) : Prop :=
  violatingConduct = true ∧ (eliminatedHarm = true ∨ reducedHarm = true)

theorem mitigatingConduct (violatingConduct eliminatedHarm reducedHarm : Bool)
    (applicable : triggersPenaltyMitigation violatingConduct eliminatedHarm reducedHarm)
    (notEliminated : eliminatedHarm = false) : reducedHarm = true := by
  rcases applicable.2 with eliminated | reduced
  · rw [notEliminated] at eliminated
    contradiction
  · exact reduced

example : triggersPenaltyMitigation true false true := by
  unfold triggersPenaltyMitigation
  decide

example : ¬ triggersPenaltyMitigation true false false := by
  unfold triggersPenaltyMitigation
  decide

end LocalLaw.«福建省».«南平市».«南平市文明行为促进条例»
