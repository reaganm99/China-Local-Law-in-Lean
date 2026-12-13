import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十八条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_cbb4cd943c9c_38 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_cbb4cd943c9c_38 (a s : Bool) (r tier b : String) :
    participant_cbb4cd943c9c_38 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_cbb4cd943c9c_38]
example : participant_cbb4cd943c9c_38 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_cbb4cd943c9c_38 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_cbb4cd943c9c_38 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_cbb4cd943c9c_38 false true "办理方" "本级" "公安机关" = false := by decide

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第九条（节选）　提请省人民代表大会常务委员会
明示程序对象和机关层级范围
-/
def participant_efa39aeb7dc5_9 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "提请对象" ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["省"])
theorem rule_efa39aeb7dc5_9 (a s : Bool) (r tier b : String) :
    participant_efa39aeb7dc5_9 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "提请对象" ∧ b = "人民代表大会常务委员会" ∧ tier ∈ ["省"] := by
  simp [participant_efa39aeb7dc5_9]
example : participant_efa39aeb7dc5_9 true true "提请对象" "省" "人民代表大会常务委员会" = true := by decide
example : participant_efa39aeb7dc5_9 true true "接收方" "省" "人民代表大会常务委员会" = false := by decide
example : participant_efa39aeb7dc5_9 true true "提请对象" "省" "其他主体" = false := by decide
example : participant_efa39aeb7dc5_9 false true "提请对象" "省" "人民代表大会常务委员会" = false := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十五条（节选）　由省司法行政部门
明示程序对象和机关层级范围
-/
def participant_7268988f6dfc_55 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "司法行政部门" ∧ tier ∈ ["省"])
theorem rule_7268988f6dfc_55 (a s : Bool) (r tier b : String) :
    participant_7268988f6dfc_55 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "司法行政部门" ∧ tier ∈ ["省"] := by
  simp [participant_7268988f6dfc_55]
example : participant_7268988f6dfc_55 true true "办理方" "省" "司法行政部门" = true := by decide
example : participant_7268988f6dfc_55 true true "接收方" "省" "司法行政部门" = false := by decide
example : participant_7268988f6dfc_55 true true "办理方" "省" "其他主体" = false := by decide
example : participant_7268988f6dfc_55 false true "办理方" "省" "司法行政部门" = false := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十六条（节选）　由省人民政府
明示程序对象和机关层级范围
-/
def participant_426e0aff018a_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_426e0aff018a_16 (a s : Bool) (r tier b : String) :
    participant_426e0aff018a_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_426e0aff018a_16]
example : participant_426e0aff018a_16 true true "办理方" "省" "人民政府" = true := by decide
example : participant_426e0aff018a_16 true true "接收方" "省" "人民政府" = false := by decide
example : participant_426e0aff018a_16 true true "办理方" "省" "其他主体" = false := by decide
example : participant_426e0aff018a_16 false true "办理方" "省" "人民政府" = false := by decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十三条（节选）　由乡（镇）人民政府予以
明示程序对象和机关层级范围
-/
def participant_818dbe345820_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["乡", "镇"])
theorem rule_818dbe345820_23 (a s : Bool) (r tier b : String) :
    participant_818dbe345820_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["乡", "镇"] := by
  simp [participant_818dbe345820_23]
example : participant_818dbe345820_23 true true "办理方" "乡" "人民政府" = true := by decide
example : participant_818dbe345820_23 true true "接收方" "乡" "人民政府" = false := by decide
example : participant_818dbe345820_23 true true "办理方" "乡" "其他主体" = false := by decide
example : participant_818dbe345820_23 false true "办理方" "乡" "人民政府" = false := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四十条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_6a83c535926b_40 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_6a83c535926b_40 (a s : Bool) (r tier b : String) :
    participant_6a83c535926b_40 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_6a83c535926b_40]
example : participant_6a83c535926b_40 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_6a83c535926b_40 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_6a83c535926b_40 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_6a83c535926b_40 false true "办理方" "本级" "公安机关" = false := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第十八条（节选）　向当地公安机关报告
明示程序对象和机关层级范围
-/
def participant_7458e3c7f8a3_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ tier ∈ ["当地"])
theorem rule_7458e3c7f8a3_18 (a s : Bool) (r tier b : String) :
    participant_7458e3c7f8a3_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ tier ∈ ["当地"] := by
  simp [participant_7458e3c7f8a3_18]
example : participant_7458e3c7f8a3_18 true true "接收方" "当地" "公安机关" = true := by decide
example : participant_7458e3c7f8a3_18 true true "办理方" "当地" "公安机关" = false := by decide
example : participant_7458e3c7f8a3_18 true true "接收方" "当地" "其他主体" = false := by decide
example : participant_7458e3c7f8a3_18 false true "接收方" "当地" "公安机关" = false := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十一条（节选）　报省人民政府
明示程序对象和机关层级范围
-/
def participant_ffaa3a4b6ce0_11 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_ffaa3a4b6ce0_11 (a s : Bool) (r tier b : String) :
    participant_ffaa3a4b6ce0_11 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_ffaa3a4b6ce0_11]
example : participant_ffaa3a4b6ce0_11 true true "呈报对象" "省" "人民政府" = true := by decide
example : participant_ffaa3a4b6ce0_11 true true "接收方" "省" "人民政府" = false := by decide
example : participant_ffaa3a4b6ce0_11 true true "呈报对象" "省" "其他主体" = false := by decide
example : participant_ffaa3a4b6ce0_11 false true "呈报对象" "省" "人民政府" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十五条（节选）　由县级人民政府
明示程序对象和机关层级范围
-/
def participant_e5ac3e7d973e_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级"])
theorem rule_e5ac3e7d973e_15 (a s : Bool) (r tier b : String) :
    participant_e5ac3e7d973e_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级"] := by
  simp [participant_e5ac3e7d973e_15]
example : participant_e5ac3e7d973e_15 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_e5ac3e7d973e_15 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_e5ac3e7d973e_15 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_e5ac3e7d973e_15 false true "办理方" "县级" "人民政府" = false := by decide

end LocalLaw.Supplement
