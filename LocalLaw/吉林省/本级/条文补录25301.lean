import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第十二条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_50c38a60dc92_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_50c38a60dc92_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_50c38a60dc92_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_50c38a60dc92_12 (level office : String) (j a ex : Bool) :
    check_50c38a60dc92_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_50c38a60dc92_12, Bool.and_eq_true, and_assoc]

example : result_50c38a60dc92_12 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_50c38a60dc92_12 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_50c38a60dc92_12 "省" "人民政府" true false false true = none := rfl
example : check_50c38a60dc92_12 "省" "人民政府" true true false = true := rfl
example : check_50c38a60dc92_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_50c38a60dc92_12 "省" "其他机关" true true false = false := rfl
example : check_50c38a60dc92_12 "省" "人民政府" false true false = false := rfl
example : check_50c38a60dc92_12 "省" "人民政府" true true true = false := rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十条（节选）　县级以上人民政府应当将所属部门行使的行政职权及其依据、行使主体、运行流程和相应责任等，以清单形式在政府网站等载体公布，保密事项除外
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f3f86511181f_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f3f86511181f_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f3f86511181f_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f3f86511181f_30 (level office : String) (j a ex : Bool) :
    check_f3f86511181f_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_f3f86511181f_30, Bool.and_eq_true, and_assoc]

example : result_f3f86511181f_30 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f3f86511181f_30 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f3f86511181f_30 "县级" "人民政府" true false false true = none := rfl
example : check_f3f86511181f_30 "省级" "人民政府" true true false = true := rfl
example : check_f3f86511181f_30 "非列明层级" "人民政府" true true false = false := rfl
example : check_f3f86511181f_30 "县级" "其他机关" true true false = false := rfl
example : check_f3f86511181f_30 "县级" "人民政府" false true false = false := rfl
example : check_f3f86511181f_30 "县级" "人民政府" true true true = false := rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十五条（节选）　县级以上人民政府应当加大农业科研投入
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_77ac511e913e_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_77ac511e913e_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_77ac511e913e_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_77ac511e913e_15 (level office : String) (j a ex : Bool) :
    check_77ac511e913e_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_77ac511e913e_15, Bool.and_eq_true, and_assoc]

example : result_77ac511e913e_15 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_77ac511e913e_15 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_77ac511e913e_15 "县级" "人民政府" true false false true = none := rfl
example : check_77ac511e913e_15 "省级" "人民政府" true true false = true := rfl
example : check_77ac511e913e_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_77ac511e913e_15 "县级" "其他机关" true true false = false := rfl
example : check_77ac511e913e_15 "县级" "人民政府" false true false = false := rfl
example : check_77ac511e913e_15 "县级" "人民政府" true true true = false := rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十八条（节选）　省卫生行政部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_6af593f55ae3_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6af593f55ae3_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6af593f55ae3_18 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_6af593f55ae3_18 (level office : String) (j a ex : Bool) :
    check_6af593f55ae3_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "卫生行政部门" := by
  simp [check_6af593f55ae3_18, Bool.and_eq_true, and_assoc]

