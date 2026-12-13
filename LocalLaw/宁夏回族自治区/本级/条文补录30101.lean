import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十四条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_1db3dfbe6d54_44 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_1db3dfbe6d54_44 (a s : Bool) (r tier b : String) :
    participant_1db3dfbe6d54_44 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_1db3dfbe6d54_44]
example : participant_1db3dfbe6d54_44 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_1db3dfbe6d54_44 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_1db3dfbe6d54_44 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_1db3dfbe6d54_44 false true "办理方" "本级" "公安机关" = false := by decide

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十九条（节选）　向人民法院申请
明示程序对象和机关层级范围
-/
def participant_16696bd43dac_49 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_16696bd43dac_49 (a s : Bool) (r tier b : String) :
    participant_16696bd43dac_49 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_16696bd43dac_49]
example : participant_16696bd43dac_49 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_16696bd43dac_49 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_16696bd43dac_49 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_16696bd43dac_49 false true "接收方" "本级" "人民法院" = false := by decide

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第七条（节选）　由自治区人民政府
明示程序对象和机关层级范围
-/
def participant_2e6d9f9fe35d_7 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_2e6d9f9fe35d_7 (a s : Bool) (r tier b : String) :
    participant_2e6d9f9fe35d_7 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_2e6d9f9fe35d_7]
example : participant_2e6d9f9fe35d_7 true true "办理方" "自治区" "人民政府" = true := by decide
example : participant_2e6d9f9fe35d_7 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_2e6d9f9fe35d_7 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_2e6d9f9fe35d_7 false true "办理方" "自治区" "人民政府" = false := by decide

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十四条（节选）　由自治区人民政府
明示程序对象和机关层级范围
-/
def participant_7c328f5835db_14 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_7c328f5835db_14 (a s : Bool) (r tier b : String) :
    participant_7c328f5835db_14 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_7c328f5835db_14]
example : participant_7c328f5835db_14 true true "办理方" "自治区" "人民政府" = true := by decide
example : participant_7c328f5835db_14 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_7c328f5835db_14 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_7c328f5835db_14 false true "办理方" "自治区" "人民政府" = false := by decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十一条（节选）　由市、县（市、区）市场监督管理部门
明示程序对象和机关层级范围
-/
def participant_90ce0cc03161_41 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "市场监督管理部门" ∧ tier ∈ ["市", "县", "县级市", "区"])
theorem rule_90ce0cc03161_41 (a s : Bool) (r tier b : String) :
    participant_90ce0cc03161_41 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "市场监督管理部门" ∧ tier ∈ ["市", "县", "县级市", "区"] := by
  simp [participant_90ce0cc03161_41]
example : participant_90ce0cc03161_41 true true "办理方" "市" "市场监督管理部门" = true := by decide
example : participant_90ce0cc03161_41 true true "接收方" "市" "市场监督管理部门" = false := by decide
example : participant_90ce0cc03161_41 true true "办理方" "市" "其他主体" = false := by decide
example : participant_90ce0cc03161_41 false true "办理方" "市" "市场监督管理部门" = false := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十五条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_9eda0f7342eb_35 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_9eda0f7342eb_35 (a s : Bool) (r tier b : String) :
    participant_9eda0f7342eb_35 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_9eda0f7342eb_35]
example : participant_9eda0f7342eb_35 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_9eda0f7342eb_35 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_9eda0f7342eb_35 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_9eda0f7342eb_35 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
