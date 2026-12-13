import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四十四条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_8de74ae6bae2_44 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_8de74ae6bae2_44 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_8de74ae6bae2_44 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_8de74ae6bae2_44]
example : bound_8de74ae6bae2_44 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_8de74ae6bae2_44 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_8de74ae6bae2_44 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_8de74ae6bae2_44 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十八条（节选）　执行本规定
本法规的直接适用与参照
-/
def bound_29f7a5152ef7_18 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "执行" "所引事项" = some true)
theorem rule_29f7a5152ef7_18 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_29f7a5152ef7_18 applies version review = true ↔ applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "执行" "所引事项" = some true := by simp [bound_29f7a5152ef7_18]
example : bound_29f7a5152ef7_18 true (fun _ => true) (fun _ _ r _ => if r == "执行" then some true else none) = true := by decide
example : bound_29f7a5152ef7_18 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_29f7a5152ef7_18 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_29f7a5152ef7_18 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
