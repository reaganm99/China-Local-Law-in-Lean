import Std

/- 《驻马店市燃气管理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2024-07-02，施行日 2024-07-02
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市燃气管理条例»

/- 原文
第一条　为了加强燃气管理，保障燃气供应，规范燃气经营和使用行为，防止和减少燃气安全事故，维护燃气经营者和燃气用户的合法权益，促进燃气事业高质量发展，根据《城镇燃气管理条例》和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的燃气供应与经营使用规范。将保障燃气供应和规范经营、使用作为所列目标。 -/
inductive Purpose where
  | supply | regulateOperations | regulateUse | setRetailPrice
  deriving DecidableEq

def statedPurpose : Purpose → Bool
  | .supply | .regulateOperations | .regulateUse => true
  | .setRetailPrice => false

theorem supply_is_stated_purpose : statedPurpose .supply = true := rfl

example : statedPurpose .regulateUse = true := rfl
example : statedPurpose .setRetailPrice = false := rfl

/- 原文
第二十五条　燃气计量装置出现故障不能准确计量时，按照燃气用户上年度同季节用气量收取燃气费；无法确定燃气用户上年度同季节用气量的，按照本地区同类型燃气用户平均用气量计算收费。
IC卡等智能燃气计量装置不能准确计量时，以基表计量为基础计算收费。
积极推广先进的燃气计量装置，发展智慧燃气。
-/

/- 普通故障与智能计量不准确的计费依据。智能装置不准确时取基表，其余故障优先取上年度同季节用量，其后取地区同类均值。 -/
def billedUse (smartInaccurate : Bool) (sameSeason : Option Nat)
    (localAverage baseMeter : Nat) : Nat :=
  if smartInaccurate then baseMeter else sameSeason.getD localAverage

theorem missing_history_uses_local_average (average base : Nat) :
    billedUse false none average base = average := rfl

example : billedUse false (some 30) 20 10 = 30 := rfl
example : billedUse true (some 30) 20 10 ≠ 30 := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市燃气管理条例»
