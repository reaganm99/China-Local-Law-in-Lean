import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十五条（节选）　按照国家和省有关规定处理
本地与国家依据的并列检查
-/
def bound_bed2130fce79_25 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "处理" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "处理" = some true)
theorem rule_bed2130fce79_25 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_bed2130fce79_25 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "处理" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "处理" = some true := by simp [bound_bed2130fce79_25]
example : bound_bed2130fce79_25 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_bed2130fce79_25 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_bed2130fce79_25 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_bed2130fce79_25 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_bed2130fce79_25 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十一条（节选）　按照国家和省规定执行
本地与国家依据的并列检查
-/
def bound_0a42eeb04ecb_21 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "规定" "按照" "执行" = some true ∧ version "省" = true ∧ review "省" "规定" "按照" "执行" = some true)
theorem rule_0a42eeb04ecb_21 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0a42eeb04ecb_21 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "规定" "按照" "执行" = some true ∧ version "省" = true ∧ review "省" "规定" "按照" "执行" = some true := by simp [bound_0a42eeb04ecb_21]
example : bound_0a42eeb04ecb_21 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_0a42eeb04ecb_21 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0a42eeb04ecb_21 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0a42eeb04ecb_21 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_0a42eeb04ecb_21 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十六条（节选）　按国家和省有关规定办理
本地与国家依据的并列检查
-/
def bound_0a42eeb04ecb_26 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "办理" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "办理" = some true)
theorem rule_0a42eeb04ecb_26 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0a42eeb04ecb_26 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "办理" = some true ∧ version "省" = true ∧ review "省" "有关规定" "按照" "办理" = some true := by simp [bound_0a42eeb04ecb_26]
example : bound_0a42eeb04ecb_26 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_0a42eeb04ecb_26 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0a42eeb04ecb_26 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0a42eeb04ecb_26 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_0a42eeb04ecb_26 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
