import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十七条（节选）　省人民政府药品监督管理部门应当简化批准手续
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ce5961234a58_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ce5961234a58_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ce5961234a58_37 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ce5961234a58_37 (level office : String) (j a ex : Bool) :
    check_ce5961234a58_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_ce5961234a58_37, Bool.and_eq_true, and_assoc]

example : result_ce5961234a58_37 "省" "人民政府药品监督管理部门" true true false true = some "有履职记录" := rfl
example : result_ce5961234a58_37 "省" "人民政府药品监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_ce5961234a58_37 "省" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_ce5961234a58_37 "省" "人民政府药品监督管理部门" true true false = true := rfl
example : check_ce5961234a58_37 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_ce5961234a58_37 "省" "其他机关" true true false = false := rfl
example : check_ce5961234a58_37 "省" "人民政府药品监督管理部门" false true false = false := rfl
example : check_ce5961234a58_37 "省" "人民政府药品监督管理部门" true true true = false := rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十三条（节选）　省生态环境主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b3896a6eb331_63 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "生态环境主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b3896a6eb331_63 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b3896a6eb331_63 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b3896a6eb331_63 (level office : String) (j a ex : Bool) :
    check_b3896a6eb331_63 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "生态环境主管部门" := by
  simp [check_b3896a6eb331_63, Bool.and_eq_true, and_assoc]

example : result_b3896a6eb331_63 "省" "生态环境主管部门" true true false true = some "有履职记录" := rfl
example : result_b3896a6eb331_63 "省" "生态环境主管部门" true true false false = some "未见履职记录" := rfl
example : result_b3896a6eb331_63 "省" "生态环境主管部门" true false false true = none := rfl
example : check_b3896a6eb331_63 "省" "生态环境主管部门" true true false = true := rfl
example : check_b3896a6eb331_63 "非列明层级" "生态环境主管部门" true true false = false := rfl
example : check_b3896a6eb331_63 "省" "其他机关" true true false = false := rfl
example : check_b3896a6eb331_63 "省" "生态环境主管部门" false true false = false := rfl
example : check_b3896a6eb331_63 "省" "生态环境主管部门" true true true = false := rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十四条（节选）　省、设区的市生态环境主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_30fd59594ff7_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "设区的市"].contains areaLevel && (office == "生态环境主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_30fd59594ff7_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_30fd59594ff7_14 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_30fd59594ff7_14 (level office : String) (j a ex : Bool) :
    check_30fd59594ff7_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "设区的市"] ∧ office = "生态环境主管部门" := by
  simp [check_30fd59594ff7_14, Bool.and_eq_true, and_assoc]

example : result_30fd59594ff7_14 "省" "生态环境主管部门" true true false true = some "有办理记录" := rfl
example : result_30fd59594ff7_14 "省" "生态环境主管部门" true true false false = some "无办理记录" := rfl
example : result_30fd59594ff7_14 "省" "生态环境主管部门" true false false true = none := rfl
example : check_30fd59594ff7_14 "设区的市" "生态环境主管部门" true true false = true := rfl
example : check_30fd59594ff7_14 "非列明层级" "生态环境主管部门" true true false = false := rfl
example : check_30fd59594ff7_14 "省" "其他机关" true true false = false := rfl
example : check_30fd59594ff7_14 "省" "生态环境主管部门" false true false = false := rfl
example : check_30fd59594ff7_14 "省" "生态环境主管部门" true true true = false := rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十七条（节选）　县级以上政府卫生行政部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_2393661c19f3_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "政府卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2393661c19f3_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2393661c19f3_37 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_2393661c19f3_37 (level office : String) (j a ex : Bool) :
    check_2393661c19f3_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "政府卫生行政部门" := by
  simp [check_2393661c19f3_37, Bool.and_eq_true, and_assoc]

