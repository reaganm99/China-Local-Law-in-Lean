import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第三十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_2856aecad94c_31 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_2856aecad94c_31 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_2856aecad94c_31 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_2856aecad94c_31]
example : linked_2856aecad94c_31 true true (fun _ _ _ => some true) = true := by decide
example : linked_2856aecad94c_31 true true (fun _ _ _ => some false) = false := by decide
example : linked_2856aecad94c_31 true true (fun _ _ _ => none) = false := by decide
example : linked_2856aecad94c_31 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_b889432c816e_2 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b889432c816e_2 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b889432c816e_2 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b889432c816e_2]
example : linked_b889432c816e_2 true true (fun _ _ _ => some true) = true := by decide
example : linked_b889432c816e_2 true true (fun _ _ _ => some false) = false := by decide
example : linked_b889432c816e_2 true true (fun _ _ _ => none) = false := by decide
example : linked_b889432c816e_2 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第十七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_355d2b53d59e_17 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_355d2b53d59e_17 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_355d2b53d59e_17 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_355d2b53d59e_17]
example : linked_355d2b53d59e_17 true true (fun _ _ _ => some true) = true := by decide
example : linked_355d2b53d59e_17 true true (fun _ _ _ => some false) = false := by decide
example : linked_355d2b53d59e_17 true true (fun _ _ _ => none) = false := by decide
example : linked_355d2b53d59e_17 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
