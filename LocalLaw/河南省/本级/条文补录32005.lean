import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第二十二条（节选）　按国家规定
本地事项的依据条件与匹配结果
-/
def linked_d12e171e09d9_22 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_d12e171e09d9_22 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_d12e171e09d9_22 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_d12e171e09d9_22]
example : linked_d12e171e09d9_22 true true (fun _ _ _ => some true) = true := by decide
example : linked_d12e171e09d9_22 true true (fun _ _ _ => some false) = false := by decide
example : linked_d12e171e09d9_22 true true (fun _ _ _ => none) = false := by decide
example : linked_d12e171e09d9_22 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_94404d7f15c9_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_94404d7f15c9_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_94404d7f15c9_10 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_94404d7f15c9_10]
example : linked_94404d7f15c9_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_94404d7f15c9_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_94404d7f15c9_10 true true (fun _ _ _ => none) = false := by decide
example : linked_94404d7f15c9_10 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_94404d7f15c9_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_94404d7f15c9_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_94404d7f15c9_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_94404d7f15c9_11]
example : linked_94404d7f15c9_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_94404d7f15c9_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_94404d7f15c9_11 true true (fun _ _ _ => none) = false := by decide
example : linked_94404d7f15c9_11 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
