import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二条（节选）　按照本规则的规定
本法规的直接适用与参照
-/
def bound_47248d851c8c_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本规则" = true ∧ review "本规则" "规定" "按照" "所引事项" = some true)
theorem rule_47248d851c8c_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_47248d851c8c_2 applies version review = true ↔ applies = true ∧ version "本规则" = true ∧ review "本规则" "规定" "按照" "所引事项" = some true := by simp [bound_47248d851c8c_2]
example : bound_47248d851c8c_2 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_47248d851c8c_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_47248d851c8c_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_47248d851c8c_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第二十条（节选）　参照本办法的有关规定
本法规的直接适用与参照
-/
def bound_8862429a8bcc_20 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "有关规定" "参照" "所引事项" = some true)
theorem rule_8862429a8bcc_20 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_8862429a8bcc_20 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "有关规定" "参照" "所引事项" = some true := by simp [bound_8862429a8bcc_20]
example : bound_8862429a8bcc_20 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_8862429a8bcc_20 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_8862429a8bcc_20 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_8862429a8bcc_20 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十八条（节选）　按照本条例规定执行
本法规的直接适用与参照
-/
def bound_01e6c2befb13_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "执行" = some true)
theorem rule_01e6c2befb13_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_01e6c2befb13_38 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "执行" = some true := by simp [bound_01e6c2befb13_38]
example : bound_01e6c2befb13_38 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_01e6c2befb13_38 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_01e6c2befb13_38 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_01e6c2befb13_38 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十三条（节选）　按本条例规定
本法规的直接适用与参照
-/
def bound_f1f575bc8621_43 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true)
theorem rule_f1f575bc8621_43 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_f1f575bc8621_43 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true := by simp [bound_f1f575bc8621_43]
example : bound_f1f575bc8621_43 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_f1f575bc8621_43 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_f1f575bc8621_43 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_f1f575bc8621_43 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
