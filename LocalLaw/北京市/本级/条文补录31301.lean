import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十九条（节选）　按照市人民政府规定
本地事项的依据条件与匹配结果
-/
def linked_714a6aeecc12_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "市人民政府" "规定" "按照" = some true))
theorem rule_714a6aeecc12_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_714a6aeecc12_19 a v r = true ↔ a = true ∧ v = true ∧ (r "市人民政府" "规定" "按照" = some true) := by
  simp [linked_714a6aeecc12_19]
example : linked_714a6aeecc12_19 true true (fun _ _ _ => some true) = true := by decide
example : linked_714a6aeecc12_19 true true (fun _ _ _ => some false) = false := by decide
example : linked_714a6aeecc12_19 true true (fun _ _ _ => none) = false := by decide
example : linked_714a6aeecc12_19 false true (fun _ _ _ => some true) = false := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十二条（节选）　符合国家标准、行业标准
两类标准或规定的适用分支
-/
def linked_714a6aeecc12_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true ∧ r "行业" "标准" "符合" = some true))
theorem rule_714a6aeecc12_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_714a6aeecc12_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true ∧ r "行业" "标准" "符合" = some true) := by
  simp [linked_714a6aeecc12_32]
example : linked_714a6aeecc12_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_714a6aeecc12_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_714a6aeecc12_32 true true (fun _ _ _ => none) = false := by decide
example : linked_714a6aeecc12_32 false true (fun _ _ _ => some true) = false := by decide
example : linked_714a6aeecc12_32 true true (fun s _ _ => if s == "国家" then some true else none) = false := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_1c2eccfbe339_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_1c2eccfbe339_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1c2eccfbe339_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_1c2eccfbe339_9]
example : linked_1c2eccfbe339_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_1c2eccfbe339_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_1c2eccfbe339_9 true true (fun _ _ _ => none) = false := by decide
example : linked_1c2eccfbe339_9 false true (fun _ _ _ => some true) = false := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十条（节选）　按照国家要求
本地事项的依据条件与匹配结果
-/
def linked_ea0d759128f0_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "要求" "按照" = some true))
theorem rule_ea0d759128f0_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ea0d759128f0_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "要求" "按照" = some true) := by
  simp [linked_ea0d759128f0_20]
example : linked_ea0d759128f0_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_ea0d759128f0_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_ea0d759128f0_20 true true (fun _ _ _ => none) = false := by decide
example : linked_ea0d759128f0_20 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
