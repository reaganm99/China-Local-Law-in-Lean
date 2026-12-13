import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十条（节选）　符合国家标准或者行业标准
两类标准或规定的适用分支
-/
def linked_4731334622b0_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true))
theorem rule_4731334622b0_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_4731334622b0_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true) := by
  simp [linked_4731334622b0_20]
example : linked_4731334622b0_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_4731334622b0_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_4731334622b0_20 true true (fun _ _ _ => none) = false := by decide
example : linked_4731334622b0_20 false true (fun _ _ _ => some true) = false := by decide
example : linked_4731334622b0_20 true true (fun s _ _ => if s == "国家" then some true else none) = true := by decide

end LocalLaw.Supplement
