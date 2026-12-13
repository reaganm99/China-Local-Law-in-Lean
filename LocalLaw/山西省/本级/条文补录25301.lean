import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十条（节选）　省人民政府应当统筹协调
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a060a236c9e1_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a060a236c9e1_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a060a236c9e1_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a060a236c9e1_20 (level office : String) (j a ex : Bool) :
    check_a060a236c9e1_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_a060a236c9e1_20, Bool.and_eq_true, and_assoc]

example : result_a060a236c9e1_20 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_a060a236c9e1_20 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_a060a236c9e1_20 "省" "人民政府" true false false true = none := rfl
example : check_a060a236c9e1_20 "省" "人民政府" true true false = true := rfl
example : check_a060a236c9e1_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_a060a236c9e1_20 "省" "其他机关" true true false = false := rfl
example : check_a060a236c9e1_20 "省" "人民政府" false true false = false := rfl
example : check_a060a236c9e1_20 "省" "人民政府" true true true = false := rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_9b896986ddf7_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9b896986ddf7_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9b896986ddf7_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_9b896986ddf7_5 (level office : String) (j a ex : Bool) :
    check_9b896986ddf7_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_9b896986ddf7_5, Bool.and_eq_true, and_assoc]

example : result_9b896986ddf7_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_9b896986ddf7_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_9b896986ddf7_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_9b896986ddf7_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_9b896986ddf7_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_9b896986ddf7_5 "县级" "其他机关" true true false = false := rfl
example : check_9b896986ddf7_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_9b896986ddf7_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_3a8f10ad27ae_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3a8f10ad27ae_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3a8f10ad27ae_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_3a8f10ad27ae_4 (level office : String) (j a ex : Bool) :
    check_3a8f10ad27ae_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_3a8f10ad27ae_4, Bool.and_eq_true, and_assoc]

example : result_3a8f10ad27ae_4 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_3a8f10ad27ae_4 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_3a8f10ad27ae_4 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_3a8f10ad27ae_4 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_3a8f10ad27ae_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_3a8f10ad27ae_4 "县级" "其他机关" true true false = false := rfl
example : check_3a8f10ad27ae_4 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_3a8f10ad27ae_4 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十六条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3a8f10ad27ae_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3a8f10ad27ae_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3a8f10ad27ae_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3a8f10ad27ae_26 (level office : String) (j a ex : Bool) :
    check_3a8f10ad27ae_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3a8f10ad27ae_26, Bool.and_eq_true, and_assoc]

example : result_3a8f10ad27ae_26 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3a8f10ad27ae_26 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3a8f10ad27ae_26 "县级" "人民政府" true false false true = none := rfl
example : check_3a8f10ad27ae_26 "省级" "人民政府" true true false = true := rfl
example : check_3a8f10ad27ae_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_3a8f10ad27ae_26 "县级" "其他机关" true true false = false := rfl
example : check_3a8f10ad27ae_26 "县级" "人民政府" false true false = false := rfl
example : check_3a8f10ad27ae_26 "县级" "人民政府" true true true = false := rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第五十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_224eedd27f0b_50 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_224eedd27f0b_50 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_224eedd27f0b_50 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_224eedd27f0b_50 (level office : String) (j a ex : Bool) :
    check_224eedd27f0b_50 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_224eedd27f0b_50, Bool.and_eq_true, and_assoc]

example : result_224eedd27f0b_50 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_224eedd27f0b_50 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_224eedd27f0b_50 "县级" "人民政府" true false false true = none := rfl
example : check_224eedd27f0b_50 "省级" "人民政府" true true false = true := rfl
example : check_224eedd27f0b_50 "非列明层级" "人民政府" true true false = false := rfl
example : check_224eedd27f0b_50 "县级" "其他机关" true true false = false := rfl
example : check_224eedd27f0b_50 "县级" "人民政府" false true false = false := rfl
example : check_224eedd27f0b_50 "县级" "人民政府" true true true = false := rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十一条（节选）　县级以上人民政府公安机关负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e27fb7a7b4a1_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e27fb7a7b4a1_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e27fb7a7b4a1_11 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e27fb7a7b4a1_11 (level office : String) (j a ex : Bool) :
    check_e27fb7a7b4a1_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府公安机关" := by
  simp [check_e27fb7a7b4a1_11, Bool.and_eq_true, and_assoc]

example : result_e27fb7a7b4a1_11 "县级" "人民政府公安机关" true true false true = some "有办理记录" := rfl
example : result_e27fb7a7b4a1_11 "县级" "人民政府公安机关" true true false false = some "无办理记录" := rfl
example : result_e27fb7a7b4a1_11 "县级" "人民政府公安机关" true false false true = none := rfl
example : check_e27fb7a7b4a1_11 "省级" "人民政府公安机关" true true false = true := rfl
example : check_e27fb7a7b4a1_11 "非列明层级" "人民政府公安机关" true true false = false := rfl
example : check_e27fb7a7b4a1_11 "县级" "其他机关" true true false = false := rfl
example : check_e27fb7a7b4a1_11 "县级" "人民政府公安机关" false true false = false := rfl
example : check_e27fb7a7b4a1_11 "县级" "人民政府公安机关" true true true = false := rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_81c2dab4fc19_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_81c2dab4fc19_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_81c2dab4fc19_4 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_81c2dab4fc19_4 (level office : String) (j a ex : Bool) :
    check_81c2dab4fc19_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_81c2dab4fc19_4, Bool.and_eq_true, and_assoc]

