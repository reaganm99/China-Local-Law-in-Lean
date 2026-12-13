import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十七条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_45fd5cbb52ca_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_45fd5cbb52ca_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_45fd5cbb52ca_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_45fd5cbb52ca_17 (level office : String) (j a ex : Bool) :
    check_45fd5cbb52ca_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_45fd5cbb52ca_17, Bool.and_eq_true, and_assoc]

example : result_45fd5cbb52ca_17 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_45fd5cbb52ca_17 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_45fd5cbb52ca_17 "市" "人民政府" true false false true = none := rfl
example : check_45fd5cbb52ca_17 "区" "人民政府" true true false = true := rfl
example : check_45fd5cbb52ca_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_45fd5cbb52ca_17 "市" "其他机关" true true false = false := rfl
example : check_45fd5cbb52ca_17 "市" "人民政府" false true false = false := rfl
example : check_45fd5cbb52ca_17 "市" "人民政府" true true true = false := rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十条（节选）　市中医药主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_45fd5cbb52ca_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "中医药主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_45fd5cbb52ca_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_45fd5cbb52ca_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_45fd5cbb52ca_30 (level office : String) (j a ex : Bool) :
    check_45fd5cbb52ca_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "中医药主管部门" := by
  simp [check_45fd5cbb52ca_30, Bool.and_eq_true, and_assoc]

example : result_45fd5cbb52ca_30 "市" "中医药主管部门" true true false true = some "有履职记录" := rfl
example : result_45fd5cbb52ca_30 "市" "中医药主管部门" true true false false = some "未见履职记录" := rfl
example : result_45fd5cbb52ca_30 "市" "中医药主管部门" true false false true = none := rfl
example : check_45fd5cbb52ca_30 "市" "中医药主管部门" true true false = true := rfl
example : check_45fd5cbb52ca_30 "非列明层级" "中医药主管部门" true true false = false := rfl
example : check_45fd5cbb52ca_30 "市" "其他机关" true true false = false := rfl
example : check_45fd5cbb52ca_30 "市" "中医药主管部门" false true false = false := rfl
example : check_45fd5cbb52ca_30 "市" "中医药主管部门" true true true = false := rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十九条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_45fd5cbb52ca_49 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_45fd5cbb52ca_49 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_45fd5cbb52ca_49 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_45fd5cbb52ca_49 (level office : String) (j a ex : Bool) :
    check_45fd5cbb52ca_49 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_45fd5cbb52ca_49, Bool.and_eq_true, and_assoc]

example : result_45fd5cbb52ca_49 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_45fd5cbb52ca_49 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_45fd5cbb52ca_49 "市" "人民政府" true false false true = none := rfl
example : check_45fd5cbb52ca_49 "区" "人民政府" true true false = true := rfl
example : check_45fd5cbb52ca_49 "非列明层级" "人民政府" true true false = false := rfl
example : check_45fd5cbb52ca_49 "市" "其他机关" true true false = false := rfl
example : check_45fd5cbb52ca_49 "市" "人民政府" false true false = false := rfl
example : check_45fd5cbb52ca_49 "市" "人民政府" true true true = false := rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第四条（节选）　市、区农业农村部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_d211d8a36e15_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "农业农村部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d211d8a36e15_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d211d8a36e15_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_d211d8a36e15_4 (level office : String) (j a ex : Bool) :
    check_d211d8a36e15_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "农业农村部门" := by
  simp [check_d211d8a36e15_4, Bool.and_eq_true, and_assoc]

example : result_d211d8a36e15_4 "市" "农业农村部门" true true false true = some "有办理记录" := rfl
example : result_d211d8a36e15_4 "市" "农业农村部门" true true false false = some "无办理记录" := rfl
example : result_d211d8a36e15_4 "市" "农业农村部门" true false false true = none := rfl
example : check_d211d8a36e15_4 "区" "农业农村部门" true true false = true := rfl
example : check_d211d8a36e15_4 "非列明层级" "农业农村部门" true true false = false := rfl
example : check_d211d8a36e15_4 "市" "其他机关" true true false = false := rfl
example : check_d211d8a36e15_4 "市" "农业农村部门" false true false = false := rfl
example : check_d211d8a36e15_4 "市" "农业农村部门" true true true = false := rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第八条（节选）　市农业农村部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d211d8a36e15_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "农业农村部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d211d8a36e15_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d211d8a36e15_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d211d8a36e15_8 (level office : String) (j a ex : Bool) :
    check_d211d8a36e15_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "农业农村部门" := by
  simp [check_d211d8a36e15_8, Bool.and_eq_true, and_assoc]

