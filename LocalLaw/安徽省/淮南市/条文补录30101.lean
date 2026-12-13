import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十八条（节选）　由市公安机关
明示程序对象和机关层级范围
-/
def participant_78121957ff9c_38 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ tier ∈ ["市"])
theorem rule_78121957ff9c_38 (a s : Bool) (r tier b : String) :
    participant_78121957ff9c_38 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ tier ∈ ["市"] := by
  simp [participant_78121957ff9c_38]
example : participant_78121957ff9c_38 true true "办理方" "市" "公安机关" = true := by decide
example : participant_78121957ff9c_38 true true "接收方" "市" "公安机关" = false := by decide
example : participant_78121957ff9c_38 true true "办理方" "市" "其他主体" = false := by decide
example : participant_78121957ff9c_38 false true "办理方" "市" "公安机关" = false := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五十九条（节选）　由市人民政府
明示程序对象和机关层级范围
-/
def participant_1310f342a142_59 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["市"])
theorem rule_1310f342a142_59 (a s : Bool) (r tier b : String) :
    participant_1310f342a142_59 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["市"] := by
  simp [participant_1310f342a142_59]
example : participant_1310f342a142_59 true true "办理方" "市" "人民政府" = true := by decide
example : participant_1310f342a142_59 true true "接收方" "市" "人民政府" = false := by decide
example : participant_1310f342a142_59 true true "办理方" "市" "其他主体" = false := by decide
example : participant_1310f342a142_59 false true "办理方" "市" "人民政府" = false := by decide

end LocalLaw.Supplement
