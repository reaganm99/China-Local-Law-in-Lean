import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第四条（节选）　市、县（市、区）人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_6db6170ec30e_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6db6170ec30e_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6db6170ec30e_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_6db6170ec30e_4 (level office : String) (j a ex : Bool) :
    check_6db6170ec30e_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_6db6170ec30e_4, Bool.and_eq_true, and_assoc]

example : result_6db6170ec30e_4 "市" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_6db6170ec30e_4 "市" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_6db6170ec30e_4 "市" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_6db6170ec30e_4 "区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_6db6170ec30e_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_6db6170ec30e_4 "市" "其他机关" true true false = false := rfl
example : check_6db6170ec30e_4 "市" "人民政府农业农村主管部门" false true false = false := rfl
example : check_6db6170ec30e_4 "市" "人民政府农业农村主管部门" true true true = false := rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第九条（节选）　县（市、区）人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6db6170ec30e_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "县级市", "区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6db6170ec30e_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6db6170ec30e_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6db6170ec30e_9 (level office : String) (j a ex : Bool) :
    check_6db6170ec30e_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "县级市", "区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_6db6170ec30e_9, Bool.and_eq_true, and_assoc]

example : result_6db6170ec30e_9 "县" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_6db6170ec30e_9 "县" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_6db6170ec30e_9 "县" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_6db6170ec30e_9 "区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_6db6170ec30e_9 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_6db6170ec30e_9 "县" "其他机关" true true false = false := rfl
example : check_6db6170ec30e_9 "县" "人民政府农业农村主管部门" false true false = false := rfl
example : check_6db6170ec30e_9 "县" "人民政府农业农村主管部门" true true true = false := rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6db6170ec30e_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6db6170ec30e_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6db6170ec30e_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6db6170ec30e_26 (level office : String) (j a ex : Bool) :
    check_6db6170ec30e_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_6db6170ec30e_26, Bool.and_eq_true, and_assoc]

example : result_6db6170ec30e_26 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6db6170ec30e_26 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6db6170ec30e_26 "市" "人民政府" true false false true = none := rfl
example : check_6db6170ec30e_26 "区" "人民政府" true true false = true := rfl
example : check_6db6170ec30e_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_6db6170ec30e_26 "市" "其他机关" true true false = false := rfl
example : check_6db6170ec30e_26 "市" "人民政府" false true false = false := rfl
example : check_6db6170ec30e_26 "市" "人民政府" true true true = false := rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6db6170ec30e_36 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6db6170ec30e_36 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6db6170ec30e_36 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6db6170ec30e_36 (level office : String) (j a ex : Bool) :
    check_6db6170ec30e_36 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_6db6170ec30e_36, Bool.and_eq_true, and_assoc]

example : result_6db6170ec30e_36 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6db6170ec30e_36 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6db6170ec30e_36 "市" "人民政府" true false false true = none := rfl
example : check_6db6170ec30e_36 "区" "人民政府" true true false = true := rfl
example : check_6db6170ec30e_36 "非列明层级" "人民政府" true true false = false := rfl
example : check_6db6170ec30e_36 "市" "其他机关" true true false = false := rfl
example : check_6db6170ec30e_36 "市" "人民政府" false true false = false := rfl
example : check_6db6170ec30e_36 "市" "人民政府" true true true = false := rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十四条（节选）　市、县（市）人民政府城市绿化主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c2ddfae5d921_34 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市"].contains areaLevel && (office == "人民政府城市绿化主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c2ddfae5d921_34 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c2ddfae5d921_34 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c2ddfae5d921_34 (level office : String) (j a ex : Bool) :
    check_c2ddfae5d921_34 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市"] ∧ office = "人民政府城市绿化主管部门" := by
  simp [check_c2ddfae5d921_34, Bool.and_eq_true, and_assoc]

