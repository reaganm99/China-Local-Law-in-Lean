import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十六条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ff926fcc50f5_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ff926fcc50f5_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ff926fcc50f5_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ff926fcc50f5_26 (level office : String) (j a ex : Bool) :
    check_ff926fcc50f5_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ff926fcc50f5_26, Bool.and_eq_true, and_assoc]

example : result_ff926fcc50f5_26 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ff926fcc50f5_26 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ff926fcc50f5_26 "县级" "人民政府" true false false true = none := rfl
example : check_ff926fcc50f5_26 "省级" "人民政府" true true false = true := rfl
example : check_ff926fcc50f5_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_ff926fcc50f5_26 "县级" "其他机关" true true false = false := rfl
example : check_ff926fcc50f5_26 "县级" "人民政府" false true false = false := rfl
example : check_ff926fcc50f5_26 "县级" "人民政府" true true true = false := rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三十条（节选）　省级公安机关应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4291c2ce2b84_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省级"].contains areaLevel && (office == "公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4291c2ce2b84_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4291c2ce2b84_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4291c2ce2b84_30 (level office : String) (j a ex : Bool) :
    check_4291c2ce2b84_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省级"] ∧ office = "公安机关" := by
  simp [check_4291c2ce2b84_30, Bool.and_eq_true, and_assoc]

