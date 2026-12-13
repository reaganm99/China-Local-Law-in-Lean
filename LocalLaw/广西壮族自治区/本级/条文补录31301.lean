import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十六条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_3e6731c08208_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_3e6731c08208_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3e6731c08208_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_3e6731c08208_16]
example : linked_3e6731c08208_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_3e6731c08208_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_3e6731c08208_16 true true (fun _ _ _ => none) = false := by decide
example : linked_3e6731c08208_16 false true (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十四条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_7bc53df7de51_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_7bc53df7de51_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7bc53df7de51_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_7bc53df7de51_14]
example : linked_7bc53df7de51_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_7bc53df7de51_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_7bc53df7de51_14 true true (fun _ _ _ => none) = false := by decide
example : linked_7bc53df7de51_14 false true (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十六条（节选）　不符合国家规定
明示不符合或违反情形的依据核验
-/
def linked_7bc53df7de51_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some false))
theorem rule_7bc53df7de51_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7bc53df7de51_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some false) := by
  simp [linked_7bc53df7de51_16]
example : linked_7bc53df7de51_16 true true (fun _ _ _ => some false) = true := by decide
example : linked_7bc53df7de51_16 true true (fun _ _ _ => some true) = false := by decide
example : linked_7bc53df7de51_16 true true (fun _ _ _ => none) = false := by decide
example : linked_7bc53df7de51_16 false true (fun _ _ _ => some false) = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十六条（节选）　按照国家要求
本地事项的依据条件与匹配结果
-/
def linked_fc4f32a08667_36 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "要求" "按照" = some true))
theorem rule_fc4f32a08667_36 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_fc4f32a08667_36 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "要求" "按照" = some true) := by
  simp [linked_fc4f32a08667_36]
example : linked_fc4f32a08667_36 true true (fun _ _ _ => some true) = true := by decide
example : linked_fc4f32a08667_36 true true (fun _ _ _ => some false) = false := by decide
example : linked_fc4f32a08667_36 true true (fun _ _ _ => none) = false := by decide
example : linked_fc4f32a08667_36 false true (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_bb4dc76cee02_7 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_bb4dc76cee02_7 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_bb4dc76cee02_7 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_bb4dc76cee02_7]
example : linked_bb4dc76cee02_7 true true (fun _ _ _ => some true) = true := by decide
example : linked_bb4dc76cee02_7 true true (fun _ _ _ => some false) = false := by decide
example : linked_bb4dc76cee02_7 true true (fun _ _ _ => none) = false := by decide
example : linked_bb4dc76cee02_7 false true (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十九条（节选）　依照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_2defe9659d0d_59 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_2defe9659d0d_59 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_2defe9659d0d_59 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_2defe9659d0d_59]
example : linked_2defe9659d0d_59 true true (fun _ _ _ => some true) = true := by decide
example : linked_2defe9659d0d_59 true true (fun _ _ _ => some false) = false := by decide
example : linked_2defe9659d0d_59 true true (fun _ _ _ => none) = false := by decide
example : linked_2defe9659d0d_59 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
