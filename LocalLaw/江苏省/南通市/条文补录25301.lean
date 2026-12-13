import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_dc288d5eb02b_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_dc288d5eb02b_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_dc288d5eb02b_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_dc288d5eb02b_25 (level office : String) (j a ex : Bool) :
    check_dc288d5eb02b_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_dc288d5eb02b_25, Bool.and_eq_true, and_assoc]

example : result_dc288d5eb02b_25 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_dc288d5eb02b_25 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_dc288d5eb02b_25 "市" "人民政府" true false false true = none := rfl
example : check_dc288d5eb02b_25 "区" "人民政府" true true false = true := rfl
example : check_dc288d5eb02b_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_dc288d5eb02b_25 "市" "其他机关" true true false = false := rfl
example : check_dc288d5eb02b_25 "市" "人民政府" false true false = false := rfl
example : check_dc288d5eb02b_25 "市" "人民政府" true true true = false := rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第十二条（节选）　市、县（市、区）人民政府可以根据公共安全需要
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_c4bf616964bd_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c4bf616964bd_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c4bf616964bd_12 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_c4bf616964bd_12 (level office : String) (j a ex : Bool) :
    check_c4bf616964bd_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_c4bf616964bd_12, Bool.and_eq_true, and_assoc]

example : result_c4bf616964bd_12 "市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_c4bf616964bd_12 "市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_c4bf616964bd_12 "市" "人民政府" true false false true = none := rfl
example : check_c4bf616964bd_12 "区" "人民政府" true true false = true := rfl
example : check_c4bf616964bd_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_c4bf616964bd_12 "市" "其他机关" true true false = false := rfl
example : check_c4bf616964bd_12 "市" "人民政府" false true false = false := rfl
example : check_c4bf616964bd_12 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
