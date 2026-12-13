import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十三条（节选）　市、区县（自治县）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e8bbcef12b25_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e8bbcef12b25_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e8bbcef12b25_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e8bbcef12b25_33 (level office : String) (j a ex : Bool) :
    check_e8bbcef12b25_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_e8bbcef12b25_33, Bool.and_eq_true, and_assoc]

example : result_e8bbcef12b25_33 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e8bbcef12b25_33 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e8bbcef12b25_33 "市" "人民政府" true false false true = none := rfl
example : check_e8bbcef12b25_33 "自治县" "人民政府" true true false = true := rfl
example : check_e8bbcef12b25_33 "非列明层级" "人民政府" true true false = false := rfl
example : check_e8bbcef12b25_33 "市" "其他机关" true true false = false := rfl
example : check_e8bbcef12b25_33 "市" "人民政府" false true false = false := rfl
example : check_e8bbcef12b25_33 "市" "人民政府" true true true = false := rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第八条（节选）　市交通运输主管部门可以结合实际
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_bd6e978d743a_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "交通运输主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bd6e978d743a_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bd6e978d743a_8 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_bd6e978d743a_8 (level office : String) (j a ex : Bool) :
    check_bd6e978d743a_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "交通运输主管部门" := by
  simp [check_bd6e978d743a_8, Bool.and_eq_true, and_assoc]

example : result_bd6e978d743a_8 "市" "交通运输主管部门" true true false true = some "已行使选择权" := rfl
example : result_bd6e978d743a_8 "市" "交通运输主管部门" true true false false = some "未行使选择权" := rfl
example : result_bd6e978d743a_8 "市" "交通运输主管部门" true false false true = none := rfl
example : check_bd6e978d743a_8 "市" "交通运输主管部门" true true false = true := rfl
example : check_bd6e978d743a_8 "非列明层级" "交通运输主管部门" true true false = false := rfl
example : check_bd6e978d743a_8 "市" "其他机关" true true false = false := rfl
example : check_bd6e978d743a_8 "市" "交通运输主管部门" false true false = false := rfl
example : check_bd6e978d743a_8 "市" "交通运输主管部门" true true true = false := rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十五条（节选）　市、区县（自治县）人民政府应当建立健全突发公共卫生事件监测预警处置机制
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0efdf1de99bd_35 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0efdf1de99bd_35 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0efdf1de99bd_35 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0efdf1de99bd_35 (level office : String) (j a ex : Bool) :
    check_0efdf1de99bd_35 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_0efdf1de99bd_35, Bool.and_eq_true, and_assoc]

example : result_0efdf1de99bd_35 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0efdf1de99bd_35 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0efdf1de99bd_35 "市" "人民政府" true false false true = none := rfl
example : check_0efdf1de99bd_35 "自治县" "人民政府" true true false = true := rfl
example : check_0efdf1de99bd_35 "非列明层级" "人民政府" true true false = false := rfl
example : check_0efdf1de99bd_35 "市" "其他机关" true true false = false := rfl
example : check_0efdf1de99bd_35 "市" "人民政府" false true false = false := rfl
example : check_0efdf1de99bd_35 "市" "人民政府" true true true = false := rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第九条（节选）　市、区县（自治县）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f2bf49c1e2d0_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f2bf49c1e2d0_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f2bf49c1e2d0_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f2bf49c1e2d0_9 (level office : String) (j a ex : Bool) :
    check_f2bf49c1e2d0_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_f2bf49c1e2d0_9, Bool.and_eq_true, and_assoc]

example : result_f2bf49c1e2d0_9 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f2bf49c1e2d0_9 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f2bf49c1e2d0_9 "市" "人民政府" true false false true = none := rfl
example : check_f2bf49c1e2d0_9 "自治县" "人民政府" true true false = true := rfl
example : check_f2bf49c1e2d0_9 "非列明层级" "人民政府" true true false = false := rfl
example : check_f2bf49c1e2d0_9 "市" "其他机关" true true false = false := rfl
example : check_f2bf49c1e2d0_9 "市" "人民政府" false true false = false := rfl
example : check_f2bf49c1e2d0_9 "市" "人民政府" true true true = false := rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第七条（节选）　市、区县（自治县）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_52985f94780a_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_52985f94780a_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_52985f94780a_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_52985f94780a_7 (level office : String) (j a ex : Bool) :
    check_52985f94780a_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_52985f94780a_7, Bool.and_eq_true, and_assoc]

example : result_52985f94780a_7 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_52985f94780a_7 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_52985f94780a_7 "市" "人民政府" true false false true = none := rfl
example : check_52985f94780a_7 "自治县" "人民政府" true true false = true := rfl
example : check_52985f94780a_7 "非列明层级" "人民政府" true true false = false := rfl
example : check_52985f94780a_7 "市" "其他机关" true true false = false := rfl
example : check_52985f94780a_7 "市" "人民政府" false true false = false := rfl
example : check_52985f94780a_7 "市" "人民政府" true true true = false := rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十条（节选）　市、区县（自治县）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bf2be12d91e4_40 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bf2be12d91e4_40 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bf2be12d91e4_40 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bf2be12d91e4_40 (level office : String) (j a ex : Bool) :
    check_bf2be12d91e4_40 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_bf2be12d91e4_40, Bool.and_eq_true, and_assoc]

example : result_bf2be12d91e4_40 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_bf2be12d91e4_40 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_bf2be12d91e4_40 "市" "人民政府" true false false true = none := rfl
example : check_bf2be12d91e4_40 "自治县" "人民政府" true true false = true := rfl
example : check_bf2be12d91e4_40 "非列明层级" "人民政府" true true false = false := rfl
example : check_bf2be12d91e4_40 "市" "其他机关" true true false = false := rfl
example : check_bf2be12d91e4_40 "市" "人民政府" false true false = false := rfl
example : check_bf2be12d91e4_40 "市" "人民政府" true true true = false := rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十五条（节选）　市、区县（自治县）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bf2be12d91e4_45 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县", "自治县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bf2be12d91e4_45 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bf2be12d91e4_45 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bf2be12d91e4_45 (level office : String) (j a ex : Bool) :
    check_bf2be12d91e4_45 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县", "自治县"] ∧ office = "人民政府" := by
  simp [check_bf2be12d91e4_45, Bool.and_eq_true, and_assoc]

example : result_bf2be12d91e4_45 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_bf2be12d91e4_45 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_bf2be12d91e4_45 "市" "人民政府" true false false true = none := rfl
example : check_bf2be12d91e4_45 "自治县" "人民政府" true true false = true := rfl
example : check_bf2be12d91e4_45 "非列明层级" "人民政府" true true false = false := rfl
example : check_bf2be12d91e4_45 "市" "其他机关" true true false = false := rfl
example : check_bf2be12d91e4_45 "市" "人民政府" false true false = false := rfl
example : check_bf2be12d91e4_45 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