example : result_6af593f55ae3_18 "省" "卫生行政部门" true true false true = some "有办理记录" := rfl
example : result_6af593f55ae3_18 "省" "卫生行政部门" true true false false = some "无办理记录" := rfl
example : result_6af593f55ae3_18 "省" "卫生行政部门" true false false true = none := rfl
example : check_6af593f55ae3_18 "省" "卫生行政部门" true true false = true := rfl
example : check_6af593f55ae3_18 "非列明层级" "卫生行政部门" true true false = false := rfl
example : check_6af593f55ae3_18 "省" "其他机关" true true false = false := rfl
example : check_6af593f55ae3_18 "省" "卫生行政部门" false true false = false := rfl
example : check_6af593f55ae3_18 "省" "卫生行政部门" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六条（节选）　县级以上人民政府负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_788e56ce49a4_6 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_788e56ce49a4_6, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_6 "县级" "人民政府" true true false true = some "有办理记录" := rfl
example : result_788e56ce49a4_6 "县级" "人民政府" true true false false = some "无办理记录" := rfl
example : result_788e56ce49a4_6 "县级" "人民政府" true false false true = none := rfl
example : check_788e56ce49a4_6 "省级" "人民政府" true true false = true := rfl
example : check_788e56ce49a4_6 "非列明层级" "人民政府" true true false = false := rfl
example : check_788e56ce49a4_6 "县级" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_6 "县级" "人民政府" false true false = false := rfl
example : check_788e56ce49a4_6 "县级" "人民政府" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第七条（节选）　省人民政府畜牧兽医主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府畜牧兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_7 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_788e56ce49a4_7 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府畜牧兽医主管部门" := by
  simp [check_788e56ce49a4_7, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" true true false true = some "有办理记录" := rfl
example : result_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" true true false false = some "无办理记录" := rfl
example : result_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" true false false true = none := rfl
example : check_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" true true false = true := rfl
example : check_788e56ce49a4_7 "非列明层级" "人民政府畜牧兽医主管部门" true true false = false := rfl
example : check_788e56ce49a4_7 "省" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" false true false = false := rfl
example : check_788e56ce49a4_7 "省" "人民政府畜牧兽医主管部门" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十六条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_788e56ce49a4_16 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_788e56ce49a4_16, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_16 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_788e56ce49a4_16 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_788e56ce49a4_16 "省" "人民政府" true false false true = none := rfl
example : check_788e56ce49a4_16 "省" "人民政府" true true false = true := rfl
example : check_788e56ce49a4_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_788e56ce49a4_16 "省" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_16 "省" "人民政府" false true false = false := rfl
example : check_788e56ce49a4_16 "省" "人民政府" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_788e56ce49a4_20 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_788e56ce49a4_20, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_20 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_788e56ce49a4_20 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_788e56ce49a4_20 "县级" "人民政府" true false false true = none := rfl
example : check_788e56ce49a4_20 "省级" "人民政府" true true false = true := rfl
example : check_788e56ce49a4_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_788e56ce49a4_20 "县级" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_20 "县级" "人民政府" false true false = false := rfl
example : check_788e56ce49a4_20 "县级" "人民政府" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十八条（节选）　县级以上人民政府畜牧兽医、卫生健康、野生动物保护等主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_788e56ce49a4_28 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" := by
  simp [check_788e56ce49a4_28, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_28 "县级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true true false true = some "有履职记录" := rfl
example : result_788e56ce49a4_28 "县级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true true false false = some "未见履职记录" := rfl
example : result_788e56ce49a4_28 "县级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true false false true = none := rfl
example : check_788e56ce49a4_28 "省级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true true false = true := rfl
example : check_788e56ce49a4_28 "非列明层级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true true false = false := rfl
example : check_788e56ce49a4_28 "县级" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_28 "县级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" false true false = false := rfl
example : check_788e56ce49a4_28 "县级" "人民政府畜牧兽医、卫生健康、野生动物保护等主管部门" true true true = false := rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第七十条（节选）　县级以上人民政府应当采取措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_788e56ce49a4_70 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_788e56ce49a4_70 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_788e56ce49a4_70 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_788e56ce49a4_70 (level office : String) (j a ex : Bool) :
    check_788e56ce49a4_70 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_788e56ce49a4_70, Bool.and_eq_true, and_assoc]

example : result_788e56ce49a4_70 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_788e56ce49a4_70 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_788e56ce49a4_70 "县级" "人民政府" true false false true = none := rfl
example : check_788e56ce49a4_70 "省级" "人民政府" true true false = true := rfl
example : check_788e56ce49a4_70 "非列明层级" "人民政府" true true false = false := rfl
example : check_788e56ce49a4_70 "县级" "其他机关" true true false = false := rfl
example : check_788e56ce49a4_70 "县级" "人民政府" false true false = false := rfl
example : check_788e56ce49a4_70 "县级" "人民政府" true true true = false := rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十七条（节选）　县级以上人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取限制部分机动车行驶、限制部分非道路移动机械使用等应急措施，并及时向社会公告
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d42be48565b9_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d42be48565b9_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d42be48565b9_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d42be48565b9_17 (level office : String) (j a ex : Bool) :
    check_d42be48565b9_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_d42be48565b9_17, Bool.and_eq_true, and_assoc]

example : result_d42be48565b9_17 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d42be48565b9_17 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d42be48565b9_17 "县级" "人民政府" true false false true = none := rfl
example : check_d42be48565b9_17 "省级" "人民政府" true true false = true := rfl
example : check_d42be48565b9_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_d42be48565b9_17 "县级" "其他机关" true true false = false := rfl
example : check_d42be48565b9_17 "县级" "人民政府" false true false = false := rfl
example : check_d42be48565b9_17 "县级" "人民政府" true true true = false := rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十一条（节选）　县级以上人民政府林业和草原主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5ef15016643f_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业和草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5ef15016643f_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5ef15016643f_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5ef15016643f_11 (level office : String) (j a ex : Bool) :
    check_5ef15016643f_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业和草原主管部门" := by
  simp [check_5ef15016643f_11, Bool.and_eq_true, and_assoc]

