import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_7b43cc60864e_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7b43cc60864e_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7b43cc60864e_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_7b43cc60864e_33 (level office : String) (j a ex : Bool) :
    check_7b43cc60864e_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_7b43cc60864e_33, Bool.and_eq_true, and_assoc]

example : result_7b43cc60864e_33 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_7b43cc60864e_33 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_7b43cc60864e_33 "市" "人民政府" true false false true = none := rfl
example : check_7b43cc60864e_33 "区" "人民政府" true true false = true := rfl
example : check_7b43cc60864e_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_7b43cc60864e_33 "市" "其他机关" true true false = false := rfl
example : check_7b43cc60864e_33 "市" "人民政府" false true false = false := rfl
example : check_7b43cc60864e_33 "市" "人民政府" true true true = false := rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第十二条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c628b85c2c8b_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c628b85c2c8b_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c628b85c2c8b_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c628b85c2c8b_12 (level office : String) (j a ex : Bool) :
    check_c628b85c2c8b_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_c628b85c2c8b_12, Bool.and_eq_true, and_assoc]

example : result_c628b85c2c8b_12 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_c628b85c2c8b_12 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_c628b85c2c8b_12 "市" "人民政府" true false false true = none := rfl
example : check_c628b85c2c8b_12 "区" "人民政府" true true false = true := rfl
example : check_c628b85c2c8b_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_c628b85c2c8b_12 "市" "其他机关" true true false = false := rfl
example : check_c628b85c2c8b_12 "市" "人民政府" false true false = false := rfl
example : check_c628b85c2c8b_12 "市" "人民政府" true true true = false := rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_39f63e2f1184_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_39f63e2f1184_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_39f63e2f1184_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_39f63e2f1184_23 (level office : String) (j a ex : Bool) :
    check_39f63e2f1184_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_39f63e2f1184_23, Bool.and_eq_true, and_assoc]

example : result_39f63e2f1184_23 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_39f63e2f1184_23 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_39f63e2f1184_23 "市" "人民政府" true false false true = none := rfl
example : check_39f63e2f1184_23 "区" "人民政府" true true false = true := rfl
example : check_39f63e2f1184_23 "非列明层级" "人民政府" true true false = false := rfl
example : check_39f63e2f1184_23 "市" "其他机关" true true false = false := rfl
example : check_39f63e2f1184_23 "市" "人民政府" false true false = false := rfl
example : check_39f63e2f1184_23 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
