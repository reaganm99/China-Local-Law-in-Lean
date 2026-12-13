import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十条（节选）　由省财政部门予以
明示程序对象和机关层级范围
-/
def participant_b889432c816e_10 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "财政部门" ∧ tier ∈ ["省"])
theorem rule_b889432c816e_10 (a s : Bool) (r tier b : String) :
    participant_b889432c816e_10 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "财政部门" ∧ tier ∈ ["省"] := by
  simp [participant_b889432c816e_10]
example : participant_b889432c816e_10 true true "办理方" "省" "财政部门" = true := by decide
example : participant_b889432c816e_10 true true "接收方" "省" "财政部门" = false := by decide
example : participant_b889432c816e_10 true true "办理方" "省" "其他主体" = false := by decide
example : participant_b889432c816e_10 false true "办理方" "省" "财政部门" = false := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十六条（节选）　会同水行政主管部门
明示程序对象和机关层级范围
-/
def participant_15f3f914075c_26 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "水行政主管部门" ∧ True)
theorem rule_15f3f914075c_26 (a s : Bool) (r tier b : String) :
    participant_15f3f914075c_26 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "水行政主管部门" ∧ True := by
  simp [participant_15f3f914075c_26]
example : participant_15f3f914075c_26 true true "共同办理方" "本级" "水行政主管部门" = true := by decide
example : participant_15f3f914075c_26 true true "接收方" "本级" "水行政主管部门" = false := by decide
example : participant_15f3f914075c_26 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_15f3f914075c_26 false true "共同办理方" "本级" "水行政主管部门" = false := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第八条（节选）　向司法行政部门备案
明示程序对象和机关层级范围
-/
def participant_10e746c3e530_8 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "司法行政部门" ∧ True)
theorem rule_10e746c3e530_8 (a s : Bool) (r tier b : String) :
    participant_10e746c3e530_8 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "司法行政部门" ∧ True := by
  simp [participant_10e746c3e530_8]
example : participant_10e746c3e530_8 true true "接收方" "本级" "司法行政部门" = true := by decide
example : participant_10e746c3e530_8 true true "办理方" "本级" "司法行政部门" = false := by decide
example : participant_10e746c3e530_8 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_10e746c3e530_8 false true "接收方" "本级" "司法行政部门" = false := by decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第三十条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_21f017c20b8f_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_21f017c20b8f_30 (a s : Bool) (r tier b : String) :
    participant_21f017c20b8f_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_21f017c20b8f_30]
example : participant_21f017c20b8f_30 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_21f017c20b8f_30 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_21f017c20b8f_30 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_21f017c20b8f_30 false true "办理方" "本级" "公安机关" = false := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十七条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_0c10d2f0eeb1_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0c10d2f0eeb1_17 (a s : Bool) (r tier b : String) :
    participant_0c10d2f0eeb1_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_0c10d2f0eeb1_17]
example : participant_0c10d2f0eeb1_17 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_0c10d2f0eeb1_17 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_0c10d2f0eeb1_17 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_0c10d2f0eeb1_17 false true "办理方" "县级" "人民政府" = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十七条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_dc3f6704bba5_27 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_dc3f6704bba5_27 (a s : Bool) (r tier b : String) :
    participant_dc3f6704bba5_27 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_dc3f6704bba5_27]
example : participant_dc3f6704bba5_27 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_dc3f6704bba5_27 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_dc3f6704bba5_27 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_dc3f6704bba5_27 false true "接收方" "本级" "公安机关" = false := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十七条（节选）　向本级财政部门
明示程序对象和机关层级范围
-/
def participant_90d2ae39de53_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "财政部门" ∧ tier ∈ ["本级"])
theorem rule_90d2ae39de53_17 (a s : Bool) (r tier b : String) :
    participant_90d2ae39de53_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "财政部门" ∧ tier ∈ ["本级"] := by
  simp [participant_90d2ae39de53_17]
example : participant_90d2ae39de53_17 true true "接收方" "本级" "财政部门" = true := by decide
example : participant_90d2ae39de53_17 true true "办理方" "本级" "财政部门" = false := by decide
example : participant_90d2ae39de53_17 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_90d2ae39de53_17 false true "接收方" "本级" "财政部门" = false := by decide

end LocalLaw.Supplement
