import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十七条（节选）　会同本级人民政府有关部门依法
明示程序对象和机关层级范围
-/
def participant_560d0390d2af_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "人民政府有关部门" ∧ tier ∈ ["本级"])
theorem rule_560d0390d2af_17 (a s : Bool) (r tier b : String) :
    participant_560d0390d2af_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "人民政府有关部门" ∧ tier ∈ ["本级"] := by
  simp [participant_560d0390d2af_17]
example : participant_560d0390d2af_17 true true "共同办理方" "本级" "人民政府有关部门" = true := by decide
example : participant_560d0390d2af_17 true true "接收方" "本级" "人民政府有关部门" = false := by decide
example : participant_560d0390d2af_17 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_560d0390d2af_17 false true "共同办理方" "本级" "人民政府有关部门" = false := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十九条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_a9b8c7ab3dbf_39 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_a9b8c7ab3dbf_39 (a s : Bool) (r tier b : String) :
    participant_a9b8c7ab3dbf_39 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_a9b8c7ab3dbf_39]
example : participant_a9b8c7ab3dbf_39 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_a9b8c7ab3dbf_39 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_a9b8c7ab3dbf_39 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_a9b8c7ab3dbf_39 false true "办理方" "本级" "公安机关" = false := by decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十一条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_3bca8d2c5830_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_3bca8d2c5830_21 (a s : Bool) (r tier b : String) :
    participant_3bca8d2c5830_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_3bca8d2c5830_21]
example : participant_3bca8d2c5830_21 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_3bca8d2c5830_21 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_3bca8d2c5830_21 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_3bca8d2c5830_21 false true "接收方" "本级" "人民法院" = false := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十六条（节选）　会同有关部门组织
明示程序对象和机关层级范围
-/
def participant_e5c89c2fbe26_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_e5c89c2fbe26_16 (a s : Bool) (r tier b : String) :
    participant_e5c89c2fbe26_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_e5c89c2fbe26_16]
example : participant_e5c89c2fbe26_16 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_e5c89c2fbe26_16 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_e5c89c2fbe26_16 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_e5c89c2fbe26_16 false true "共同办理方" "本级" "有关部门" = false := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十一条（节选）　会同水行政主管部门批准
明示程序对象和机关层级范围
-/
def participant_286b61528f3a_31 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "水行政主管部门" ∧ True)
theorem rule_286b61528f3a_31 (a s : Bool) (r tier b : String) :
    participant_286b61528f3a_31 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "水行政主管部门" ∧ True := by
  simp [participant_286b61528f3a_31]
example : participant_286b61528f3a_31 true true "共同办理方" "本级" "水行政主管部门" = true := by decide
example : participant_286b61528f3a_31 true true "接收方" "本级" "水行政主管部门" = false := by decide
example : participant_286b61528f3a_31 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_286b61528f3a_31 false true "共同办理方" "本级" "水行政主管部门" = false := by decide

end LocalLaw.Supplement
