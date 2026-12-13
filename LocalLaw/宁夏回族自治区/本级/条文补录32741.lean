import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十一条（节选）　由主席团
明示程序对象和机关层级范围
-/
def participant_2cc02d9c2927_41 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "主席团" ∧ True)
theorem rule_2cc02d9c2927_41 (a s : Bool) (r tier b : String) :
    participant_2cc02d9c2927_41 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "主席团" ∧ True := by
  simp [participant_2cc02d9c2927_41]
example : participant_2cc02d9c2927_41 true true "办理方" "本级" "主席团" = true := by decide
example : participant_2cc02d9c2927_41 true true "接收方" "本级" "主席团" = false := by decide
example : participant_2cc02d9c2927_41 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_2cc02d9c2927_41 false true "办理方" "本级" "主席团" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十一条（节选）　向主席团提出
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_11 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "主席团" ∧ True)
theorem rule_0d2d23e4876d_11 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_11 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "主席团" ∧ True := by
  simp [participant_0d2d23e4876d_11]
example : participant_0d2d23e4876d_11 true true "接收方" "本级" "主席团" = true := by decide
example : participant_0d2d23e4876d_11 true true "办理方" "本级" "主席团" = false := by decide
example : participant_0d2d23e4876d_11 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0d2d23e4876d_11 false true "接收方" "本级" "主席团" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十二条（节选）　向主席团报告
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_12 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "主席团" ∧ True)
theorem rule_0d2d23e4876d_12 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_12 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "主席团" ∧ True := by
  simp [participant_0d2d23e4876d_12]
example : participant_0d2d23e4876d_12 true true "接收方" "本级" "主席团" = true := by decide
example : participant_0d2d23e4876d_12 true true "办理方" "本级" "主席团" = false := by decide
example : participant_0d2d23e4876d_12 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0d2d23e4876d_12 false true "接收方" "本级" "主席团" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十五条（节选）　向主席团提出
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "主席团" ∧ True)
theorem rule_0d2d23e4876d_15 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "主席团" ∧ True := by
  simp [participant_0d2d23e4876d_15]
example : participant_0d2d23e4876d_15 true true "接收方" "本级" "主席团" = true := by decide
example : participant_0d2d23e4876d_15 true true "办理方" "本级" "主席团" = false := by decide
example : participant_0d2d23e4876d_15 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0d2d23e4876d_15 false true "接收方" "本级" "主席团" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十六条（节选）　提请自治区人民代表大会审议
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "提请对象" ∧ body = "人民代表大会" ∧ tier ∈ ["自治区"])
theorem rule_0d2d23e4876d_16 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "提请对象" ∧ b = "人民代表大会" ∧ tier ∈ ["自治区"] := by
  simp [participant_0d2d23e4876d_16]
example : participant_0d2d23e4876d_16 true true "提请对象" "自治区" "人民代表大会" = true := by decide
example : participant_0d2d23e4876d_16 true true "接收方" "自治区" "人民代表大会" = false := by decide
example : participant_0d2d23e4876d_16 true true "提请对象" "自治区" "其他主体" = false := by decide
example : participant_0d2d23e4876d_16 false true "提请对象" "自治区" "人民代表大会" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十五条（节选）　向主任会议提出
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_35 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "主任会议" ∧ True)
theorem rule_0d2d23e4876d_35 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_35 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "主任会议" ∧ True := by
  simp [participant_0d2d23e4876d_35]
example : participant_0d2d23e4876d_35 true true "接收方" "本级" "主任会议" = true := by decide
example : participant_0d2d23e4876d_35 true true "办理方" "本级" "主任会议" = false := by decide
example : participant_0d2d23e4876d_35 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0d2d23e4876d_35 false true "接收方" "本级" "主任会议" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十五条（节选）　由主任会议决定
明示程序对象和机关层级范围
-/
def participant_0d2d23e4876d_55 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "主任会议" ∧ True)
theorem rule_0d2d23e4876d_55 (a s : Bool) (r tier b : String) :
    participant_0d2d23e4876d_55 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "主任会议" ∧ True := by
  simp [participant_0d2d23e4876d_55]
example : participant_0d2d23e4876d_55 true true "办理方" "本级" "主任会议" = true := by decide
example : participant_0d2d23e4876d_55 true true "接收方" "本级" "主任会议" = false := by decide
example : participant_0d2d23e4876d_55 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_0d2d23e4876d_55 false true "办理方" "本级" "主任会议" = false := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十一条（节选）　报同级人民政府批准
明示程序对象和机关层级范围
-/
def participant_0397479e945d_31 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["同级"])
theorem rule_0397479e945d_31 (a s : Bool) (r tier b : String) :
    participant_0397479e945d_31 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["同级"] := by
  simp [participant_0397479e945d_31]
example : participant_0397479e945d_31 true true "呈报对象" "同级" "人民政府" = true := by decide
example : participant_0397479e945d_31 true true "接收方" "同级" "人民政府" = false := by decide
example : participant_0397479e945d_31 true true "呈报对象" "同级" "其他主体" = false := by decide
example : participant_0397479e945d_31 false true "呈报对象" "同级" "人民政府" = false := by decide

end LocalLaw.Supplement
