import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十九条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_d4664004c6ae_39 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_d4664004c6ae_39 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_d4664004c6ae_39 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_d4664004c6ae_39]
example : bound_d4664004c6ae_39 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_d4664004c6ae_39 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_d4664004c6ae_39 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_d4664004c6ae_39 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十五条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_7bc53df7de51_25 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_7bc53df7de51_25 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_7bc53df7de51_25 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_7bc53df7de51_25]
example : bound_7bc53df7de51_25 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_7bc53df7de51_25 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_7bc53df7de51_25 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_7bc53df7de51_25 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
