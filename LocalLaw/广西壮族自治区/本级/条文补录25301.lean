import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十条（节选）　自治区人民政府负责组织领导自贸试验区建设和管理工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_c0adb6b0108b_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c0adb6b0108b_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c0adb6b0108b_10 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_c0adb6b0108b_10 (level office : String) (j a ex : Bool) :
    check_c0adb6b0108b_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府" := by
  simp [check_c0adb6b0108b_10, Bool.and_eq_true, and_assoc]

example : result_c0adb6b0108b_10 "自治区" "人民政府" true true false true = some "有办理记录" := rfl
example : result_c0adb6b0108b_10 "自治区" "人民政府" true true false false = some "无办理记录" := rfl
example : result_c0adb6b0108b_10 "自治区" "人民政府" true false false true = none := rfl
example : check_c0adb6b0108b_10 "自治区" "人民政府" true true false = true := rfl
example : check_c0adb6b0108b_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_c0adb6b0108b_10 "自治区" "其他机关" true true false = false := rfl
example : check_c0adb6b0108b_10 "自治区" "人民政府" false true false = false := rfl
example : check_c0adb6b0108b_10 "自治区" "人民政府" true true true = false := rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十一条（节选）　县级以上人民政府应当采取措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3caa8f7fb4e6_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3caa8f7fb4e6_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3caa8f7fb4e6_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3caa8f7fb4e6_21 (level office : String) (j a ex : Bool) :
    check_3caa8f7fb4e6_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3caa8f7fb4e6_21, Bool.and_eq_true, and_assoc]

example : result_3caa8f7fb4e6_21 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3caa8f7fb4e6_21 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3caa8f7fb4e6_21 "县级" "人民政府" true false false true = none := rfl
example : check_3caa8f7fb4e6_21 "省级" "人民政府" true true false = true := rfl
example : check_3caa8f7fb4e6_21 "非列明层级" "人民政府" true true false = false := rfl
example : check_3caa8f7fb4e6_21 "县级" "其他机关" true true false = false := rfl
example : check_3caa8f7fb4e6_21 "县级" "人民政府" false true false = false := rfl
example : check_3caa8f7fb4e6_21 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十条（节选）　自治区人民政府药品监督管理部门应当简化批准手续
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3caa8f7fb4e6_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3caa8f7fb4e6_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3caa8f7fb4e6_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3caa8f7fb4e6_30 (level office : String) (j a ex : Bool) :
    check_3caa8f7fb4e6_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_3caa8f7fb4e6_30, Bool.and_eq_true, and_assoc]

example : result_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" true true false true = some "有履职记录" := rfl
example : result_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" true true false = true := rfl
example : check_3caa8f7fb4e6_30 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_3caa8f7fb4e6_30 "自治区" "其他机关" true true false = false := rfl
example : check_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" false true false = false := rfl
example : check_3caa8f7fb4e6_30 "自治区" "人民政府药品监督管理部门" true true true = false := rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十九条（节选）　县级以上人民政府农业农村主管部门应当根据当地产业发展需求
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d4664004c6ae_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d4664004c6ae_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d4664004c6ae_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d4664004c6ae_29 (level office : String) (j a ex : Bool) :
    check_d4664004c6ae_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d4664004c6ae_29, Bool.and_eq_true, and_assoc]

