import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十一条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_60835743f05b_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_60835743f05b_21 (a s : Bool) (r tier b : String) :
    participant_60835743f05b_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_60835743f05b_21]
example : participant_60835743f05b_21 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_60835743f05b_21 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_60835743f05b_21 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_60835743f05b_21 false true "接收方" "本级" "人民法院" = false := by decide

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十五条（节选）　向有关部门报告
明示程序对象和机关层级范围
-/
def participant_b5496b09eb24_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_b5496b09eb24_25 (a s : Bool) (r tier b : String) :
    participant_b5496b09eb24_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_b5496b09eb24_25]
example : participant_b5496b09eb24_25 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_b5496b09eb24_25 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_b5496b09eb24_25 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_b5496b09eb24_25 false true "接收方" "本级" "有关部门" = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十五条（节选）　由县级以上地方人民政府负责
明示程序对象和机关层级范围
-/
def participant_cdf282c000bd_35 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_cdf282c000bd_35 (a s : Bool) (r tier b : String) :
    participant_cdf282c000bd_35 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_cdf282c000bd_35]
example : participant_cdf282c000bd_35 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_cdf282c000bd_35 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_cdf282c000bd_35 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_cdf282c000bd_35 false true "办理方" "县级" "人民政府" = false := by decide

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十九条（节选）　由所在地公安机关负责
明示程序对象和机关层级范围
-/
def participant_c4cdc9040c4a_19 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ tier ∈ ["所在地"])
theorem rule_c4cdc9040c4a_19 (a s : Bool) (r tier b : String) :
    participant_c4cdc9040c4a_19 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ tier ∈ ["所在地"] := by
  simp [participant_c4cdc9040c4a_19]
example : participant_c4cdc9040c4a_19 true true "办理方" "所在地" "公安机关" = true := by decide
example : participant_c4cdc9040c4a_19 true true "接收方" "所在地" "公安机关" = false := by decide
example : participant_c4cdc9040c4a_19 true true "办理方" "所在地" "其他主体" = false := by decide
example : participant_c4cdc9040c4a_19 false true "办理方" "所在地" "公安机关" = false := by decide

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十三条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_c4cdc9040c4a_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_c4cdc9040c4a_23 (a s : Bool) (r tier b : String) :
    participant_c4cdc9040c4a_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_c4cdc9040c4a_23]
example : participant_c4cdc9040c4a_23 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_c4cdc9040c4a_23 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_c4cdc9040c4a_23 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_c4cdc9040c4a_23 false true "接收方" "本级" "公安机关" = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十八条（节选）　向当地公安机关报告
明示程序对象和机关层级范围
-/
def participant_573f0acfc483_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ tier ∈ ["当地"])
theorem rule_573f0acfc483_18 (a s : Bool) (r tier b : String) :
    participant_573f0acfc483_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ tier ∈ ["当地"] := by
  simp [participant_573f0acfc483_18]
example : participant_573f0acfc483_18 true true "接收方" "当地" "公安机关" = true := by decide
example : participant_573f0acfc483_18 true true "办理方" "当地" "公安机关" = false := by decide
example : participant_573f0acfc483_18 true true "接收方" "当地" "其他主体" = false := by decide
example : participant_573f0acfc483_18 false true "接收方" "当地" "公安机关" = false := by decide

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第八条（节选）　向省人民代表大会常务委员会反映
明示程序对象和机关层级范围
-/
def participant_8230a356aaac_8 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["省"])
theorem rule_8230a356aaac_8 (a s : Bool) (r tier b : String) :
    participant_8230a356aaac_8 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民代表大会常务委员会" ∧ tier ∈ ["省"] := by
  simp [participant_8230a356aaac_8]
example : participant_8230a356aaac_8 true true "接收方" "省" "人民代表大会常务委员会" = true := by decide
example : participant_8230a356aaac_8 true true "办理方" "省" "人民代表大会常务委员会" = false := by decide
example : participant_8230a356aaac_8 true true "接收方" "省" "其他主体" = false := by decide
example : participant_8230a356aaac_8 false true "接收方" "省" "人民代表大会常务委员会" = false := by decide

end LocalLaw.Supplement
