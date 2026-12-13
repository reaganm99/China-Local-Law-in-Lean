import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d442be7e0010_53 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d442be7e0010_53 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d442be7e0010_53 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d442be7e0010_53 (level office : String) (j a ex : Bool) :
    check_d442be7e0010_53 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_d442be7e0010_53, Bool.and_eq_true, and_assoc]

example : result_d442be7e0010_53 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d442be7e0010_53 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d442be7e0010_53 "市" "人民政府" true false false true = none := rfl
example : check_d442be7e0010_53 "区" "人民政府" true true false = true := rfl
example : check_d442be7e0010_53 "非列明层级" "人民政府" true true false = false := rfl
example : check_d442be7e0010_53 "市" "其他机关" true true false = false := rfl
example : check_d442be7e0010_53 "市" "人民政府" false true false = false := rfl
example : check_d442be7e0010_53 "市" "人民政府" true true true = false := rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f2d790909ac1_36 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f2d790909ac1_36 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f2d790909ac1_36 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f2d790909ac1_36 (level office : String) (j a ex : Bool) :
    check_f2d790909ac1_36 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_f2d790909ac1_36, Bool.and_eq_true, and_assoc]

example : result_f2d790909ac1_36 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f2d790909ac1_36 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f2d790909ac1_36 "市" "人民政府" true false false true = none := rfl
example : check_f2d790909ac1_36 "区" "人民政府" true true false = true := rfl
example : check_f2d790909ac1_36 "非列明层级" "人民政府" true true false = false := rfl
example : check_f2d790909ac1_36 "市" "其他机关" true true false = false := rfl
example : check_f2d790909ac1_36 "市" "人民政府" false true false = false := rfl
example : check_f2d790909ac1_36 "市" "人民政府" true true true = false := rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当依据重污染天气预警等级，及时发布预警信息，根据应急需要，可以采取责令有关燃煤企业停产或者限产等应急措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_80641606b31d_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_80641606b31d_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_80641606b31d_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_80641606b31d_27 (level office : String) (j a ex : Bool) :
    check_80641606b31d_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_80641606b31d_27, Bool.and_eq_true, and_assoc]

example : result_80641606b31d_27 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_80641606b31d_27 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_80641606b31d_27 "市" "人民政府" true false false true = none := rfl
example : check_80641606b31d_27 "区" "人民政府" true true false = true := rfl
example : check_80641606b31d_27 "非列明层级" "人民政府" true true false = false := rfl
example : check_80641606b31d_27 "市" "其他机关" true true false = false := rfl
example : check_80641606b31d_27 "市" "人民政府" false true false = false := rfl
example : check_80641606b31d_27 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
