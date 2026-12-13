import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第十三条（节选）　参照本办法
本法规的直接适用与参照
-/
def bound_a595edca2ff9_13 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "所引事项" = some true)
theorem rule_a595edca2ff9_13 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_a595edca2ff9_13 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "所引事项" = some true := by simp [bound_a595edca2ff9_13]
example : bound_a595edca2ff9_13 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_a595edca2ff9_13 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_a595edca2ff9_13 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_a595edca2ff9_13 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十六条（节选）　参照本条例规定执行
本法规的直接适用与参照
-/
def bound_a22419e101fd_36 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "参照" "执行" = some true)
theorem rule_a22419e101fd_36 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_a22419e101fd_36 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "参照" "执行" = some true := by simp [bound_a22419e101fd_36]
example : bound_a22419e101fd_36 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_a22419e101fd_36 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_a22419e101fd_36 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_a22419e101fd_36 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五十五条（节选）　适用本条例的规定
本法规的直接适用与参照
-/
def bound_a87929740bc3_55 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "适用" "所引事项" = some true)
theorem rule_a87929740bc3_55 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_a87929740bc3_55 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "适用" "所引事项" = some true := by simp [bound_a87929740bc3_55]
example : bound_a87929740bc3_55 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_a87929740bc3_55 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_a87929740bc3_55 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_a87929740bc3_55 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
