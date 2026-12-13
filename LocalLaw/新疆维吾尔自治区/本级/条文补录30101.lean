import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三十三条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_8cdc854803cc_33 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_8cdc854803cc_33 (a s : Bool) (r tier b : String) :
    participant_8cdc854803cc_33 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_8cdc854803cc_33]
example : participant_8cdc854803cc_33 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_8cdc854803cc_33 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_8cdc854803cc_33 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_8cdc854803cc_33 false true "办理方" "本级" "公安机关" = false := by decide

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_5d7268523e8a_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5d7268523e8a_30 (a s : Bool) (r tier b : String) :
    participant_5d7268523e8a_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_5d7268523e8a_30]
example : participant_5d7268523e8a_30 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_5d7268523e8a_30 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_5d7268523e8a_30 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_5d7268523e8a_30 false true "办理方" "县级" "人民政府" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第十三条（节选）　由当地人民政府
明示程序对象和机关层级范围
-/
def participant_eca7fd3c7a87_13 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["当地"])
theorem rule_eca7fd3c7a87_13 (a s : Bool) (r tier b : String) :
    participant_eca7fd3c7a87_13 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["当地"] := by
  simp [participant_eca7fd3c7a87_13]
example : participant_eca7fd3c7a87_13 true true "办理方" "当地" "人民政府" = true := by decide
example : participant_eca7fd3c7a87_13 true true "接收方" "当地" "人民政府" = false := by decide
example : participant_eca7fd3c7a87_13 true true "办理方" "当地" "其他主体" = false := by decide
example : participant_eca7fd3c7a87_13 false true "办理方" "当地" "人民政府" = false := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十五条（节选）　移送公安机关
明示程序对象和机关层级范围
-/
def participant_a2e0db76f97d_65 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "移送对象" ∧ body = "公安机关" ∧ True)
theorem rule_a2e0db76f97d_65 (a s : Bool) (r tier b : String) :
    participant_a2e0db76f97d_65 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "移送对象" ∧ b = "公安机关" ∧ True := by
  simp [participant_a2e0db76f97d_65]
example : participant_a2e0db76f97d_65 true true "移送对象" "本级" "公安机关" = true := by decide
example : participant_a2e0db76f97d_65 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_a2e0db76f97d_65 true true "移送对象" "本级" "其他主体" = false := by decide
example : participant_a2e0db76f97d_65 false true "移送对象" "本级" "公安机关" = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十五条（节选）　会同有关部门确定
明示程序对象和机关层级范围
-/
def participant_ff72401dd178_45 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_ff72401dd178_45 (a s : Bool) (r tier b : String) :
    participant_ff72401dd178_45 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_ff72401dd178_45]
example : participant_ff72401dd178_45 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_ff72401dd178_45 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_ff72401dd178_45 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_ff72401dd178_45 false true "共同办理方" "本级" "有关部门" = false := by decide

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十四条（节选）　向当地公安机关报告
明示程序对象和机关层级范围
-/
def participant_da3c012ad40b_34 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ tier ∈ ["当地"])
theorem rule_da3c012ad40b_34 (a s : Bool) (r tier b : String) :
    participant_da3c012ad40b_34 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ tier ∈ ["当地"] := by
  simp [participant_da3c012ad40b_34]
example : participant_da3c012ad40b_34 true true "接收方" "当地" "公安机关" = true := by decide
example : participant_da3c012ad40b_34 true true "办理方" "当地" "公安机关" = false := by decide
example : participant_da3c012ad40b_34 true true "接收方" "当地" "其他主体" = false := by decide
example : participant_da3c012ad40b_34 false true "接收方" "当地" "公安机关" = false := by decide

end LocalLaw.Supplement
