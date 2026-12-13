import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十四条（节选）　由所在地人民政府责令
明示程序对象和机关层级范围
-/
def participant_d192356ce639_44 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["所在地"])
theorem rule_d192356ce639_44 (a s : Bool) (r tier b : String) :
    participant_d192356ce639_44 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["所在地"] := by
  simp [participant_d192356ce639_44]
example : participant_d192356ce639_44 true true "办理方" "所在地" "人民政府" = true := by decide
example : participant_d192356ce639_44 true true "接收方" "所在地" "人民政府" = false := by decide
example : participant_d192356ce639_44 true true "办理方" "所在地" "其他主体" = false := by decide
example : participant_d192356ce639_44 false true "办理方" "所在地" "人民政府" = false := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十四条（节选）　由乡（镇）人民政府
明示程序对象和机关层级范围
-/
def participant_f0dd1ae32a6b_34 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["乡", "镇"])
theorem rule_f0dd1ae32a6b_34 (a s : Bool) (r tier b : String) :
    participant_f0dd1ae32a6b_34 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["乡", "镇"] := by
  simp [participant_f0dd1ae32a6b_34]
example : participant_f0dd1ae32a6b_34 true true "办理方" "乡" "人民政府" = true := by decide
example : participant_f0dd1ae32a6b_34 true true "接收方" "乡" "人民政府" = false := by decide
example : participant_f0dd1ae32a6b_34 true true "办理方" "乡" "其他主体" = false := by decide
example : participant_f0dd1ae32a6b_34 false true "办理方" "乡" "人民政府" = false := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第三十二条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_65a5093646bd_32 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_65a5093646bd_32 (a s : Bool) (r tier b : String) :
    participant_65a5093646bd_32 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_65a5093646bd_32]
example : participant_65a5093646bd_32 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_65a5093646bd_32 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_65a5093646bd_32 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_65a5093646bd_32 false true "办理方" "县级" "人民政府" = false := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第四十四条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_d758c040305c_44 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_d758c040305c_44 (a s : Bool) (r tier b : String) :
    participant_d758c040305c_44 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_d758c040305c_44]
example : participant_d758c040305c_44 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_d758c040305c_44 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_d758c040305c_44 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_d758c040305c_44 false true "办理方" "本级" "公安机关" = false := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十七条（节选）　向所在地公安机关报告
明示程序对象和机关层级范围
-/
def participant_71629d58bdc4_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ tier ∈ ["所在地"])
theorem rule_71629d58bdc4_17 (a s : Bool) (r tier b : String) :
    participant_71629d58bdc4_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ tier ∈ ["所在地"] := by
  simp [participant_71629d58bdc4_17]
example : participant_71629d58bdc4_17 true true "接收方" "所在地" "公安机关" = true := by decide
example : participant_71629d58bdc4_17 true true "办理方" "所在地" "公安机关" = false := by decide
example : participant_71629d58bdc4_17 true true "接收方" "所在地" "其他主体" = false := by decide
example : participant_71629d58bdc4_17 false true "接收方" "所在地" "公安机关" = false := by decide

end LocalLaw.Supplement
