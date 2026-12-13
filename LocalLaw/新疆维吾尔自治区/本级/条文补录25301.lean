import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十四条（节选）　自治区人民政府药品监督管理部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_731d4972a73f_24 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府药品监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_731d4972a73f_24 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_731d4972a73f_24 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_731d4972a73f_24 (level office : String) (j a ex : Bool) :
    check_731d4972a73f_24 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府药品监督管理部门" := by
  simp [check_731d4972a73f_24, Bool.and_eq_true, and_assoc]

example : result_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" true true false true = some "有履职记录" := rfl
example : result_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" true false false true = none := rfl
example : check_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" true true false = true := rfl
example : check_731d4972a73f_24 "非列明层级" "人民政府药品监督管理部门" true true false = false := rfl
example : check_731d4972a73f_24 "自治区" "其他机关" true true false = false := rfl
example : check_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" false true false = false := rfl
example : check_731d4972a73f_24 "自治区" "人民政府药品监督管理部门" true true true = false := rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十六条（节选）　县（市、区）人民政府交通运输主管部门可以根据农村公路保护的需要
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_2cee74f49287_36 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县", "县级市", "区"].contains areaLevel && (office == "人民政府交通运输主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2cee74f49287_36 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2cee74f49287_36 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_2cee74f49287_36 (level office : String) (j a ex : Bool) :
    check_2cee74f49287_36 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县", "县级市", "区"] ∧ office = "人民政府交通运输主管部门" := by
  simp [check_2cee74f49287_36, Bool.and_eq_true, and_assoc]

example : result_2cee74f49287_36 "县" "人民政府交通运输主管部门" true true false true = some "已行使选择权" := rfl
example : result_2cee74f49287_36 "县" "人民政府交通运输主管部门" true true false false = some "未行使选择权" := rfl
example : result_2cee74f49287_36 "县" "人民政府交通运输主管部门" true false false true = none := rfl
example : check_2cee74f49287_36 "区" "人民政府交通运输主管部门" true true false = true := rfl
example : check_2cee74f49287_36 "非列明层级" "人民政府交通运输主管部门" true true false = false := rfl
example : check_2cee74f49287_36 "县" "其他机关" true true false = false := rfl
example : check_2cee74f49287_36 "县" "人民政府交通运输主管部门" false true false = false := rfl
example : check_2cee74f49287_36 "县" "人民政府交通运输主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十一条（节选）　自治区水行政主管部门应当会同本级人民政府自然资源等主管部门，组织划定本行政区域内地下水禁止开采区、限制开采区，经自治区人民政府批准后公布，并报国务院水行政主管部门备案
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3eeed51b503f_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "水行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3eeed51b503f_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3eeed51b503f_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3eeed51b503f_21 (level office : String) (j a ex : Bool) :
    check_3eeed51b503f_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "水行政主管部门" := by
  simp [check_3eeed51b503f_21, Bool.and_eq_true, and_assoc]

