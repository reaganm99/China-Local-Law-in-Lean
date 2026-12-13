import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十三条（节选）　按照国家和省有关规定执行
本地与国家依据的并列检查
-/
def bound_d11e8bc92dbf_13 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "执行" = some true)
theorem rule_d11e8bc92dbf_13 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_d11e8bc92dbf_13 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "执行" = some true := by simp [bound_d11e8bc92dbf_13]
example : bound_d11e8bc92dbf_13 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_d11e8bc92dbf_13 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_d11e8bc92dbf_13 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_d11e8bc92dbf_13 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_d11e8bc92dbf_13 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十二条（节选）　按照国家和省有关规定
本地与国家依据的并列检查
-/
def bound_480a04fad682_22 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "所引事项" = some true)
theorem rule_480a04fad682_22 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_480a04fad682_22 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "所引事项" = some true := by simp [bound_480a04fad682_22]
example : bound_480a04fad682_22 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_480a04fad682_22 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_480a04fad682_22 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_480a04fad682_22 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_480a04fad682_22 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