example : result_d211d8a36e15_8 "市" "农业农村部门" true true false true = some "有履职记录" := rfl
example : result_d211d8a36e15_8 "市" "农业农村部门" true true false false = some "未见履职记录" := rfl
example : result_d211d8a36e15_8 "市" "农业农村部门" true false false true = none := rfl
example : check_d211d8a36e15_8 "市" "农业农村部门" true true false = true := rfl
example : check_d211d8a36e15_8 "非列明层级" "农业农村部门" true true false = false := rfl
example : check_d211d8a36e15_8 "市" "其他机关" true true false = false := rfl
example : check_d211d8a36e15_8 "市" "农业农村部门" false true false = false := rfl
example : check_d211d8a36e15_8 "市" "农业农村部门" true true true = false := rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十五条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_663cc1b16af1_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_663cc1b16af1_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_663cc1b16af1_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_663cc1b16af1_15 (level office : String) (j a ex : Bool) :
    check_663cc1b16af1_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_663cc1b16af1_15, Bool.and_eq_true, and_assoc]

example : result_663cc1b16af1_15 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_663cc1b16af1_15 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_663cc1b16af1_15 "市" "人民政府" true false false true = none := rfl
example : check_663cc1b16af1_15 "区" "人民政府" true true false = true := rfl
example : check_663cc1b16af1_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_663cc1b16af1_15 "市" "其他机关" true true false = false := rfl
example : check_663cc1b16af1_15 "市" "人民政府" false true false = false := rfl
example : check_663cc1b16af1_15 "市" "人民政府" true true true = false := rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第五条（节选）　市人民政府有关部门应当按照各自的职责
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_114fb6490470_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_114fb6490470_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_114fb6490470_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_114fb6490470_5 (level office : String) (j a ex : Bool) :
    check_114fb6490470_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府有关部门" := by
  simp [check_114fb6490470_5, Bool.and_eq_true, and_assoc]

example : result_114fb6490470_5 "市" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_114fb6490470_5 "市" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_114fb6490470_5 "市" "人民政府有关部门" true false false true = none := rfl
example : check_114fb6490470_5 "市" "人民政府有关部门" true true false = true := rfl
example : check_114fb6490470_5 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_114fb6490470_5 "市" "其他机关" true true false = false := rfl
example : check_114fb6490470_5 "市" "人民政府有关部门" false true false = false := rfl
example : check_114fb6490470_5 "市" "人民政府有关部门" true true true = false := rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十三条（节选）　区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d0b8878945dc_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d0b8878945dc_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d0b8878945dc_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d0b8878945dc_33 (level office : String) (j a ex : Bool) :
    check_d0b8878945dc_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["区"] ∧ office = "人民政府" := by
  simp [check_d0b8878945dc_33, Bool.and_eq_true, and_assoc]

example : result_d0b8878945dc_33 "区" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d0b8878945dc_33 "区" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d0b8878945dc_33 "区" "人民政府" true false false true = none := rfl
example : check_d0b8878945dc_33 "区" "人民政府" true true false = true := rfl
example : check_d0b8878945dc_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_d0b8878945dc_33 "区" "其他机关" true true false = false := rfl
example : check_d0b8878945dc_33 "区" "人民政府" false true false = false := rfl
example : check_d0b8878945dc_33 "区" "人民政府" true true true = false := rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十九条（节选）　市发展改革部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_38d40b066a52_39 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "发展改革部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_38d40b066a52_39 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_38d40b066a52_39 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_38d40b066a52_39 (level office : String) (j a ex : Bool) :
    check_38d40b066a52_39 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "发展改革部门" := by
  simp [check_38d40b066a52_39, Bool.and_eq_true, and_assoc]

example : result_38d40b066a52_39 "市" "发展改革部门" true true false true = some "有履职记录" := rfl
example : result_38d40b066a52_39 "市" "发展改革部门" true true false false = some "未见履职记录" := rfl
example : result_38d40b066a52_39 "市" "发展改革部门" true false false true = none := rfl
example : check_38d40b066a52_39 "市" "发展改革部门" true true false = true := rfl
example : check_38d40b066a52_39 "非列明层级" "发展改革部门" true true false = false := rfl
example : check_38d40b066a52_39 "市" "其他机关" true true false = false := rfl
example : check_38d40b066a52_39 "市" "发展改革部门" false true false = false := rfl
example : check_38d40b066a52_39 "市" "发展改革部门" true true true = false := rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十二条（节选）　市和区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_59c897e1fced_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_59c897e1fced_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_59c897e1fced_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_59c897e1fced_12 (level office : String) (j a ex : Bool) :
    check_59c897e1fced_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_59c897e1fced_12, Bool.and_eq_true, and_assoc]

