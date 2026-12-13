import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第三条（节选）　市人民政府负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_61f5ef844891_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_61f5ef844891_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_61f5ef844891_3 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_61f5ef844891_3 (level office : String) (j a ex : Bool) :
    check_61f5ef844891_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_61f5ef844891_3, Bool.and_eq_true, and_assoc]

example : result_61f5ef844891_3 "市" "人民政府" true true false true = some "有办理记录" := rfl
example : result_61f5ef844891_3 "市" "人民政府" true true false false = some "无办理记录" := rfl
example : result_61f5ef844891_3 "市" "人民政府" true false false true = none := rfl
example : check_61f5ef844891_3 "市" "人民政府" true true false = true := rfl
example : check_61f5ef844891_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_61f5ef844891_3 "市" "其他机关" true true false = false := rfl
example : check_61f5ef844891_3 "市" "人民政府" false true false = false := rfl
example : check_61f5ef844891_3 "市" "人民政府" true true true = false := rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第五条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_61f5ef844891_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_61f5ef844891_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_61f5ef844891_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_61f5ef844891_5 (level office : String) (j a ex : Bool) :
    check_61f5ef844891_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_61f5ef844891_5, Bool.and_eq_true, and_assoc]

example : result_61f5ef844891_5 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_61f5ef844891_5 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_61f5ef844891_5 "市" "人民政府" true false false true = none := rfl
example : check_61f5ef844891_5 "市" "人民政府" true true false = true := rfl
example : check_61f5ef844891_5 "非列明层级" "人民政府" true true false = false := rfl
example : check_61f5ef844891_5 "市" "其他机关" true true false = false := rfl
example : check_61f5ef844891_5 "市" "人民政府" false true false = false := rfl
example : check_61f5ef844891_5 "市" "人民政府" true true true = false := rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第六条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_61f5ef844891_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_61f5ef844891_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_61f5ef844891_6 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_61f5ef844891_6 (level office : String) (j a ex : Bool) :
    check_61f5ef844891_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_61f5ef844891_6, Bool.and_eq_true, and_assoc]

example : result_61f5ef844891_6 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_61f5ef844891_6 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_61f5ef844891_6 "市" "人民政府" true false false true = none := rfl
example : check_61f5ef844891_6 "市" "人民政府" true true false = true := rfl
example : check_61f5ef844891_6 "非列明层级" "人民政府" true true false = false := rfl
example : check_61f5ef844891_6 "市" "其他机关" true true false = false := rfl
example : check_61f5ef844891_6 "市" "人民政府" false true false = false := rfl
example : check_61f5ef844891_6 "市" "人民政府" true true true = false := rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第十三条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_61f5ef844891_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_61f5ef844891_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_61f5ef844891_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_61f5ef844891_13 (level office : String) (j a ex : Bool) :
    check_61f5ef844891_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_61f5ef844891_13, Bool.and_eq_true, and_assoc]

example : result_61f5ef844891_13 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_61f5ef844891_13 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_61f5ef844891_13 "市" "人民政府" true false false true = none := rfl
example : check_61f5ef844891_13 "市" "人民政府" true true false = true := rfl
example : check_61f5ef844891_13 "非列明层级" "人民政府" true true false = false := rfl
example : check_61f5ef844891_13 "市" "其他机关" true true false = false := rfl
example : check_61f5ef844891_13 "市" "人民政府" false true false = false := rfl
example : check_61f5ef844891_13 "市" "人民政府" true true true = false := rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十一条（节选）　市科技、发展改革、工业和信息化等有关主管部门应当统筹规划、科学布局
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_290cf068bc0e_31 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "科技、发展改革、工业和信息化等有关主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_290cf068bc0e_31 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_290cf068bc0e_31 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_290cf068bc0e_31 (level office : String) (j a ex : Bool) :
    check_290cf068bc0e_31 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "科技、发展改革、工业和信息化等有关主管部门" := by
  simp [check_290cf068bc0e_31, Bool.and_eq_true, and_assoc]

example : result_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" true true false true = some "有履职记录" := rfl
example : result_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" true true false false = some "未见履职记录" := rfl
example : result_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" true false false true = none := rfl
example : check_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" true true false = true := rfl
example : check_290cf068bc0e_31 "非列明层级" "科技、发展改革、工业和信息化等有关主管部门" true true false = false := rfl
example : check_290cf068bc0e_31 "市" "其他机关" true true false = false := rfl
example : check_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" false true false = false := rfl
example : check_290cf068bc0e_31 "市" "科技、发展改革、工业和信息化等有关主管部门" true true true = false := rfl

end LocalLaw.Supplement