example : result_3eeed51b503f_21 "自治区" "水行政主管部门" true true false true = some "有履职记录" := rfl
example : result_3eeed51b503f_21 "自治区" "水行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_3eeed51b503f_21 "自治区" "水行政主管部门" true false false true = none := rfl
example : check_3eeed51b503f_21 "自治区" "水行政主管部门" true true false = true := rfl
example : check_3eeed51b503f_21 "非列明层级" "水行政主管部门" true true false = false := rfl
example : check_3eeed51b503f_21 "自治区" "其他机关" true true false = false := rfl
example : check_3eeed51b503f_21 "自治区" "水行政主管部门" false true false = false := rfl
example : check_3eeed51b503f_21 "自治区" "水行政主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第六条（节选）　县级以上人民政府的动物卫生监督机构负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_63e1be03f22c_6 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_63e1be03f22c_6, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_6 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_63e1be03f22c_6 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_63e1be03f22c_6 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_63e1be03f22c_6 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_63e1be03f22c_6 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_63e1be03f22c_6 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_6 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_63e1be03f22c_6 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第九条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_63e1be03f22c_9 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_63e1be03f22c_9, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_9 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_63e1be03f22c_9 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_63e1be03f22c_9 "县级" "人民政府" true false false true = none := rfl
example : check_63e1be03f22c_9 "省级" "人民政府" true true false = true := rfl
example : check_63e1be03f22c_9 "非列明层级" "人民政府" true true false = false := rfl
example : check_63e1be03f22c_9 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_9 "县级" "人民政府" false true false = false := rfl
example : check_63e1be03f22c_9 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十四条（节选）　自治区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_63e1be03f22c_14 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府" := by
  simp [check_63e1be03f22c_14, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_14 "自治区" "人民政府" true true false true = some "有履职记录" := rfl
example : result_63e1be03f22c_14 "自治区" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_63e1be03f22c_14 "自治区" "人民政府" true false false true = none := rfl
example : check_63e1be03f22c_14 "自治区" "人民政府" true true false = true := rfl
example : check_63e1be03f22c_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_63e1be03f22c_14 "自治区" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_14 "自治区" "人民政府" false true false = false := rfl
example : check_63e1be03f22c_14 "自治区" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_15 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_63e1be03f22c_15 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_63e1be03f22c_15, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_15 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_63e1be03f22c_15 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_63e1be03f22c_15 "县级" "人民政府" true false false true = none := rfl
example : check_63e1be03f22c_15 "省级" "人民政府" true true false = true := rfl
example : check_63e1be03f22c_15 "非列明层级" "人民政府" true true false = false := rfl
example : check_63e1be03f22c_15 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_15 "县级" "人民政府" false true false = false := rfl
example : check_63e1be03f22c_15 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_63e1be03f22c_18 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_63e1be03f22c_18, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_18 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_63e1be03f22c_18 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_63e1be03f22c_18 "县级" "人民政府" true false false true = none := rfl
example : check_63e1be03f22c_18 "省级" "人民政府" true true false = true := rfl
example : check_63e1be03f22c_18 "非列明层级" "人民政府" true true false = false := rfl
example : check_63e1be03f22c_18 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_18 "县级" "人民政府" false true false = false := rfl
example : check_63e1be03f22c_18 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十一条（节选）　县级以上人民政府动物卫生监督机构可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_21 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_63e1be03f22c_21 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府动物卫生监督机构" := by
  simp [check_63e1be03f22c_21, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_21 "县级" "人民政府动物卫生监督机构" true true false true = some "已行使选择权" := rfl
example : result_63e1be03f22c_21 "县级" "人民政府动物卫生监督机构" true true false false = some "未行使选择权" := rfl
example : result_63e1be03f22c_21 "县级" "人民政府动物卫生监督机构" true false false true = none := rfl
example : check_63e1be03f22c_21 "省级" "人民政府动物卫生监督机构" true true false = true := rfl
example : check_63e1be03f22c_21 "非列明层级" "人民政府动物卫生监督机构" true true false = false := rfl
example : check_63e1be03f22c_21 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_21 "县级" "人民政府动物卫生监督机构" false true false = false := rfl
example : check_63e1be03f22c_21 "县级" "人民政府动物卫生监督机构" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十二条（节选）　县级人民政府动物卫生监督机构可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_63e1be03f22c_22 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_63e1be03f22c_22 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_63e1be03f22c_22 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_63e1be03f22c_22 (level office : String) (j a ex : Bool) :
    check_63e1be03f22c_22 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府动物卫生监督机构" := by
  simp [check_63e1be03f22c_22, Bool.and_eq_true, and_assoc]

example : result_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" true true false true = some "已行使选择权" := rfl
example : result_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" true true false false = some "未行使选择权" := rfl
example : result_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" true false false true = none := rfl
example : check_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" true true false = true := rfl
example : check_63e1be03f22c_22 "非列明层级" "人民政府动物卫生监督机构" true true false = false := rfl
example : check_63e1be03f22c_22 "县级" "其他机关" true true false = false := rfl
example : check_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" false true false = false := rfl
example : check_63e1be03f22c_22 "县级" "人民政府动物卫生监督机构" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_52977c5b15ff_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_52977c5b15ff_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_52977c5b15ff_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_52977c5b15ff_3 (level office : String) (j a ex : Bool) :
    check_52977c5b15ff_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_52977c5b15ff_3, Bool.and_eq_true, and_assoc]

example : result_52977c5b15ff_3 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_52977c5b15ff_3 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_52977c5b15ff_3 "县级" "人民政府" true false false true = none := rfl
example : check_52977c5b15ff_3 "省级" "人民政府" true true false = true := rfl
example : check_52977c5b15ff_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_52977c5b15ff_3 "县级" "其他机关" true true false = false := rfl
example : check_52977c5b15ff_3 "县级" "人民政府" false true false = false := rfl
example : check_52977c5b15ff_3 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十一条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b55d1ba6d076_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b55d1ba6d076_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b55d1ba6d076_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b55d1ba6d076_21 (level office : String) (j a ex : Bool) :
    check_b55d1ba6d076_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_b55d1ba6d076_21, Bool.and_eq_true, and_assoc]

