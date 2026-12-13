import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十七条（节选）　依照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_9375f55d4569_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_9375f55d4569_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9375f55d4569_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_9375f55d4569_27]
example : linked_9375f55d4569_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_9375f55d4569_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_9375f55d4569_27 true true (fun _ _ _ => none) = false := by decide
example : linked_9375f55d4569_27 false true (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第九条（节选）　根据国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_51376753f2ce_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_51376753f2ce_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_51376753f2ce_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_51376753f2ce_9]
example : linked_51376753f2ce_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_51376753f2ce_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_51376753f2ce_9 true true (fun _ _ _ => none) = false := by decide
example : linked_51376753f2ce_9 false true (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十一条（节选）　遵守国家规定
本地事项的依据条件与匹配结果
-/
def linked_464f23542bda_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "遵守" = some true))
theorem rule_464f23542bda_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_464f23542bda_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "遵守" = some true) := by
  simp [linked_464f23542bda_11]
example : linked_464f23542bda_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_464f23542bda_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_464f23542bda_11 true true (fun _ _ _ => none) = false := by decide
example : linked_464f23542bda_11 false true (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第五条（节选）　按照国家标准
本地事项的依据条件与匹配结果
-/
def linked_2128ffcf33db_5 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "按照" = some true))
theorem rule_2128ffcf33db_5 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_2128ffcf33db_5 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "按照" = some true) := by
  simp [linked_2128ffcf33db_5]
example : linked_2128ffcf33db_5 true true (fun _ _ _ => some true) = true := by decide
example : linked_2128ffcf33db_5 true true (fun _ _ _ => some false) = false := by decide
example : linked_2128ffcf33db_5 true true (fun _ _ _ => none) = false := by decide
example : linked_2128ffcf33db_5 false true (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_2128ffcf33db_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_2128ffcf33db_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_2128ffcf33db_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_2128ffcf33db_14]
example : linked_2128ffcf33db_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_2128ffcf33db_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_2128ffcf33db_14 true true (fun _ _ _ => none) = false := by decide
example : linked_2128ffcf33db_14 false true (fun _ _ _ => some true) = false := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十六条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_85d358200c7f_36 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_85d358200c7f_36 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_85d358200c7f_36 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_85d358200c7f_36]
example : linked_85d358200c7f_36 true true (fun _ _ _ => some true) = true := by decide
example : linked_85d358200c7f_36 true true (fun _ _ _ => some false) = false := by decide
example : linked_85d358200c7f_36 true true (fun _ _ _ => none) = false := by decide
example : linked_85d358200c7f_36 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
