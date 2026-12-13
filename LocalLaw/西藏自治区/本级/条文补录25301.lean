import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_9996afb87eda_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9996afb87eda_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9996afb87eda_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_9996afb87eda_6 (level office : String) (j a ex : Bool) :
    check_9996afb87eda_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_9996afb87eda_6, Bool.and_eq_true, and_assoc]

example : result_9996afb87eda_6 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_9996afb87eda_6 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_9996afb87eda_6 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_9996afb87eda_6 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_9996afb87eda_6 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_9996afb87eda_6 "县级" "其他机关" true true false = false := rfl
example : check_9996afb87eda_6 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_9996afb87eda_6 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第八条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9996afb87eda_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9996afb87eda_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9996afb87eda_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9996afb87eda_8 (level office : String) (j a ex : Bool) :
    check_9996afb87eda_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_9996afb87eda_8, Bool.and_eq_true, and_assoc]

example : result_9996afb87eda_8 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_9996afb87eda_8 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_9996afb87eda_8 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_9996afb87eda_8 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_9996afb87eda_8 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_9996afb87eda_8 "县级" "其他机关" true true false = false := rfl
example : check_9996afb87eda_8 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_9996afb87eda_8 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9996afb87eda_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9996afb87eda_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9996afb87eda_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9996afb87eda_14 (level office : String) (j a ex : Bool) :
    check_9996afb87eda_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_9996afb87eda_14, Bool.and_eq_true, and_assoc]

example : result_9996afb87eda_14 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_9996afb87eda_14 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_9996afb87eda_14 "县级" "人民政府" true false false true = none := rfl
example : check_9996afb87eda_14 "省级" "人民政府" true true false = true := rfl
example : check_9996afb87eda_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_9996afb87eda_14 "县级" "其他机关" true true false = false := rfl
example : check_9996afb87eda_14 "县级" "人民政府" false true false = false := rfl
example : check_9996afb87eda_14 "县级" "人民政府" true true true = false := rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十九条（节选）　县级以上人民政府卫生计生行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_942944ab0fa6_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生计生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_942944ab0fa6_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_942944ab0fa6_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_942944ab0fa6_29 (level office : String) (j a ex : Bool) :
    check_942944ab0fa6_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生计生行政部门" := by
  simp [check_942944ab0fa6_29, Bool.and_eq_true, and_assoc]

example : result_942944ab0fa6_29 "县级" "人民政府卫生计生行政部门" true true false true = some "有履职记录" := rfl
example : result_942944ab0fa6_29 "县级" "人民政府卫生计生行政部门" true true false false = some "未见履职记录" := rfl
example : result_942944ab0fa6_29 "县级" "人民政府卫生计生行政部门" true false false true = none := rfl
example : check_942944ab0fa6_29 "省级" "人民政府卫生计生行政部门" true true false = true := rfl
example : check_942944ab0fa6_29 "非列明层级" "人民政府卫生计生行政部门" true true false = false := rfl
example : check_942944ab0fa6_29 "县级" "其他机关" true true false = false := rfl
example : check_942944ab0fa6_29 "县级" "人民政府卫生计生行政部门" false true false = false := rfl
example : check_942944ab0fa6_29 "县级" "人民政府卫生计生行政部门" true true true = false := rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十二条（节选）　自治区人民政府药品监督管理部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_bcd8c72adc58_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bcd8c72adc58_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bcd8c72adc58_32 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_bcd8c72adc58_32 (level office : String) (j a ex : Bool) :
    check_bcd8c72adc58_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_bcd8c72adc58_32, Bool.and_eq_true, and_assoc]

example : result_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" true true false true = some "有办理记录" := rfl
example : result_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" true true false false = some "无办理记录" := rfl
example : result_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" true true false = true := rfl
example : check_bcd8c72adc58_32 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_bcd8c72adc58_32 "自治区" "其他机关" true true false = false := rfl
example : check_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" false true false = false := rfl
example : check_bcd8c72adc58_32 "自治区" "人民政府药品监督管理部门" true true true = false := rfl

end LocalLaw.Supplement