example : result_b55d1ba6d076_21 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_b55d1ba6d076_21 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_b55d1ba6d076_21 "县级" "人民政府" true false false true = none := rfl
example : check_b55d1ba6d076_21 "省级" "人民政府" true true false = true := rfl
example : check_b55d1ba6d076_21 "非列明层级" "人民政府" true true false = false := rfl
example : check_b55d1ba6d076_21 "县级" "其他机关" true true false = false := rfl
example : check_b55d1ba6d076_21 "县级" "人民政府" false true false = false := rfl
example : check_b55d1ba6d076_21 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十九条（节选）　县级以上人民政府自然资源主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4b95d4548d2d_39 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府自然资源主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4b95d4548d2d_39 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4b95d4548d2d_39 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4b95d4548d2d_39 (level office : String) (j a ex : Bool) :
    check_4b95d4548d2d_39 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府自然资源主管部门" := by
  simp [check_4b95d4548d2d_39, Bool.and_eq_true, and_assoc]

example : result_4b95d4548d2d_39 "县级" "人民政府自然资源主管部门" true true false true = some "有履职记录" := rfl
example : result_4b95d4548d2d_39 "县级" "人民政府自然资源主管部门" true true false false = some "未见履职记录" := rfl
example : result_4b95d4548d2d_39 "县级" "人民政府自然资源主管部门" true false false true = none := rfl
example : check_4b95d4548d2d_39 "省级" "人民政府自然资源主管部门" true true false = true := rfl
example : check_4b95d4548d2d_39 "非列明层级" "人民政府自然资源主管部门" true true false = false := rfl
example : check_4b95d4548d2d_39 "县级" "其他机关" true true false = false := rfl
example : check_4b95d4548d2d_39 "县级" "人民政府自然资源主管部门" false true false = false := rfl
example : check_4b95d4548d2d_39 "县级" "人民政府自然资源主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十条（节选）　县级以上人民政府渔业行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_671a464ead47_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府渔业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_671a464ead47_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_671a464ead47_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_671a464ead47_10 (level office : String) (j a ex : Bool) :
    check_671a464ead47_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府渔业行政主管部门" := by
  simp [check_671a464ead47_10, Bool.and_eq_true, and_assoc]

example : result_671a464ead47_10 "县级" "人民政府渔业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_671a464ead47_10 "县级" "人民政府渔业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_671a464ead47_10 "县级" "人民政府渔业行政主管部门" true false false true = none := rfl
example : check_671a464ead47_10 "省级" "人民政府渔业行政主管部门" true true false = true := rfl
example : check_671a464ead47_10 "非列明层级" "人民政府渔业行政主管部门" true true false = false := rfl
example : check_671a464ead47_10 "县级" "其他机关" true true false = false := rfl
example : check_671a464ead47_10 "县级" "人民政府渔业行政主管部门" false true false = false := rfl
example : check_671a464ead47_10 "县级" "人民政府渔业行政主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十八条（节选）　县级以上人民政府应当根据本地水资源条件
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4d2536d2ddb1_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4d2536d2ddb1_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4d2536d2ddb1_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4d2536d2ddb1_38 (level office : String) (j a ex : Bool) :
    check_4d2536d2ddb1_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4d2536d2ddb1_38, Bool.and_eq_true, and_assoc]

