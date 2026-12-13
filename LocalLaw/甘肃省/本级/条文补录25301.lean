import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五条（节选）　县级以上人民政府的动物卫生监督机构，负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_d2738782f38e_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d2738782f38e_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d2738782f38e_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_d2738782f38e_5 (level office : String) (j a ex : Bool) :
    check_d2738782f38e_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_d2738782f38e_5, Bool.and_eq_true, and_assoc]

example : result_d2738782f38e_5 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_d2738782f38e_5 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_d2738782f38e_5 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_d2738782f38e_5 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_d2738782f38e_5 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_d2738782f38e_5 "县级" "其他机关" true true false = false := rfl
example : check_d2738782f38e_5 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_d2738782f38e_5 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十二条（节选）　县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d2738782f38e_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d2738782f38e_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d2738782f38e_32 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d2738782f38e_32 (level office : String) (j a ex : Bool) :
    check_d2738782f38e_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_d2738782f38e_32, Bool.and_eq_true, and_assoc]

example : result_d2738782f38e_32 "县" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d2738782f38e_32 "县" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d2738782f38e_32 "县" "人民政府" true false false true = none := rfl
example : check_d2738782f38e_32 "区" "人民政府" true true false = true := rfl
example : check_d2738782f38e_32 "非列明层级" "人民政府" true true false = false := rfl
example : check_d2738782f38e_32 "县" "其他机关" true true false = false := rfl
example : check_d2738782f38e_32 "县" "人民政府" false true false = false := rfl
example : check_d2738782f38e_32 "县" "人民政府" true true true = false := rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十九条（节选）　省人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_d2738782f38e_49 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d2738782f38e_49 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d2738782f38e_49 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_d2738782f38e_49 (level office : String) (j a ex : Bool) :
    check_d2738782f38e_49 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_d2738782f38e_49, Bool.and_eq_true, and_assoc]

example : result_d2738782f38e_49 "省" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_d2738782f38e_49 "省" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_d2738782f38e_49 "省" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_d2738782f38e_49 "省" "人民政府农业农村主管部门" true true false = true := rfl
example : check_d2738782f38e_49 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_d2738782f38e_49 "省" "其他机关" true true false = false := rfl
example : check_d2738782f38e_49 "省" "人民政府农业农村主管部门" false true false = false := rfl
example : check_d2738782f38e_49 "省" "人民政府农业农村主管部门" true true true = false := rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十七条（节选）　县级以上人民政府林业草原主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_33c0bf768101_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_33c0bf768101_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_33c0bf768101_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_33c0bf768101_17 (level office : String) (j a ex : Bool) :
    check_33c0bf768101_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业草原主管部门" := by
  simp [check_33c0bf768101_17, Bool.and_eq_true, and_assoc]

example : result_33c0bf768101_17 "县级" "人民政府林业草原主管部门" true true false true = some "有履职记录" := rfl
example : result_33c0bf768101_17 "县级" "人民政府林业草原主管部门" true true false false = some "未见履职记录" := rfl
example : result_33c0bf768101_17 "县级" "人民政府林业草原主管部门" true false false true = none := rfl
example : check_33c0bf768101_17 "省级" "人民政府林业草原主管部门" true true false = true := rfl
example : check_33c0bf768101_17 "非列明层级" "人民政府林业草原主管部门" true true false = false := rfl
example : check_33c0bf768101_17 "县级" "其他机关" true true false = false := rfl
example : check_33c0bf768101_17 "县级" "人民政府林业草原主管部门" false true false = false := rfl
example : check_33c0bf768101_17 "县级" "人民政府林业草原主管部门" true true true = false := rfl

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第五条（节选）　县级以上林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_633c78c6f876_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_633c78c6f876_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_633c78c6f876_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_633c78c6f876_5 (level office : String) (j a ex : Bool) :
    check_633c78c6f876_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "林业主管部门" := by
  simp [check_633c78c6f876_5, Bool.and_eq_true, and_assoc]

example : result_633c78c6f876_5 "县级" "林业主管部门" true true false true = some "有办理记录" := rfl
example : result_633c78c6f876_5 "县级" "林业主管部门" true true false false = some "无办理记录" := rfl
example : result_633c78c6f876_5 "县级" "林业主管部门" true false false true = none := rfl
example : check_633c78c6f876_5 "省级" "林业主管部门" true true false = true := rfl
example : check_633c78c6f876_5 "非列明层级" "林业主管部门" true true false = false := rfl
example : check_633c78c6f876_5 "县级" "其他机关" true true false = false := rfl
example : check_633c78c6f876_5 "县级" "林业主管部门" false true false = false := rfl
example : check_633c78c6f876_5 "县级" "林业主管部门" true true true = false := rfl

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十一条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_633c78c6f876_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_633c78c6f876_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_633c78c6f876_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_633c78c6f876_21 (level office : String) (j a ex : Bool) :
    check_633c78c6f876_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_633c78c6f876_21, Bool.and_eq_true, and_assoc]

