import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十三条（节选）　违反本办法
本法规的违反与遵守
-/
def bound_7cfaf9c5b680_33 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "遵守" "所引事项" = some false)
theorem rule_7cfaf9c5b680_33 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_7cfaf9c5b680_33 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "遵守" "所引事项" = some false := by simp [bound_7cfaf9c5b680_33]
example : bound_7cfaf9c5b680_33 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_7cfaf9c5b680_33 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_7cfaf9c5b680_33 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_7cfaf9c5b680_33 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
