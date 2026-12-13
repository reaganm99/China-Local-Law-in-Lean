import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十三条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_a3e27370ee86_33 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_a3e27370ee86_33 (a s : Bool) (r tier b : String) :
    participant_a3e27370ee86_33 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_a3e27370ee86_33]
example : participant_a3e27370ee86_33 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_a3e27370ee86_33 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_a3e27370ee86_33 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_a3e27370ee86_33 false true "接收方" "本级" "人民法院" = false := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十六条（节选）　报市生态环境主管部门批准
明示程序对象和机关层级范围
-/
def participant_35b3ceb95a12_66 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "生态环境主管部门" ∧ tier ∈ ["市"])
theorem rule_35b3ceb95a12_66 (a s : Bool) (r tier b : String) :
    participant_35b3ceb95a12_66 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "生态环境主管部门" ∧ tier ∈ ["市"] := by
  simp [participant_35b3ceb95a12_66]
example : participant_35b3ceb95a12_66 true true "呈报对象" "市" "生态环境主管部门" = true := by decide
example : participant_35b3ceb95a12_66 true true "接收方" "市" "生态环境主管部门" = false := by decide
example : participant_35b3ceb95a12_66 true true "呈报对象" "市" "其他主体" = false := by decide
example : participant_35b3ceb95a12_66 false true "呈报对象" "市" "生态环境主管部门" = false := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第四十一条（节选）　由市人民政府
明示程序对象和机关层级范围
-/
def participant_c7cd60342733_41 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["市"])
theorem rule_c7cd60342733_41 (a s : Bool) (r tier b : String) :
    participant_c7cd60342733_41 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["市"] := by
  simp [participant_c7cd60342733_41]
example : participant_c7cd60342733_41 true true "办理方" "市" "人民政府" = true := by decide
example : participant_c7cd60342733_41 true true "接收方" "市" "人民政府" = false := by decide
example : participant_c7cd60342733_41 true true "办理方" "市" "其他主体" = false := by decide
example : participant_c7cd60342733_41 false true "办理方" "市" "人民政府" = false := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第四十六条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_ffbbccced29c_46 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_ffbbccced29c_46 (a s : Bool) (r tier b : String) :
    participant_ffbbccced29c_46 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ffbbccced29c_46]
example : participant_ffbbccced29c_46 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_ffbbccced29c_46 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_ffbbccced29c_46 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_ffbbccced29c_46 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
