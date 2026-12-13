import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十五条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_0ee12b4ac75d_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_0ee12b4ac75d_25 (a s : Bool) (r tier b : String) :
    participant_0ee12b4ac75d_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_0ee12b4ac75d_25]
example : participant_0ee12b4ac75d_25 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_0ee12b4ac75d_25 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_0ee12b4ac75d_25 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_0ee12b4ac75d_25 false true "办理方" "本级" "公安机关" = false := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十六条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_056e36bc6b07_26 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_056e36bc6b07_26 (a s : Bool) (r tier b : String) :
    participant_056e36bc6b07_26 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_056e36bc6b07_26]
example : participant_056e36bc6b07_26 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_056e36bc6b07_26 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_056e36bc6b07_26 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_056e36bc6b07_26 false true "接收方" "本级" "人民法院" = false := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三十三条（节选）　会同乡镇人民政府责令
明示程序对象和机关层级范围
-/
def participant_8d42223c7d3d_33 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "人民政府" ∧ tier ∈ ["乡", "镇"])
theorem rule_8d42223c7d3d_33 (a s : Bool) (r tier b : String) :
    participant_8d42223c7d3d_33 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "人民政府" ∧ tier ∈ ["乡", "镇"] := by
  simp [participant_8d42223c7d3d_33]
example : participant_8d42223c7d3d_33 true true "共同办理方" "乡" "人民政府" = true := by decide
example : participant_8d42223c7d3d_33 true true "接收方" "乡" "人民政府" = false := by decide
example : participant_8d42223c7d3d_33 true true "共同办理方" "乡" "其他主体" = false := by decide
example : participant_8d42223c7d3d_33 false true "共同办理方" "乡" "人民政府" = false := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十九条（节选）　向有关部门报告
明示程序对象和机关层级范围
-/
def participant_715ec9a2c2e1_19 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_715ec9a2c2e1_19 (a s : Bool) (r tier b : String) :
    participant_715ec9a2c2e1_19 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_715ec9a2c2e1_19]
example : participant_715ec9a2c2e1_19 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_715ec9a2c2e1_19 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_715ec9a2c2e1_19 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_715ec9a2c2e1_19 false true "接收方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
