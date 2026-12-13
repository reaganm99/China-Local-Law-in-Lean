import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_f566009be44a_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_f566009be44a_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_f566009be44a_2 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_f566009be44a_2]
example : bound_f566009be44a_2 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_f566009be44a_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_f566009be44a_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_f566009be44a_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二十八条（节选）　适用本实施办法的有关规定
本法规的直接适用与参照
-/
def bound_cff8c7c62e58_28 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "有关规定" "适用" "所引事项" = some true)
theorem rule_cff8c7c62e58_28 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_cff8c7c62e58_28 applies version review = true ↔ applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "有关规定" "适用" "所引事项" = some true := by simp [bound_cff8c7c62e58_28]
example : bound_cff8c7c62e58_28 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_cff8c7c62e58_28 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_cff8c7c62e58_28 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_cff8c7c62e58_28 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三十八条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_827a225daf50_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_827a225daf50_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_827a225daf50_38 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_827a225daf50_38]
example : bound_827a225daf50_38 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_827a225daf50_38 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_827a225daf50_38 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_827a225daf50_38 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五十四条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_8bdf4ba8a836_54 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_8bdf4ba8a836_54 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_8bdf4ba8a836_54 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_8bdf4ba8a836_54]
example : bound_8bdf4ba8a836_54 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_8bdf4ba8a836_54 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_8bdf4ba8a836_54 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_8bdf4ba8a836_54 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