example : result_59c897e1fced_12 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_59c897e1fced_12 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_59c897e1fced_12 "市" "人民政府" true false false true = none := rfl
example : check_59c897e1fced_12 "区" "人民政府" true true false = true := rfl
example : check_59c897e1fced_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_59c897e1fced_12 "市" "其他机关" true true false = false := rfl
example : check_59c897e1fced_12 "市" "人民政府" false true false = false := rfl
example : check_59c897e1fced_12 "市" "人民政府" true true true = false := rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十二条（节选）　市质量技术监督、公安、安全生产监督管理、工商行政管理部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5f1c931419f0_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "质量技术监督、公安、安全生产监督管理、工商行政管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5f1c931419f0_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5f1c931419f0_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5f1c931419f0_12 (level office : String) (j a ex : Bool) :
    check_5f1c931419f0_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "质量技术监督、公安、安全生产监督管理、工商行政管理部门" := by
  simp [check_5f1c931419f0_12, Bool.and_eq_true, and_assoc]

example : result_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true true false true = some "有履职记录" := rfl
example : result_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true true false false = some "未见履职记录" := rfl
example : result_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true false false true = none := rfl
example : check_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true true false = true := rfl
example : check_5f1c931419f0_12 "非列明层级" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true true false = false := rfl
example : check_5f1c931419f0_12 "市" "其他机关" true true false = false := rfl
example : check_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" false true false = false := rfl
example : check_5f1c931419f0_12 "市" "质量技术监督、公安、安全生产监督管理、工商行政管理部门" true true true = false := rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十六条（节选）　市、区人民政府有关部门应当按照统筹规划、合理布局的原则
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5f1c931419f0_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5f1c931419f0_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5f1c931419f0_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5f1c931419f0_16 (level office : String) (j a ex : Bool) :
    check_5f1c931419f0_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府有关部门" := by
  simp [check_5f1c931419f0_16, Bool.and_eq_true, and_assoc]

example : result_5f1c931419f0_16 "市" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_5f1c931419f0_16 "市" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_5f1c931419f0_16 "市" "人民政府有关部门" true false false true = none := rfl
example : check_5f1c931419f0_16 "区" "人民政府有关部门" true true false = true := rfl
example : check_5f1c931419f0_16 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_5f1c931419f0_16 "市" "其他机关" true true false = false := rfl
example : check_5f1c931419f0_16 "市" "人民政府有关部门" false true false = false := rfl
example : check_5f1c931419f0_16 "市" "人民政府有关部门" true true true = false := rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十六条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_04091771d681_46 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_04091771d681_46 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_04091771d681_46 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_04091771d681_46 (level office : String) (j a ex : Bool) :
    check_04091771d681_46 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_04091771d681_46, Bool.and_eq_true, and_assoc]

example : result_04091771d681_46 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_04091771d681_46 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_04091771d681_46 "市" "人民政府" true false false true = none := rfl
example : check_04091771d681_46 "区" "人民政府" true true false = true := rfl
example : check_04091771d681_46 "非列明层级" "人民政府" true true false = false := rfl
example : check_04091771d681_46 "市" "其他机关" true true false = false := rfl
example : check_04091771d681_46 "市" "人民政府" false true false = false := rfl
example : check_04091771d681_46 "市" "人民政府" true true true = false := rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十五条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d0d3c410d074_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d0d3c410d074_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d0d3c410d074_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d0d3c410d074_15 (level office : String) (j a ex : Bool) :
    check_d0d3c410d074_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_d0d3c410d074_15, Bool.and_eq_true, and_assoc]

example : result_d0d3c410d074_15 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d0d3c410d074_15 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d0d3c410d074_15 "市" "人民政府" true false false true = none := rfl
example : check_d0d3c410d074_15 "区" "人民政府" true true false = true := rfl
example : check_d0d3c410d074_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_d0d3c410d074_15 "市" "其他机关" true true false = false := rfl
example : check_d0d3c410d074_15 "市" "人民政府" false true false = false := rfl
example : check_d0d3c410d074_15 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
