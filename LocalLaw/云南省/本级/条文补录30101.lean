import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第三条（节选）　由省人民政府
明示程序对象和机关层级范围
-/
def participant_66a9e790836c_3 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_66a9e790836c_3 (a s : Bool) (r tier b : String) :
    participant_66a9e790836c_3 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_66a9e790836c_3]
example : participant_66a9e790836c_3 true true "办理方" "省" "人民政府" = true := by decide
example : participant_66a9e790836c_3 true true "接收方" "省" "人民政府" = false := by decide
example : participant_66a9e790836c_3 true true "办理方" "省" "其他主体" = false := by decide
example : participant_66a9e790836c_3 false true "办理方" "省" "人民政府" = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十六条（节选）　向有关部门报告
明示程序对象和机关层级范围
-/
def participant_401aef5601ea_26 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_401aef5601ea_26 (a s : Bool) (r tier b : String) :
    participant_401aef5601ea_26 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_401aef5601ea_26]
example : participant_401aef5601ea_26 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_401aef5601ea_26 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_401aef5601ea_26 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_401aef5601ea_26 false true "接收方" "本级" "有关部门" = false := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十六条（节选）　向公安机关备案
明示程序对象和机关层级范围
-/
def participant_0b7bf317dc4a_46 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_0b7bf317dc4a_46 (a s : Bool) (r tier b : String) :
    participant_0b7bf317dc4a_46 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_0b7bf317dc4a_46]
example : participant_0b7bf317dc4a_46 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_0b7bf317dc4a_46 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_0b7bf317dc4a_46 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0b7bf317dc4a_46 false true "接收方" "本级" "公安机关" = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十二条（节选）　会同有关部门组织
明示程序对象和机关层级范围
-/
def participant_e18947a3f914_32 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_e18947a3f914_32 (a s : Bool) (r tier b : String) :
    participant_e18947a3f914_32 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_e18947a3f914_32]
example : participant_e18947a3f914_32 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_e18947a3f914_32 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_e18947a3f914_32 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_e18947a3f914_32 false true "共同办理方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
