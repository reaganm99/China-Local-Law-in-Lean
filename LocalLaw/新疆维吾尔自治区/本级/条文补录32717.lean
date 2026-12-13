import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二条（节选）　遵守本条例
本法规的违反与遵守
-/
def bound_4bcab60e3e1d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "遵守" "所引事项" = some true)
theorem rule_4bcab60e3e1d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_4bcab60e3e1d_2 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "遵守" "所引事项" = some true := by simp [bound_4bcab60e3e1d_2]
example : bound_4bcab60e3e1d_2 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some true else none) = true := by decide
example : bound_4bcab60e3e1d_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_4bcab60e3e1d_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_4bcab60e3e1d_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
