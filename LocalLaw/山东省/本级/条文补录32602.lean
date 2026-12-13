import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第五十四条（节选）　参照本条例有关规定执行
本法规的直接适用与参照
-/
def bound_09fa367ed826_54 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "有关规定" "参照" "执行" = some true)
theorem rule_09fa367ed826_54 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_09fa367ed826_54 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "有关规定" "参照" "执行" = some true := by simp [bound_09fa367ed826_54]
example : bound_09fa367ed826_54 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_09fa367ed826_54 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_09fa367ed826_54 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_09fa367ed826_54 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二条（节选）　依照本条例规定
本法规的直接适用与参照
-/
def bound_7333a7e5c99c_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true)
theorem rule_7333a7e5c99c_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_7333a7e5c99c_2 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true := by simp [bound_7333a7e5c99c_2]
example : bound_7333a7e5c99c_2 true (fun _ => true) (fun _ _ r _ => if r == "依照" then some true else none) = true := by decide
example : bound_7333a7e5c99c_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_7333a7e5c99c_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_7333a7e5c99c_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第六十一条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_264d51e8f2ad_61 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_264d51e8f2ad_61 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_264d51e8f2ad_61 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_264d51e8f2ad_61]
example : bound_264d51e8f2ad_61 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_264d51e8f2ad_61 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_264d51e8f2ad_61 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_264d51e8f2ad_61 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第五条（节选）　依照本条例规定
本法规的直接适用与参照
-/
def bound_14f0b1457cd0_5 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true)
theorem rule_14f0b1457cd0_5 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_14f0b1457cd0_5 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true := by simp [bound_14f0b1457cd0_5]
example : bound_14f0b1457cd0_5 true (fun _ => true) (fun _ _ r _ => if r == "依照" then some true else none) = true := by decide
example : bound_14f0b1457cd0_5 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_14f0b1457cd0_5 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_14f0b1457cd0_5 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
