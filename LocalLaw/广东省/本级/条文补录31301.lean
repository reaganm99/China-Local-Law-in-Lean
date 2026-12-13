import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十九条（节选）　按照国家有关要求
本地事项的依据条件与匹配结果
-/
def linked_aa3c24ee55fb_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "要求" "按照" = some true))
theorem rule_aa3c24ee55fb_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_aa3c24ee55fb_19 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "要求" "按照" = some true) := by
  simp [linked_aa3c24ee55fb_19]
example : linked_aa3c24ee55fb_19 true true (fun _ _ _ => some true) = true := by decide
example : linked_aa3c24ee55fb_19 true true (fun _ _ _ => some false) = false := by decide
example : linked_aa3c24ee55fb_19 true true (fun _ _ _ => none) = false := by decide
example : linked_aa3c24ee55fb_19 false true (fun _ _ _ => some true) = false := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第七十条（节选）　依照国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_30a0141263f9_70 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_30a0141263f9_70 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_30a0141263f9_70 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_30a0141263f9_70]
example : linked_30a0141263f9_70 true true (fun _ _ _ => some true) = true := by decide
example : linked_30a0141263f9_70 true true (fun _ _ _ => some false) = false := by decide
example : linked_30a0141263f9_70 true true (fun _ _ _ => none) = false := by decide
example : linked_30a0141263f9_70 false true (fun _ _ _ => some true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三条（节选）　按照国家标准
本地事项的依据条件与匹配结果
-/
def linked_ffc39548f648_3 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "按照" = some true))
theorem rule_ffc39548f648_3 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ffc39548f648_3 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "按照" = some true) := by
  simp [linked_ffc39548f648_3]
example : linked_ffc39548f648_3 true true (fun _ _ _ => some true) = true := by decide
example : linked_ffc39548f648_3 true true (fun _ _ _ => some false) = false := by decide
example : linked_ffc39548f648_3 true true (fun _ _ _ => none) = false := by decide
example : linked_ffc39548f648_3 false true (fun _ _ _ => some true) = false := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十五条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_fd2496bc8ea2_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_fd2496bc8ea2_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_fd2496bc8ea2_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_fd2496bc8ea2_15]
example : linked_fd2496bc8ea2_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_fd2496bc8ea2_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_fd2496bc8ea2_15 true true (fun _ _ _ => none) = false := by decide
example : linked_fd2496bc8ea2_15 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
