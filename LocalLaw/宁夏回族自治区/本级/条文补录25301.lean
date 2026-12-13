import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_76a53ed93c63_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_76a53ed93c63_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_76a53ed93c63_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_76a53ed93c63_20 (level office : String) (j a ex : Bool) :
    check_76a53ed93c63_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_76a53ed93c63_20, Bool.and_eq_true, and_assoc]

example : result_76a53ed93c63_20 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_76a53ed93c63_20 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_76a53ed93c63_20 "县级" "人民政府" true false false true = none := rfl
example : check_76a53ed93c63_20 "省级" "人民政府" true true false = true := rfl
example : check_76a53ed93c63_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_76a53ed93c63_20 "县级" "其他机关" true true false = false := rfl
example : check_76a53ed93c63_20 "县级" "人民政府" false true false = false := rfl
example : check_76a53ed93c63_20 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十二条（节选）　县级以上人民政府药品监督管理部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_76a53ed93c63_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_76a53ed93c63_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_76a53ed93c63_32 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_76a53ed93c63_32 (level office : String) (j a ex : Bool) :
    check_76a53ed93c63_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_76a53ed93c63_32, Bool.and_eq_true, and_assoc]

example : result_76a53ed93c63_32 "县级" "人民政府药品监督管理部门" true true false true = some "有履职记录" := rfl
example : result_76a53ed93c63_32 "县级" "人民政府药品监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_76a53ed93c63_32 "县级" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_76a53ed93c63_32 "省级" "人民政府药品监督管理部门" true true false = true := rfl
example : check_76a53ed93c63_32 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_76a53ed93c63_32 "县级" "其他机关" true true false = false := rfl
example : check_76a53ed93c63_32 "县级" "人民政府药品监督管理部门" false true false = false := rfl
example : check_76a53ed93c63_32 "县级" "人民政府药品监督管理部门" true true true = false := rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5c38f80eb4a8_43 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5c38f80eb4a8_43 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5c38f80eb4a8_43 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5c38f80eb4a8_43 (level office : String) (j a ex : Bool) :
    check_5c38f80eb4a8_43 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_5c38f80eb4a8_43, Bool.and_eq_true, and_assoc]

example : result_5c38f80eb4a8_43 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5c38f80eb4a8_43 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5c38f80eb4a8_43 "县级" "人民政府" true false false true = none := rfl
example : check_5c38f80eb4a8_43 "省级" "人民政府" true true false = true := rfl
example : check_5c38f80eb4a8_43 "非列明层级" "人民政府" true true false = false := rfl
example : check_5c38f80eb4a8_43 "县级" "其他机关" true true false = false := rfl
example : check_5c38f80eb4a8_43 "县级" "人民政府" false true false = false := rfl
example : check_5c38f80eb4a8_43 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_3 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_4a2c796ccf81_3 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_4a2c796ccf81_3, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_3 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_4a2c796ccf81_3 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_4a2c796ccf81_3 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_4a2c796ccf81_3 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_4a2c796ccf81_3 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_4a2c796ccf81_3 "县级" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_3 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_4a2c796ccf81_3 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第五条（节选）　县级以上人民政府的动物卫生监督机构，负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_4a2c796ccf81_5 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_4a2c796ccf81_5, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_5 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_4a2c796ccf81_5 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_4a2c796ccf81_5 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_4a2c796ccf81_5 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_4a2c796ccf81_5 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_4a2c796ccf81_5 "县级" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_5 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_4a2c796ccf81_5 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第七条（节选）　自治区人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4a2c796ccf81_7 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_4a2c796ccf81_7, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_4a2c796ccf81_7 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_4a2c796ccf81_7 "自治区" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" false true false = false := rfl
example : check_4a2c796ccf81_7 "自治区" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4a2c796ccf81_17 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4a2c796ccf81_17, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_17 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4a2c796ccf81_17 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4a2c796ccf81_17 "县级" "人民政府" true false false true = none := rfl
example : check_4a2c796ccf81_17 "省级" "人民政府" true true false = true := rfl
example : check_4a2c796ccf81_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_4a2c796ccf81_17 "县级" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_17 "县级" "人民政府" false true false = false := rfl
example : check_4a2c796ccf81_17 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4a2c796ccf81_18 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4a2c796ccf81_18, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_18 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4a2c796ccf81_18 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4a2c796ccf81_18 "县级" "人民政府" true false false true = none := rfl
example : check_4a2c796ccf81_18 "省级" "人民政府" true true false = true := rfl
example : check_4a2c796ccf81_18 "非列明层级" "人民政府" true true false = false := rfl
example : check_4a2c796ccf81_18 "县级" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_18 "县级" "人民政府" false true false = false := rfl
example : check_4a2c796ccf81_18 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4a2c796ccf81_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4a2c796ccf81_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4a2c796ccf81_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4a2c796ccf81_30 (level office : String) (j a ex : Bool) :
    check_4a2c796ccf81_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_4a2c796ccf81_30, Bool.and_eq_true, and_assoc]

