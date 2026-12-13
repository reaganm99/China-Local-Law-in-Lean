import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第二条（节选）　适用本实施办法
本法规的直接适用与参照
-/
def bound_2734ba00ba2a_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "本文" "适用" "所引事项" = some true)
theorem rule_2734ba00ba2a_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_2734ba00ba2a_2 applies version review = true ↔ applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "本文" "适用" "所引事项" = some true := by simp [bound_2734ba00ba2a_2]
example : bound_2734ba00ba2a_2 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_2734ba00ba2a_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_2734ba00ba2a_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_2734ba00ba2a_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十九条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_95d83ec817d1_59 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_95d83ec817d1_59 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_95d83ec817d1_59 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_95d83ec817d1_59]
example : bound_95d83ec817d1_59 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_95d83ec817d1_59 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_95d83ec817d1_59 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_95d83ec817d1_59 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
