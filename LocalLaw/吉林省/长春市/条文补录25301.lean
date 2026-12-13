import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十八条（节选）　市、县（市）区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_fd0676113048_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_fd0676113048_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_fd0676113048_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_fd0676113048_38 (level office : String) (j a ex : Bool) :
    check_fd0676113048_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_fd0676113048_38, Bool.and_eq_true, and_assoc]

example : result_fd0676113048_38 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_fd0676113048_38 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_fd0676113048_38 "市" "人民政府" true false false true = none := rfl
example : check_fd0676113048_38 "区" "人民政府" true true false = true := rfl
example : check_fd0676113048_38 "非列明层级" "人民政府" true true false = false := rfl
example : check_fd0676113048_38 "市" "其他机关" true true false = false := rfl
example : check_fd0676113048_38 "市" "人民政府" false true false = false := rfl
example : check_fd0676113048_38 "市" "人民政府" true true true = false := rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十条（节选）　市、县（市）区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f608e370159b_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f608e370159b_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f608e370159b_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f608e370159b_30 (level office : String) (j a ex : Bool) :
    check_f608e370159b_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_f608e370159b_30, Bool.and_eq_true, and_assoc]

example : result_f608e370159b_30 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f608e370159b_30 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f608e370159b_30 "市" "人民政府" true false false true = none := rfl
example : check_f608e370159b_30 "区" "人民政府" true true false = true := rfl
example : check_f608e370159b_30 "非列明层级" "人民政府" true true false = false := rfl
example : check_f608e370159b_30 "市" "其他机关" true true false = false := rfl
example : check_f608e370159b_30 "市" "人民政府" false true false = false := rfl
example : check_f608e370159b_30 "市" "人民政府" true true true = false := rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十七条（节选）　市、县（市）区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_913c11d90d70_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_913c11d90d70_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_913c11d90d70_37 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_913c11d90d70_37 (level office : String) (j a ex : Bool) :
    check_913c11d90d70_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_913c11d90d70_37, Bool.and_eq_true, and_assoc]

example : result_913c11d90d70_37 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_913c11d90d70_37 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_913c11d90d70_37 "市" "人民政府" true false false true = none := rfl
example : check_913c11d90d70_37 "区" "人民政府" true true false = true := rfl
example : check_913c11d90d70_37 "非列明层级" "人民政府" true true false = false := rfl
example : check_913c11d90d70_37 "市" "其他机关" true true false = false := rfl
example : check_913c11d90d70_37 "市" "人民政府" false true false = false := rfl
example : check_913c11d90d70_37 "市" "人民政府" true true true = false := rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十九条（节选）　市、县（市）区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_61cff7ee9619_39 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_61cff7ee9619_39 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_61cff7ee9619_39 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_61cff7ee9619_39 (level office : String) (j a ex : Bool) :
    check_61cff7ee9619_39 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_61cff7ee9619_39, Bool.and_eq_true, and_assoc]

example : result_61cff7ee9619_39 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_61cff7ee9619_39 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_61cff7ee9619_39 "市" "人民政府" true false false true = none := rfl
example : check_61cff7ee9619_39 "区" "人民政府" true true false = true := rfl
example : check_61cff7ee9619_39 "非列明层级" "人民政府" true true false = false := rfl
example : check_61cff7ee9619_39 "市" "其他机关" true true false = false := rfl
example : check_61cff7ee9619_39 "市" "人民政府" false true false = false := rfl
example : check_61cff7ee9619_39 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