example : result_4291c2ce2b84_30 "省级" "公安机关" true true false true = some "有履职记录" := rfl
example : result_4291c2ce2b84_30 "省级" "公安机关" true true false false = some "未见履职记录" := rfl
example : result_4291c2ce2b84_30 "省级" "公安机关" true false false true = none := rfl
example : check_4291c2ce2b84_30 "省级" "公安机关" true true false = true := rfl
example : check_4291c2ce2b84_30 "非列明层级" "公安机关" true true false = false := rfl
example : check_4291c2ce2b84_30 "省级" "其他机关" true true false = false := rfl
example : check_4291c2ce2b84_30 "省级" "公安机关" false true false = false := rfl
example : check_4291c2ce2b84_30 "省级" "公安机关" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_d327951cded6_5 (level office : String) (j a ex : Bool) :
    check_d327951cded6_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d327951cded6_5, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_d327951cded6_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_d327951cded6_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d327951cded6_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d327951cded6_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d327951cded6_5 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d327951cded6_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第六条（节选）　县级以上动物卫生监督机构负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_d327951cded6_6 (level office : String) (j a ex : Bool) :
    check_d327951cded6_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "动物卫生监督机构" := by
  simp [check_d327951cded6_6, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_6 "县级" "动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_d327951cded6_6 "县级" "动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_d327951cded6_6 "县级" "动物卫生监督机构" true false false true = none := rfl
example : check_d327951cded6_6 "省级" "动物卫生监督机构" true true false = true := rfl
example : check_d327951cded6_6 "非列明层级" "动物卫生监督机构" true true false = false := rfl
example : check_d327951cded6_6 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_6 "县级" "动物卫生监督机构" false true false = false := rfl
example : check_d327951cded6_6 "县级" "动物卫生监督机构" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十三条（节选）　市、县级人民政府应当按照方案要求
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市级", "县级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_13 (level office : String) (j a ex : Bool) :
    check_d327951cded6_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市级", "县级"] ∧ office = "人民政府" := by
  simp [check_d327951cded6_13, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_13 "市级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_13 "市级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_13 "市级" "人民政府" true false false true = none := rfl
example : check_d327951cded6_13 "县级" "人民政府" true true false = true := rfl
example : check_d327951cded6_13 "非列明层级" "人民政府" true true false = false := rfl
example : check_d327951cded6_13 "市级" "其他机关" true true false = false := rfl
example : check_d327951cded6_13 "市级" "人民政府" false true false = false := rfl
example : check_d327951cded6_13 "市级" "人民政府" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十八条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_18 (level office : String) (j a ex : Bool) :
    check_d327951cded6_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d327951cded6_18, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_18 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_18 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_18 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d327951cded6_18 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d327951cded6_18 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d327951cded6_18 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_18 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d327951cded6_18 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十三条（节选）　县级动物卫生监督机构应当向定点屠宰企业派驻官方兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_23 (level office : String) (j a ex : Bool) :
    check_d327951cded6_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "动物卫生监督机构" := by
  simp [check_d327951cded6_23, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_23 "县级" "动物卫生监督机构" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_23 "县级" "动物卫生监督机构" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_23 "县级" "动物卫生监督机构" true false false true = none := rfl
example : check_d327951cded6_23 "县级" "动物卫生监督机构" true true false = true := rfl
example : check_d327951cded6_23 "非列明层级" "动物卫生监督机构" true true false = false := rfl
example : check_d327951cded6_23 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_23 "县级" "动物卫生监督机构" false true false = false := rfl
example : check_d327951cded6_23 "县级" "动物卫生监督机构" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十五条（节选）　市、县级人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市级", "县级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_25 (level office : String) (j a ex : Bool) :
    check_d327951cded6_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市级", "县级"] ∧ office = "人民政府" := by
  simp [check_d327951cded6_25, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_25 "市级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_25 "市级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_25 "市级" "人民政府" true false false true = none := rfl
example : check_d327951cded6_25 "县级" "人民政府" true true false = true := rfl
example : check_d327951cded6_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_d327951cded6_25 "市级" "其他机关" true true false = false := rfl
example : check_d327951cded6_25 "市级" "人民政府" false true false = false := rfl
example : check_d327951cded6_25 "市级" "人民政府" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十八条（节选）　县级人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_28 (level office : String) (j a ex : Bool) :
    check_d327951cded6_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d327951cded6_28, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_28 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_28 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_28 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d327951cded6_28 "县级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d327951cded6_28 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d327951cded6_28 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_28 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d327951cded6_28 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十三条（节选）　县级以上人民政府应当按照财政事权和支出责任相适应原则
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d327951cded6_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d327951cded6_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d327951cded6_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d327951cded6_33 (level office : String) (j a ex : Bool) :
    check_d327951cded6_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_d327951cded6_33, Bool.and_eq_true, and_assoc]

example : result_d327951cded6_33 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d327951cded6_33 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d327951cded6_33 "县级" "人民政府" true false false true = none := rfl
example : check_d327951cded6_33 "省级" "人民政府" true true false = true := rfl
example : check_d327951cded6_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_d327951cded6_33 "县级" "其他机关" true true false = false := rfl
example : check_d327951cded6_33 "县级" "人民政府" false true false = false := rfl
example : check_d327951cded6_33 "县级" "人民政府" true true true = false := rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十八条（节选）　县级以上农作物种子管理部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9c206fe880b5_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "农作物种子管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9c206fe880b5_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9c206fe880b5_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9c206fe880b5_18 (level office : String) (j a ex : Bool) :
    check_9c206fe880b5_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "农作物种子管理部门" := by
  simp [check_9c206fe880b5_18, Bool.and_eq_true, and_assoc]

example : result_9c206fe880b5_18 "县级" "农作物种子管理部门" true true false true = some "有履职记录" := rfl
example : result_9c206fe880b5_18 "县级" "农作物种子管理部门" true true false false = some "未见履职记录" := rfl
example : result_9c206fe880b5_18 "县级" "农作物种子管理部门" true false false true = none := rfl
example : check_9c206fe880b5_18 "省级" "农作物种子管理部门" true true false = true := rfl
example : check_9c206fe880b5_18 "非列明层级" "农作物种子管理部门" true true false = false := rfl
example : check_9c206fe880b5_18 "县级" "其他机关" true true false = false := rfl
example : check_9c206fe880b5_18 "县级" "农作物种子管理部门" false true false = false := rfl
example : check_9c206fe880b5_18 "县级" "农作物种子管理部门" true true true = false := rfl

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第四条（节选）　省科学技术行政部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_ba49bb382bdf_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "科学技术行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ba49bb382bdf_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ba49bb382bdf_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_ba49bb382bdf_4 (level office : String) (j a ex : Bool) :
    check_ba49bb382bdf_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "科学技术行政部门" := by
  simp [check_ba49bb382bdf_4, Bool.and_eq_true, and_assoc]

example : result_ba49bb382bdf_4 "省" "科学技术行政部门" true true false true = some "有办理记录" := rfl
example : result_ba49bb382bdf_4 "省" "科学技术行政部门" true true false false = some "无办理记录" := rfl
example : result_ba49bb382bdf_4 "省" "科学技术行政部门" true false false true = none := rfl
example : check_ba49bb382bdf_4 "省" "科学技术行政部门" true true false = true := rfl
example : check_ba49bb382bdf_4 "非列明层级" "科学技术行政部门" true true false = false := rfl
example : check_ba49bb382bdf_4 "省" "其他机关" true true false = false := rfl
example : check_ba49bb382bdf_4 "省" "科学技术行政部门" false true false = false := rfl
example : check_ba49bb382bdf_4 "省" "科学技术行政部门" true true true = false := rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ca5fde6b4452_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ca5fde6b4452_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ca5fde6b4452_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ca5fde6b4452_8 (level office : String) (j a ex : Bool) :
    check_ca5fde6b4452_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ca5fde6b4452_8, Bool.and_eq_true, and_assoc]

example : result_ca5fde6b4452_8 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ca5fde6b4452_8 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ca5fde6b4452_8 "县级" "人民政府" true false false true = none := rfl
example : check_ca5fde6b4452_8 "省级" "人民政府" true true false = true := rfl
example : check_ca5fde6b4452_8 "非列明层级" "人民政府" true true false = false := rfl
example : check_ca5fde6b4452_8 "县级" "其他机关" true true false = false := rfl
example : check_ca5fde6b4452_8 "县级" "人民政府" false true false = false := rfl
example : check_ca5fde6b4452_8 "县级" "人民政府" true true true = false := rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十七条（节选）　县级以上行业行政主管部门应当依据生效的司法裁判文书、仲裁文书和行政处罚、行政裁决等行政行为决定文书，以及法律、法规或者国家规定可以作为认定依据的其他文书，对信用主体的失信行为予以认定，并记入其信用记录
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_2d20dc786b57_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "行业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2d20dc786b57_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2d20dc786b57_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_2d20dc786b57_27 (level office : String) (j a ex : Bool) :
    check_2d20dc786b57_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "行业行政主管部门" := by
  simp [check_2d20dc786b57_27, Bool.and_eq_true, and_assoc]

example : result_2d20dc786b57_27 "县级" "行业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_2d20dc786b57_27 "县级" "行业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_2d20dc786b57_27 "县级" "行业行政主管部门" true false false true = none := rfl
example : check_2d20dc786b57_27 "省级" "行业行政主管部门" true true false = true := rfl
example : check_2d20dc786b57_27 "非列明层级" "行业行政主管部门" true true false = false := rfl
example : check_2d20dc786b57_27 "县级" "其他机关" true true false = false := rfl
example : check_2d20dc786b57_27 "县级" "行业行政主管部门" false true false = false := rfl
example : check_2d20dc786b57_27 "县级" "行业行政主管部门" true true true = false := rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十六条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_93e5f2919bfa_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_93e5f2919bfa_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_93e5f2919bfa_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_93e5f2919bfa_26 (level office : String) (j a ex : Bool) :
    check_93e5f2919bfa_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_93e5f2919bfa_26, Bool.and_eq_true, and_assoc]

example : result_93e5f2919bfa_26 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_93e5f2919bfa_26 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_93e5f2919bfa_26 "省" "人民政府" true false false true = none := rfl
example : check_93e5f2919bfa_26 "省" "人民政府" true true false = true := rfl
example : check_93e5f2919bfa_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_93e5f2919bfa_26 "省" "其他机关" true true false = false := rfl
example : check_93e5f2919bfa_26 "省" "人民政府" false true false = false := rfl
example : check_93e5f2919bfa_26 "省" "人民政府" true true true = false := rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三十六条（节选）　县级以上人民政府可以根据本行政区域水资源状况
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_98188cfec13d_36 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_98188cfec13d_36 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_98188cfec13d_36 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_98188cfec13d_36 (level office : String) (j a ex : Bool) :
    check_98188cfec13d_36 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_98188cfec13d_36, Bool.and_eq_true, and_assoc]