example : result_4d2536d2ddb1_38 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4d2536d2ddb1_38 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4d2536d2ddb1_38 "县级" "人民政府" true false false true = none := rfl
example : check_4d2536d2ddb1_38 "省级" "人民政府" true true false = true := rfl
example : check_4d2536d2ddb1_38 "非列明层级" "人民政府" true true false = false := rfl
example : check_4d2536d2ddb1_38 "县级" "其他机关" true true false = false := rfl
example : check_4d2536d2ddb1_38 "县级" "人民政府" false true false = false := rfl
example : check_4d2536d2ddb1_38 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十三条（节选）　自治区人民政府野生动物保护主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_305ee87dcfeb_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府野生动物保护主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_305ee87dcfeb_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_305ee87dcfeb_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_305ee87dcfeb_13 (level office : String) (j a ex : Bool) :
    check_305ee87dcfeb_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府野生动物保护主管部门" := by
  simp [check_305ee87dcfeb_13, Bool.and_eq_true, and_assoc]

example : result_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" true true false true = some "有履职记录" := rfl
example : result_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" true true false false = some "未见履职记录" := rfl
example : result_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" true false false true = none := rfl
example : check_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" true true false = true := rfl
example : check_305ee87dcfeb_13 "非列明层级" "人民政府野生动物保护主管部门" true true false = false := rfl
example : check_305ee87dcfeb_13 "自治区" "其他机关" true true false = false := rfl
example : check_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" false true false = false := rfl
example : check_305ee87dcfeb_13 "自治区" "人民政府野生动物保护主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十条（节选）　县级以上人民政府农业农村主管部门应当按照规定足额配备官方兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_fa1568400a61_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_fa1568400a61_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_fa1568400a61_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_fa1568400a61_20 (level office : String) (j a ex : Bool) :
    check_fa1568400a61_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_fa1568400a61_20, Bool.and_eq_true, and_assoc]

example : result_fa1568400a61_20 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_fa1568400a61_20 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_fa1568400a61_20 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_fa1568400a61_20 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_fa1568400a61_20 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_fa1568400a61_20 "县级" "其他机关" true true false = false := rfl
example : check_fa1568400a61_20 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_fa1568400a61_20 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五条（节选）　县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_2931ddd6b3a4_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府禁毒委员会")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2931ddd6b3a4_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2931ddd6b3a4_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_2931ddd6b3a4_5 (level office : String) (j a ex : Bool) :
    check_2931ddd6b3a4_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府禁毒委员会" := by
  simp [check_2931ddd6b3a4_5, Bool.and_eq_true, and_assoc]

example : result_2931ddd6b3a4_5 "县级" "人民政府禁毒委员会" true true false true = some "有办理记录" := rfl
example : result_2931ddd6b3a4_5 "县级" "人民政府禁毒委员会" true true false false = some "无办理记录" := rfl
example : result_2931ddd6b3a4_5 "县级" "人民政府禁毒委员会" true false false true = none := rfl
example : check_2931ddd6b3a4_5 "省级" "人民政府禁毒委员会" true true false = true := rfl
example : check_2931ddd6b3a4_5 "非列明层级" "人民政府禁毒委员会" true true false = false := rfl
example : check_2931ddd6b3a4_5 "县级" "其他机关" true true false = false := rfl
example : check_2931ddd6b3a4_5 "县级" "人民政府禁毒委员会" false true false = false := rfl
example : check_2931ddd6b3a4_5 "县级" "人民政府禁毒委员会" true true true = false := rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_2931ddd6b3a4_45 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2931ddd6b3a4_45 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2931ddd6b3a4_45 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_2931ddd6b3a4_45 (level office : String) (j a ex : Bool) :
    check_2931ddd6b3a4_45 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_2931ddd6b3a4_45, Bool.and_eq_true, and_assoc]

example : result_2931ddd6b3a4_45 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_2931ddd6b3a4_45 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_2931ddd6b3a4_45 "县级" "人民政府" true false false true = none := rfl
example : check_2931ddd6b3a4_45 "省级" "人民政府" true true false = true := rfl
example : check_2931ddd6b3a4_45 "非列明层级" "人民政府" true true false = false := rfl
example : check_2931ddd6b3a4_45 "县级" "其他机关" true true false = false := rfl
example : check_2931ddd6b3a4_45 "县级" "人民政府" false true false = false := rfl
example : check_2931ddd6b3a4_45 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十四条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_66cf3fe83bc4_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_66cf3fe83bc4_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_66cf3fe83bc4_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_66cf3fe83bc4_14 (level office : String) (j a ex : Bool) :
    check_66cf3fe83bc4_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_66cf3fe83bc4_14, Bool.and_eq_true, and_assoc]

