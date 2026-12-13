import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十六条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_3a8f10ad27ae_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_3a8f10ad27ae_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3a8f10ad27ae_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_3a8f10ad27ae_16]
example : linked_3a8f10ad27ae_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_3a8f10ad27ae_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_3a8f10ad27ae_16 true true (fun _ _ _ => none) = false := by decide
example : linked_3a8f10ad27ae_16 false true (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十八条（节选）　按国家规定
本地事项的依据条件与匹配结果
-/
def linked_06e6f8ea9e51_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_06e6f8ea9e51_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_06e6f8ea9e51_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_06e6f8ea9e51_18]
example : linked_06e6f8ea9e51_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_06e6f8ea9e51_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_06e6f8ea9e51_18 true true (fun _ _ _ => none) = false := by decide
example : linked_06e6f8ea9e51_18 false true (fun _ _ _ => some true) = false := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十五条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_926a84e4ae54_55 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_926a84e4ae54_55 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_926a84e4ae54_55 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_926a84e4ae54_55]
example : linked_926a84e4ae54_55 true true (fun _ _ _ => some true) = true := by decide
example : linked_926a84e4ae54_55 true true (fun _ _ _ => some false) = false := by decide
example : linked_926a84e4ae54_55 true true (fun _ _ _ => none) = false := by decide
example : linked_926a84e4ae54_55 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
