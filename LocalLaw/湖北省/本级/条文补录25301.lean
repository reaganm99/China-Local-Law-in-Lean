import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第四十条（节选）　县级以上人民政府农业农村、林业主管部门应当结合农业高质量发展需要
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c543ab12af9d_40 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村、林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c543ab12af9d_40 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c543ab12af9d_40 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c543ab12af9d_40 (level office : String) (j a ex : Bool) :
    check_c543ab12af9d_40 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村、林业主管部门" := by
  simp [check_c543ab12af9d_40, Bool.and_eq_true, and_assoc]

example : result_c543ab12af9d_40 "县级" "人民政府农业农村、林业主管部门" true true false true = some "有履职记录" := rfl
example : result_c543ab12af9d_40 "县级" "人民政府农业农村、林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_c543ab12af9d_40 "县级" "人民政府农业农村、林业主管部门" true false false true = none := rfl
example : check_c543ab12af9d_40 "省级" "人民政府农业农村、林业主管部门" true true false = true := rfl
example : check_c543ab12af9d_40 "非列明层级" "人民政府农业农村、林业主管部门" true true false = false := rfl
example : check_c543ab12af9d_40 "县级" "其他机关" true true false = false := rfl
example : check_c543ab12af9d_40 "县级" "人民政府农业农村、林业主管部门" false true false = false := rfl
example : check_c543ab12af9d_40 "县级" "人民政府农业农村、林业主管部门" true true true = false := rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9375f55d4569_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9375f55d4569_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9375f55d4569_4 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9375f55d4569_4 (level office : String) (j a ex : Bool) :
    check_9375f55d4569_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_9375f55d4569_4, Bool.and_eq_true, and_assoc]

example : result_9375f55d4569_4 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_9375f55d4569_4 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_9375f55d4569_4 "县级" "人民政府" true false false true = none := rfl
example : check_9375f55d4569_4 "省级" "人民政府" true true false = true := rfl
example : check_9375f55d4569_4 "非列明层级" "人民政府" true true false = false := rfl
example : check_9375f55d4569_4 "县级" "其他机关" true true false = false := rfl
example : check_9375f55d4569_4 "县级" "人民政府" false true false = false := rfl
example : check_9375f55d4569_4 "县级" "人民政府" true true true = false := rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_9375f55d4569_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9375f55d4569_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9375f55d4569_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_9375f55d4569_5 (level office : String) (j a ex : Bool) :
    check_9375f55d4569_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_9375f55d4569_5, Bool.and_eq_true, and_assoc]

example : result_9375f55d4569_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_9375f55d4569_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_9375f55d4569_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_9375f55d4569_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_9375f55d4569_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_9375f55d4569_5 "县级" "其他机关" true true false = false := rfl
example : check_9375f55d4569_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_9375f55d4569_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十九条（节选）　县级动物卫生监督机构应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9375f55d4569_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9375f55d4569_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9375f55d4569_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9375f55d4569_29 (level office : String) (j a ex : Bool) :
    check_9375f55d4569_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "动物卫生监督机构" := by
  simp [check_9375f55d4569_29, Bool.and_eq_true, and_assoc]

example : result_9375f55d4569_29 "县级" "动物卫生监督机构" true true false true = some "有履职记录" := rfl
example : result_9375f55d4569_29 "县级" "动物卫生监督机构" true true false false = some "未见履职记录" := rfl
example : result_9375f55d4569_29 "县级" "动物卫生监督机构" true false false true = none := rfl
example : check_9375f55d4569_29 "县级" "动物卫生监督机构" true true false = true := rfl
example : check_9375f55d4569_29 "非列明层级" "动物卫生监督机构" true true false = false := rfl
example : check_9375f55d4569_29 "县级" "其他机关" true true false = false := rfl
example : check_9375f55d4569_29 "县级" "动物卫生监督机构" false true false = false := rfl
example : check_9375f55d4569_29 "县级" "动物卫生监督机构" true true true = false := rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十八条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9375f55d4569_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9375f55d4569_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9375f55d4569_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9375f55d4569_38 (level office : String) (j a ex : Bool) :
    check_9375f55d4569_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_9375f55d4569_38, Bool.and_eq_true, and_assoc]

example : result_9375f55d4569_38 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_9375f55d4569_38 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_9375f55d4569_38 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_9375f55d4569_38 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_9375f55d4569_38 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_9375f55d4569_38 "县级" "其他机关" true true false = false := rfl
example : check_9375f55d4569_38 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_9375f55d4569_38 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第四条（节选）　省科学技术行政部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_2128ffcf33db_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "科学技术行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2128ffcf33db_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2128ffcf33db_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_2128ffcf33db_4 (level office : String) (j a ex : Bool) :
    check_2128ffcf33db_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "科学技术行政部门" := by
  simp [check_2128ffcf33db_4, Bool.and_eq_true, and_assoc]

example : result_2128ffcf33db_4 "省" "科学技术行政部门" true true false true = some "有办理记录" := rfl
example : result_2128ffcf33db_4 "省" "科学技术行政部门" true true false false = some "无办理记录" := rfl
example : result_2128ffcf33db_4 "省" "科学技术行政部门" true false false true = none := rfl
example : check_2128ffcf33db_4 "省" "科学技术行政部门" true true false = true := rfl
example : check_2128ffcf33db_4 "非列明层级" "科学技术行政部门" true true false = false := rfl
example : check_2128ffcf33db_4 "省" "其他机关" true true false = false := rfl
example : check_2128ffcf33db_4 "省" "科学技术行政部门" false true false = false := rfl
example : check_2128ffcf33db_4 "省" "科学技术行政部门" true true true = false := rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第五条（节选）　县级以上人民政府林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_1b3e925060c1_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1b3e925060c1_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1b3e925060c1_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_1b3e925060c1_5 (level office : String) (j a ex : Bool) :
    check_1b3e925060c1_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_1b3e925060c1_5, Bool.and_eq_true, and_assoc]

