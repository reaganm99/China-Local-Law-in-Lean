import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_88c8522c2377_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_88c8522c2377_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_88c8522c2377_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_88c8522c2377_18]
example : linked_88c8522c2377_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_88c8522c2377_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_88c8522c2377_18 true true (fun _ _ _ => none) = false := by decide
example : linked_88c8522c2377_18 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十三条（节选）　不符合国家安全要求
明示不符合或违反情形的依据核验
-/
def linked_5dacc0773899_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "安全要求" "符合" = some false))
theorem rule_5dacc0773899_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5dacc0773899_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "安全要求" "符合" = some false) := by
  simp [linked_5dacc0773899_13]
example : linked_5dacc0773899_13 true true (fun _ _ _ => some false) = true := by decide
example : linked_5dacc0773899_13 true true (fun _ _ _ => some true) = false := by decide
example : linked_5dacc0773899_13 true true (fun _ _ _ => none) = false := by decide
example : linked_5dacc0773899_13 false true (fun _ _ _ => some false) = false := by decide

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十五条（节选）　依照国家规定
本地事项的依据条件与匹配结果
-/
def linked_0a94fb1f6351_35 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_0a94fb1f6351_35 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0a94fb1f6351_35 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_0a94fb1f6351_35]
example : linked_0a94fb1f6351_35 true true (fun _ _ _ => some true) = true := by decide
example : linked_0a94fb1f6351_35 true true (fun _ _ _ => some false) = false := by decide
example : linked_0a94fb1f6351_35 true true (fun _ _ _ => none) = false := by decide
example : linked_0a94fb1f6351_35 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十一条（节选）　遵守国家规定
本地事项的依据条件与匹配结果
-/
def linked_7cfaf9c5b680_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "遵守" = some true))
theorem rule_7cfaf9c5b680_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7cfaf9c5b680_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "遵守" = some true) := by
  simp [linked_7cfaf9c5b680_11]
example : linked_7cfaf9c5b680_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_7cfaf9c5b680_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_7cfaf9c5b680_11 true true (fun _ _ _ => none) = false := by decide
example : linked_7cfaf9c5b680_11 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第二十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_4f52c375c26f_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_4f52c375c26f_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_4f52c375c26f_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_4f52c375c26f_20]
example : linked_4f52c375c26f_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_4f52c375c26f_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_4f52c375c26f_20 true true (fun _ _ _ => none) = false := by decide
example : linked_4f52c375c26f_20 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十九条（节选）　按照本省有关规定
本地事项的依据条件与匹配结果
-/
def linked_7c426a115fcb_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "本省" "规定" "按照" = some true))
theorem rule_7c426a115fcb_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7c426a115fcb_19 a v r = true ↔ a = true ∧ v = true ∧ (r "本省" "规定" "按照" = some true) := by
  simp [linked_7c426a115fcb_19]
example : linked_7c426a115fcb_19 true true (fun _ _ _ => some true) = true := by decide
example : linked_7c426a115fcb_19 true true (fun _ _ _ => some false) = false := by decide
example : linked_7c426a115fcb_19 true true (fun _ _ _ => none) = false := by decide
example : linked_7c426a115fcb_19 false true (fun _ _ _ => some true) = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十四条（节选）　遵守国家规定
本地事项的依据条件与匹配结果
-/
def linked_f4d2cdaac189_44 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "遵守" = some true))
theorem rule_f4d2cdaac189_44 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f4d2cdaac189_44 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "遵守" = some true) := by
  simp [linked_f4d2cdaac189_44]
example : linked_f4d2cdaac189_44 true true (fun _ _ _ => some true) = true := by decide
example : linked_f4d2cdaac189_44 true true (fun _ _ _ => some false) = false := by decide
example : linked_f4d2cdaac189_44 true true (fun _ _ _ => none) = false := by decide
example : linked_f4d2cdaac189_44 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