example : result_4a2c796ccf81_30 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_4a2c796ccf81_30 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_4a2c796ccf81_30 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_4a2c796ccf81_30 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_4a2c796ccf81_30 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_4a2c796ccf81_30 "县级" "其他机关" true true false = false := rfl
example : check_4a2c796ccf81_30 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_4a2c796ccf81_30 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_81eb94a0b204_45 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_81eb94a0b204_45 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_81eb94a0b204_45 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_81eb94a0b204_45 (level office : String) (j a ex : Bool) :
    check_81eb94a0b204_45 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_81eb94a0b204_45, Bool.and_eq_true, and_assoc]

example : result_81eb94a0b204_45 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_81eb94a0b204_45 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_81eb94a0b204_45 "县级" "人民政府" true false false true = none := rfl
example : check_81eb94a0b204_45 "省级" "人民政府" true true false = true := rfl
example : check_81eb94a0b204_45 "非列明层级" "人民政府" true true false = false := rfl
example : check_81eb94a0b204_45 "县级" "其他机关" true true false = false := rfl
example : check_81eb94a0b204_45 "县级" "人民政府" false true false = false := rfl
example : check_81eb94a0b204_45 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ebafe9aca48f_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ebafe9aca48f_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ebafe9aca48f_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ebafe9aca48f_10 (level office : String) (j a ex : Bool) :
    check_ebafe9aca48f_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_ebafe9aca48f_10, Bool.and_eq_true, and_assoc]

example : result_ebafe9aca48f_10 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_ebafe9aca48f_10 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_ebafe9aca48f_10 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_ebafe9aca48f_10 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_ebafe9aca48f_10 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_ebafe9aca48f_10 "县级" "其他机关" true true false = false := rfl
example : check_ebafe9aca48f_10 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_ebafe9aca48f_10 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十条（节选）　县级以上人民政府民政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_16696bd43dac_50 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府民政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_16696bd43dac_50 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_16696bd43dac_50 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_16696bd43dac_50 (level office : String) (j a ex : Bool) :
    check_16696bd43dac_50 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府民政部门" := by
  simp [check_16696bd43dac_50, Bool.and_eq_true, and_assoc]

example : result_16696bd43dac_50 "县级" "人民政府民政部门" true true false true = some "有履职记录" := rfl
example : result_16696bd43dac_50 "县级" "人民政府民政部门" true true false false = some "未见履职记录" := rfl
example : result_16696bd43dac_50 "县级" "人民政府民政部门" true false false true = none := rfl
example : check_16696bd43dac_50 "省级" "人民政府民政部门" true true false = true := rfl
example : check_16696bd43dac_50 "非列明层级" "人民政府民政部门" true true false = false := rfl
example : check_16696bd43dac_50 "县级" "其他机关" true true false = false := rfl
example : check_16696bd43dac_50 "县级" "人民政府民政部门" false true false = false := rfl
example : check_16696bd43dac_50 "县级" "人民政府民政部门" true true true = false := rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十二条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_16696bd43dac_52 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_16696bd43dac_52 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_16696bd43dac_52 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_16696bd43dac_52 (level office : String) (j a ex : Bool) :
    check_16696bd43dac_52 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_16696bd43dac_52, Bool.and_eq_true, and_assoc]

example : result_16696bd43dac_52 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_16696bd43dac_52 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_16696bd43dac_52 "县级" "人民政府" true false false true = none := rfl
example : check_16696bd43dac_52 "省级" "人民政府" true true false = true := rfl
example : check_16696bd43dac_52 "非列明层级" "人民政府" true true false = false := rfl
example : check_16696bd43dac_52 "县级" "其他机关" true true false = false := rfl
example : check_16696bd43dac_52 "县级" "人民政府" false true false = false := rfl
example : check_16696bd43dac_52 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第八条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_06422e514f3a_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_06422e514f3a_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_06422e514f3a_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_06422e514f3a_8 (level office : String) (j a ex : Bool) :
    check_06422e514f3a_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_06422e514f3a_8, Bool.and_eq_true, and_assoc]

