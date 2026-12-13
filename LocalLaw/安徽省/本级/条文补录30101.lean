import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第二条（节选）　提请省人大常委会
明示程序对象和机关层级范围
-/
def participant_696ac2433f5d_2 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "提请对象" ∧ body = "人大常委会" ∧ tier ∈ ["省"])
theorem rule_696ac2433f5d_2 (a s : Bool) (r tier b : String) :
    participant_696ac2433f5d_2 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "提请对象" ∧ b = "人大常委会" ∧ tier ∈ ["省"] := by
  simp [participant_696ac2433f5d_2]
example : participant_696ac2433f5d_2 true true "提请对象" "省" "人大常委会" = true := by decide
example : participant_696ac2433f5d_2 true true "接收方" "省" "人大常委会" = false := by decide
example : participant_696ac2433f5d_2 true true "提请对象" "省" "其他主体" = false := by decide
example : participant_696ac2433f5d_2 false true "提请对象" "省" "人大常委会" = false := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十五条（节选）　向省人大常委会反映
明示程序对象和机关层级范围
-/
def participant_696ac2433f5d_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人大常委会" ∧ tier ∈ ["省"])
theorem rule_696ac2433f5d_15 (a s : Bool) (r tier b : String) :
    participant_696ac2433f5d_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人大常委会" ∧ tier ∈ ["省"] := by
  simp [participant_696ac2433f5d_15]
example : participant_696ac2433f5d_15 true true "接收方" "省" "人大常委会" = true := by decide
example : participant_696ac2433f5d_15 true true "办理方" "省" "人大常委会" = false := by decide
example : participant_696ac2433f5d_15 true true "接收方" "省" "其他主体" = false := by decide
example : participant_696ac2433f5d_15 false true "接收方" "省" "人大常委会" = false := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四十五条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_4c8391f57392_45 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_4c8391f57392_45 (a s : Bool) (r tier b : String) :
    participant_4c8391f57392_45 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_4c8391f57392_45]
example : participant_4c8391f57392_45 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_4c8391f57392_45 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_4c8391f57392_45 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_4c8391f57392_45 false true "办理方" "本级" "公安机关" = false := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十七条（节选）　向人民法院提起诉讼
明示程序对象和机关层级范围
-/
def participant_d3fa09ece13e_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_d3fa09ece13e_17 (a s : Bool) (r tier b : String) :
    participant_d3fa09ece13e_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_d3fa09ece13e_17]
example : participant_d3fa09ece13e_17 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_d3fa09ece13e_17 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_d3fa09ece13e_17 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_d3fa09ece13e_17 false true "接收方" "本级" "人民法院" = false := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十二条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_d3fa09ece13e_22 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_d3fa09ece13e_22 (a s : Bool) (r tier b : String) :
    participant_d3fa09ece13e_22 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_d3fa09ece13e_22]
example : participant_d3fa09ece13e_22 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_d3fa09ece13e_22 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_d3fa09ece13e_22 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_d3fa09ece13e_22 false true "办理方" "本级" "公安机关" = false := by decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_d947b7882b46_3 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d947b7882b46_3 (a s : Bool) (r tier b : String) :
    participant_d947b7882b46_3 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_d947b7882b46_3]
example : participant_d947b7882b46_3 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_d947b7882b46_3 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_d947b7882b46_3 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_d947b7882b46_3 false true "办理方" "县级" "人民政府" = false := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十六条（节选）　报同级人民政府批准
明示程序对象和机关层级范围
-/
def participant_ef072dd92fd9_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["同级"])
theorem rule_ef072dd92fd9_16 (a s : Bool) (r tier b : String) :
    participant_ef072dd92fd9_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["同级"] := by
  simp [participant_ef072dd92fd9_16]
example : participant_ef072dd92fd9_16 true true "呈报对象" "同级" "人民政府" = true := by decide
example : participant_ef072dd92fd9_16 true true "接收方" "同级" "人民政府" = false := by decide
example : participant_ef072dd92fd9_16 true true "呈报对象" "同级" "其他主体" = false := by decide
example : participant_ef072dd92fd9_16 false true "呈报对象" "同级" "人民政府" = false := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十五条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_5438c35b5889_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_5438c35b5889_25 (a s : Bool) (r tier b : String) :
    participant_5438c35b5889_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_5438c35b5889_25]
example : participant_5438c35b5889_25 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_5438c35b5889_25 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_5438c35b5889_25 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_5438c35b5889_25 false true "接收方" "本级" "公安机关" = false := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十六条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_5438c35b5889_26 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_5438c35b5889_26 (a s : Bool) (r tier b : String) :
    participant_5438c35b5889_26 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_5438c35b5889_26]
example : participant_5438c35b5889_26 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_5438c35b5889_26 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_5438c35b5889_26 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_5438c35b5889_26 false true "接收方" "本级" "公安机关" = false := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第二十四条（节选）　由省人民政府财政部门
明示程序对象和机关层级范围
-/
def participant_03ed492b3fcc_24 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府财政部门" ∧ tier ∈ ["省"])
theorem rule_03ed492b3fcc_24 (a s : Bool) (r tier b : String) :
    participant_03ed492b3fcc_24 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府财政部门" ∧ tier ∈ ["省"] := by
  simp [participant_03ed492b3fcc_24]
example : participant_03ed492b3fcc_24 true true "办理方" "省" "人民政府财政部门" = true := by decide
example : participant_03ed492b3fcc_24 true true "接收方" "省" "人民政府财政部门" = false := by decide
example : participant_03ed492b3fcc_24 true true "办理方" "省" "其他主体" = false := by decide
example : participant_03ed492b3fcc_24 false true "办理方" "省" "人民政府财政部门" = false := by decide

end LocalLaw.Supplement
