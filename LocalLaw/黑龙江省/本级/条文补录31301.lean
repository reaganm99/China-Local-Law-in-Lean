import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_4291c2ce2b84_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_4291c2ce2b84_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_4291c2ce2b84_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_4291c2ce2b84_9]
example : linked_4291c2ce2b84_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_4291c2ce2b84_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_4291c2ce2b84_9 true true (fun _ _ _ => none) = false := by decide
example : linked_4291c2ce2b84_9 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第一条（节选）　根据国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_3cb78e362f64_1 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_3cb78e362f64_1 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3cb78e362f64_1 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_3cb78e362f64_1]
example : linked_3cb78e362f64_1 true true (fun _ _ _ => some true) = true := by decide
example : linked_3cb78e362f64_1 true true (fun _ _ _ => some false) = false := by decide
example : linked_3cb78e362f64_1 true true (fun _ _ _ => none) = false := by decide
example : linked_3cb78e362f64_1 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第五条（节选）　执行国家规定
本地事项的依据条件与匹配结果
-/
def linked_32b7abce4e02_5 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "执行" = some true))
theorem rule_32b7abce4e02_5 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_32b7abce4e02_5 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "执行" = some true) := by
  simp [linked_32b7abce4e02_5]
example : linked_32b7abce4e02_5 true true (fun _ _ _ => some true) = true := by decide
example : linked_32b7abce4e02_5 true true (fun _ _ _ => some false) = false := by decide
example : linked_32b7abce4e02_5 true true (fun _ _ _ => none) = false := by decide
example : linked_32b7abce4e02_5 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十六条（节选）　按国家规范
本地事项的依据条件与匹配结果
-/
def linked_32b7abce4e02_26 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规范" "按照" = some true))
theorem rule_32b7abce4e02_26 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_32b7abce4e02_26 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规范" "按照" = some true) := by
  simp [linked_32b7abce4e02_26]
example : linked_32b7abce4e02_26 true true (fun _ _ _ => some true) = true := by decide
example : linked_32b7abce4e02_26 true true (fun _ _ _ => some false) = false := by decide
example : linked_32b7abce4e02_26 true true (fun _ _ _ => none) = false := by decide
example : linked_32b7abce4e02_26 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十三条（节选）　按国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_32b7abce4e02_43 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_32b7abce4e02_43 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_32b7abce4e02_43 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_32b7abce4e02_43]
example : linked_32b7abce4e02_43 true true (fun _ _ _ => some true) = true := by decide
example : linked_32b7abce4e02_43 true true (fun _ _ _ => some false) = false := by decide
example : linked_32b7abce4e02_43 true true (fun _ _ _ => none) = false := by decide
example : linked_32b7abce4e02_43 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_67b1e7f64844_7 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_67b1e7f64844_7 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_67b1e7f64844_7 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_67b1e7f64844_7]
example : linked_67b1e7f64844_7 true true (fun _ _ _ => some true) = true := by decide
example : linked_67b1e7f64844_7 true true (fun _ _ _ => some false) = false := by decide
example : linked_67b1e7f64844_7 true true (fun _ _ _ => none) = false := by decide
example : linked_67b1e7f64844_7 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_e6885318f8d5_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e6885318f8d5_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e6885318f8d5_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e6885318f8d5_18]
example : linked_e6885318f8d5_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_e6885318f8d5_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_e6885318f8d5_18 true true (fun _ _ _ => none) = false := by decide
example : linked_e6885318f8d5_18 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b3b514684164_40 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b3b514684164_40 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b3b514684164_40 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b3b514684164_40]
example : linked_b3b514684164_40 true true (fun _ _ _ => some true) = true := by decide
example : linked_b3b514684164_40 true true (fun _ _ _ => some false) = false := by decide
example : linked_b3b514684164_40 true true (fun _ _ _ => none) = false := by decide
example : linked_b3b514684164_40 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第五十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_f2c9fc2b78f2_50 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_f2c9fc2b78f2_50 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f2c9fc2b78f2_50 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_f2c9fc2b78f2_50]
example : linked_f2c9fc2b78f2_50 true true (fun _ _ _ => some true) = true := by decide
example : linked_f2c9fc2b78f2_50 true true (fun _ _ _ => some false) = false := by decide
example : linked_f2c9fc2b78f2_50 true true (fun _ _ _ => none) = false := by decide
example : linked_f2c9fc2b78f2_50 false true (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_12453068b92d_31 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_12453068b92d_31 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_12453068b92d_31 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_12453068b92d_31]
example : linked_12453068b92d_31 true true (fun _ _ _ => some true) = true := by decide
example : linked_12453068b92d_31 true true (fun _ _ _ => some false) = false := by decide
example : linked_12453068b92d_31 true true (fun _ _ _ => none) = false := by decide
example : linked_12453068b92d_31 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
