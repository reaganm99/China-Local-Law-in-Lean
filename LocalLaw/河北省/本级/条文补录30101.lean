import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十五条（节选）　由县级以上人民政府公安机关
明示程序对象和机关层级范围
-/
def participant_b4cb86695b0f_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b4cb86695b0f_15 (a s : Bool) (r tier b : String) :
    participant_b4cb86695b0f_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_b4cb86695b0f_15]
example : participant_b4cb86695b0f_15 true true "办理方" "县级" "人民政府公安机关" = true := by decide
example : participant_b4cb86695b0f_15 true true "接收方" "县级" "人民政府公安机关" = false := by decide
example : participant_b4cb86695b0f_15 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_b4cb86695b0f_15 false true "办理方" "县级" "人民政府公安机关" = false := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十四条（节选）　报送省人民政府水行政主管部门
明示程序对象和机关层级范围
-/
def participant_2d3df403292f_24 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报送对象" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["省"])
theorem rule_2d3df403292f_24 (a s : Bool) (r tier b : String) :
    participant_2d3df403292f_24 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报送对象" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["省"] := by
  simp [participant_2d3df403292f_24]
example : participant_2d3df403292f_24 true true "报送对象" "省" "人民政府水行政主管部门" = true := by decide
example : participant_2d3df403292f_24 true true "接收方" "省" "人民政府水行政主管部门" = false := by decide
example : participant_2d3df403292f_24 true true "报送对象" "省" "其他主体" = false := by decide
example : participant_2d3df403292f_24 false true "报送对象" "省" "人民政府水行政主管部门" = false := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十一条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_5afa12e380ba_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_5afa12e380ba_21 (a s : Bool) (r tier b : String) :
    participant_5afa12e380ba_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_5afa12e380ba_21]
example : participant_5afa12e380ba_21 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_5afa12e380ba_21 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_5afa12e380ba_21 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_5afa12e380ba_21 false true "接收方" "本级" "人民法院" = false := by decide

end LocalLaw.Supplement
