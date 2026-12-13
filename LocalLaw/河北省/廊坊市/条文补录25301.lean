import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e6dcb20bf463_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e6dcb20bf463_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e6dcb20bf463_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e6dcb20bf463_33 (level office : String) (j a ex : Bool) :
    check_e6dcb20bf463_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_e6dcb20bf463_33, Bool.and_eq_true, and_assoc]

example : result_e6dcb20bf463_33 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e6dcb20bf463_33 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e6dcb20bf463_33 "市" "人民政府" true false false true = none := rfl
example : check_e6dcb20bf463_33 "区" "人民政府" true true false = true := rfl
example : check_e6dcb20bf463_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_e6dcb20bf463_33 "市" "其他机关" true true false = false := rfl
example : check_e6dcb20bf463_33 "市" "人民政府" false true false = false := rfl
example : check_e6dcb20bf463_33 "市" "人民政府" true true true = false := rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当强化网络信息安全
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e6dcb20bf463_49 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e6dcb20bf463_49 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e6dcb20bf463_49 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e6dcb20bf463_49 (level office : String) (j a ex : Bool) :
    check_e6dcb20bf463_49 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_e6dcb20bf463_49, Bool.and_eq_true, and_assoc]

example : result_e6dcb20bf463_49 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e6dcb20bf463_49 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e6dcb20bf463_49 "市" "人民政府" true false false true = none := rfl
example : check_e6dcb20bf463_49 "区" "人民政府" true true false = true := rfl
example : check_e6dcb20bf463_49 "非列明层级" "人民政府" true true false = false := rfl
example : check_e6dcb20bf463_49 "市" "其他机关" true true false = false := rfl
example : check_e6dcb20bf463_49 "市" "人民政府" false true false = false := rfl
example : check_e6dcb20bf463_49 "市" "人民政府" true true true = false := rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十一条（节选）　市、县级人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f974640b952f_31 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市级", "县级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f974640b952f_31 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f974640b952f_31 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f974640b952f_31 (level office : String) (j a ex : Bool) :
    check_f974640b952f_31 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市级", "县级"] ∧ office = "人民政府" := by
  simp [check_f974640b952f_31, Bool.and_eq_true, and_assoc]

example : result_f974640b952f_31 "市级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f974640b952f_31 "市级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f974640b952f_31 "市级" "人民政府" true false false true = none := rfl
example : check_f974640b952f_31 "县级" "人民政府" true true false = true := rfl
example : check_f974640b952f_31 "非列明层级" "人民政府" true true false = false := rfl
example : check_f974640b952f_31 "市级" "其他机关" true true false = false := rfl
example : check_f974640b952f_31 "市级" "人民政府" false true false = false := rfl
example : check_f974640b952f_31 "市级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
