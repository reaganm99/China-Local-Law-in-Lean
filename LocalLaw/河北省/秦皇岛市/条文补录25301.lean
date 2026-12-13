import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第十六条（节选）　市、县（区）人民政府应当加强沿海防护林的权属管理，由不动产登记机构对林地和林地上的森林、林木的所有权、使用权，统一登记造册，核发证书
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ca4279ab4aa8_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ca4279ab4aa8_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ca4279ab4aa8_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ca4279ab4aa8_16 (level office : String) (j a ex : Bool) :
    check_ca4279ab4aa8_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "人民政府" := by
  simp [check_ca4279ab4aa8_16, Bool.and_eq_true, and_assoc]

example : result_ca4279ab4aa8_16 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ca4279ab4aa8_16 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ca4279ab4aa8_16 "市" "人民政府" true false false true = none := rfl
example : check_ca4279ab4aa8_16 "区" "人民政府" true true false = true := rfl
example : check_ca4279ab4aa8_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_ca4279ab4aa8_16 "市" "其他机关" true true false = false := rfl
example : check_ca4279ab4aa8_16 "市" "人民政府" false true false = false := rfl
example : check_ca4279ab4aa8_16 "市" "人民政府" true true true = false := rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第二十条（节选）　县（区）人民政府应当在沿海防护林边界设置保护标志，任何单位和个人不得破坏或者擅自移动沿海防护林保护标志
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ca4279ab4aa8_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ca4279ab4aa8_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ca4279ab4aa8_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ca4279ab4aa8_20 (level office : String) (j a ex : Bool) :
    check_ca4279ab4aa8_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "区"] ∧ office = "人民政府" := by
  simp [check_ca4279ab4aa8_20, Bool.and_eq_true, and_assoc]

example : result_ca4279ab4aa8_20 "县" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ca4279ab4aa8_20 "县" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ca4279ab4aa8_20 "县" "人民政府" true false false true = none := rfl
example : check_ca4279ab4aa8_20 "区" "人民政府" true true false = true := rfl
example : check_ca4279ab4aa8_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_ca4279ab4aa8_20 "县" "其他机关" true true false = false := rfl
example : check_ca4279ab4aa8_20 "县" "人民政府" false true false = false := rfl
example : check_ca4279ab4aa8_20 "县" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
