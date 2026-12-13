import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十七条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_09fa367ed826_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_09fa367ed826_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_09fa367ed826_47 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_09fa367ed826_47]
example : bound_09fa367ed826_47 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_09fa367ed826_47 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_09fa367ed826_47 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_09fa367ed826_47 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十八条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_09fa367ed826_48 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_09fa367ed826_48 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_09fa367ed826_48 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_09fa367ed826_48]
example : bound_09fa367ed826_48 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_09fa367ed826_48 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_09fa367ed826_48 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_09fa367ed826_48 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十九条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_09fa367ed826_49 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_09fa367ed826_49 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_09fa367ed826_49 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_09fa367ed826_49]
example : bound_09fa367ed826_49 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_09fa367ed826_49 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_09fa367ed826_49 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_09fa367ed826_49 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十九条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_e5fa8420741b_39 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_e5fa8420741b_39 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_e5fa8420741b_39 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_e5fa8420741b_39]
example : bound_e5fa8420741b_39 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_e5fa8420741b_39 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_e5fa8420741b_39 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_e5fa8420741b_39 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
