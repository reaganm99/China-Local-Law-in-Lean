import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十二条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_d7cc887e46a1_12 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_d7cc887e46a1_12 (a s : Bool) (r tier b : String) :
    participant_d7cc887e46a1_12 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_d7cc887e46a1_12]
example : participant_d7cc887e46a1_12 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_d7cc887e46a1_12 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_d7cc887e46a1_12 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_d7cc887e46a1_12 false true "接收方" "本级" "人民法院" = false := by decide

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十条（节选）　通知省水行政主管部门
明示程序对象和机关层级范围
-/
def participant_f03923fd2e64_20 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "通知对象" ∧ body = "水行政主管部门" ∧ tier ∈ ["省"])
theorem rule_f03923fd2e64_20 (a s : Bool) (r tier b : String) :
    participant_f03923fd2e64_20 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "通知对象" ∧ b = "水行政主管部门" ∧ tier ∈ ["省"] := by
  simp [participant_f03923fd2e64_20]
example : participant_f03923fd2e64_20 true true "通知对象" "省" "水行政主管部门" = true := by decide
example : participant_f03923fd2e64_20 true true "接收方" "省" "水行政主管部门" = false := by decide
example : participant_f03923fd2e64_20 true true "通知对象" "省" "其他主体" = false := by decide
example : participant_f03923fd2e64_20 false true "通知对象" "省" "水行政主管部门" = false := by decide

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十七条（节选）　由省公安机关
明示程序对象和机关层级范围
-/
def participant_444a3ba97230_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ tier ∈ ["省"])
theorem rule_444a3ba97230_17 (a s : Bool) (r tier b : String) :
    participant_444a3ba97230_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ tier ∈ ["省"] := by
  simp [participant_444a3ba97230_17]
example : participant_444a3ba97230_17 true true "办理方" "省" "公安机关" = true := by decide
example : participant_444a3ba97230_17 true true "接收方" "省" "公安机关" = false := by decide
example : participant_444a3ba97230_17 true true "办理方" "省" "其他主体" = false := by decide
example : participant_444a3ba97230_17 false true "办理方" "省" "公安机关" = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第五条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_6d71afaefa2a_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_6d71afaefa2a_5 (a s : Bool) (r tier b : String) :
    participant_6d71afaefa2a_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_6d71afaefa2a_5]
example : participant_6d71afaefa2a_5 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_6d71afaefa2a_5 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_6d71afaefa2a_5 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_6d71afaefa2a_5 false true "接收方" "本级" "公安机关" = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十四条（节选）　由省、市、县人民政府
明示程序对象和机关层级范围
-/
def participant_a57b32c2d1d4_14 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省", "市", "县"])
theorem rule_a57b32c2d1d4_14 (a s : Bool) (r tier b : String) :
    participant_a57b32c2d1d4_14 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省", "市", "县"] := by
  simp [participant_a57b32c2d1d4_14]
example : participant_a57b32c2d1d4_14 true true "办理方" "省" "人民政府" = true := by decide
example : participant_a57b32c2d1d4_14 true true "接收方" "省" "人民政府" = false := by decide
example : participant_a57b32c2d1d4_14 true true "办理方" "省" "其他主体" = false := by decide
example : participant_a57b32c2d1d4_14 false true "办理方" "省" "人民政府" = false := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十七条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_cb6b65fc9be5_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_cb6b65fc9be5_17 (a s : Bool) (r tier b : String) :
    participant_cb6b65fc9be5_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_cb6b65fc9be5_17]
example : participant_cb6b65fc9be5_17 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_cb6b65fc9be5_17 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_cb6b65fc9be5_17 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_cb6b65fc9be5_17 false true "接收方" "本级" "公安机关" = false := by decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第九条（节选）　会同有关部门
明示程序对象和机关层级范围
-/
def participant_4aae65160395_9 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_4aae65160395_9 (a s : Bool) (r tier b : String) :
    participant_4aae65160395_9 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_4aae65160395_9]
example : participant_4aae65160395_9 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_4aae65160395_9 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_4aae65160395_9 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_4aae65160395_9 false true "共同办理方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
