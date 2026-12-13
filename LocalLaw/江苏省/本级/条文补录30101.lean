import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十一条（节选）　提请省人民代表大会常务委员会批准
明示程序对象和机关层级范围
-/
def participant_e2fabd448f96_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "提请对象" ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["省"])
theorem rule_e2fabd448f96_21 (a s : Bool) (r tier b : String) :
    participant_e2fabd448f96_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "提请对象" ∧ b = "人民代表大会常务委员会" ∧ tier ∈ ["省"] := by
  simp [participant_e2fabd448f96_21]
example : participant_e2fabd448f96_21 true true "提请对象" "省" "人民代表大会常务委员会" = true := by decide
example : participant_e2fabd448f96_21 true true "接收方" "省" "人民代表大会常务委员会" = false := by decide
example : participant_e2fabd448f96_21 true true "提请对象" "省" "其他主体" = false := by decide
example : participant_e2fabd448f96_21 false true "提请对象" "省" "人民代表大会常务委员会" = false := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十七条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_fc8eb89f6135_27 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_fc8eb89f6135_27 (a s : Bool) (r tier b : String) :
    participant_fc8eb89f6135_27 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_fc8eb89f6135_27]
example : participant_fc8eb89f6135_27 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_fc8eb89f6135_27 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_fc8eb89f6135_27 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_fc8eb89f6135_27 false true "接收方" "本级" "公安机关" = false := by decide

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十三条（节选）　由上级人民政府
明示程序对象和机关层级范围
-/
def participant_65d92ce3a959_33 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["上级"])
theorem rule_65d92ce3a959_33 (a s : Bool) (r tier b : String) :
    participant_65d92ce3a959_33 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["上级"] := by
  simp [participant_65d92ce3a959_33]
example : participant_65d92ce3a959_33 true true "办理方" "上级" "人民政府" = true := by decide
example : participant_65d92ce3a959_33 true true "接收方" "上级" "人民政府" = false := by decide
example : participant_65d92ce3a959_33 true true "办理方" "上级" "其他主体" = false := by decide
example : participant_65d92ce3a959_33 false true "办理方" "上级" "人民政府" = false := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十三条（节选）　向人民法院
明示程序对象和机关层级范围
-/
def participant_dd8c7fba045f_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_dd8c7fba045f_23 (a s : Bool) (r tier b : String) :
    participant_dd8c7fba045f_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_dd8c7fba045f_23]
example : participant_dd8c7fba045f_23 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_dd8c7fba045f_23 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_dd8c7fba045f_23 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_dd8c7fba045f_23 false true "接收方" "本级" "人民法院" = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第十九条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_e3534dd3b7ce_19 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_e3534dd3b7ce_19 (a s : Bool) (r tier b : String) :
    participant_e3534dd3b7ce_19 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e3534dd3b7ce_19]
example : participant_e3534dd3b7ce_19 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_e3534dd3b7ce_19 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_e3534dd3b7ce_19 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_e3534dd3b7ce_19 false true "接收方" "本级" "公安机关" = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第四十条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_e3534dd3b7ce_40 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_e3534dd3b7ce_40 (a s : Bool) (r tier b : String) :
    participant_e3534dd3b7ce_40 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e3534dd3b7ce_40]
example : participant_e3534dd3b7ce_40 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_e3534dd3b7ce_40 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_e3534dd3b7ce_40 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_e3534dd3b7ce_40 false true "接收方" "本级" "公安机关" = false := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十条（节选）　由自然资源主管部门
明示程序对象和机关层级范围
-/
def participant_b2882868ba6d_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "自然资源主管部门" ∧ True)
theorem rule_b2882868ba6d_30 (a s : Bool) (r tier b : String) :
    participant_b2882868ba6d_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "自然资源主管部门" ∧ True := by
  simp [participant_b2882868ba6d_30]
example : participant_b2882868ba6d_30 true true "办理方" "本级" "自然资源主管部门" = true := by decide
example : participant_b2882868ba6d_30 true true "接收方" "本级" "自然资源主管部门" = false := by decide
example : participant_b2882868ba6d_30 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_b2882868ba6d_30 false true "办理方" "本级" "自然资源主管部门" = false := by decide

end LocalLaw.Supplement
