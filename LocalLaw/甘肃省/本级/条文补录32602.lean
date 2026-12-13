import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第十九条（节选）　按照国家和本省有关规定
本地与国家依据的并列检查
-/
def bound_02d3bc83e797_19 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "所引事项" = some true)
theorem rule_02d3bc83e797_19 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_02d3bc83e797_19 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "所引事项" = some true := by simp [bound_02d3bc83e797_19]
example : bound_02d3bc83e797_19 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_02d3bc83e797_19 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_02d3bc83e797_19 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_02d3bc83e797_19 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_02d3bc83e797_19 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第三十四条（节选）　按照国家和本省有关规定执行
本地与国家依据的并列检查
-/
def bound_42a50e4b00ba_34 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "执行" = some true)
theorem rule_42a50e4b00ba_34 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_42a50e4b00ba_34 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "执行" = some true := by simp [bound_42a50e4b00ba_34]
example : bound_42a50e4b00ba_34 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_42a50e4b00ba_34 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_42a50e4b00ba_34 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_42a50e4b00ba_34 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_42a50e4b00ba_34 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十二条（节选）　按照国家和本省有关规定执行
本地与国家依据的并列检查
-/
def bound_42a50e4b00ba_42 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "执行" = some true)
theorem rule_42a50e4b00ba_42 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_42a50e4b00ba_42 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "执行" = some true ∧ version "本省" = true ∧ review "本省" "有关规定" "按照" "执行" = some true := by simp [bound_42a50e4b00ba_42]
example : bound_42a50e4b00ba_42 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_42a50e4b00ba_42 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_42a50e4b00ba_42 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_42a50e4b00ba_42 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_42a50e4b00ba_42 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
