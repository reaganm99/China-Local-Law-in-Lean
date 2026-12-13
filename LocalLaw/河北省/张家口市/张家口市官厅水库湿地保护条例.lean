import Std

/- 《张家口市官厅水库湿地保护条例》
张家口市人民代表大会常务委员会 · 索引公布日 2019-12-13，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市官厅水库湿地保护条例»

/- 原文
第十六条　违反本条例规定，在湿地内从事生产经营、观赏旅游、科学研究、调查观测、科普教育等活动，影响湿地生态功能或者对野生生物物种造成损害的，由怀来县人民政府有关湿地保护管理部门责令改正，并处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。\
-/

/- 第十六条罚款。违法活动影响湿地生态功能或损害野生生物物种时，按情节分别适用罚款区间 -/
def harmfulActivityFine (violatingActivity affectsFunction harmsSpecies serious : Bool)
    (yuan : Nat) : Prop :=
  violatingActivity = true ∧ (affectsFunction = true ∨ harmsSpecies = true) ∧
    (if serious then 10000 ≤ yuan ∧ yuan ≤ 30000 else 5000 ≤ yuan ∧ yuan ≤ 10000)

theorem seriousHarmFineRange {activity affects harms : Bool} {yuan : Nat}
    (h : harmfulActivityFine activity affects harms true yuan) :
    10000 ≤ yuan ∧ yuan ≤ 30000 := h.2.2

example : harmfulActivityFine true false true false 5000 := by
  unfold harmfulActivityFine
  decide

example : ¬ harmfulActivityFine true false false true 20000 := by
  unfold harmfulActivityFine
  decide

/- 原文
第十九条　违反本条例规定，擅自在湿地内采砂、取土的，由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处三万元以上五万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。\
-/

/- 第十九条罚款。对湿地内违法擅自采砂或取土分别适用普通和严重情节罚款区间 -/
def sedimentFine (unauthorizedSand unauthorizedSoil serious : Bool) (yuan : Nat) : Prop :=
  (unauthorizedSand = true ∨ unauthorizedSoil = true) ∧
    (if serious then 100000 ≤ yuan ∧ yuan ≤ 300000 else 30000 ≤ yuan ∧ yuan ≤ 50000)

theorem sedimentFineGap {sand soil serious : Bool} {yuan : Nat}
    (aboveOrdinary : 50000 < yuan) (belowSerious : yuan < 100000) :
    ¬ sedimentFine sand soil serious yuan := by
  intro h
  cases serious with
  | false => exact (Nat.not_le_of_gt aboveOrdinary) h.2.2
  | true => exact (Nat.not_le_of_gt belowSerious) h.2.1

example : sedimentFine false true false 50000 := by
  unfold sedimentFine
  decide

example : ¬ sedimentFine true false true 99999 := by
  unfold sedimentFine
  decide

end LocalLaw.«河北省».«张家口市».«张家口市官厅水库湿地保护条例»
