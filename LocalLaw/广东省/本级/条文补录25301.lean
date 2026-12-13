import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第五条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_a5727a6fbf98_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府中医药主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a5727a6fbf98_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a5727a6fbf98_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_a5727a6fbf98_5 (level office : String) (j a ex : Bool) :
    check_a5727a6fbf98_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府中医药主管部门" := by
  simp [check_a5727a6fbf98_5, Bool.and_eq_true, and_assoc]

example : result_a5727a6fbf98_5 "县级" "人民政府中医药主管部门" true true false true = some "有办理记录" := rfl
example : result_a5727a6fbf98_5 "县级" "人民政府中医药主管部门" true true false false = some "无办理记录" := rfl
example : result_a5727a6fbf98_5 "县级" "人民政府中医药主管部门" true false false true = none := rfl
example : check_a5727a6fbf98_5 "省级" "人民政府中医药主管部门" true true false = true := rfl
example : check_a5727a6fbf98_5 "非列明层级" "人民政府中医药主管部门" true true false = false := rfl
example : check_a5727a6fbf98_5 "县级" "其他机关" true true false = false := rfl
example : check_a5727a6fbf98_5 "县级" "人民政府中医药主管部门" false true false = false := rfl
example : check_a5727a6fbf98_5 "县级" "人民政府中医药主管部门" true true true = false := rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第二十五条（节选）　省人民政府药品监督管理部门应当按规定简化审批手续和放宽调剂使用范围
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a5727a6fbf98_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a5727a6fbf98_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a5727a6fbf98_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a5727a6fbf98_25 (level office : String) (j a ex : Bool) :
    check_a5727a6fbf98_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_a5727a6fbf98_25, Bool.and_eq_true, and_assoc]

example : result_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" true true false true = some "有履职记录" := rfl
example : result_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" true true false = true := rfl
example : check_a5727a6fbf98_25 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_a5727a6fbf98_25 "省" "其他机关" true true false = false := rfl
example : check_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" false true false = false := rfl
example : check_a5727a6fbf98_25 "省" "人民政府药品监督管理部门" true true true = false := rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第十四条（节选）　县级以上人民政府应当采取各种形式
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ef7378746420_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ef7378746420_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ef7378746420_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ef7378746420_14 (level office : String) (j a ex : Bool) :
    check_ef7378746420_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ef7378746420_14, Bool.and_eq_true, and_assoc]

example : result_ef7378746420_14 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ef7378746420_14 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ef7378746420_14 "县级" "人民政府" true false false true = none := rfl
example : check_ef7378746420_14 "省级" "人民政府" true true false = true := rfl
example : check_ef7378746420_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_ef7378746420_14 "县级" "其他机关" true true false = false := rfl
example : check_ef7378746420_14 "县级" "人民政府" false true false = false := rfl
example : check_ef7378746420_14 "县级" "人民政府" true true true = false := rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_6697d04bee62_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6697d04bee62_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6697d04bee62_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_6697d04bee62_4 (level office : String) (j a ex : Bool) :
    check_6697d04bee62_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_6697d04bee62_4, Bool.and_eq_true, and_assoc]

example : result_6697d04bee62_4 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_6697d04bee62_4 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_6697d04bee62_4 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_6697d04bee62_4 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_6697d04bee62_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_6697d04bee62_4 "县级" "其他机关" true true false = false := rfl
example : check_6697d04bee62_4 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_6697d04bee62_4 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6697d04bee62_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6697d04bee62_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6697d04bee62_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6697d04bee62_10 (level office : String) (j a ex : Bool) :
    check_6697d04bee62_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_6697d04bee62_10, Bool.and_eq_true, and_assoc]

example : result_6697d04bee62_10 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6697d04bee62_10 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6697d04bee62_10 "县级" "人民政府" true false false true = none := rfl
example : check_6697d04bee62_10 "省级" "人民政府" true true false = true := rfl
example : check_6697d04bee62_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_6697d04bee62_10 "县级" "其他机关" true true false = false := rfl
example : check_6697d04bee62_10 "县级" "人民政府" false true false = false := rfl
example : check_6697d04bee62_10 "县级" "人民政府" true true true = false := rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十二条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6697d04bee62_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6697d04bee62_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6697d04bee62_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6697d04bee62_12 (level office : String) (j a ex : Bool) :
    check_6697d04bee62_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_6697d04bee62_12, Bool.and_eq_true, and_assoc]