example : result_5ef15016643f_11 "县级" "人民政府林业和草原主管部门" true true false true = some "有履职记录" := rfl
example : result_5ef15016643f_11 "县级" "人民政府林业和草原主管部门" true true false false = some "未见履职记录" := rfl
example : result_5ef15016643f_11 "县级" "人民政府林业和草原主管部门" true false false true = none := rfl
example : check_5ef15016643f_11 "省级" "人民政府林业和草原主管部门" true true false = true := rfl
example : check_5ef15016643f_11 "非列明层级" "人民政府林业和草原主管部门" true true false = false := rfl
example : check_5ef15016643f_11 "县级" "其他机关" true true false = false := rfl
example : check_5ef15016643f_11 "县级" "人民政府林业和草原主管部门" false true false = false := rfl
example : check_5ef15016643f_11 "县级" "人民政府林业和草原主管部门" true true true = false := rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十一条（节选）　县级以上人民政府应当根据当地实际情况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_01dab53e3469_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_01dab53e3469_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_01dab53e3469_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_01dab53e3469_11 (level office : String) (j a ex : Bool) :
    check_01dab53e3469_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_01dab53e3469_11, Bool.and_eq_true, and_assoc]

example : result_01dab53e3469_11 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_01dab53e3469_11 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_01dab53e3469_11 "县级" "人民政府" true false false true = none := rfl
example : check_01dab53e3469_11 "省级" "人民政府" true true false = true := rfl
example : check_01dab53e3469_11 "非列明层级" "人民政府" true true false = false := rfl
example : check_01dab53e3469_11 "县级" "其他机关" true true false = false := rfl
example : check_01dab53e3469_11 "县级" "人民政府" false true false = false := rfl
example : check_01dab53e3469_11 "县级" "人民政府" true true true = false := rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十七条（节选）　县级以上人民政府可以根据红色资源保护传承需要，在自愿、平等、协商的基础上依法通过划转、购买、接受捐赠、交换等方式变更红色资源所有权，或者在产权不变的条件下通过合理补偿、租赁等方式保护传承红色资源
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_72d025b3457e_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_72d025b3457e_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_72d025b3457e_27 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_72d025b3457e_27 (level office : String) (j a ex : Bool) :
    check_72d025b3457e_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_72d025b3457e_27, Bool.and_eq_true, and_assoc]

example : result_72d025b3457e_27 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_72d025b3457e_27 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_72d025b3457e_27 "县级" "人民政府" true false false true = none := rfl
example : check_72d025b3457e_27 "省级" "人民政府" true true false = true := rfl
example : check_72d025b3457e_27 "非列明层级" "人民政府" true true false = false := rfl
example : check_72d025b3457e_27 "县级" "其他机关" true true false = false := rfl
example : check_72d025b3457e_27 "县级" "人民政府" false true false = false := rfl
example : check_72d025b3457e_27 "县级" "人民政府" true true true = false := rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十四条（节选）　县级以上人民政府应当将绿色建筑关键技术研发作为政府科技投入的重点领域
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f4c0d6af6ef0_44 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f4c0d6af6ef0_44 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f4c0d6af6ef0_44 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f4c0d6af6ef0_44 (level office : String) (j a ex : Bool) :
    check_f4c0d6af6ef0_44 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_f4c0d6af6ef0_44, Bool.and_eq_true, and_assoc]

example : result_f4c0d6af6ef0_44 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f4c0d6af6ef0_44 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f4c0d6af6ef0_44 "县级" "人民政府" true false false true = none := rfl
example : check_f4c0d6af6ef0_44 "省级" "人民政府" true true false = true := rfl
example : check_f4c0d6af6ef0_44 "非列明层级" "人民政府" true true false = false := rfl
example : check_f4c0d6af6ef0_44 "县级" "其他机关" true true false = false := rfl
example : check_f4c0d6af6ef0_44 "县级" "人民政府" false true false = false := rfl
example : check_f4c0d6af6ef0_44 "县级" "人民政府" true true true = false := rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十九条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5bf8b144e547_39 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5bf8b144e547_39 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5bf8b144e547_39 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5bf8b144e547_39 (level office : String) (j a ex : Bool) :
    check_5bf8b144e547_39 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_5bf8b144e547_39, Bool.and_eq_true, and_assoc]

example : result_5bf8b144e547_39 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5bf8b144e547_39 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5bf8b144e547_39 "县级" "人民政府" true false false true = none := rfl
example : check_5bf8b144e547_39 "省级" "人民政府" true true false = true := rfl
example : check_5bf8b144e547_39 "非列明层级" "人民政府" true true false = false := rfl
example : check_5bf8b144e547_39 "县级" "其他机关" true true false = false := rfl
example : check_5bf8b144e547_39 "县级" "人民政府" false true false = false := rfl
example : check_5bf8b144e547_39 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
