import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第四条（节选）　县级以上地方人民政府兽医主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_971ca9ff90e5_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_971ca9ff90e5_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_971ca9ff90e5_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_971ca9ff90e5_4 (level office : String) (j a ex : Bool) :
    check_971ca9ff90e5_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府兽医主管部门" := by
  simp [check_971ca9ff90e5_4, Bool.and_eq_true, and_assoc]

example : result_971ca9ff90e5_4 "县级" "人民政府兽医主管部门" true true false true = some "有办理记录" := rfl
example : result_971ca9ff90e5_4 "县级" "人民政府兽医主管部门" true true false false = some "无办理记录" := rfl
example : result_971ca9ff90e5_4 "县级" "人民政府兽医主管部门" true false false true = none := rfl
example : check_971ca9ff90e5_4 "省级" "人民政府兽医主管部门" true true false = true := rfl
example : check_971ca9ff90e5_4 "非列明层级" "人民政府兽医主管部门" true true false = false := rfl
example : check_971ca9ff90e5_4 "县级" "其他机关" true true false = false := rfl
example : check_971ca9ff90e5_4 "县级" "人民政府兽医主管部门" false true false = false := rfl
example : check_971ca9ff90e5_4 "县级" "人民政府兽医主管部门" true true true = false := rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第七条（节选）　省人民政府兽医主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_971ca9ff90e5_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_971ca9ff90e5_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_971ca9ff90e5_7 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_971ca9ff90e5_7 (level office : String) (j a ex : Bool) :
    check_971ca9ff90e5_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府兽医主管部门" := by
  simp [check_971ca9ff90e5_7, Bool.and_eq_true, and_assoc]

example : result_971ca9ff90e5_7 "省" "人民政府兽医主管部门" true true false true = some "有办理记录" := rfl
example : result_971ca9ff90e5_7 "省" "人民政府兽医主管部门" true true false false = some "无办理记录" := rfl
example : result_971ca9ff90e5_7 "省" "人民政府兽医主管部门" true false false true = none := rfl
example : check_971ca9ff90e5_7 "省" "人民政府兽医主管部门" true true false = true := rfl
example : check_971ca9ff90e5_7 "非列明层级" "人民政府兽医主管部门" true true false = false := rfl
example : check_971ca9ff90e5_7 "省" "其他机关" true true false = false := rfl
example : check_971ca9ff90e5_7 "省" "人民政府兽医主管部门" false true false = false := rfl
example : check_971ca9ff90e5_7 "省" "人民政府兽医主管部门" true true true = false := rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第八条（节选）　市（州）、县（市、区）人民政府兽医主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_971ca9ff90e5_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "州", "县", "县级市", "区"].contains areaLevel && (office == "人民政府兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_971ca9ff90e5_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_971ca9ff90e5_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_971ca9ff90e5_8 (level office : String) (j a ex : Bool) :
    check_971ca9ff90e5_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "州", "县", "县级市", "区"] ∧ office = "人民政府兽医主管部门" := by
  simp [check_971ca9ff90e5_8, Bool.and_eq_true, and_assoc]

example : result_971ca9ff90e5_8 "市" "人民政府兽医主管部门" true true false true = some "有履职记录" := rfl
example : result_971ca9ff90e5_8 "市" "人民政府兽医主管部门" true true false false = some "未见履职记录" := rfl
example : result_971ca9ff90e5_8 "市" "人民政府兽医主管部门" true false false true = none := rfl
example : check_971ca9ff90e5_8 "区" "人民政府兽医主管部门" true true false = true := rfl
example : check_971ca9ff90e5_8 "非列明层级" "人民政府兽医主管部门" true true false = false := rfl
example : check_971ca9ff90e5_8 "市" "其他机关" true true false = false := rfl
example : check_971ca9ff90e5_8 "市" "人民政府兽医主管部门" false true false = false := rfl
example : check_971ca9ff90e5_8 "市" "人民政府兽医主管部门" true true true = false := rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第九条（节选）　县级以上地方人民政府林业草原主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_87c33af3c91a_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_87c33af3c91a_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_87c33af3c91a_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_87c33af3c91a_9 (level office : String) (j a ex : Bool) :
    check_87c33af3c91a_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业草原主管部门" := by
  simp [check_87c33af3c91a_9, Bool.and_eq_true, and_assoc]

