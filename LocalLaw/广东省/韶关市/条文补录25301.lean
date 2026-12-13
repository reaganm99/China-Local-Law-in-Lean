import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文节选
第五条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_04b8ec46e703_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_04b8ec46e703_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_04b8ec46e703_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_04b8ec46e703_5 (level office : String) (j a ex : Bool) :
    check_04b8ec46e703_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_04b8ec46e703_5, Bool.and_eq_true, and_assoc]

example : result_04b8ec46e703_5 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_04b8ec46e703_5 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_04b8ec46e703_5 "市" "人民政府" true false false true = none := rfl
example : check_04b8ec46e703_5 "市" "人民政府" true true false = true := rfl
example : check_04b8ec46e703_5 "非列明层级" "人民政府" true true false = false := rfl
example : check_04b8ec46e703_5 "市" "其他机关" true true false = false := rfl
example : check_04b8ec46e703_5 "市" "人民政府" false true false = false := rfl
example : check_04b8ec46e703_5 "市" "人民政府" true true true = false := rfl

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文节选
第七条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_04b8ec46e703_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_04b8ec46e703_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_04b8ec46e703_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_04b8ec46e703_7 (level office : String) (j a ex : Bool) :
    check_04b8ec46e703_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_04b8ec46e703_7, Bool.and_eq_true, and_assoc]

example : result_04b8ec46e703_7 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_04b8ec46e703_7 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_04b8ec46e703_7 "市" "人民政府" true false false true = none := rfl
example : check_04b8ec46e703_7 "市" "人民政府" true true false = true := rfl
example : check_04b8ec46e703_7 "非列明层级" "人民政府" true true false = false := rfl
example : check_04b8ec46e703_7 "市" "其他机关" true true false = false := rfl
example : check_04b8ec46e703_7 "市" "人民政府" false true false = false := rfl
example : check_04b8ec46e703_7 "市" "人民政府" true true true = false := rfl

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文节选
第十条（节选）　市林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_04b8ec46e703_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_04b8ec46e703_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_04b8ec46e703_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_04b8ec46e703_10 (level office : String) (j a ex : Bool) :
    check_04b8ec46e703_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "林业主管部门" := by
  simp [check_04b8ec46e703_10, Bool.and_eq_true, and_assoc]

example : result_04b8ec46e703_10 "市" "林业主管部门" true true false true = some "有履职记录" := rfl
example : result_04b8ec46e703_10 "市" "林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_04b8ec46e703_10 "市" "林业主管部门" true false false true = none := rfl
example : check_04b8ec46e703_10 "市" "林业主管部门" true true false = true := rfl
example : check_04b8ec46e703_10 "非列明层级" "林业主管部门" true true false = false := rfl
example : check_04b8ec46e703_10 "市" "其他机关" true true false = false := rfl
example : check_04b8ec46e703_10 "市" "林业主管部门" false true false = false := rfl
example : check_04b8ec46e703_10 "市" "林业主管部门" true true true = false := rfl

end LocalLaw.Supplement
