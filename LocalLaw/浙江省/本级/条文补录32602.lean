import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十一条（节选）　按照国家和省有关规定
本地与国家依据的并列检查
-/
def bound_c32c259efb03_11 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "所引事项" = some true)
theorem rule_c32c259efb03_11 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_c32c259efb03_11 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "所引事项" = some true := by simp [bound_c32c259efb03_11]
example : bound_c32c259efb03_11 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_c32c259efb03_11 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_c32c259efb03_11 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_c32c259efb03_11 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_c32c259efb03_11 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十七条（节选）　根据国家和省有关规定
本地与国家依据的并列检查
-/
def bound_3c86310b273e_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "根据" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "根据" "所引事项" = some true)
theorem rule_3c86310b273e_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_3c86310b273e_47 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "根据" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "根据" "所引事项" = some true := by simp [bound_3c86310b273e_47]
example : bound_3c86310b273e_47 true (fun _ => true) (fun _ _ r _ => if r == "根据" then some true else none) = true := by decide
example : bound_3c86310b273e_47 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_3c86310b273e_47 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_3c86310b273e_47 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_3c86310b273e_47 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
