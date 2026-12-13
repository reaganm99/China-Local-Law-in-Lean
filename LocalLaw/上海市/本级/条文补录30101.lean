import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十八条（节选）　由市司法行政部门
明示程序对象和机关层级范围
-/
def participant_6fc2556db1f8_48 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "司法行政部门" ∧ tier ∈ ["市"])
theorem rule_6fc2556db1f8_48 (a s : Bool) (r tier b : String) :
    participant_6fc2556db1f8_48 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "司法行政部门" ∧ tier ∈ ["市"] := by
  simp [participant_6fc2556db1f8_48]
example : participant_6fc2556db1f8_48 true true "办理方" "市" "司法行政部门" = true := by decide
example : participant_6fc2556db1f8_48 true true "接收方" "市" "司法行政部门" = false := by decide
example : participant_6fc2556db1f8_48 true true "办理方" "市" "其他主体" = false := by decide
example : participant_6fc2556db1f8_48 false true "办理方" "市" "司法行政部门" = false := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十四条（节选）　由市司法行政部门
明示程序对象和机关层级范围
-/
def participant_48d2c42b3aa9_54 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "司法行政部门" ∧ tier ∈ ["市"])
theorem rule_48d2c42b3aa9_54 (a s : Bool) (r tier b : String) :
    participant_48d2c42b3aa9_54 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "司法行政部门" ∧ tier ∈ ["市"] := by
  simp [participant_48d2c42b3aa9_54]
example : participant_48d2c42b3aa9_54 true true "办理方" "市" "司法行政部门" = true := by decide
example : participant_48d2c42b3aa9_54 true true "接收方" "市" "司法行政部门" = false := by decide
example : participant_48d2c42b3aa9_54 true true "办理方" "市" "其他主体" = false := by decide
example : participant_48d2c42b3aa9_54 false true "办理方" "市" "司法行政部门" = false := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十条（节选）　报市人民政府
明示程序对象和机关层级范围
-/
def participant_aca421d320bd_10 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["市"])
theorem rule_aca421d320bd_10 (a s : Bool) (r tier b : String) :
    participant_aca421d320bd_10 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["市"] := by
  simp [participant_aca421d320bd_10]
example : participant_aca421d320bd_10 true true "呈报对象" "市" "人民政府" = true := by decide
example : participant_aca421d320bd_10 true true "接收方" "市" "人民政府" = false := by decide
example : participant_aca421d320bd_10 true true "呈报对象" "市" "其他主体" = false := by decide
example : participant_aca421d320bd_10 false true "呈报对象" "市" "人民政府" = false := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十六条（节选）　报同级人民政府
明示程序对象和机关层级范围
-/
def participant_b665fd80fd95_36 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["同级"])
theorem rule_b665fd80fd95_36 (a s : Bool) (r tier b : String) :
    participant_b665fd80fd95_36 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["同级"] := by
  simp [participant_b665fd80fd95_36]
example : participant_b665fd80fd95_36 true true "呈报对象" "同级" "人民政府" = true := by decide
example : participant_b665fd80fd95_36 true true "接收方" "同级" "人民政府" = false := by decide
example : participant_b665fd80fd95_36 true true "呈报对象" "同级" "其他主体" = false := by decide
example : participant_b665fd80fd95_36 false true "呈报对象" "同级" "人民政府" = false := by decide

end LocalLaw.Supplement
