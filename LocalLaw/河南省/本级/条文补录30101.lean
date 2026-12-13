import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第六条（节选）　由所在地人民政府
明示程序对象和机关层级范围
-/
def participant_3cac3d42e318_6 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["所在地"])
theorem rule_3cac3d42e318_6 (a s : Bool) (r tier b : String) :
    participant_3cac3d42e318_6 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["所在地"] := by
  simp [participant_3cac3d42e318_6]
example : participant_3cac3d42e318_6 true true "办理方" "所在地" "人民政府" = true := by decide
example : participant_3cac3d42e318_6 true true "接收方" "所在地" "人民政府" = false := by decide
example : participant_3cac3d42e318_6 true true "办理方" "所在地" "其他主体" = false := by decide
example : participant_3cac3d42e318_6 false true "办理方" "所在地" "人民政府" = false := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二十三条（节选）　向人民法院提起诉讼
明示程序对象和机关层级范围
-/
def participant_2ff30bc3e53e_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_2ff30bc3e53e_23 (a s : Bool) (r tier b : String) :
    participant_2ff30bc3e53e_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_2ff30bc3e53e_23]
example : participant_2ff30bc3e53e_23 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_2ff30bc3e53e_23 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_2ff30bc3e53e_23 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_2ff30bc3e53e_23 false true "接收方" "本级" "人民法院" = false := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十六条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_e509b97f3bfb_36 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_e509b97f3bfb_36 (a s : Bool) (r tier b : String) :
    participant_e509b97f3bfb_36 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e509b97f3bfb_36]
example : participant_e509b97f3bfb_36 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_e509b97f3bfb_36 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_e509b97f3bfb_36 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_e509b97f3bfb_36 false true "办理方" "本级" "公安机关" = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十条（节选）　由省人民政府
明示程序对象和机关层级范围
-/
def participant_1dfc8830a085_10 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_1dfc8830a085_10 (a s : Bool) (r tier b : String) :
    participant_1dfc8830a085_10 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_1dfc8830a085_10]
example : participant_1dfc8830a085_10 true true "办理方" "省" "人民政府" = true := by decide
example : participant_1dfc8830a085_10 true true "接收方" "省" "人民政府" = false := by decide
example : participant_1dfc8830a085_10 true true "办理方" "省" "其他主体" = false := by decide
example : participant_1dfc8830a085_10 false true "办理方" "省" "人民政府" = false := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十条（节选）　向公安机关申请
明示程序对象和机关层级范围
-/
def participant_c61207ddad50_40 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_c61207ddad50_40 (a s : Bool) (r tier b : String) :
    participant_c61207ddad50_40 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_c61207ddad50_40]
example : participant_c61207ddad50_40 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_c61207ddad50_40 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_c61207ddad50_40 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_c61207ddad50_40 false true "接收方" "本级" "公安机关" = false := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十六条（节选）　向有关部门备案
明示程序对象和机关层级范围
-/
def participant_beedab703199_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_beedab703199_16 (a s : Bool) (r tier b : String) :
    participant_beedab703199_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_beedab703199_16]
example : participant_beedab703199_16 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_beedab703199_16 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_beedab703199_16 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_beedab703199_16 false true "接收方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
