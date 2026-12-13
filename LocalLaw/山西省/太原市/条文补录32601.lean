import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第五十条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_02613bc8e383_50 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_02613bc8e383_50 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_02613bc8e383_50 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_02613bc8e383_50]
example : bound_02613bc8e383_50 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_02613bc8e383_50 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_02613bc8e383_50 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_02613bc8e383_50 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第三十八条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_d817394c7037_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_d817394c7037_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_d817394c7037_38 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_d817394c7037_38]
example : bound_d817394c7037_38 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_d817394c7037_38 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_d817394c7037_38 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_d817394c7037_38 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