example : result_6697d04bee62_12 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6697d04bee62_12 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6697d04bee62_12 "县级" "人民政府" true false false true = none := rfl
example : check_6697d04bee62_12 "省级" "人民政府" true true false = true := rfl
example : check_6697d04bee62_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_6697d04bee62_12 "县级" "其他机关" true true false = false := rfl
example : check_6697d04bee62_12 "县级" "人民政府" false true false = false := rfl
example : check_6697d04bee62_12 "县级" "人民政府" true true true = false := rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十七条（节选）　县级以上人民政府卫生健康、农业农村、野生动物保护等主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6697d04bee62_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康、农业农村、野生动物保护等主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6697d04bee62_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6697d04bee62_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6697d04bee62_17 (level office : String) (j a ex : Bool) :
    check_6697d04bee62_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康、农业农村、野生动物保护等主管部门" := by
  simp [check_6697d04bee62_17, Bool.and_eq_true, and_assoc]

example : result_6697d04bee62_17 "县级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true true false true = some "有履职记录" := rfl
example : result_6697d04bee62_17 "县级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true true false false = some "未见履职记录" := rfl
example : result_6697d04bee62_17 "县级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true false false true = none := rfl
example : check_6697d04bee62_17 "省级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true true false = true := rfl
example : check_6697d04bee62_17 "非列明层级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true true false = false := rfl
example : check_6697d04bee62_17 "县级" "其他机关" true true false = false := rfl
example : check_6697d04bee62_17 "县级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" false true false = false := rfl
example : check_6697d04bee62_17 "县级" "人民政府卫生健康、农业农村、野生动物保护等主管部门" true true true = false := rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第二十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_effc2d126e0f_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_effc2d126e0f_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_effc2d126e0f_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_effc2d126e0f_20 (level office : String) (j a ex : Bool) :
    check_effc2d126e0f_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_effc2d126e0f_20, Bool.and_eq_true, and_assoc]

example : result_effc2d126e0f_20 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_effc2d126e0f_20 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_effc2d126e0f_20 "县级" "人民政府" true false false true = none := rfl
example : check_effc2d126e0f_20 "省级" "人民政府" true true false = true := rfl
example : check_effc2d126e0f_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_effc2d126e0f_20 "县级" "其他机关" true true false = false := rfl
example : check_effc2d126e0f_20 "县级" "人民政府" false true false = false := rfl
example : check_effc2d126e0f_20 "县级" "人民政府" true true true = false := rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第四条（节选）　省人民政府科学技术主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_ffc39548f648_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府科学技术主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ffc39548f648_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ffc39548f648_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_ffc39548f648_4 (level office : String) (j a ex : Bool) :
    check_ffc39548f648_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府科学技术主管部门" := by
  simp [check_ffc39548f648_4, Bool.and_eq_true, and_assoc]

example : result_ffc39548f648_4 "省" "人民政府科学技术主管部门" true true false true = some "有办理记录" := rfl
example : result_ffc39548f648_4 "省" "人民政府科学技术主管部门" true true false false = some "无办理记录" := rfl
example : result_ffc39548f648_4 "省" "人民政府科学技术主管部门" true false false true = none := rfl
example : check_ffc39548f648_4 "省" "人民政府科学技术主管部门" true true false = true := rfl
example : check_ffc39548f648_4 "非列明层级" "人民政府科学技术主管部门" true true false = false := rfl
example : check_ffc39548f648_4 "省" "其他机关" true true false = false := rfl
example : check_ffc39548f648_4 "省" "人民政府科学技术主管部门" false true false = false := rfl
example : check_ffc39548f648_4 "省" "人民政府科学技术主管部门" true true true = false := rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十六条（节选）　省人民政府应当统筹规划、科学布局
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d52d99da2583_46 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d52d99da2583_46 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d52d99da2583_46 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d52d99da2583_46 (level office : String) (j a ex : Bool) :
    check_d52d99da2583_46 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_d52d99da2583_46, Bool.and_eq_true, and_assoc]

