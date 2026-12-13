import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十八条（节选）　向有关部门报告
明示程序对象和机关层级范围
-/
def participant_ee90328799ee_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_ee90328799ee_18 (a s : Bool) (r tier b : String) :
    participant_ee90328799ee_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_ee90328799ee_18]
example : participant_ee90328799ee_18 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_ee90328799ee_18 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_ee90328799ee_18 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ee90328799ee_18 false true "接收方" "本级" "有关部门" = false := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第二十五条（节选）　移送有关部门处理
明示程序对象和机关层级范围
-/
def participant_6a4c89ac941f_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "移送对象" ∧ body = "有关部门" ∧ True)
theorem rule_6a4c89ac941f_25 (a s : Bool) (r tier b : String) :
    participant_6a4c89ac941f_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "移送对象" ∧ b = "有关部门" ∧ True := by
  simp [participant_6a4c89ac941f_25]
example : participant_6a4c89ac941f_25 true true "移送对象" "本级" "有关部门" = true := by decide
example : participant_6a4c89ac941f_25 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_6a4c89ac941f_25 true true "移送对象" "本级" "其他主体" = false := by decide
example : participant_6a4c89ac941f_25 false true "移送对象" "本级" "有关部门" = false := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_846e66bfed8a_20 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_846e66bfed8a_20 (a s : Bool) (r tier b : String) :
    participant_846e66bfed8a_20 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_846e66bfed8a_20]
example : participant_846e66bfed8a_20 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_846e66bfed8a_20 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_846e66bfed8a_20 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_846e66bfed8a_20 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