example : result_d4664004c6ae_29 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_d4664004c6ae_29 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_d4664004c6ae_29 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d4664004c6ae_29 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d4664004c6ae_29 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d4664004c6ae_29 "县级" "其他机关" true true false = false := rfl
example : check_d4664004c6ae_29 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d4664004c6ae_29 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_3 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3e6731c08208_3, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_3 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_3 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_3 "县级" "人民政府" true false false true = none := rfl
example : check_3e6731c08208_3 "省级" "人民政府" true true false = true := rfl
example : check_3e6731c08208_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_3e6731c08208_3 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_3 "县级" "人民政府" false true false = false := rfl
example : check_3e6731c08208_3 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_3e6731c08208_4 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_4, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_4 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_3e6731c08208_4 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_3e6731c08208_4 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_4 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_4 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_4 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_4 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第八条（节选）　自治区人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_8 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_8, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_8 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_8 "自治区" "其他机关" true true false = false := rfl
example : check_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_8 "自治区" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十条（节选）　设区的市、县级人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市级", "县级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_10 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市级", "县级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_10, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_10 "设区的市级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_10 "设区的市级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_10 "设区的市级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_10 "县级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_10 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_10 "设区的市级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_10 "设区的市级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_10 "设区的市级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十三条（节选）　自治区人民政府农业农村主管部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_13 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_3e6731c08208_13 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_13, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" true true false true = some "已行使选择权" := rfl
example : result_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" true true false false = some "未行使选择权" := rfl
example : result_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_13 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_13 "自治区" "其他机关" true true false = false := rfl
example : check_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_13 "自治区" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十四条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_14 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_14, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_14 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_14 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_14 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_14 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_14 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_14 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_14 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_14 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十三条（节选）　县级以上人民政府卫生健康和农业农村、野生动物保护等主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康和农业农村、野生动物保护等主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_23 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康和农业农村、野生动物保护等主管部门" := by
  simp [check_3e6731c08208_23, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_23 "县级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_23 "县级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_23 "县级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true false false true = none := rfl
example : check_3e6731c08208_23 "省级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true true false = true := rfl
example : check_3e6731c08208_23 "非列明层级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true true false = false := rfl
example : check_3e6731c08208_23 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_23 "县级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" false true false = false := rfl
example : check_3e6731c08208_23 "县级" "人民政府卫生健康和农业农村、野生动物保护等主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十四条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_24 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_24 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_24 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_24 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_24 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_24, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_24 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_24 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_24 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_24 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_24 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_24 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_24 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_24 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_25 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3e6731c08208_25, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_25 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_25 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_25 "县级" "人民政府" true false false true = none := rfl
example : check_3e6731c08208_25 "省级" "人民政府" true true false = true := rfl
example : check_3e6731c08208_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_3e6731c08208_25 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_25 "县级" "人民政府" false true false = false := rfl
example : check_3e6731c08208_25 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十七条（节选）　县级人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3e6731c08208_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3e6731c08208_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3e6731c08208_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3e6731c08208_27 (level office : String) (j a ex : Bool) :
    check_3e6731c08208_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3e6731c08208_27, Bool.and_eq_true, and_assoc]

example : result_3e6731c08208_27 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_3e6731c08208_27 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_3e6731c08208_27 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3e6731c08208_27 "县级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3e6731c08208_27 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3e6731c08208_27 "县级" "其他机关" true true false = false := rfl
example : check_3e6731c08208_27 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3e6731c08208_27 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4857007dc93b_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4857007dc93b_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4857007dc93b_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4857007dc93b_5 (level office : String) (j a ex : Bool) :
    check_4857007dc93b_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4857007dc93b_5, Bool.and_eq_true, and_assoc]

example : result_4857007dc93b_5 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4857007dc93b_5 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4857007dc93b_5 "县级" "人民政府" true false false true = none := rfl
example : check_4857007dc93b_5 "省级" "人民政府" true true false = true := rfl
example : check_4857007dc93b_5 "非列明层级" "人民政府" true true false = false := rfl
example : check_4857007dc93b_5 "县级" "其他机关" true true false = false := rfl
example : check_4857007dc93b_5 "县级" "人民政府" false true false = false := rfl
example : check_4857007dc93b_5 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十一条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4857007dc93b_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4857007dc93b_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4857007dc93b_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4857007dc93b_11 (level office : String) (j a ex : Bool) :
    check_4857007dc93b_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4857007dc93b_11, Bool.and_eq_true, and_assoc]

example : result_4857007dc93b_11 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4857007dc93b_11 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4857007dc93b_11 "县级" "人民政府" true false false true = none := rfl
example : check_4857007dc93b_11 "省级" "人民政府" true true false = true := rfl
example : check_4857007dc93b_11 "非列明层级" "人民政府" true true false = false := rfl
example : check_4857007dc93b_11 "县级" "其他机关" true true false = false := rfl
example : check_4857007dc93b_11 "县级" "人民政府" false true false = false := rfl
example : check_4857007dc93b_11 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十四条（节选）　县级以上人民政府教育部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4857007dc93b_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府教育部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4857007dc93b_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4857007dc93b_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4857007dc93b_14 (level office : String) (j a ex : Bool) :
    check_4857007dc93b_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府教育部门" := by
  simp [check_4857007dc93b_14, Bool.and_eq_true, and_assoc]