example : result_633c78c6f876_21 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_633c78c6f876_21 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_633c78c6f876_21 "县级" "人民政府" true false false true = none := rfl
example : check_633c78c6f876_21 "省级" "人民政府" true true false = true := rfl
example : check_633c78c6f876_21 "非列明层级" "人民政府" true true false = false := rfl
example : check_633c78c6f876_21 "县级" "其他机关" true true false = false := rfl
example : check_633c78c6f876_21 "县级" "人民政府" false true false = false := rfl
example : check_633c78c6f876_21 "县级" "人民政府" true true true = false := rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十八条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_85c5596222b0_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_85c5596222b0_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_85c5596222b0_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_85c5596222b0_18 (level office : String) (j a ex : Bool) :
    check_85c5596222b0_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_85c5596222b0_18, Bool.and_eq_true, and_assoc]

example : result_85c5596222b0_18 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_85c5596222b0_18 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_85c5596222b0_18 "省" "人民政府" true false false true = none := rfl
example : check_85c5596222b0_18 "省" "人民政府" true true false = true := rfl
example : check_85c5596222b0_18 "非列明层级" "人民政府" true true false = false := rfl
example : check_85c5596222b0_18 "省" "其他机关" true true false = false := rfl
example : check_85c5596222b0_18 "省" "人民政府" false true false = false := rfl
example : check_85c5596222b0_18 "省" "人民政府" true true true = false := rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1856cfe5cbc9_48 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1856cfe5cbc9_48 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1856cfe5cbc9_48 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1856cfe5cbc9_48 (level office : String) (j a ex : Bool) :
    check_1856cfe5cbc9_48 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_1856cfe5cbc9_48, Bool.and_eq_true, and_assoc]

example : result_1856cfe5cbc9_48 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_1856cfe5cbc9_48 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_1856cfe5cbc9_48 "县级" "人民政府" true false false true = none := rfl
example : check_1856cfe5cbc9_48 "省级" "人民政府" true true false = true := rfl
example : check_1856cfe5cbc9_48 "非列明层级" "人民政府" true true false = false := rfl
example : check_1856cfe5cbc9_48 "县级" "其他机关" true true false = false := rfl
example : check_1856cfe5cbc9_48 "县级" "人民政府" false true false = false := rfl
example : check_1856cfe5cbc9_48 "县级" "人民政府" true true true = false := rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第五条（节选）　县级以上人民政府卫生计生行政部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_56fc0a052800_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生计生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_56fc0a052800_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_56fc0a052800_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_56fc0a052800_5 (level office : String) (j a ex : Bool) :
    check_56fc0a052800_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生计生行政部门" := by
  simp [check_56fc0a052800_5, Bool.and_eq_true, and_assoc]

example : result_56fc0a052800_5 "县级" "人民政府卫生计生行政部门" true true false true = some "有办理记录" := rfl
example : result_56fc0a052800_5 "县级" "人民政府卫生计生行政部门" true true false false = some "无办理记录" := rfl
example : result_56fc0a052800_5 "县级" "人民政府卫生计生行政部门" true false false true = none := rfl
example : check_56fc0a052800_5 "省级" "人民政府卫生计生行政部门" true true false = true := rfl
example : check_56fc0a052800_5 "非列明层级" "人民政府卫生计生行政部门" true true false = false := rfl
example : check_56fc0a052800_5 "县级" "其他机关" true true false = false := rfl
example : check_56fc0a052800_5 "县级" "人民政府卫生计生行政部门" false true false = false := rfl
example : check_56fc0a052800_5 "县级" "人民政府卫生计生行政部门" true true true = false := rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_56fc0a052800_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_56fc0a052800_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_56fc0a052800_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_56fc0a052800_15 (level office : String) (j a ex : Bool) :
    check_56fc0a052800_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_56fc0a052800_15, Bool.and_eq_true, and_assoc]

example : result_56fc0a052800_15 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_56fc0a052800_15 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_56fc0a052800_15 "县级" "人民政府" true false false true = none := rfl
example : check_56fc0a052800_15 "省级" "人民政府" true true false = true := rfl
example : check_56fc0a052800_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_56fc0a052800_15 "县级" "其他机关" true true false = false := rfl
example : check_56fc0a052800_15 "县级" "人民政府" false true false = false := rfl
example : check_56fc0a052800_15 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