example : result_d52d99da2583_46 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d52d99da2583_46 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d52d99da2583_46 "省" "人民政府" true false false true = none := rfl
example : check_d52d99da2583_46 "省" "人民政府" true true false = true := rfl
example : check_d52d99da2583_46 "非列明层级" "人民政府" true true false = false := rfl
example : check_d52d99da2583_46 "省" "其他机关" true true false = false := rfl
example : check_d52d99da2583_46 "省" "人民政府" false true false = false := rfl
example : check_d52d99da2583_46 "省" "人民政府" true true true = false := rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第七条（节选）　省级核事故应急协调委员会可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_c7da45bb7b2d_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省级"].contains areaLevel && (office == "核事故应急协调委员会")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c7da45bb7b2d_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c7da45bb7b2d_7 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_c7da45bb7b2d_7 (level office : String) (j a ex : Bool) :
    check_c7da45bb7b2d_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省级"] ∧ office = "核事故应急协调委员会" := by
  simp [check_c7da45bb7b2d_7, Bool.and_eq_true, and_assoc]

example : result_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" true true false true = some "已行使选择权" := rfl
example : result_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" true true false false = some "未行使选择权" := rfl
example : result_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" true false false true = none := rfl
example : check_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" true true false = true := rfl
example : check_c7da45bb7b2d_7 "非列明层级" "核事故应急协调委员会" true true false = false := rfl
example : check_c7da45bb7b2d_7 "省级" "其他机关" true true false = false := rfl
example : check_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" false true false = false := rfl
example : check_c7da45bb7b2d_7 "省级" "核事故应急协调委员会" true true true = false := rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六十一条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_85cd4dd0c58e_61 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_85cd4dd0c58e_61 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_85cd4dd0c58e_61 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_85cd4dd0c58e_61 (level office : String) (j a ex : Bool) :
    check_85cd4dd0c58e_61 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_85cd4dd0c58e_61, Bool.and_eq_true, and_assoc]

example : result_85cd4dd0c58e_61 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_85cd4dd0c58e_61 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_85cd4dd0c58e_61 "省" "人民政府" true false false true = none := rfl
example : check_85cd4dd0c58e_61 "省" "人民政府" true true false = true := rfl
example : check_85cd4dd0c58e_61 "非列明层级" "人民政府" true true false = false := rfl
example : check_85cd4dd0c58e_61 "省" "其他机关" true true false = false := rfl
example : check_85cd4dd0c58e_61 "省" "人民政府" false true false = false := rfl
example : check_85cd4dd0c58e_61 "省" "人民政府" true true true = false := rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十三条（节选）　县级人民政府卫生行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_963e732d8d37_53 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_963e732d8d37_53 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_963e732d8d37_53 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_963e732d8d37_53 (level office : String) (j a ex : Bool) :
    check_963e732d8d37_53 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府卫生行政部门" := by
  simp [check_963e732d8d37_53, Bool.and_eq_true, and_assoc]

example : result_963e732d8d37_53 "县级" "人民政府卫生行政部门" true true false true = some "有履职记录" := rfl
example : result_963e732d8d37_53 "县级" "人民政府卫生行政部门" true true false false = some "未见履职记录" := rfl
example : result_963e732d8d37_53 "县级" "人民政府卫生行政部门" true false false true = none := rfl
example : check_963e732d8d37_53 "县级" "人民政府卫生行政部门" true true false = true := rfl
example : check_963e732d8d37_53 "非列明层级" "人民政府卫生行政部门" true true false = false := rfl
example : check_963e732d8d37_53 "县级" "其他机关" true true false = false := rfl
example : check_963e732d8d37_53 "县级" "人民政府卫生行政部门" false true false = false := rfl
example : check_963e732d8d37_53 "县级" "人民政府卫生行政部门" true true true = false := rfl

end LocalLaw.Supplement