example : result_06422e514f3a_8 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_06422e514f3a_8 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_06422e514f3a_8 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_06422e514f3a_8 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_06422e514f3a_8 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_06422e514f3a_8 "县级" "其他机关" true true false = false := rfl
example : check_06422e514f3a_8 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_06422e514f3a_8 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5481e0afd7a1_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5481e0afd7a1_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5481e0afd7a1_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5481e0afd7a1_30 (level office : String) (j a ex : Bool) :
    check_5481e0afd7a1_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_5481e0afd7a1_30, Bool.and_eq_true, and_assoc]

example : result_5481e0afd7a1_30 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_5481e0afd7a1_30 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_5481e0afd7a1_30 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_5481e0afd7a1_30 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_5481e0afd7a1_30 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_5481e0afd7a1_30 "县级" "其他机关" true true false = false := rfl
example : check_5481e0afd7a1_30 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_5481e0afd7a1_30 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十一条（节选）　县级以上人民政府可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_5481e0afd7a1_31 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5481e0afd7a1_31 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5481e0afd7a1_31 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_5481e0afd7a1_31 (level office : String) (j a ex : Bool) :
    check_5481e0afd7a1_31 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_5481e0afd7a1_31, Bool.and_eq_true, and_assoc]

example : result_5481e0afd7a1_31 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_5481e0afd7a1_31 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_5481e0afd7a1_31 "县级" "人民政府" true false false true = none := rfl
example : check_5481e0afd7a1_31 "省级" "人民政府" true true false = true := rfl
example : check_5481e0afd7a1_31 "非列明层级" "人民政府" true true false = false := rfl
example : check_5481e0afd7a1_31 "县级" "其他机关" true true false = false := rfl
example : check_5481e0afd7a1_31 "县级" "人民政府" false true false = false := rfl
example : check_5481e0afd7a1_31 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十五条（节选）　县级以上人民政府林业草原主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d54ad78be947_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d54ad78be947_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d54ad78be947_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d54ad78be947_25 (level office : String) (j a ex : Bool) :
    check_d54ad78be947_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业草原主管部门" := by
  simp [check_d54ad78be947_25, Bool.and_eq_true, and_assoc]

example : result_d54ad78be947_25 "县级" "人民政府林业草原主管部门" true true false true = some "有履职记录" := rfl
example : result_d54ad78be947_25 "县级" "人民政府林业草原主管部门" true true false false = some "未见履职记录" := rfl
example : result_d54ad78be947_25 "县级" "人民政府林业草原主管部门" true false false true = none := rfl
example : check_d54ad78be947_25 "省级" "人民政府林业草原主管部门" true true false = true := rfl
example : check_d54ad78be947_25 "非列明层级" "人民政府林业草原主管部门" true true false = false := rfl
example : check_d54ad78be947_25 "县级" "其他机关" true true false = false := rfl
example : check_d54ad78be947_25 "县级" "人民政府林业草原主管部门" false true false = false := rfl
example : check_d54ad78be947_25 "县级" "人民政府林业草原主管部门" true true true = false := rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十六条（节选）　设区的市、县（市、区）人民政府可以另行规定前款范围外给予医疗救助的特殊困难人员，所需医疗救助费用由本级财政承担
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_719fa6e5c2d3_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_719fa6e5c2d3_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_719fa6e5c2d3_26 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_719fa6e5c2d3_26 (level office : String) (j a ex : Bool) :
    check_719fa6e5c2d3_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_719fa6e5c2d3_26, Bool.and_eq_true, and_assoc]

example : result_719fa6e5c2d3_26 "设区的市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_719fa6e5c2d3_26 "设区的市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_719fa6e5c2d3_26 "设区的市" "人民政府" true false false true = none := rfl
example : check_719fa6e5c2d3_26 "区" "人民政府" true true false = true := rfl
example : check_719fa6e5c2d3_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_719fa6e5c2d3_26 "设区的市" "其他机关" true true false = false := rfl
example : check_719fa6e5c2d3_26 "设区的市" "人民政府" false true false = false := rfl
example : check_719fa6e5c2d3_26 "设区的市" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_35c773aaf66f_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_35c773aaf66f_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_35c773aaf66f_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_35c773aaf66f_14 (level office : String) (j a ex : Bool) :
    check_35c773aaf66f_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_35c773aaf66f_14, Bool.and_eq_true, and_assoc]