example : result_c2ddfae5d921_34 "市" "人民政府城市绿化主管部门" true true false true = some "有履职记录" := rfl
example : result_c2ddfae5d921_34 "市" "人民政府城市绿化主管部门" true true false false = some "未见履职记录" := rfl
example : result_c2ddfae5d921_34 "市" "人民政府城市绿化主管部门" true false false true = none := rfl
example : check_c2ddfae5d921_34 "县级市" "人民政府城市绿化主管部门" true true false = true := rfl
example : check_c2ddfae5d921_34 "非列明层级" "人民政府城市绿化主管部门" true true false = false := rfl
example : check_c2ddfae5d921_34 "市" "其他机关" true true false = false := rfl
example : check_c2ddfae5d921_34 "市" "人民政府城市绿化主管部门" false true false = false := rfl
example : check_c2ddfae5d921_34 "市" "人民政府城市绿化主管部门" true true true = false := rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十六条（节选）　市、县（市、区）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取限制部分机动车行驶等应急措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6ba9e0822b7a_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6ba9e0822b7a_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6ba9e0822b7a_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6ba9e0822b7a_16 (level office : String) (j a ex : Bool) :
    check_6ba9e0822b7a_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_6ba9e0822b7a_16, Bool.and_eq_true, and_assoc]

example : result_6ba9e0822b7a_16 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6ba9e0822b7a_16 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6ba9e0822b7a_16 "市" "人民政府" true false false true = none := rfl
example : check_6ba9e0822b7a_16 "区" "人民政府" true true false = true := rfl
example : check_6ba9e0822b7a_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_6ba9e0822b7a_16 "市" "其他机关" true true false = false := rfl
example : check_6ba9e0822b7a_16 "市" "人民政府" false true false = false := rfl
example : check_6ba9e0822b7a_16 "市" "人民政府" true true true = false := rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十五条（节选）　市生态环境主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6ba9e0822b7a_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "生态环境主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6ba9e0822b7a_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6ba9e0822b7a_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6ba9e0822b7a_25 (level office : String) (j a ex : Bool) :
    check_6ba9e0822b7a_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "生态环境主管部门" := by
  simp [check_6ba9e0822b7a_25, Bool.and_eq_true, and_assoc]

example : result_6ba9e0822b7a_25 "市" "生态环境主管部门" true true false true = some "有履职记录" := rfl
example : result_6ba9e0822b7a_25 "市" "生态环境主管部门" true true false false = some "未见履职记录" := rfl
example : result_6ba9e0822b7a_25 "市" "生态环境主管部门" true false false true = none := rfl
example : check_6ba9e0822b7a_25 "市" "生态环境主管部门" true true false = true := rfl
example : check_6ba9e0822b7a_25 "非列明层级" "生态环境主管部门" true true false = false := rfl
example : check_6ba9e0822b7a_25 "市" "其他机关" true true false = false := rfl
example : check_6ba9e0822b7a_25 "市" "生态环境主管部门" false true false = false := rfl
example : check_6ba9e0822b7a_25 "市" "生态环境主管部门" true true true = false := rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十五条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0d1e46b165a9_35 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0d1e46b165a9_35 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0d1e46b165a9_35 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0d1e46b165a9_35 (level office : String) (j a ex : Bool) :
    check_0d1e46b165a9_35 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_0d1e46b165a9_35, Bool.and_eq_true, and_assoc]

example : result_0d1e46b165a9_35 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0d1e46b165a9_35 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0d1e46b165a9_35 "市" "人民政府" true false false true = none := rfl
example : check_0d1e46b165a9_35 "市" "人民政府" true true false = true := rfl
example : check_0d1e46b165a9_35 "非列明层级" "人民政府" true true false = false := rfl
example : check_0d1e46b165a9_35 "市" "其他机关" true true false = false := rfl
example : check_0d1e46b165a9_35 "市" "人民政府" false true false = false := rfl
example : check_0d1e46b165a9_35 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
