import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十三条（节选）　省卫生健康行政部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_b889432c816e_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "卫生健康行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b889432c816e_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b889432c816e_13 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_b889432c816e_13 (level office : String) (j a ex : Bool) :
    check_b889432c816e_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "卫生健康行政部门" := by
  simp [check_b889432c816e_13, Bool.and_eq_true, and_assoc]

example : result_b889432c816e_13 "省" "卫生健康行政部门" true true false true = some "已行使选择权" := rfl
example : result_b889432c816e_13 "省" "卫生健康行政部门" true true false false = some "未行使选择权" := rfl
example : result_b889432c816e_13 "省" "卫生健康行政部门" true false false true = none := rfl
example : check_b889432c816e_13 "省" "卫生健康行政部门" true true false = true := rfl
example : check_b889432c816e_13 "非列明层级" "卫生健康行政部门" true true false = false := rfl
example : check_b889432c816e_13 "省" "其他机关" true true false = false := rfl
example : check_b889432c816e_13 "省" "卫生健康行政部门" false true false = false := rfl
example : check_b889432c816e_13 "省" "卫生健康行政部门" true true true = false := rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十四条（节选）　县级以上人民政府公安机关应当根据工作需要
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_8259e09b21f0_34 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_8259e09b21f0_34 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_8259e09b21f0_34 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_8259e09b21f0_34 (level office : String) (j a ex : Bool) :
    check_8259e09b21f0_34 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府公安机关" := by
  simp [check_8259e09b21f0_34, Bool.and_eq_true, and_assoc]

example : result_8259e09b21f0_34 "县级" "人民政府公安机关" true true false true = some "有履职记录" := rfl
example : result_8259e09b21f0_34 "县级" "人民政府公安机关" true true false false = some "未见履职记录" := rfl
example : result_8259e09b21f0_34 "县级" "人民政府公安机关" true false false true = none := rfl
example : check_8259e09b21f0_34 "省级" "人民政府公安机关" true true false = true := rfl
example : check_8259e09b21f0_34 "非列明层级" "人民政府公安机关" true true false = false := rfl
example : check_8259e09b21f0_34 "县级" "其他机关" true true false = false := rfl
example : check_8259e09b21f0_34 "县级" "人民政府公安机关" false true false = false := rfl
example : check_8259e09b21f0_34 "县级" "人民政府公安机关" true true true = false := rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_00325e101a4f_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_00325e101a4f_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_00325e101a4f_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_00325e101a4f_5 (level office : String) (j a ex : Bool) :
    check_00325e101a4f_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_00325e101a4f_5, Bool.and_eq_true, and_assoc]

example : result_00325e101a4f_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_00325e101a4f_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_00325e101a4f_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_00325e101a4f_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_00325e101a4f_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_00325e101a4f_5 "县级" "其他机关" true true false = false := rfl
example : check_00325e101a4f_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_00325e101a4f_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十七条（节选）　市（州）、县（市、区）人民政府可以根据当地实际
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_938f4dc14bcd_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "州", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_938f4dc14bcd_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_938f4dc14bcd_37 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_938f4dc14bcd_37 (level office : String) (j a ex : Bool) :
    check_938f4dc14bcd_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "州", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_938f4dc14bcd_37, Bool.and_eq_true, and_assoc]

example : result_938f4dc14bcd_37 "市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_938f4dc14bcd_37 "市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_938f4dc14bcd_37 "市" "人民政府" true false false true = none := rfl
example : check_938f4dc14bcd_37 "区" "人民政府" true true false = true := rfl
example : check_938f4dc14bcd_37 "非列明层级" "人民政府" true true false = false := rfl
example : check_938f4dc14bcd_37 "市" "其他机关" true true false = false := rfl
example : check_938f4dc14bcd_37 "市" "人民政府" false true false = false := rfl
example : check_938f4dc14bcd_37 "市" "人民政府" true true true = false := rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十三条（节选）　县级以上人民政府应当加强血站建设
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cb302f924219_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cb302f924219_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cb302f924219_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cb302f924219_13 (level office : String) (j a ex : Bool) :
    check_cb302f924219_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_cb302f924219_13, Bool.and_eq_true, and_assoc]

example : result_cb302f924219_13 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cb302f924219_13 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cb302f924219_13 "县级" "人民政府" true false false true = none := rfl
example : check_cb302f924219_13 "省级" "人民政府" true true false = true := rfl
example : check_cb302f924219_13 "非列明层级" "人民政府" true true false = false := rfl
example : check_cb302f924219_13 "县级" "其他机关" true true false = false := rfl
example : check_cb302f924219_13 "县级" "人民政府" false true false = false := rfl
example : check_cb302f924219_13 "县级" "人民政府" true true true = false := rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十四条（节选）　县级以上人民政府应当组织气象、民政、农业农村、林业草原、公安、交通运输、自然资源、水利、生态环境、住房城乡建设、卫生健康、文化和旅游、广播电视、电力、通信等部门和单位建立气象灾害预警信息联动机制
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6da46b3c6fbf_34 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6da46b3c6fbf_34 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6da46b3c6fbf_34 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6da46b3c6fbf_34 (level office : String) (j a ex : Bool) :
    check_6da46b3c6fbf_34 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_6da46b3c6fbf_34, Bool.and_eq_true, and_assoc]