example : result_81c2dab4fc19_4 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_81c2dab4fc19_4 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_81c2dab4fc19_4 "县级" "人民政府" true false false true = none := rfl
example : check_81c2dab4fc19_4 "省级" "人民政府" true true false = true := rfl
example : check_81c2dab4fc19_4 "非列明层级" "人民政府" true true false = false := rfl
example : check_81c2dab4fc19_4 "县级" "其他机关" true true false = false := rfl
example : check_81c2dab4fc19_4 "县级" "人民政府" false true false = false := rfl
example : check_81c2dab4fc19_4 "县级" "人民政府" true true true = false := rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第四十六条（节选）　县级以上生态环境主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_56943767deaf_46 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "生态环境主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_56943767deaf_46 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_56943767deaf_46 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_56943767deaf_46 (level office : String) (j a ex : Bool) :
    check_56943767deaf_46 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "生态环境主管部门" := by
  simp [check_56943767deaf_46, Bool.and_eq_true, and_assoc]

example : result_56943767deaf_46 "县级" "生态环境主管部门" true true false true = some "有履职记录" := rfl
example : result_56943767deaf_46 "县级" "生态环境主管部门" true true false false = some "未见履职记录" := rfl
example : result_56943767deaf_46 "县级" "生态环境主管部门" true false false true = none := rfl
example : check_56943767deaf_46 "省级" "生态环境主管部门" true true false = true := rfl
example : check_56943767deaf_46 "非列明层级" "生态环境主管部门" true true false = false := rfl
example : check_56943767deaf_46 "县级" "其他机关" true true false = false := rfl
example : check_56943767deaf_46 "县级" "生态环境主管部门" false true false = false := rfl
example : check_56943767deaf_46 "县级" "生态环境主管部门" true true true = false := rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第十六条（节选）　县（市、区）人民政府农业农村主管部门应当按照规定派驻官方兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0bf1c96b9d2f_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "县级市", "区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0bf1c96b9d2f_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0bf1c96b9d2f_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0bf1c96b9d2f_16 (level office : String) (j a ex : Bool) :
    check_0bf1c96b9d2f_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "县级市", "区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_0bf1c96b9d2f_16, Bool.and_eq_true, and_assoc]

example : result_0bf1c96b9d2f_16 "县" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_0bf1c96b9d2f_16 "县" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_0bf1c96b9d2f_16 "县" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_0bf1c96b9d2f_16 "区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_0bf1c96b9d2f_16 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_0bf1c96b9d2f_16 "县" "其他机关" true true false = false := rfl
example : check_0bf1c96b9d2f_16 "县" "人民政府农业农村主管部门" false true false = false := rfl
example : check_0bf1c96b9d2f_16 "县" "人民政府农业农村主管部门" true true true = false := rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第四十一条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_71629d58bdc4_41 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_71629d58bdc4_41 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_71629d58bdc4_41 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_71629d58bdc4_41 (level office : String) (j a ex : Bool) :
    check_71629d58bdc4_41 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_71629d58bdc4_41, Bool.and_eq_true, and_assoc]

example : result_71629d58bdc4_41 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_71629d58bdc4_41 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_71629d58bdc4_41 "县级" "人民政府" true false false true = none := rfl
example : check_71629d58bdc4_41 "省级" "人民政府" true true false = true := rfl
example : check_71629d58bdc4_41 "非列明层级" "人民政府" true true false = false := rfl
example : check_71629d58bdc4_41 "县级" "其他机关" true true false = false := rfl
example : check_71629d58bdc4_41 "县级" "人民政府" false true false = false := rfl
example : check_71629d58bdc4_41 "县级" "人民政府" true true true = false := rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第二十七条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ffcac9ec235b_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ffcac9ec235b_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ffcac9ec235b_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ffcac9ec235b_27 (level office : String) (j a ex : Bool) :
    check_ffcac9ec235b_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_ffcac9ec235b_27, Bool.and_eq_true, and_assoc]

example : result_ffcac9ec235b_27 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ffcac9ec235b_27 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ffcac9ec235b_27 "省" "人民政府" true false false true = none := rfl
example : check_ffcac9ec235b_27 "省" "人民政府" true true false = true := rfl
example : check_ffcac9ec235b_27 "非列明层级" "人民政府" true true false = false := rfl
example : check_ffcac9ec235b_27 "省" "其他机关" true true false = false := rfl
example : check_ffcac9ec235b_27 "省" "人民政府" false true false = false := rfl
example : check_ffcac9ec235b_27 "省" "人民政府" true true true = false := rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十二条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e0be0ffad8fe_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e0be0ffad8fe_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e0be0ffad8fe_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e0be0ffad8fe_12 (level office : String) (j a ex : Bool) :
    check_e0be0ffad8fe_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_e0be0ffad8fe_12, Bool.and_eq_true, and_assoc]

example : result_e0be0ffad8fe_12 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e0be0ffad8fe_12 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e0be0ffad8fe_12 "县级" "人民政府" true false false true = none := rfl
example : check_e0be0ffad8fe_12 "省级" "人民政府" true true false = true := rfl
example : check_e0be0ffad8fe_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_e0be0ffad8fe_12 "县级" "其他机关" true true false = false := rfl
example : check_e0be0ffad8fe_12 "县级" "人民政府" false true false = false := rfl
example : check_e0be0ffad8fe_12 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
