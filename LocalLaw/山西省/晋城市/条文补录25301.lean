import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当依托区域医疗健康信息平台
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e566fd6e885a_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e566fd6e885a_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e566fd6e885a_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e566fd6e885a_38 (level office : String) (j a ex : Bool) :
    check_e566fd6e885a_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_e566fd6e885a_38, Bool.and_eq_true, and_assoc]

example : result_e566fd6e885a_38 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e566fd6e885a_38 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e566fd6e885a_38 "市" "人民政府" true false false true = none := rfl
example : check_e566fd6e885a_38 "区" "人民政府" true true false = true := rfl
example : check_e566fd6e885a_38 "非列明层级" "人民政府" true true false = false := rfl
example : check_e566fd6e885a_38 "市" "其他机关" true true false = false := rfl
example : check_e566fd6e885a_38 "市" "人民政府" false true false = false := rfl
example : check_e566fd6e885a_38 "市" "人民政府" true true true = false := rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十九条（节选）　市、县（市、区）人民政府可以根据大气污染治理需要
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_4a6dbf91c731_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a6dbf91c731_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a6dbf91c731_29 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_4a6dbf91c731_29 (level office : String) (j a ex : Bool) :
    check_4a6dbf91c731_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_4a6dbf91c731_29, Bool.and_eq_true, and_assoc]

example : result_4a6dbf91c731_29 "市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_4a6dbf91c731_29 "市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_4a6dbf91c731_29 "市" "人民政府" true false false true = none := rfl
example : check_4a6dbf91c731_29 "区" "人民政府" true true false = true := rfl
example : check_4a6dbf91c731_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_4a6dbf91c731_29 "市" "其他机关" true true false = false := rfl
example : check_4a6dbf91c731_29 "市" "人民政府" false true false = false := rfl
example : check_4a6dbf91c731_29 "市" "人民政府" true true true = false := rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十三条（节选）　市城市管理部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e810d1c5a589_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "城市管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e810d1c5a589_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e810d1c5a589_13 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e810d1c5a589_13 (level office : String) (j a ex : Bool) :
    check_e810d1c5a589_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "城市管理部门" := by
  simp [check_e810d1c5a589_13, Bool.and_eq_true, and_assoc]

example : result_e810d1c5a589_13 "市" "城市管理部门" true true false true = some "有办理记录" := rfl
example : result_e810d1c5a589_13 "市" "城市管理部门" true true false false = some "无办理记录" := rfl
example : result_e810d1c5a589_13 "市" "城市管理部门" true false false true = none := rfl
example : check_e810d1c5a589_13 "市" "城市管理部门" true true false = true := rfl
example : check_e810d1c5a589_13 "非列明层级" "城市管理部门" true true false = false := rfl
example : check_e810d1c5a589_13 "市" "其他机关" true true false = false := rfl
example : check_e810d1c5a589_13 "市" "城市管理部门" false true false = false := rfl
example : check_e810d1c5a589_13 "市" "城市管理部门" true true true = false := rfl

end LocalLaw.Supplement