example : result_6da46b3c6fbf_34 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6da46b3c6fbf_34 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6da46b3c6fbf_34 "县级" "人民政府" true false false true = none := rfl
example : check_6da46b3c6fbf_34 "省级" "人民政府" true true false = true := rfl
example : check_6da46b3c6fbf_34 "非列明层级" "人民政府" true true false = false := rfl
example : check_6da46b3c6fbf_34 "县级" "其他机关" true true false = false := rfl
example : check_6da46b3c6fbf_34 "县级" "人民政府" false true false = false := rfl
example : check_6da46b3c6fbf_34 "县级" "人民政府" true true true = false := rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第四十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_6da46b3c6fbf_40 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6da46b3c6fbf_40 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6da46b3c6fbf_40 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_6da46b3c6fbf_40 (level office : String) (j a ex : Bool) :
    check_6da46b3c6fbf_40 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_6da46b3c6fbf_40, Bool.and_eq_true, and_assoc]

example : result_6da46b3c6fbf_40 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_6da46b3c6fbf_40 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_6da46b3c6fbf_40 "县级" "人民政府" true false false true = none := rfl
example : check_6da46b3c6fbf_40 "省级" "人民政府" true true false = true := rfl
example : check_6da46b3c6fbf_40 "非列明层级" "人民政府" true true false = false := rfl
example : check_6da46b3c6fbf_40 "县级" "其他机关" true true false = false := rfl
example : check_6da46b3c6fbf_40 "县级" "人民政府" false true false = false := rfl
example : check_6da46b3c6fbf_40 "县级" "人民政府" true true true = false := rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十七条（节选）　县级以上人民政府文化和旅游主管部门应当建立健全非物质文化遗产信息采集共享机制，除依法应当保密的外，非物质文化遗产档案及相关数据信息应当公开，便于公众查阅
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5c83bb455641_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府文化和旅游主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5c83bb455641_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5c83bb455641_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5c83bb455641_17 (level office : String) (j a ex : Bool) :
    check_5c83bb455641_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府文化和旅游主管部门" := by
  simp [check_5c83bb455641_17, Bool.and_eq_true, and_assoc]

example : result_5c83bb455641_17 "县级" "人民政府文化和旅游主管部门" true true false true = some "有履职记录" := rfl
example : result_5c83bb455641_17 "县级" "人民政府文化和旅游主管部门" true true false false = some "未见履职记录" := rfl
example : result_5c83bb455641_17 "县级" "人民政府文化和旅游主管部门" true false false true = none := rfl
example : check_5c83bb455641_17 "省级" "人民政府文化和旅游主管部门" true true false = true := rfl
example : check_5c83bb455641_17 "非列明层级" "人民政府文化和旅游主管部门" true true false = false := rfl
example : check_5c83bb455641_17 "县级" "其他机关" true true false = false := rfl
example : check_5c83bb455641_17 "县级" "人民政府文化和旅游主管部门" false true false = false := rfl
example : check_5c83bb455641_17 "县级" "人民政府文化和旅游主管部门" true true true = false := rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十六条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_58cc30052bb3_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_58cc30052bb3_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_58cc30052bb3_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_58cc30052bb3_16 (level office : String) (j a ex : Bool) :
    check_58cc30052bb3_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_58cc30052bb3_16, Bool.and_eq_true, and_assoc]

example : result_58cc30052bb3_16 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_58cc30052bb3_16 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_58cc30052bb3_16 "县级" "人民政府" true false false true = none := rfl
example : check_58cc30052bb3_16 "省级" "人民政府" true true false = true := rfl
example : check_58cc30052bb3_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_58cc30052bb3_16 "县级" "其他机关" true true false = false := rfl
example : check_58cc30052bb3_16 "县级" "人民政府" false true false = false := rfl
example : check_58cc30052bb3_16 "县级" "人民政府" true true true = false := rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十五条（节选）　省人民政府应当根据实际情况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_58cc30052bb3_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_58cc30052bb3_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_58cc30052bb3_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_58cc30052bb3_25 (level office : String) (j a ex : Bool) :
    check_58cc30052bb3_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_58cc30052bb3_25, Bool.and_eq_true, and_assoc]

example : result_58cc30052bb3_25 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_58cc30052bb3_25 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_58cc30052bb3_25 "省" "人民政府" true false false true = none := rfl
example : check_58cc30052bb3_25 "省" "人民政府" true true false = true := rfl
example : check_58cc30052bb3_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_58cc30052bb3_25 "省" "其他机关" true true false = false := rfl
example : check_58cc30052bb3_25 "省" "人民政府" false true false = false := rfl
example : check_58cc30052bb3_25 "省" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
