import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第八条（节选）　省人民政府农业农村主管部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_d9e6a14006ed_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d9e6a14006ed_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d9e6a14006ed_8 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_d9e6a14006ed_8 (level office : String) (j a ex : Bool) :
    check_d9e6a14006ed_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d9e6a14006ed_8, Bool.and_eq_true, and_assoc]

example : result_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" true true false true = some "已行使选择权" := rfl
example : result_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" true true false false = some "未行使选择权" := rfl
example : result_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d9e6a14006ed_8 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d9e6a14006ed_8 "省" "其他机关" true true false = false := rfl
example : check_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d9e6a14006ed_8 "省" "人民政府农业农村主管部门" true true true = false := rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十四条（节选）　省人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d9e6a14006ed_34 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d9e6a14006ed_34 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d9e6a14006ed_34 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d9e6a14006ed_34 (level office : String) (j a ex : Bool) :
    check_d9e6a14006ed_34 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d9e6a14006ed_34, Bool.and_eq_true, and_assoc]

example : result_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d9e6a14006ed_34 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d9e6a14006ed_34 "省" "其他机关" true true false = false := rfl
example : check_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d9e6a14006ed_34 "省" "人民政府农业农村主管部门" true true true = false := rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十八条（节选）　县级以上人民政府农业农村主管部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_d9e6a14006ed_48 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d9e6a14006ed_48 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d9e6a14006ed_48 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_d9e6a14006ed_48 (level office : String) (j a ex : Bool) :
    check_d9e6a14006ed_48 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d9e6a14006ed_48, Bool.and_eq_true, and_assoc]

example : result_d9e6a14006ed_48 "县级" "人民政府农业农村主管部门" true true false true = some "已行使选择权" := rfl
example : result_d9e6a14006ed_48 "县级" "人民政府农业农村主管部门" true true false false = some "未行使选择权" := rfl
example : result_d9e6a14006ed_48 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d9e6a14006ed_48 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d9e6a14006ed_48 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d9e6a14006ed_48 "县级" "其他机关" true true false = false := rfl
example : check_d9e6a14006ed_48 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d9e6a14006ed_48 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十七条（节选）　省人民政府无线电主管部门应当依法对使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备以及使用可以辐射无线电波的非无线电设备等行为进行监督检查
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f42452526143_47 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府无线电主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f42452526143_47 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f42452526143_47 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f42452526143_47 (level office : String) (j a ex : Bool) :
    check_f42452526143_47 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府无线电主管部门" := by
  simp [check_f42452526143_47, Bool.and_eq_true, and_assoc]

example : result_f42452526143_47 "省" "人民政府无线电主管部门" true true false true = some "有履职记录" := rfl
example : result_f42452526143_47 "省" "人民政府无线电主管部门" true true false false = some "未见履职记录" := rfl
example : result_f42452526143_47 "省" "人民政府无线电主管部门" true false false true = none := rfl
example : check_f42452526143_47 "省" "人民政府无线电主管部门" true true false = true := rfl
example : check_f42452526143_47 "非列明层级" "人民政府无线电主管部门" true true false = false := rfl
example : check_f42452526143_47 "省" "其他机关" true true false = false := rfl
example : check_f42452526143_47 "省" "人民政府无线电主管部门" false true false = false := rfl
example : check_f42452526143_47 "省" "人民政府无线电主管部门" true true true = false := rfl

end LocalLaw.Supplement
