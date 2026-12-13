import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_25fcea670052_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_25fcea670052_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_25fcea670052_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_25fcea670052_27]
example : linked_25fcea670052_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_25fcea670052_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_25fcea670052_27 true true (fun _ _ _ => none) = false := by decide
example : linked_25fcea670052_27 false true (fun _ _ _ => some true) = false := by decide

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第三条（节选）　按照国家有关要求
本地事项的依据条件与匹配结果
-/
def linked_5b730631ccdc_3 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "要求" "按照" = some true))
theorem rule_5b730631ccdc_3 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5b730631ccdc_3 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "要求" "按照" = some true) := by
  simp [linked_5b730631ccdc_3]
example : linked_5b730631ccdc_3 true true (fun _ _ _ => some true) = true := by decide
example : linked_5b730631ccdc_3 true true (fun _ _ _ => some false) = false := by decide
example : linked_5b730631ccdc_3 true true (fun _ _ _ => none) = false := by decide
example : linked_5b730631ccdc_3 false true (fun _ _ _ => some true) = false := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第十八条（节选）　符合国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_edb23f184acc_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_edb23f184acc_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_edb23f184acc_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_edb23f184acc_18]
example : linked_edb23f184acc_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_edb23f184acc_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_edb23f184acc_18 true true (fun _ _ _ => none) = false := by decide
example : linked_edb23f184acc_18 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