example : result_4857007dc93b_14 "县级" "人民政府教育部门" true true false true = some "有履职记录" := rfl
example : result_4857007dc93b_14 "县级" "人民政府教育部门" true true false false = some "未见履职记录" := rfl
example : result_4857007dc93b_14 "县级" "人民政府教育部门" true false false true = none := rfl
example : check_4857007dc93b_14 "省级" "人民政府教育部门" true true false = true := rfl
example : check_4857007dc93b_14 "非列明层级" "人民政府教育部门" true true false = false := rfl
example : check_4857007dc93b_14 "县级" "其他机关" true true false = false := rfl
example : check_4857007dc93b_14 "县级" "人民政府教育部门" false true false = false := rfl
example : check_4857007dc93b_14 "县级" "人民政府教育部门" true true true = false := rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十五条（节选）　县级以上人民政府司法行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4857007dc93b_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府司法行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4857007dc93b_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4857007dc93b_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4857007dc93b_15 (level office : String) (j a ex : Bool) :
    check_4857007dc93b_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府司法行政部门" := by
  simp [check_4857007dc93b_15, Bool.and_eq_true, and_assoc]

example : result_4857007dc93b_15 "县级" "人民政府司法行政部门" true true false true = some "有履职记录" := rfl
example : result_4857007dc93b_15 "县级" "人民政府司法行政部门" true true false false = some "未见履职记录" := rfl
example : result_4857007dc93b_15 "县级" "人民政府司法行政部门" true false false true = none := rfl
example : check_4857007dc93b_15 "省级" "人民政府司法行政部门" true true false = true := rfl
example : check_4857007dc93b_15 "非列明层级" "人民政府司法行政部门" true true false = false := rfl
example : check_4857007dc93b_15 "县级" "其他机关" true true false = false := rfl
example : check_4857007dc93b_15 "县级" "人民政府司法行政部门" false true false = false := rfl
example : check_4857007dc93b_15 "县级" "人民政府司法行政部门" true true true = false := rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十六条（节选）　县级以上人民政府卫生健康部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4857007dc93b_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4857007dc93b_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4857007dc93b_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4857007dc93b_16 (level office : String) (j a ex : Bool) :
    check_4857007dc93b_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康部门" := by
  simp [check_4857007dc93b_16, Bool.and_eq_true, and_assoc]

example : result_4857007dc93b_16 "县级" "人民政府卫生健康部门" true true false true = some "有履职记录" := rfl
example : result_4857007dc93b_16 "县级" "人民政府卫生健康部门" true true false false = some "未见履职记录" := rfl
example : result_4857007dc93b_16 "县级" "人民政府卫生健康部门" true false false true = none := rfl
example : check_4857007dc93b_16 "省级" "人民政府卫生健康部门" true true false = true := rfl
example : check_4857007dc93b_16 "非列明层级" "人民政府卫生健康部门" true true false = false := rfl
example : check_4857007dc93b_16 "县级" "其他机关" true true false = false := rfl
example : check_4857007dc93b_16 "县级" "人民政府卫生健康部门" false true false = false := rfl
example : check_4857007dc93b_16 "县级" "人民政府卫生健康部门" true true true = false := rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第七条（节选）　县级以上人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a1748d8fa2ae_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a1748d8fa2ae_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a1748d8fa2ae_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a1748d8fa2ae_7 (level office : String) (j a ex : Bool) :
    check_a1748d8fa2ae_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_a1748d8fa2ae_7, Bool.and_eq_true, and_assoc]

