import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十七条（节选）　依照本条例规定
本法规的直接适用与参照
-/
def bound_4624ad00a18e_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true)
theorem rule_4624ad00a18e_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_4624ad00a18e_47 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "依照" "所引事项" = some true := by simp [bound_4624ad00a18e_47]
example : bound_4624ad00a18e_47 true (fun _ => true) (fun _ _ r _ => if r == "依照" then some true else none) = true := by decide
example : bound_4624ad00a18e_47 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_4624ad00a18e_47 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_4624ad00a18e_47 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第七十条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_77ac511e913e_70 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_77ac511e913e_70 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_77ac511e913e_70 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_77ac511e913e_70]
example : bound_77ac511e913e_70 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_77ac511e913e_70 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_77ac511e913e_70 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_77ac511e913e_70 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三十三条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_11c9488d5318_33 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_11c9488d5318_33 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_11c9488d5318_33 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_11c9488d5318_33]
example : bound_11c9488d5318_33 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_11c9488d5318_33 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_11c9488d5318_33 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_11c9488d5318_33 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第五十八条（节选）　按照本条例规定
本法规的直接适用与参照
-/
def bound_016e878c4211_58 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true)
theorem rule_016e878c4211_58 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_016e878c4211_58 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true := by simp [bound_016e878c4211_58]
example : bound_016e878c4211_58 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_016e878c4211_58 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_016e878c4211_58 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_016e878c4211_58 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