example : result_66cf3fe83bc4_14 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_66cf3fe83bc4_14 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_66cf3fe83bc4_14 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_66cf3fe83bc4_14 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_66cf3fe83bc4_14 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_66cf3fe83bc4_14 "县级" "其他机关" true true false = false := rfl
example : check_66cf3fe83bc4_14 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_66cf3fe83bc4_14 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十六条（节选）　县级以上人民政府应当组织有关部门健全农业自然灾害监测预警体系和防灾减灾体系
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_66cf3fe83bc4_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_66cf3fe83bc4_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_66cf3fe83bc4_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_66cf3fe83bc4_16 (level office : String) (j a ex : Bool) :
    check_66cf3fe83bc4_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_66cf3fe83bc4_16, Bool.and_eq_true, and_assoc]

example : result_66cf3fe83bc4_16 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_66cf3fe83bc4_16 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_66cf3fe83bc4_16 "县级" "人民政府" true false false true = none := rfl
example : check_66cf3fe83bc4_16 "省级" "人民政府" true true false = true := rfl
example : check_66cf3fe83bc4_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_66cf3fe83bc4_16 "县级" "其他机关" true true false = false := rfl
example : check_66cf3fe83bc4_16 "县级" "人民政府" false true false = false := rfl
example : check_66cf3fe83bc4_16 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十八条（节选）　县级以上人民政府卫生健康行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ff72401dd178_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ff72401dd178_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ff72401dd178_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ff72401dd178_28 (level office : String) (j a ex : Bool) :
    check_ff72401dd178_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康行政部门" := by
  simp [check_ff72401dd178_28, Bool.and_eq_true, and_assoc]

example : result_ff72401dd178_28 "县级" "人民政府卫生健康行政部门" true true false true = some "有履职记录" := rfl
example : result_ff72401dd178_28 "县级" "人民政府卫生健康行政部门" true true false false = some "未见履职记录" := rfl
example : result_ff72401dd178_28 "县级" "人民政府卫生健康行政部门" true false false true = none := rfl
example : check_ff72401dd178_28 "省级" "人民政府卫生健康行政部门" true true false = true := rfl
example : check_ff72401dd178_28 "非列明层级" "人民政府卫生健康行政部门" true true false = false := rfl
example : check_ff72401dd178_28 "县级" "其他机关" true true false = false := rfl
example : check_ff72401dd178_28 "县级" "人民政府卫生健康行政部门" false true false = false := rfl
example : check_ff72401dd178_28 "县级" "人民政府卫生健康行政部门" true true true = false := rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ff72401dd178_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ff72401dd178_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ff72401dd178_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ff72401dd178_38 (level office : String) (j a ex : Bool) :
    check_ff72401dd178_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ff72401dd178_38, Bool.and_eq_true, and_assoc]

example : result_ff72401dd178_38 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ff72401dd178_38 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ff72401dd178_38 "县级" "人民政府" true false false true = none := rfl
example : check_ff72401dd178_38 "省级" "人民政府" true true false = true := rfl
example : check_ff72401dd178_38 "非列明层级" "人民政府" true true false = false := rfl
example : check_ff72401dd178_38 "县级" "其他机关" true true false = false := rfl
example : check_ff72401dd178_38 "县级" "人民政府" false true false = false := rfl
example : check_ff72401dd178_38 "县级" "人民政府" true true true = false := rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ff72401dd178_43 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ff72401dd178_43 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ff72401dd178_43 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ff72401dd178_43 (level office : String) (j a ex : Bool) :
    check_ff72401dd178_43 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ff72401dd178_43, Bool.and_eq_true, and_assoc]

example : result_ff72401dd178_43 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ff72401dd178_43 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ff72401dd178_43 "县级" "人民政府" true false false true = none := rfl
example : check_ff72401dd178_43 "省级" "人民政府" true true false = true := rfl
example : check_ff72401dd178_43 "非列明层级" "人民政府" true true false = false := rfl
example : check_ff72401dd178_43 "县级" "其他机关" true true false = false := rfl
example : check_ff72401dd178_43 "县级" "人民政府" false true false = false := rfl
example : check_ff72401dd178_43 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