example : result_a1748d8fa2ae_7 "县级" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_a1748d8fa2ae_7 "县级" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_a1748d8fa2ae_7 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_a1748d8fa2ae_7 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_a1748d8fa2ae_7 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_a1748d8fa2ae_7 "县级" "其他机关" true true false = false := rfl
example : check_a1748d8fa2ae_7 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_a1748d8fa2ae_7 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第四条（节选）　自治区人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_869e5ca53212_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_869e5ca53212_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_869e5ca53212_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_869e5ca53212_4 (level office : String) (j a ex : Bool) :
    check_869e5ca53212_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_869e5ca53212_4, Bool.and_eq_true, and_assoc]

example : result_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_869e5ca53212_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_869e5ca53212_4 "自治区" "其他机关" true true false = false := rfl
example : check_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" false true false = false := rfl
example : check_869e5ca53212_4 "自治区" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bb557d6e4999_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bb557d6e4999_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bb557d6e4999_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bb557d6e4999_30 (level office : String) (j a ex : Bool) :
    check_bb557d6e4999_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_bb557d6e4999_30, Bool.and_eq_true, and_assoc]

example : result_bb557d6e4999_30 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_bb557d6e4999_30 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_bb557d6e4999_30 "县级" "人民政府" true false false true = none := rfl
example : check_bb557d6e4999_30 "省级" "人民政府" true true false = true := rfl
example : check_bb557d6e4999_30 "非列明层级" "人民政府" true true false = false := rfl
example : check_bb557d6e4999_30 "县级" "其他机关" true true false = false := rfl
example : check_bb557d6e4999_30 "县级" "人民政府" false true false = false := rfl
example : check_bb557d6e4999_30 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十九条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_84890e31113d_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_84890e31113d_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_84890e31113d_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_84890e31113d_29 (level office : String) (j a ex : Bool) :
    check_84890e31113d_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_84890e31113d_29, Bool.and_eq_true, and_assoc]

example : result_84890e31113d_29 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_84890e31113d_29 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_84890e31113d_29 "县级" "人民政府" true false false true = none := rfl
example : check_84890e31113d_29 "省级" "人民政府" true true false = true := rfl
example : check_84890e31113d_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_84890e31113d_29 "县级" "其他机关" true true false = false := rfl
example : check_84890e31113d_29 "县级" "人民政府" false true false = false := rfl
example : check_84890e31113d_29 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十三条（节选）　县级以上人民政府可以根据红色资源保护传承需要，在自愿、平等协商的基础上通过划转、购买、接受捐赠、依法交换等方式取得红色资源所有权，或者在产权不变的条件下通过合理补偿、租赁等方式保护传承红色资源
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_0e52eec342f2_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0e52eec342f2_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0e52eec342f2_23 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_0e52eec342f2_23 (level office : String) (j a ex : Bool) :
    check_0e52eec342f2_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_0e52eec342f2_23, Bool.and_eq_true, and_assoc]

example : result_0e52eec342f2_23 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_0e52eec342f2_23 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_0e52eec342f2_23 "县级" "人民政府" true false false true = none := rfl
example : check_0e52eec342f2_23 "省级" "人民政府" true true false = true := rfl
example : check_0e52eec342f2_23 "非列明层级" "人民政府" true true false = false := rfl
example : check_0e52eec342f2_23 "县级" "其他机关" true true false = false := rfl
example : check_0e52eec342f2_23 "县级" "人民政府" false true false = false := rfl
example : check_0e52eec342f2_23 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十六条（节选）　县级以上人民政府卫生健康行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6bd0c9510954_36 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6bd0c9510954_36 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6bd0c9510954_36 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6bd0c9510954_36 (level office : String) (j a ex : Bool) :
    check_6bd0c9510954_36 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康行政部门" := by
  simp [check_6bd0c9510954_36, Bool.and_eq_true, and_assoc]

