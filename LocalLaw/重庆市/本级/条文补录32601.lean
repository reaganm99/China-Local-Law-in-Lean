import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第十六条（节选）　按照国家和本市的有关规定
本地与国家依据的并列检查
-/
def bound_dd5608711513_16 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "本市" = true ∧ review "本市" "有关规定" "按照" "所引事项" = some true)
theorem rule_dd5608711513_16 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_dd5608711513_16 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "本市" = true ∧ review "本市" "有关规定" "按照" "所引事项" = some true := by simp [bound_dd5608711513_16]
example : bound_dd5608711513_16 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_dd5608711513_16 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_dd5608711513_16 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_dd5608711513_16 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_dd5608711513_16 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第二十条（节选）　按国家和本市有关规定执行
本地与国家依据的并列检查
-/
def bound_dd5608711513_20 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本市" = true ∧ review "本市" "有关规定" "按照" "执行" = some true)
theorem rule_dd5608711513_20 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_dd5608711513_20 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本市" = true ∧ review "本市" "有关规定" "按照" "执行" = some true := by simp [bound_dd5608711513_20]
example : bound_dd5608711513_20 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_dd5608711513_20 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_dd5608711513_20 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_dd5608711513_20 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_dd5608711513_20 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