example : result_35c773aaf66f_14 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_35c773aaf66f_14 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_35c773aaf66f_14 "县级" "人民政府" true false false true = none := rfl
example : check_35c773aaf66f_14 "省级" "人民政府" true true false = true := rfl
example : check_35c773aaf66f_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_35c773aaf66f_14 "县级" "其他机关" true true false = false := rfl
example : check_35c773aaf66f_14 "县级" "人民政府" false true false = false := rfl
example : check_35c773aaf66f_14 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_35c773aaf66f_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_35c773aaf66f_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_35c773aaf66f_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_35c773aaf66f_25 (level office : String) (j a ex : Bool) :
    check_35c773aaf66f_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_35c773aaf66f_25, Bool.and_eq_true, and_assoc]

example : result_35c773aaf66f_25 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_35c773aaf66f_25 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_35c773aaf66f_25 "县级" "人民政府" true false false true = none := rfl
example : check_35c773aaf66f_25 "省级" "人民政府" true true false = true := rfl
example : check_35c773aaf66f_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_35c773aaf66f_25 "县级" "其他机关" true true false = false := rfl
example : check_35c773aaf66f_25 "县级" "人民政府" false true false = false := rfl
example : check_35c773aaf66f_25 "县级" "人民政府" true true true = false := rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四条（节选）　自治区人民政府卫生行政主管部门负责全区预防接种的监督管理工作，制定全区预防接种规划并组织实施
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e7c441122edf_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府卫生行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e7c441122edf_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e7c441122edf_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e7c441122edf_4 (level office : String) (j a ex : Bool) :
    check_e7c441122edf_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府卫生行政主管部门" := by
  simp [check_e7c441122edf_4, Bool.and_eq_true, and_assoc]

example : result_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" true true false true = some "有办理记录" := rfl
example : result_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" true true false false = some "无办理记录" := rfl
example : result_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" true false false true = none := rfl
example : check_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" true true false = true := rfl
example : check_e7c441122edf_4 "非列明层级" "人民政府卫生行政主管部门" true true false = false := rfl
example : check_e7c441122edf_4 "自治区" "其他机关" true true false = false := rfl
example : check_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" false true false = false := rfl
example : check_e7c441122edf_4 "自治区" "人民政府卫生行政主管部门" true true true = false := rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第八条（节选）　自治区人民政府卫生行政主管部门应当根据国家有关规定
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e7c441122edf_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府卫生行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e7c441122edf_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e7c441122edf_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e7c441122edf_8 (level office : String) (j a ex : Bool) :
    check_e7c441122edf_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府卫生行政主管部门" := by
  simp [check_e7c441122edf_8, Bool.and_eq_true, and_assoc]

example : result_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" true true false true = some "有履职记录" := rfl
example : result_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" true false false true = none := rfl
example : check_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" true true false = true := rfl
example : check_e7c441122edf_8 "非列明层级" "人民政府卫生行政主管部门" true true false = false := rfl
example : check_e7c441122edf_8 "自治区" "其他机关" true true false = false := rfl
example : check_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" false true false = false := rfl
example : check_e7c441122edf_8 "自治区" "人民政府卫生行政主管部门" true true true = false := rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十九条（节选）　县级以上人民政府应当健全本行政区域内预防接种工作的组织机构
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e7c441122edf_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e7c441122edf_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e7c441122edf_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e7c441122edf_29 (level office : String) (j a ex : Bool) :
    check_e7c441122edf_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_e7c441122edf_29, Bool.and_eq_true, and_assoc]

example : result_e7c441122edf_29 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e7c441122edf_29 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e7c441122edf_29 "县级" "人民政府" true false false true = none := rfl
example : check_e7c441122edf_29 "省级" "人民政府" true true false = true := rfl
example : check_e7c441122edf_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_e7c441122edf_29 "县级" "其他机关" true true false = false := rfl
example : check_e7c441122edf_29 "县级" "人民政府" false true false = false := rfl
example : check_e7c441122edf_29 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