example : result_2393661c19f3_37 "县级" "政府卫生行政部门" true true false true = some "已行使选择权" := rfl
example : result_2393661c19f3_37 "县级" "政府卫生行政部门" true true false false = some "未行使选择权" := rfl
example : result_2393661c19f3_37 "县级" "政府卫生行政部门" true false false true = none := rfl
example : check_2393661c19f3_37 "省级" "政府卫生行政部门" true true false = true := rfl
example : check_2393661c19f3_37 "非列明层级" "政府卫生行政部门" true true false = false := rfl
example : check_2393661c19f3_37 "县级" "其他机关" true true false = false := rfl
example : check_2393661c19f3_37 "县级" "政府卫生行政部门" false true false = false := rfl
example : check_2393661c19f3_37 "县级" "政府卫生行政部门" true true true = false := rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十七条（节选）　县级以上林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_00d744c7fbe9_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_00d744c7fbe9_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_00d744c7fbe9_27 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_00d744c7fbe9_27 (level office : String) (j a ex : Bool) :
    check_00d744c7fbe9_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "林业主管部门" := by
  simp [check_00d744c7fbe9_27, Bool.and_eq_true, and_assoc]

example : result_00d744c7fbe9_27 "县级" "林业主管部门" true true false true = some "有办理记录" := rfl
example : result_00d744c7fbe9_27 "县级" "林业主管部门" true true false false = some "无办理记录" := rfl
example : result_00d744c7fbe9_27 "县级" "林业主管部门" true false false true = none := rfl
example : check_00d744c7fbe9_27 "省级" "林业主管部门" true true false = true := rfl
example : check_00d744c7fbe9_27 "非列明层级" "林业主管部门" true true false = false := rfl
example : check_00d744c7fbe9_27 "县级" "其他机关" true true false = false := rfl
example : check_00d744c7fbe9_27 "县级" "林业主管部门" false true false = false := rfl
example : check_00d744c7fbe9_27 "县级" "林业主管部门" true true true = false := rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第六条（节选）　设区的市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1d40a7474914_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1d40a7474914_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1d40a7474914_6 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1d40a7474914_6 (level office : String) (j a ex : Bool) :
    check_1d40a7474914_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_1d40a7474914_6, Bool.and_eq_true, and_assoc]

example : result_1d40a7474914_6 "设区的市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_1d40a7474914_6 "设区的市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_1d40a7474914_6 "设区的市" "人民政府" true false false true = none := rfl
example : check_1d40a7474914_6 "区" "人民政府" true true false = true := rfl
example : check_1d40a7474914_6 "非列明层级" "人民政府" true true false = false := rfl
example : check_1d40a7474914_6 "设区的市" "其他机关" true true false = false := rfl
example : check_1d40a7474914_6 "设区的市" "人民政府" false true false = false := rfl
example : check_1d40a7474914_6 "设区的市" "人民政府" true true true = false := rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第四十九条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_022ee3b00685_49 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_022ee3b00685_49 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_022ee3b00685_49 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_022ee3b00685_49 (level office : String) (j a ex : Bool) :
    check_022ee3b00685_49 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_022ee3b00685_49, Bool.and_eq_true, and_assoc]

example : result_022ee3b00685_49 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_022ee3b00685_49 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_022ee3b00685_49 "省" "人民政府" true false false true = none := rfl
example : check_022ee3b00685_49 "省" "人民政府" true true false = true := rfl
example : check_022ee3b00685_49 "非列明层级" "人民政府" true true false = false := rfl
example : check_022ee3b00685_49 "省" "其他机关" true true false = false := rfl
example : check_022ee3b00685_49 "省" "人民政府" false true false = false := rfl
example : check_022ee3b00685_49 "省" "人民政府" true true true = false := rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第十九条（节选）　市、县（区）卫生行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bad29c58b597_19 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bad29c58b597_19 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bad29c58b597_19 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bad29c58b597_19 (level office : String) (j a ex : Bool) :
    check_bad29c58b597_19 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "卫生行政部门" := by
  simp [check_bad29c58b597_19, Bool.and_eq_true, and_assoc]

example : result_bad29c58b597_19 "市" "卫生行政部门" true true false true = some "有履职记录" := rfl
example : result_bad29c58b597_19 "市" "卫生行政部门" true true false false = some "未见履职记录" := rfl
example : result_bad29c58b597_19 "市" "卫生行政部门" true false false true = none := rfl
example : check_bad29c58b597_19 "区" "卫生行政部门" true true false = true := rfl
example : check_bad29c58b597_19 "非列明层级" "卫生行政部门" true true false = false := rfl
example : check_bad29c58b597_19 "市" "其他机关" true true false = false := rfl
example : check_bad29c58b597_19 "市" "卫生行政部门" false true false = false := rfl
example : check_bad29c58b597_19 "市" "卫生行政部门" true true true = false := rfl

end LocalLaw.Supplement
