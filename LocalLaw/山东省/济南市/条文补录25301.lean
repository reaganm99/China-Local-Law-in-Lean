import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十条（节选）　市、区县人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3f81740941e3_50 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3f81740941e3_50 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3f81740941e3_50 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3f81740941e3_50 (level office : String) (j a ex : Bool) :
    check_3f81740941e3_50 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县"] ∧ office = "人民政府" := by
  simp [check_3f81740941e3_50, Bool.and_eq_true, and_assoc]

example : result_3f81740941e3_50 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3f81740941e3_50 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3f81740941e3_50 "市" "人民政府" true false false true = none := rfl
example : check_3f81740941e3_50 "县" "人民政府" true true false = true := rfl
example : check_3f81740941e3_50 "非列明层级" "人民政府" true true false = false := rfl
example : check_3f81740941e3_50 "市" "其他机关" true true false = false := rfl
example : check_3f81740941e3_50 "市" "人民政府" false true false = false := rfl
example : check_3f81740941e3_50 "市" "人民政府" true true true = false := rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十七条（节选）　市、区县人民政府应当依据重污染天气预警等级
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c779bbecc27a_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c779bbecc27a_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c779bbecc27a_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c779bbecc27a_17 (level office : String) (j a ex : Bool) :
    check_c779bbecc27a_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县"] ∧ office = "人民政府" := by
  simp [check_c779bbecc27a_17, Bool.and_eq_true, and_assoc]

example : result_c779bbecc27a_17 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_c779bbecc27a_17 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_c779bbecc27a_17 "市" "人民政府" true false false true = none := rfl
example : check_c779bbecc27a_17 "县" "人民政府" true true false = true := rfl
example : check_c779bbecc27a_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_c779bbecc27a_17 "市" "其他机关" true true false = false := rfl
example : check_c779bbecc27a_17 "市" "人民政府" false true false = false := rfl
example : check_c779bbecc27a_17 "市" "人民政府" true true true = false := rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十四条（节选）　市、区县人民政府应当依据重污染天气预警等级，及时启动应对预案，根据应对需要可以采取限制部分机动车行驶和非道路移动机械使用等临时应对措施，并向社会公告
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e93ddb2ef599_24 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e93ddb2ef599_24 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e93ddb2ef599_24 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e93ddb2ef599_24 (level office : String) (j a ex : Bool) :
    check_e93ddb2ef599_24 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县"] ∧ office = "人民政府" := by
  simp [check_e93ddb2ef599_24, Bool.and_eq_true, and_assoc]

example : result_e93ddb2ef599_24 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e93ddb2ef599_24 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e93ddb2ef599_24 "市" "人民政府" true false false true = none := rfl
example : check_e93ddb2ef599_24 "县" "人民政府" true true false = true := rfl
example : check_e93ddb2ef599_24 "非列明层级" "人民政府" true true false = false := rfl
example : check_e93ddb2ef599_24 "市" "其他机关" true true false = false := rfl
example : check_e93ddb2ef599_24 "市" "人民政府" false true false = false := rfl
example : check_e93ddb2ef599_24 "市" "人民政府" true true true = false := rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十九条（节选）　市、区县人民政府可以根据本市大气环境质量状况，划定高排放非道路移动机械禁止使用区域，并提前向社会公告
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_e93ddb2ef599_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e93ddb2ef599_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e93ddb2ef599_29 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_e93ddb2ef599_29 (level office : String) (j a ex : Bool) :
    check_e93ddb2ef599_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县"] ∧ office = "人民政府" := by
  simp [check_e93ddb2ef599_29, Bool.and_eq_true, and_assoc]

example : result_e93ddb2ef599_29 "市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_e93ddb2ef599_29 "市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_e93ddb2ef599_29 "市" "人民政府" true false false true = none := rfl
example : check_e93ddb2ef599_29 "县" "人民政府" true true false = true := rfl
example : check_e93ddb2ef599_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_e93ddb2ef599_29 "市" "其他机关" true true false = false := rfl
example : check_e93ddb2ef599_29 "市" "人民政府" false true false = false := rfl
example : check_e93ddb2ef599_29 "市" "人民政府" true true true = false := rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十二条（节选）　市、县（市、区）林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_600cb1eb0c98_22 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_600cb1eb0c98_22 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_600cb1eb0c98_22 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_600cb1eb0c98_22 (level office : String) (j a ex : Bool) :
    check_600cb1eb0c98_22 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "林业主管部门" := by
  simp [check_600cb1eb0c98_22, Bool.and_eq_true, and_assoc]

example : result_600cb1eb0c98_22 "市" "林业主管部门" true true false true = some "有办理记录" := rfl
example : result_600cb1eb0c98_22 "市" "林业主管部门" true true false false = some "无办理记录" := rfl
example : result_600cb1eb0c98_22 "市" "林业主管部门" true false false true = none := rfl
example : check_600cb1eb0c98_22 "区" "林业主管部门" true true false = true := rfl
example : check_600cb1eb0c98_22 "非列明层级" "林业主管部门" true true false = false := rfl
example : check_600cb1eb0c98_22 "市" "其他机关" true true false = false := rfl
example : check_600cb1eb0c98_22 "市" "林业主管部门" false true false = false := rfl
example : check_600cb1eb0c98_22 "市" "林业主管部门" true true true = false := rfl

end LocalLaw.Supplement
