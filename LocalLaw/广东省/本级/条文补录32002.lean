import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第二十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_39cdaeadabad_23 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_39cdaeadabad_23 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_39cdaeadabad_23 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_39cdaeadabad_23]
example : linked_39cdaeadabad_23 true true (fun _ _ _ => some true) = true := by decide
example : linked_39cdaeadabad_23 true true (fun _ _ _ => some false) = false := by decide
example : linked_39cdaeadabad_23 true true (fun _ _ _ => none) = false := by decide
example : linked_39cdaeadabad_23 false true (fun _ _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第四条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_310e80837642_4 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_310e80837642_4 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_310e80837642_4 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_310e80837642_4]
example : linked_310e80837642_4 true true (fun _ _ _ => some true) = true := by decide
example : linked_310e80837642_4 true true (fun _ _ _ => some false) = false := by decide
example : linked_310e80837642_4 true true (fun _ _ _ => none) = false := by decide
example : linked_310e80837642_4 false true (fun _ _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_310e80837642_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_310e80837642_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_310e80837642_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_310e80837642_13]
example : linked_310e80837642_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_310e80837642_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_310e80837642_13 true true (fun _ _ _ => none) = false := by decide
example : linked_310e80837642_13 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