example : result_87c33af3c91a_9 "县级" "人民政府林业草原主管部门" true true false true = some "有履职记录" := rfl
example : result_87c33af3c91a_9 "县级" "人民政府林业草原主管部门" true true false false = some "未见履职记录" := rfl
example : result_87c33af3c91a_9 "县级" "人民政府林业草原主管部门" true false false true = none := rfl
example : check_87c33af3c91a_9 "省级" "人民政府林业草原主管部门" true true false = true := rfl
example : check_87c33af3c91a_9 "非列明层级" "人民政府林业草原主管部门" true true false = false := rfl
example : check_87c33af3c91a_9 "县级" "其他机关" true true false = false := rfl
example : check_87c33af3c91a_9 "县级" "人民政府林业草原主管部门" false true false = false := rfl
example : check_87c33af3c91a_9 "县级" "人民政府林业草原主管部门" true true true = false := rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十九条（节选）　县级以上地方人民政府林业草原主管部门负责本行政区域内林木种子监督管理工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_87c33af3c91a_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_87c33af3c91a_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_87c33af3c91a_29 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_87c33af3c91a_29 (level office : String) (j a ex : Bool) :
    check_87c33af3c91a_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业草原主管部门" := by
  simp [check_87c33af3c91a_29, Bool.and_eq_true, and_assoc]

example : result_87c33af3c91a_29 "县级" "人民政府林业草原主管部门" true true false true = some "有办理记录" := rfl
example : result_87c33af3c91a_29 "县级" "人民政府林业草原主管部门" true true false false = some "无办理记录" := rfl
example : result_87c33af3c91a_29 "县级" "人民政府林业草原主管部门" true false false true = none := rfl
example : check_87c33af3c91a_29 "省级" "人民政府林业草原主管部门" true true false = true := rfl
example : check_87c33af3c91a_29 "非列明层级" "人民政府林业草原主管部门" true true false = false := rfl
example : check_87c33af3c91a_29 "县级" "其他机关" true true false = false := rfl
example : check_87c33af3c91a_29 "县级" "人民政府林业草原主管部门" false true false = false := rfl
example : check_87c33af3c91a_29 "县级" "人民政府林业草原主管部门" true true true = false := rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十一条（节选）　县级以上地方人民政府应当依据重污染天气的预警等级
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e344322d1fe5_41 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e344322d1fe5_41 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e344322d1fe5_41 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e344322d1fe5_41 (level office : String) (j a ex : Bool) :
    check_e344322d1fe5_41 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_e344322d1fe5_41, Bool.and_eq_true, and_assoc]

example : result_e344322d1fe5_41 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_e344322d1fe5_41 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_e344322d1fe5_41 "县级" "人民政府" true false false true = none := rfl
example : check_e344322d1fe5_41 "省级" "人民政府" true true false = true := rfl
example : check_e344322d1fe5_41 "非列明层级" "人民政府" true true false = false := rfl
example : check_e344322d1fe5_41 "县级" "其他机关" true true false = false := rfl
example : check_e344322d1fe5_41 "县级" "人民政府" false true false = false := rfl
example : check_e344322d1fe5_41 "县级" "人民政府" true true true = false := rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十八条（节选）　县级以上地方人民政府应当将实施计量监督提供技术保证所需经费列入同级财政预算
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1cb93e0d50bb_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1cb93e0d50bb_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1cb93e0d50bb_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1cb93e0d50bb_28 (level office : String) (j a ex : Bool) :
    check_1cb93e0d50bb_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_1cb93e0d50bb_28, Bool.and_eq_true, and_assoc]

example : result_1cb93e0d50bb_28 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_1cb93e0d50bb_28 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_1cb93e0d50bb_28 "县级" "人民政府" true false false true = none := rfl
example : check_1cb93e0d50bb_28 "省级" "人民政府" true true false = true := rfl
example : check_1cb93e0d50bb_28 "非列明层级" "人民政府" true true false = false := rfl
example : check_1cb93e0d50bb_28 "县级" "其他机关" true true false = false := rfl
example : check_1cb93e0d50bb_28 "县级" "人民政府" false true false = false := rfl
example : check_1cb93e0d50bb_28 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