example : result_98188cfec13d_36 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_98188cfec13d_36 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_98188cfec13d_36 "县级" "人民政府" true false false true = none := rfl
example : check_98188cfec13d_36 "省级" "人民政府" true true false = true := rfl
example : check_98188cfec13d_36 "非列明层级" "人民政府" true true false = false := rfl
example : check_98188cfec13d_36 "县级" "其他机关" true true false = false := rfl
example : check_98188cfec13d_36 "县级" "人民政府" false true false = false := rfl
example : check_98188cfec13d_36 "县级" "人民政府" true true true = false := rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十三条（节选）　县级以上人民政府林业、农业、草原等行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f772b2d3d01d_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业、农业、草原等行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f772b2d3d01d_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f772b2d3d01d_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f772b2d3d01d_23 (level office : String) (j a ex : Bool) :
    check_f772b2d3d01d_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业、农业、草原等行政主管部门" := by
  simp [check_f772b2d3d01d_23, Bool.and_eq_true, and_assoc]

example : result_f772b2d3d01d_23 "县级" "人民政府林业、农业、草原等行政主管部门" true true false true = some "有履职记录" := rfl
example : result_f772b2d3d01d_23 "县级" "人民政府林业、农业、草原等行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_f772b2d3d01d_23 "县级" "人民政府林业、农业、草原等行政主管部门" true false false true = none := rfl
example : check_f772b2d3d01d_23 "省级" "人民政府林业、农业、草原等行政主管部门" true true false = true := rfl
example : check_f772b2d3d01d_23 "非列明层级" "人民政府林业、农业、草原等行政主管部门" true true false = false := rfl
example : check_f772b2d3d01d_23 "县级" "其他机关" true true false = false := rfl
example : check_f772b2d3d01d_23 "县级" "人民政府林业、农业、草原等行政主管部门" false true false = false := rfl
example : check_f772b2d3d01d_23 "县级" "人民政府林业、农业、草原等行政主管部门" true true true = false := rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0060519ef94d_67 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0060519ef94d_67 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0060519ef94d_67 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0060519ef94d_67 (level office : String) (j a ex : Bool) :
    check_0060519ef94d_67 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_0060519ef94d_67, Bool.and_eq_true, and_assoc]

example : result_0060519ef94d_67 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0060519ef94d_67 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0060519ef94d_67 "县级" "人民政府" true false false true = none := rfl
example : check_0060519ef94d_67 "省级" "人民政府" true true false = true := rfl
example : check_0060519ef94d_67 "非列明层级" "人民政府" true true false = false := rfl
example : check_0060519ef94d_67 "县级" "其他机关" true true false = false := rfl
example : check_0060519ef94d_67 "县级" "人民政府" false true false = false := rfl
example : check_0060519ef94d_67 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