example : result_6bd0c9510954_36 "县级" "人民政府卫生健康行政部门" true true false true = some "有履职记录" := rfl
example : result_6bd0c9510954_36 "县级" "人民政府卫生健康行政部门" true true false false = some "未见履职记录" := rfl
example : result_6bd0c9510954_36 "县级" "人民政府卫生健康行政部门" true false false true = none := rfl
example : check_6bd0c9510954_36 "省级" "人民政府卫生健康行政部门" true true false = true := rfl
example : check_6bd0c9510954_36 "非列明层级" "人民政府卫生健康行政部门" true true false = false := rfl
example : check_6bd0c9510954_36 "县级" "其他机关" true true false = false := rfl
example : check_6bd0c9510954_36 "县级" "人民政府卫生健康行政部门" false true false = false := rfl
example : check_6bd0c9510954_36 "县级" "人民政府卫生健康行政部门" true true true = false := rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三条（节选）　县级以上人民政府应当根据蚕业发展需要
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_8917d8171631_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_8917d8171631_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_8917d8171631_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_8917d8171631_3 (level office : String) (j a ex : Bool) :
    check_8917d8171631_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_8917d8171631_3, Bool.and_eq_true, and_assoc]

example : result_8917d8171631_3 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_8917d8171631_3 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_8917d8171631_3 "县级" "人民政府" true false false true = none := rfl
example : check_8917d8171631_3 "省级" "人民政府" true true false = true := rfl
example : check_8917d8171631_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_8917d8171631_3 "县级" "其他机关" true true false = false := rfl
example : check_8917d8171631_3 "县级" "人民政府" false true false = false := rfl
example : check_8917d8171631_3 "县级" "人民政府" true true true = false := rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第六条（节选）　自治区人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_8917d8171631_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_8917d8171631_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_8917d8171631_6 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_8917d8171631_6 (level office : String) (j a ex : Bool) :
    check_8917d8171631_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_8917d8171631_6, Bool.and_eq_true, and_assoc]

example : result_8917d8171631_6 "自治区" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_8917d8171631_6 "自治区" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_8917d8171631_6 "自治区" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_8917d8171631_6 "自治区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_8917d8171631_6 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_8917d8171631_6 "自治区" "其他机关" true true false = false := rfl
example : check_8917d8171631_6 "自治区" "人民政府农业农村主管部门" false true false = false := rfl
example : check_8917d8171631_6 "自治区" "人民政府农业农村主管部门" true true true = false := rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第六条（节选）　县级以上卫生行政部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_bb4dc76cee02_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bb4dc76cee02_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bb4dc76cee02_6 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_bb4dc76cee02_6 (level office : String) (j a ex : Bool) :
    check_bb4dc76cee02_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "卫生行政部门" := by
  simp [check_bb4dc76cee02_6, Bool.and_eq_true, and_assoc]

example : result_bb4dc76cee02_6 "县级" "卫生行政部门" true true false true = some "已行使选择权" := rfl
example : result_bb4dc76cee02_6 "县级" "卫生行政部门" true true false false = some "未行使选择权" := rfl
example : result_bb4dc76cee02_6 "县级" "卫生行政部门" true false false true = none := rfl
example : check_bb4dc76cee02_6 "省级" "卫生行政部门" true true false = true := rfl
example : check_bb4dc76cee02_6 "非列明层级" "卫生行政部门" true true false = false := rfl
example : check_bb4dc76cee02_6 "县级" "其他机关" true true false = false := rfl
example : check_bb4dc76cee02_6 "县级" "卫生行政部门" false true false = false := rfl
example : check_bb4dc76cee02_6 "县级" "卫生行政部门" true true true = false := rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十四条（节选）　自治区人民政府野生动物保护主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f0b12360e673_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府野生动物保护主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f0b12360e673_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f0b12360e673_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f0b12360e673_14 (level office : String) (j a ex : Bool) :
    check_f0b12360e673_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府野生动物保护主管部门" := by
  simp [check_f0b12360e673_14, Bool.and_eq_true, and_assoc]

example : result_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" true true false true = some "有履职记录" := rfl
example : result_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" true true false false = some "未见履职记录" := rfl
example : result_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" true false false true = none := rfl
example : check_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" true true false = true := rfl
example : check_f0b12360e673_14 "非列明层级" "人民政府野生动物保护主管部门" true true false = false := rfl
example : check_f0b12360e673_14 "自治区" "其他机关" true true false = false := rfl
example : check_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" false true false = false := rfl
example : check_f0b12360e673_14 "自治区" "人民政府野生动物保护主管部门" true true true = false := rfl

end LocalLaw.Supplement