example : result_1b3e925060c1_5 "县级" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_1b3e925060c1_5 "县级" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_1b3e925060c1_5 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_1b3e925060c1_5 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_1b3e925060c1_5 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_1b3e925060c1_5 "县级" "其他机关" true true false = false := rfl
example : check_1b3e925060c1_5 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_1b3e925060c1_5 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第十六条（节选）　省人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1b3e925060c1_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1b3e925060c1_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1b3e925060c1_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1b3e925060c1_16 (level office : String) (j a ex : Bool) :
    check_1b3e925060c1_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府林业主管部门" := by
  simp [check_1b3e925060c1_16, Bool.and_eq_true, and_assoc]

example : result_1b3e925060c1_16 "省" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_1b3e925060c1_16 "省" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_1b3e925060c1_16 "省" "人民政府林业主管部门" true false false true = none := rfl
example : check_1b3e925060c1_16 "省" "人民政府林业主管部门" true true false = true := rfl
example : check_1b3e925060c1_16 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_1b3e925060c1_16 "省" "其他机关" true true false = false := rfl
example : check_1b3e925060c1_16 "省" "人民政府林业主管部门" false true false = false := rfl
example : check_1b3e925060c1_16 "省" "人民政府林业主管部门" true true true = false := rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第三十三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1b3e925060c1_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1b3e925060c1_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1b3e925060c1_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1b3e925060c1_33 (level office : String) (j a ex : Bool) :
    check_1b3e925060c1_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_1b3e925060c1_33, Bool.and_eq_true, and_assoc]

example : result_1b3e925060c1_33 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_1b3e925060c1_33 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_1b3e925060c1_33 "县级" "人民政府" true false false true = none := rfl
example : check_1b3e925060c1_33 "省级" "人民政府" true true false = true := rfl
example : check_1b3e925060c1_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_1b3e925060c1_33 "县级" "其他机关" true true false = false := rfl
example : check_1b3e925060c1_33 "县级" "人民政府" false true false = false := rfl
example : check_1b3e925060c1_33 "县级" "人民政府" true true true = false := rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十三条（节选）　县级以上人民政府消防救援机构应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0292a1a33743_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府消防救援机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0292a1a33743_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0292a1a33743_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0292a1a33743_13 (level office : String) (j a ex : Bool) :
    check_0292a1a33743_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府消防救援机构" := by
  simp [check_0292a1a33743_13, Bool.and_eq_true, and_assoc]

example : result_0292a1a33743_13 "县级" "人民政府消防救援机构" true true false true = some "有履职记录" := rfl
example : result_0292a1a33743_13 "县级" "人民政府消防救援机构" true true false false = some "未见履职记录" := rfl
example : result_0292a1a33743_13 "县级" "人民政府消防救援机构" true false false true = none := rfl
example : check_0292a1a33743_13 "省级" "人民政府消防救援机构" true true false = true := rfl
example : check_0292a1a33743_13 "非列明层级" "人民政府消防救援机构" true true false = false := rfl
example : check_0292a1a33743_13 "县级" "其他机关" true true false = false := rfl
example : check_0292a1a33743_13 "县级" "人民政府消防救援机构" false true false = false := rfl
example : check_0292a1a33743_13 "县级" "人民政府消防救援机构" true true true = false := rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十七条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_84aaa05e14de_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_84aaa05e14de_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_84aaa05e14de_37 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_84aaa05e14de_37 (level office : String) (j a ex : Bool) :
    check_84aaa05e14de_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_84aaa05e14de_37, Bool.and_eq_true, and_assoc]

example : result_84aaa05e14de_37 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_84aaa05e14de_37 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_84aaa05e14de_37 "省" "人民政府" true false false true = none := rfl
example : check_84aaa05e14de_37 "省" "人民政府" true true false = true := rfl
example : check_84aaa05e14de_37 "非列明层级" "人民政府" true true false = false := rfl
example : check_84aaa05e14de_37 "省" "其他机关" true true false = false := rfl
example : check_84aaa05e14de_37 "省" "人民政府" false true false = false := rfl
example : check_84aaa05e14de_37 "省" "人民政府" true true true = false := rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第二十八条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b5e8166d7f08_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b5e8166d7f08_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b5e8166d7f08_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b5e8166d7f08_28 (level office : String) (j a ex : Bool) :
    check_b5e8166d7f08_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_b5e8166d7f08_28, Bool.and_eq_true, and_assoc]

example : result_b5e8166d7f08_28 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_b5e8166d7f08_28 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_b5e8166d7f08_28 "省" "人民政府" true false false true = none := rfl
example : check_b5e8166d7f08_28 "省" "人民政府" true true false = true := rfl
example : check_b5e8166d7f08_28 "非列明层级" "人民政府" true true false = false := rfl
example : check_b5e8166d7f08_28 "省" "其他机关" true true false = false := rfl
example : check_b5e8166d7f08_28 "省" "人民政府" false true false = false := rfl
example : check_b5e8166d7f08_28 "省" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
