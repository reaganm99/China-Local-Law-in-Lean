import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第四十八条（节选）　县级以上地方人民政府有关部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4cd3ec951b68_48 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4cd3ec951b68_48 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4cd3ec951b68_48 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4cd3ec951b68_48 (level office : String) (j a ex : Bool) :
    check_4cd3ec951b68_48 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府有关部门" := by
  simp [check_4cd3ec951b68_48, Bool.and_eq_true, and_assoc]

example : result_4cd3ec951b68_48 "县级" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_4cd3ec951b68_48 "县级" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_4cd3ec951b68_48 "县级" "人民政府有关部门" true false false true = none := rfl
example : check_4cd3ec951b68_48 "省级" "人民政府有关部门" true true false = true := rfl
example : check_4cd3ec951b68_48 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_4cd3ec951b68_48 "县级" "其他机关" true true false = false := rfl
example : check_4cd3ec951b68_48 "县级" "人民政府有关部门" false true false = false := rfl
example : check_4cd3ec951b68_48 "县级" "人民政府有关部门" true true true = false := rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十一条（节选）　县级以上地方人民政府应当根据本地区具体情况，分期分批禁止在城市城区、开发区、产业园区、中心镇区一定范围内现场搅拌混凝土和砂浆，禁止的起始时间和范围应当予以公布
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c40d9fef15ef_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c40d9fef15ef_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c40d9fef15ef_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c40d9fef15ef_21 (level office : String) (j a ex : Bool) :
    check_c40d9fef15ef_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_c40d9fef15ef_21, Bool.and_eq_true, and_assoc]

example : result_c40d9fef15ef_21 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_c40d9fef15ef_21 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_c40d9fef15ef_21 "县级" "人民政府" true false false true = none := rfl
example : check_c40d9fef15ef_21 "省级" "人民政府" true true false = true := rfl
example : check_c40d9fef15ef_21 "非列明层级" "人民政府" true true false = false := rfl
example : check_c40d9fef15ef_21 "县级" "其他机关" true true false = false := rfl
example : check_c40d9fef15ef_21 "县级" "人民政府" false true false = false := rfl
example : check_c40d9fef15ef_21 "县级" "人民政府" true true true = false := rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第十七条（节选）　县级以上地方人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c2f246ebaae2_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c2f246ebaae2_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c2f246ebaae2_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c2f246ebaae2_17 (level office : String) (j a ex : Bool) :
    check_c2f246ebaae2_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_c2f246ebaae2_17, Bool.and_eq_true, and_assoc]

example : result_c2f246ebaae2_17 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_c2f246ebaae2_17 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_c2f246ebaae2_17 "县级" "人民政府" true false false true = none := rfl
example : check_c2f246ebaae2_17 "省级" "人民政府" true true false = true := rfl
example : check_c2f246ebaae2_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_c2f246ebaae2_17 "县级" "其他机关" true true false = false := rfl
example : check_c2f246ebaae2_17 "县级" "人民政府" false true false = false := rfl
example : check_c2f246ebaae2_17 "县级" "人民政府" true true true = false := rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十一条（节选）　县级以上地方人民政府自然资源主管部门应当将经有权机关批准的依法可以公开的土地统计资料、土地利用现状调查、土地等级评定结果、国土空间规划的图形数据以及土地利用现状变更情况、耕地占补平衡情况等基础资料作为公共信息，向社会提供服务，并接受社会监督
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a6764ba02342_51 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府自然资源主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a6764ba02342_51 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a6764ba02342_51 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a6764ba02342_51 (level office : String) (j a ex : Bool) :
    check_a6764ba02342_51 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府自然资源主管部门" := by
  simp [check_a6764ba02342_51, Bool.and_eq_true, and_assoc]

example : result_a6764ba02342_51 "县级" "人民政府自然资源主管部门" true true false true = some "有履职记录" := rfl
example : result_a6764ba02342_51 "县级" "人民政府自然资源主管部门" true true false false = some "未见履职记录" := rfl
example : result_a6764ba02342_51 "县级" "人民政府自然资源主管部门" true false false true = none := rfl
example : check_a6764ba02342_51 "省级" "人民政府自然资源主管部门" true true false = true := rfl
example : check_a6764ba02342_51 "非列明层级" "人民政府自然资源主管部门" true true false = false := rfl
example : check_a6764ba02342_51 "县级" "其他机关" true true false = false := rfl
example : check_a6764ba02342_51 "县级" "人民政府自然资源主管部门" false true false = false := rfl
example : check_a6764ba02342_51 "县级" "人民政府自然资源主管部门" true true true = false := rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第五条（节选）　县级以上地方人民政府林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_cdf282c000bd_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cdf282c000bd_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cdf282c000bd_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_cdf282c000bd_5 (level office : String) (j a ex : Bool) :
    check_cdf282c000bd_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_cdf282c000bd_5, Bool.and_eq_true, and_assoc]

