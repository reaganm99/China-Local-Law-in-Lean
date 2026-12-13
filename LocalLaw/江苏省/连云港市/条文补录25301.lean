import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十二条（节选）　县（区）人民政府应当根据本地情况，决定在特定农贸市场禁止家畜家禽活体交易
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_066b49700ce5_22 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_066b49700ce5_22 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_066b49700ce5_22 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_066b49700ce5_22 (level office : String) (j a ex : Bool) :
    check_066b49700ce5_22 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "区"] ∧ office = "人民政府" := by
  simp [check_066b49700ce5_22, Bool.and_eq_true, and_assoc]

example : result_066b49700ce5_22 "县" "人民政府" true true false true = some "有履职记录" := rfl
example : result_066b49700ce5_22 "县" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_066b49700ce5_22 "县" "人民政府" true false false true = none := rfl
example : check_066b49700ce5_22 "区" "人民政府" true true false = true := rfl
example : check_066b49700ce5_22 "非列明层级" "人民政府" true true false = false := rfl
example : check_066b49700ce5_22 "县" "其他机关" true true false = false := rfl
example : check_066b49700ce5_22 "县" "人民政府" false true false = false := rfl
example : check_066b49700ce5_22 "县" "人民政府" true true true = false := rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十条（节选）　市、县（区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_7040f54ed273_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7040f54ed273_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7040f54ed273_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_7040f54ed273_10 (level office : String) (j a ex : Bool) :
    check_7040f54ed273_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "人民政府" := by
  simp [check_7040f54ed273_10, Bool.and_eq_true, and_assoc]

example : result_7040f54ed273_10 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_7040f54ed273_10 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_7040f54ed273_10 "市" "人民政府" true false false true = none := rfl
example : check_7040f54ed273_10 "区" "人民政府" true true false = true := rfl
example : check_7040f54ed273_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_7040f54ed273_10 "市" "其他机关" true true false = false := rfl
example : check_7040f54ed273_10 "市" "人民政府" false true false = false := rfl
example : check_7040f54ed273_10 "市" "人民政府" true true true = false := rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第二十条（节选）　市、县（区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_2a7c3c549887_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2a7c3c549887_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2a7c3c549887_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_2a7c3c549887_20 (level office : String) (j a ex : Bool) :
    check_2a7c3c549887_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "人民政府" := by
  simp [check_2a7c3c549887_20, Bool.and_eq_true, and_assoc]

example : result_2a7c3c549887_20 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_2a7c3c549887_20 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_2a7c3c549887_20 "市" "人民政府" true false false true = none := rfl
example : check_2a7c3c549887_20 "区" "人民政府" true true false = true := rfl
example : check_2a7c3c549887_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_2a7c3c549887_20 "市" "其他机关" true true false = false := rfl
example : check_2a7c3c549887_20 "市" "人民政府" false true false = false := rfl
example : check_2a7c3c549887_20 "市" "人民政府" true true true = false := rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十五条（节选）　市、县（区）文物行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_8d82ef973d90_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "文物行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_8d82ef973d90_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_8d82ef973d90_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_8d82ef973d90_15 (level office : String) (j a ex : Bool) :
    check_8d82ef973d90_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "文物行政主管部门" := by
  simp [check_8d82ef973d90_15, Bool.and_eq_true, and_assoc]

example : result_8d82ef973d90_15 "市" "文物行政主管部门" true true false true = some "有履职记录" := rfl
example : result_8d82ef973d90_15 "市" "文物行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_8d82ef973d90_15 "市" "文物行政主管部门" true false false true = none := rfl
example : check_8d82ef973d90_15 "区" "文物行政主管部门" true true false = true := rfl
example : check_8d82ef973d90_15 "非列明层级" "文物行政主管部门" true true false = false := rfl
example : check_8d82ef973d90_15 "市" "其他机关" true true false = false := rfl
example : check_8d82ef973d90_15 "市" "文物行政主管部门" false true false = false := rfl
example : check_8d82ef973d90_15 "市" "文物行政主管部门" true true true = false := rfl

end LocalLaw.Supplement
