import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十六条（节选）　符合国家标准或者行业标准
两类标准或规定的适用分支
-/
def linked_837e4969f6ce_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true))
theorem rule_837e4969f6ce_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_837e4969f6ce_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true) := by
  simp [linked_837e4969f6ce_16]
example : linked_837e4969f6ce_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_837e4969f6ce_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_837e4969f6ce_16 true true (fun _ _ _ => none) = false := by decide
example : linked_837e4969f6ce_16 false true (fun _ _ _ => some true) = false := by decide
example : linked_837e4969f6ce_16 true true (fun s _ _ => if s == "国家" then some true else none) = true := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十六条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_8049c53ef6ec_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_8049c53ef6ec_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_8049c53ef6ec_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_8049c53ef6ec_16]
example : linked_8049c53ef6ec_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_8049c53ef6ec_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_8049c53ef6ec_16 true true (fun _ _ _ => none) = false := by decide
example : linked_8049c53ef6ec_16 false true (fun _ _ _ => some true) = false := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第二十四条（节选）　符合国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_980be898e706_24 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_980be898e706_24 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_980be898e706_24 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_980be898e706_24]
example : linked_980be898e706_24 true true (fun _ _ _ => some true) = true := by decide
example : linked_980be898e706_24 true true (fun _ _ _ => some false) = false := by decide
example : linked_980be898e706_24 true true (fun _ _ _ => none) = false := by decide
example : linked_980be898e706_24 false true (fun _ _ _ => some true) = false := by decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_ee0c0e3e8790_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_ee0c0e3e8790_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ee0c0e3e8790_38 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_ee0c0e3e8790_38]
example : linked_ee0c0e3e8790_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_ee0c0e3e8790_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_ee0c0e3e8790_38 true true (fun _ _ _ => none) = false := by decide
example : linked_ee0c0e3e8790_38 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