example : result_cdf282c000bd_5 "县级" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_cdf282c000bd_5 "县级" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_cdf282c000bd_5 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_cdf282c000bd_5 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_cdf282c000bd_5 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_cdf282c000bd_5 "县级" "其他机关" true true false = false := rfl
example : check_cdf282c000bd_5 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_cdf282c000bd_5 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第九条（节选）　县级以上地方人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cdf282c000bd_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cdf282c000bd_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cdf282c000bd_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cdf282c000bd_9 (level office : String) (j a ex : Bool) :
    check_cdf282c000bd_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_cdf282c000bd_9, Bool.and_eq_true, and_assoc]

example : result_cdf282c000bd_9 "县级" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_cdf282c000bd_9 "县级" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_cdf282c000bd_9 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_cdf282c000bd_9 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_cdf282c000bd_9 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_cdf282c000bd_9 "县级" "其他机关" true true false = false := rfl
example : check_cdf282c000bd_9 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_cdf282c000bd_9 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第四十条（节选）　县级以上地方人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cdf282c000bd_40 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cdf282c000bd_40 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cdf282c000bd_40 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cdf282c000bd_40 (level office : String) (j a ex : Bool) :
    check_cdf282c000bd_40 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_cdf282c000bd_40, Bool.and_eq_true, and_assoc]

example : result_cdf282c000bd_40 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cdf282c000bd_40 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cdf282c000bd_40 "县级" "人民政府" true false false true = none := rfl
example : check_cdf282c000bd_40 "省级" "人民政府" true true false = true := rfl
example : check_cdf282c000bd_40 "非列明层级" "人民政府" true true false = false := rfl
example : check_cdf282c000bd_40 "县级" "其他机关" true true false = false := rfl
example : check_cdf282c000bd_40 "县级" "人民政府" false true false = false := rfl
example : check_cdf282c000bd_40 "县级" "人民政府" true true true = false := rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十三条（节选）　县级以上地方人民政府应当按照规划要求
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_7241dc953955_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7241dc953955_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7241dc953955_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_7241dc953955_33 (level office : String) (j a ex : Bool) :
    check_7241dc953955_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_7241dc953955_33, Bool.and_eq_true, and_assoc]

example : result_7241dc953955_33 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_7241dc953955_33 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_7241dc953955_33 "县级" "人民政府" true false false true = none := rfl
example : check_7241dc953955_33 "省级" "人民政府" true true false = true := rfl
example : check_7241dc953955_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_7241dc953955_33 "县级" "其他机关" true true false = false := rfl
example : check_7241dc953955_33 "县级" "人民政府" false true false = false := rfl
example : check_7241dc953955_33 "县级" "人民政府" true true true = false := rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十三条（节选）　县级以上地方人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_87af5dab2e76_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_87af5dab2e76_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_87af5dab2e76_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_87af5dab2e76_13 (level office : String) (j a ex : Bool) :
    check_87af5dab2e76_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_87af5dab2e76_13, Bool.and_eq_true, and_assoc]

example : result_87af5dab2e76_13 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_87af5dab2e76_13 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_87af5dab2e76_13 "县级" "人民政府" true false false true = none := rfl
example : check_87af5dab2e76_13 "省级" "人民政府" true true false = true := rfl
example : check_87af5dab2e76_13 "非列明层级" "人民政府" true true false = false := rfl
example : check_87af5dab2e76_13 "县级" "其他机关" true true false = false := rfl
example : check_87af5dab2e76_13 "县级" "人民政府" false true false = false := rfl
example : check_87af5dab2e76_13 "县级" "人民政府" true true true = false := rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十五条（节选）　县级以上地方人民政府可以通过置换、赎买或者其他方式依法取得非国有的林木所有权或者使用权以及林地使用权，建设生态公益林
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_f4396bc09c9d_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f4396bc09c9d_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f4396bc09c9d_15 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_f4396bc09c9d_15 (level office : String) (j a ex : Bool) :
    check_f4396bc09c9d_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_f4396bc09c9d_15, Bool.and_eq_true, and_assoc]

example : result_f4396bc09c9d_15 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_f4396bc09c9d_15 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_f4396bc09c9d_15 "县级" "人民政府" true false false true = none := rfl
example : check_f4396bc09c9d_15 "省级" "人民政府" true true false = true := rfl
example : check_f4396bc09c9d_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_f4396bc09c9d_15 "县级" "其他机关" true true false = false := rfl
example : check_f4396bc09c9d_15 "县级" "人民政府" false true false = false := rfl
example : check_f4396bc09c9d_15 "县级" "人民政府" true true true = false := rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第五条（节选）　县级以上人民政府应当根据自然条件和渔业资源状况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5620425e5eb3_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5620425e5eb3_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5620425e5eb3_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5620425e5eb3_5 (level office : String) (j a ex : Bool) :
    check_5620425e5eb3_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_5620425e5eb3_5, Bool.and_eq_true, and_assoc]

example : result_5620425e5eb3_5 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5620425e5eb3_5 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5620425e5eb3_5 "县级" "人民政府" true false false true = none := rfl
example : check_5620425e5eb3_5 "省级" "人民政府" true true false = true := rfl
example : check_5620425e5eb3_5 "非列明层级" "人民政府" true true false = false := rfl
example : check_5620425e5eb3_5 "县级" "其他机关" true true false = false := rfl
example : check_5620425e5eb3_5 "县级" "人民政府" false true false = false := rfl
example : check_5620425e5eb3_5 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
