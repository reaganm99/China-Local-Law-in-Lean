import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十七条（节选）　符合国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_fa197034e485_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_fa197034e485_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_fa197034e485_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_fa197034e485_27]
example : linked_fa197034e485_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_fa197034e485_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_fa197034e485_27 true true (fun _ _ _ => none) = false := by decide
example : linked_fa197034e485_27 false true (fun _ _ _ => some true) = false := by decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十五条（节选）　按照国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_f1fa9058ea0b_35 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_f1fa9058ea0b_35 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f1fa9058ea0b_35 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_f1fa9058ea0b_35]
example : linked_f1fa9058ea0b_35 true true (fun _ _ _ => some true) = true := by decide
example : linked_f1fa9058ea0b_35 true true (fun _ _ _ => some false) = false := by decide
example : linked_f1fa9058ea0b_35 true true (fun _ _ _ => none) = false := by decide
example : linked_f1fa9058ea0b_35 false true (fun _ _ _ => some true) = false := by decide

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十四条（节选）　按照国家标准
本地事项的依据条件与匹配结果
-/
def linked_d0155772349b_34 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "按照" = some true))
theorem rule_d0155772349b_34 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_d0155772349b_34 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "按照" = some true) := by
  simp [linked_d0155772349b_34]
example : linked_d0155772349b_34 true true (fun _ _ _ => some true) = true := by decide
example : linked_d0155772349b_34 true true (fun _ _ _ => some false) = false := by decide
example : linked_d0155772349b_34 true true (fun _ _ _ => none) = false := by decide
example : linked_d0155772349b_34 false true (fun _ _ _ => some true) = false := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b1a2fea0e82d_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b1a2fea0e82d_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b1a2fea0e82d_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b1a2fea0e82d_18]
example : linked_b1a2fea0e82d_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_b1a2fea0e82d_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_b1a2fea0e82d_18 true true (fun _ _ _ => none) = false := by decide
example : linked_b1a2fea0e82d_18 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
