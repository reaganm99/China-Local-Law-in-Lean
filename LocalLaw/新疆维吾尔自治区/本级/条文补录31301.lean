import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_731d4972a73f_21 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_731d4972a73f_21 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_731d4972a73f_21 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_731d4972a73f_21]
example : linked_731d4972a73f_21 true true (fun _ _ _ => some true) = true := by decide
example : linked_731d4972a73f_21 true true (fun _ _ _ => some false) = false := by decide
example : linked_731d4972a73f_21 true true (fun _ _ _ => none) = false := by decide
example : linked_731d4972a73f_21 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_81bfcdd69b4b_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_81bfcdd69b4b_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_81bfcdd69b4b_10 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_81bfcdd69b4b_10]
example : linked_81bfcdd69b4b_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_81bfcdd69b4b_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_81bfcdd69b4b_10 true true (fun _ _ _ => none) = false := by decide
example : linked_81bfcdd69b4b_10 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十六条（节选）　不符合国家标准
明示不符合或违反情形的依据核验
-/
def linked_57cd084872b5_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some false))
theorem rule_57cd084872b5_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_57cd084872b5_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some false) := by
  simp [linked_57cd084872b5_16]
example : linked_57cd084872b5_16 true true (fun _ _ _ => some false) = true := by decide
example : linked_57cd084872b5_16 true true (fun _ _ _ => some true) = false := by decide
example : linked_57cd084872b5_16 true true (fun _ _ _ => none) = false := by decide
example : linked_57cd084872b5_16 false true (fun _ _ _ => some false) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第十一条（节选）　不符合国家规定
明示不符合或违反情形的依据核验
-/
def linked_eca7fd3c7a87_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some false))
theorem rule_eca7fd3c7a87_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_eca7fd3c7a87_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some false) := by
  simp [linked_eca7fd3c7a87_11]
example : linked_eca7fd3c7a87_11 true true (fun _ _ _ => some false) = true := by decide
example : linked_eca7fd3c7a87_11 true true (fun _ _ _ => some true) = false := by decide
example : linked_eca7fd3c7a87_11 true true (fun _ _ _ => none) = false := by decide
example : linked_eca7fd3c7a87_11 false true (fun _ _ _ => some false) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_305ee87dcfeb_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_305ee87dcfeb_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_305ee87dcfeb_19 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_305ee87dcfeb_19]
example : linked_305ee87dcfeb_19 true true (fun _ _ _ => some true) = true := by decide
example : linked_305ee87dcfeb_19 true true (fun _ _ _ => some false) = false := by decide
example : linked_305ee87dcfeb_19 true true (fun _ _ _ => none) = false := by decide
example : linked_305ee87dcfeb_19 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
