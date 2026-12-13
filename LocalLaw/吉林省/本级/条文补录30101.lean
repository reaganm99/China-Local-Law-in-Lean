import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十七条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_11c9488d5318_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_11c9488d5318_17 (a s : Bool) (r tier b : String) :
    participant_11c9488d5318_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_11c9488d5318_17]
example : participant_11c9488d5318_17 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_11c9488d5318_17 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_11c9488d5318_17 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_11c9488d5318_17 false true "接收方" "本级" "人民法院" = false := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十四条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_14d6367da2ce_54 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_14d6367da2ce_54 (a s : Bool) (r tier b : String) :
    participant_14d6367da2ce_54 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_14d6367da2ce_54]
example : participant_14d6367da2ce_54 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_14d6367da2ce_54 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_14d6367da2ce_54 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_14d6367da2ce_54 false true "办理方" "本级" "公安机关" = false := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十二条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_d544f69c1a05_12 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_d544f69c1a05_12 (a s : Bool) (r tier b : String) :
    participant_d544f69c1a05_12 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_d544f69c1a05_12]
example : participant_d544f69c1a05_12 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_d544f69c1a05_12 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_d544f69c1a05_12 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_d544f69c1a05_12 false true "接收方" "本级" "公安机关" = false := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十八条（节选）　由省级公安机关
明示程序对象和机关层级范围
-/
def participant_d544f69c1a05_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ tier ∈ ["省级"])
theorem rule_d544f69c1a05_28 (a s : Bool) (r tier b : String) :
    participant_d544f69c1a05_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ tier ∈ ["省级"] := by
  simp [participant_d544f69c1a05_28]
example : participant_d544f69c1a05_28 true true "办理方" "省级" "公安机关" = true := by decide
example : participant_d544f69c1a05_28 true true "接收方" "省级" "公安机关" = false := by decide
example : participant_d544f69c1a05_28 true true "办理方" "省级" "其他主体" = false := by decide
example : participant_d544f69c1a05_28 false true "办理方" "省级" "公安机关" = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第五十一条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_5bf8b144e547_51 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_5bf8b144e547_51 (a s : Bool) (r tier b : String) :
    participant_5bf8b144e547_51 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_5bf8b144e547_51]
example : participant_5bf8b144e547_51 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_5bf8b144e547_51 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_5bf8b144e547_51 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_5bf8b144e547_51 false true "办理方" "本级" "公安机关" = false := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十五条（节选）　由县级以上人民政府依法
明示程序对象和机关层级范围
-/
def participant_72b5d14dd88c_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_72b5d14dd88c_15 (a s : Bool) (r tier b : String) :
    participant_72b5d14dd88c_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_72b5d14dd88c_15]
example : participant_72b5d14dd88c_15 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_72b5d14dd88c_15 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_72b5d14dd88c_15 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_72b5d14dd88c_15 false true "办理方" "县级" "人民政府" = false := by decide

end LocalLaw.Supplement
