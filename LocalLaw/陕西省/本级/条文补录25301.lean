import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十六条（节选）　省、设区的市医疗保障主管部门应当将具备条件的中医医疗机构纳入基本医疗保险定点医疗机构范围
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c552c996af78_56 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "设区的市"].contains areaLevel && (office == "医疗保障主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c552c996af78_56 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c552c996af78_56 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c552c996af78_56 (level office : String) (j a ex : Bool) :
    check_c552c996af78_56 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "设区的市"] ∧ office = "医疗保障主管部门" := by
  simp [check_c552c996af78_56, Bool.and_eq_true, and_assoc]

example : result_c552c996af78_56 "省" "医疗保障主管部门" true true false true = some "有履职记录" := rfl
example : result_c552c996af78_56 "省" "医疗保障主管部门" true true false false = some "未见履职记录" := rfl
example : result_c552c996af78_56 "省" "医疗保障主管部门" true false false true = none := rfl
example : check_c552c996af78_56 "设区的市" "医疗保障主管部门" true true false = true := rfl
example : check_c552c996af78_56 "非列明层级" "医疗保障主管部门" true true false = false := rfl
example : check_c552c996af78_56 "省" "其他机关" true true false = false := rfl
example : check_c552c996af78_56 "省" "医疗保障主管部门" false true false = false := rfl
example : check_c552c996af78_56 "省" "医疗保障主管部门" true true true = false := rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十五条（节选）　县级以上民政部门应当按照国家和本省养老机构等级（星级）评定办法，组织专家或者委托第三方专业机构开展养老机构等级（星级）评定工作，评定结果应当向社会公布
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a2b3d4085241_75 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "民政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a2b3d4085241_75 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a2b3d4085241_75 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a2b3d4085241_75 (level office : String) (j a ex : Bool) :
    check_a2b3d4085241_75 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "民政部门" := by
  simp [check_a2b3d4085241_75, Bool.and_eq_true, and_assoc]

example : result_a2b3d4085241_75 "县级" "民政部门" true true false true = some "有履职记录" := rfl
example : result_a2b3d4085241_75 "县级" "民政部门" true true false false = some "未见履职记录" := rfl
example : result_a2b3d4085241_75 "县级" "民政部门" true false false true = none := rfl
example : check_a2b3d4085241_75 "省级" "民政部门" true true false = true := rfl
example : check_a2b3d4085241_75 "非列明层级" "民政部门" true true false = false := rfl
example : check_a2b3d4085241_75 "县级" "其他机关" true true false = false := rfl
example : check_a2b3d4085241_75 "县级" "民政部门" false true false = false := rfl
example : check_a2b3d4085241_75 "县级" "民政部门" true true true = false := rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十九条（节选）　县级以上古树名木主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b81869629ec6_19 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "古树名木主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b81869629ec6_19 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b81869629ec6_19 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b81869629ec6_19 (level office : String) (j a ex : Bool) :
    check_b81869629ec6_19 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "古树名木主管部门" := by
  simp [check_b81869629ec6_19, Bool.and_eq_true, and_assoc]

example : result_b81869629ec6_19 "县级" "古树名木主管部门" true true false true = some "有履职记录" := rfl
example : result_b81869629ec6_19 "县级" "古树名木主管部门" true true false false = some "未见履职记录" := rfl
example : result_b81869629ec6_19 "县级" "古树名木主管部门" true false false true = none := rfl
example : check_b81869629ec6_19 "省级" "古树名木主管部门" true true false = true := rfl
example : check_b81869629ec6_19 "非列明层级" "古树名木主管部门" true true false = false := rfl
example : check_b81869629ec6_19 "县级" "其他机关" true true false = false := rfl
example : check_b81869629ec6_19 "县级" "古树名木主管部门" false true false = false := rfl
example : check_b81869629ec6_19 "县级" "古树名木主管部门" true true true = false := rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十二条（节选）　县级以上人民政府应当依据重污染天气的预警等级
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_580eaeaf8397_22 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_580eaeaf8397_22 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_580eaeaf8397_22 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_580eaeaf8397_22 (level office : String) (j a ex : Bool) :
    check_580eaeaf8397_22 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_580eaeaf8397_22, Bool.and_eq_true, and_assoc]

example : result_580eaeaf8397_22 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_580eaeaf8397_22 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_580eaeaf8397_22 "县级" "人民政府" true false false true = none := rfl
example : check_580eaeaf8397_22 "省级" "人民政府" true true false = true := rfl
example : check_580eaeaf8397_22 "非列明层级" "人民政府" true true false = false := rfl
example : check_580eaeaf8397_22 "县级" "其他机关" true true false = false := rfl
example : check_580eaeaf8397_22 "县级" "人民政府" false true false = false := rfl
example : check_580eaeaf8397_22 "县级" "人民政府" true true true = false := rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五条（节选）　县级以上动物卫生监督机构负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_ea4629deffd2_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ea4629deffd2_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ea4629deffd2_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_ea4629deffd2_5 (level office : String) (j a ex : Bool) :
    check_ea4629deffd2_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "动物卫生监督机构" := by
  simp [check_ea4629deffd2_5, Bool.and_eq_true, and_assoc]

example : result_ea4629deffd2_5 "县级" "动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_ea4629deffd2_5 "县级" "动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_ea4629deffd2_5 "县级" "动物卫生监督机构" true false false true = none := rfl
example : check_ea4629deffd2_5 "省级" "动物卫生监督机构" true true false = true := rfl
example : check_ea4629deffd2_5 "非列明层级" "动物卫生监督机构" true true false = false := rfl
example : check_ea4629deffd2_5 "县级" "其他机关" true true false = false := rfl
example : check_ea4629deffd2_5 "县级" "动物卫生监督机构" false true false = false := rfl
example : check_ea4629deffd2_5 "县级" "动物卫生监督机构" true true true = false := rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ea4629deffd2_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ea4629deffd2_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ea4629deffd2_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ea4629deffd2_25 (level office : String) (j a ex : Bool) :
    check_ea4629deffd2_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ea4629deffd2_25, Bool.and_eq_true, and_assoc]

example : result_ea4629deffd2_25 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ea4629deffd2_25 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ea4629deffd2_25 "县级" "人民政府" true false false true = none := rfl
example : check_ea4629deffd2_25 "省级" "人民政府" true true false = true := rfl
example : check_ea4629deffd2_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_ea4629deffd2_25 "县级" "其他机关" true true false = false := rfl
example : check_ea4629deffd2_25 "县级" "人民政府" false true false = false := rfl
example : check_ea4629deffd2_25 "县级" "人民政府" true true true = false := rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ea4629deffd2_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ea4629deffd2_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ea4629deffd2_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ea4629deffd2_27 (level office : String) (j a ex : Bool) :
    check_ea4629deffd2_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ea4629deffd2_27, Bool.and_eq_true, and_assoc]

example : result_ea4629deffd2_27 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ea4629deffd2_27 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ea4629deffd2_27 "县级" "人民政府" true false false true = none := rfl
example : check_ea4629deffd2_27 "省级" "人民政府" true true false = true := rfl
example : check_ea4629deffd2_27 "非列明层级" "人民政府" true true false = false := rfl
example : check_ea4629deffd2_27 "县级" "其他机关" true true false = false := rfl
example : check_ea4629deffd2_27 "县级" "人民政府" false true false = false := rfl
example : check_ea4629deffd2_27 "县级" "人民政府" true true true = false := rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十七条（节选）　县级以上农业农村行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ea4629deffd2_47 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "农业农村行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ea4629deffd2_47 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ea4629deffd2_47 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ea4629deffd2_47 (level office : String) (j a ex : Bool) :
    check_ea4629deffd2_47 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "农业农村行政主管部门" := by
  simp [check_ea4629deffd2_47, Bool.and_eq_true, and_assoc]

example : result_ea4629deffd2_47 "县级" "农业农村行政主管部门" true true false true = some "有履职记录" := rfl
example : result_ea4629deffd2_47 "县级" "农业农村行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_ea4629deffd2_47 "县级" "农业农村行政主管部门" true false false true = none := rfl
example : check_ea4629deffd2_47 "省级" "农业农村行政主管部门" true true false = true := rfl
example : check_ea4629deffd2_47 "非列明层级" "农业农村行政主管部门" true true false = false := rfl
example : check_ea4629deffd2_47 "县级" "其他机关" true true false = false := rfl
example : check_ea4629deffd2_47 "县级" "农业农村行政主管部门" false true false = false := rfl
example : check_ea4629deffd2_47 "县级" "农业农村行政主管部门" true true true = false := rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第四条（节选）　省、设区的市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_66410aa3f088_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "设区的市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_66410aa3f088_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_66410aa3f088_4 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_66410aa3f088_4 (level office : String) (j a ex : Bool) :
    check_66410aa3f088_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "设区的市"] ∧ office = "人民政府" := by
  simp [check_66410aa3f088_4, Bool.and_eq_true, and_assoc]

example : result_66410aa3f088_4 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_66410aa3f088_4 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_66410aa3f088_4 "省" "人民政府" true false false true = none := rfl
example : check_66410aa3f088_4 "设区的市" "人民政府" true true false = true := rfl
example : check_66410aa3f088_4 "非列明层级" "人民政府" true true false = false := rfl
example : check_66410aa3f088_4 "省" "其他机关" true true false = false := rfl
example : check_66410aa3f088_4 "省" "人民政府" false true false = false := rfl
example : check_66410aa3f088_4 "省" "人民政府" true true true = false := rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十三条（节选）　省生态环境主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_66410aa3f088_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "生态环境主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_66410aa3f088_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_66410aa3f088_23 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_66410aa3f088_23 (level office : String) (j a ex : Bool) :
    check_66410aa3f088_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "生态环境主管部门" := by
  simp [check_66410aa3f088_23, Bool.and_eq_true, and_assoc]

example : result_66410aa3f088_23 "省" "生态环境主管部门" true true false true = some "有办理记录" := rfl
example : result_66410aa3f088_23 "省" "生态环境主管部门" true true false false = some "无办理记录" := rfl
example : result_66410aa3f088_23 "省" "生态环境主管部门" true false false true = none := rfl
example : check_66410aa3f088_23 "省" "生态环境主管部门" true true false = true := rfl
example : check_66410aa3f088_23 "非列明层级" "生态环境主管部门" true true false = false := rfl
example : check_66410aa3f088_23 "省" "其他机关" true true false = false := rfl
example : check_66410aa3f088_23 "省" "生态环境主管部门" false true false = false := rfl
example : check_66410aa3f088_23 "省" "生态环境主管部门" true true true = false := rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第五条（节选）　县级以上林业行政主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_c71534bd0c83_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "林业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c71534bd0c83_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c71534bd0c83_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_c71534bd0c83_5 (level office : String) (j a ex : Bool) :
    check_c71534bd0c83_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "林业行政主管部门" := by
  simp [check_c71534bd0c83_5, Bool.and_eq_true, and_assoc]

example : result_c71534bd0c83_5 "县级" "林业行政主管部门" true true false true = some "有办理记录" := rfl
example : result_c71534bd0c83_5 "县级" "林业行政主管部门" true true false false = some "无办理记录" := rfl
example : result_c71534bd0c83_5 "县级" "林业行政主管部门" true false false true = none := rfl
example : check_c71534bd0c83_5 "省级" "林业行政主管部门" true true false = true := rfl
example : check_c71534bd0c83_5 "非列明层级" "林业行政主管部门" true true false = false := rfl
example : check_c71534bd0c83_5 "县级" "其他机关" true true false = false := rfl
example : check_c71534bd0c83_5 "县级" "林业行政主管部门" false true false = false := rfl
example : check_c71534bd0c83_5 "县级" "林业行政主管部门" true true true = false := rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十七条（节选）　县级以上人民政府可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_12e4d23439a2_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_12e4d23439a2_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_12e4d23439a2_37 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_12e4d23439a2_37 (level office : String) (j a ex : Bool) :
    check_12e4d23439a2_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_12e4d23439a2_37, Bool.and_eq_true, and_assoc]

example : result_12e4d23439a2_37 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_12e4d23439a2_37 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_12e4d23439a2_37 "县级" "人民政府" true false false true = none := rfl
example : check_12e4d23439a2_37 "省级" "人民政府" true true false = true := rfl
example : check_12e4d23439a2_37 "非列明层级" "人民政府" true true false = false := rfl
example : check_12e4d23439a2_37 "县级" "其他机关" true true false = false := rfl
example : check_12e4d23439a2_37 "县级" "人民政府" false true false = false := rfl
example : check_12e4d23439a2_37 "县级" "人民政府" true true true = false := rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十条（节选）　县级以上林业、农业农村主管部门应当按照职责分工
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ec8e9484c4d5_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "林业、农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ec8e9484c4d5_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ec8e9484c4d5_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ec8e9484c4d5_30 (level office : String) (j a ex : Bool) :
    check_ec8e9484c4d5_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "林业、农业农村主管部门" := by
  simp [check_ec8e9484c4d5_30, Bool.and_eq_true, and_assoc]

example : result_ec8e9484c4d5_30 "县级" "林业、农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_ec8e9484c4d5_30 "县级" "林业、农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_ec8e9484c4d5_30 "县级" "林业、农业农村主管部门" true false false true = none := rfl
example : check_ec8e9484c4d5_30 "省级" "林业、农业农村主管部门" true true false = true := rfl
example : check_ec8e9484c4d5_30 "非列明层级" "林业、农业农村主管部门" true true false = false := rfl
example : check_ec8e9484c4d5_30 "县级" "其他机关" true true false = false := rfl
example : check_ec8e9484c4d5_30 "县级" "林业、农业农村主管部门" false true false = false := rfl
example : check_ec8e9484c4d5_30 "县级" "林业、农业农村主管部门" true true true = false := rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十八条（节选）　县级以上畜牧兽医主管部门应当按照规定配备畜牧兽医主管部门任命的兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_68a00af2e0b4_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "畜牧兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_68a00af2e0b4_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_68a00af2e0b4_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_68a00af2e0b4_38 (level office : String) (j a ex : Bool) :
    check_68a00af2e0b4_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "畜牧兽医主管部门" := by
  simp [check_68a00af2e0b4_38, Bool.and_eq_true, and_assoc]

example : result_68a00af2e0b4_38 "县级" "畜牧兽医主管部门" true true false true = some "有履职记录" := rfl
example : result_68a00af2e0b4_38 "县级" "畜牧兽医主管部门" true true false false = some "未见履职记录" := rfl
example : result_68a00af2e0b4_38 "县级" "畜牧兽医主管部门" true false false true = none := rfl
example : check_68a00af2e0b4_38 "省级" "畜牧兽医主管部门" true true false = true := rfl
example : check_68a00af2e0b4_38 "非列明层级" "畜牧兽医主管部门" true true false = false := rfl
example : check_68a00af2e0b4_38 "县级" "其他机关" true true false = false := rfl
example : check_68a00af2e0b4_38 "县级" "畜牧兽医主管部门" false true false = false := rfl
example : check_68a00af2e0b4_38 "县级" "畜牧兽医主管部门" true true true = false := rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三十七条（节选）　县级以上卫生、食品药品监督行政部门应当按照职责分工
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cd25b39cb4e5_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "卫生、食品药品监督行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cd25b39cb4e5_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cd25b39cb4e5_37 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cd25b39cb4e5_37 (level office : String) (j a ex : Bool) :
    check_cd25b39cb4e5_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "卫生、食品药品监督行政部门" := by
  simp [check_cd25b39cb4e5_37, Bool.and_eq_true, and_assoc]

example : result_cd25b39cb4e5_37 "县级" "卫生、食品药品监督行政部门" true true false true = some "有履职记录" := rfl
example : result_cd25b39cb4e5_37 "县级" "卫生、食品药品监督行政部门" true true false false = some "未见履职记录" := rfl
example : result_cd25b39cb4e5_37 "县级" "卫生、食品药品监督行政部门" true false false true = none := rfl
example : check_cd25b39cb4e5_37 "省级" "卫生、食品药品监督行政部门" true true false = true := rfl
example : check_cd25b39cb4e5_37 "非列明层级" "卫生、食品药品监督行政部门" true true false = false := rfl
example : check_cd25b39cb4e5_37 "县级" "其他机关" true true false = false := rfl
example : check_cd25b39cb4e5_37 "县级" "卫生、食品药品监督行政部门" false true false = false := rfl
example : check_cd25b39cb4e5_37 "县级" "卫生、食品药品监督行政部门" true true true = false := rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十一条（节选）　县级以上卫生和计划生育行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cd25b39cb4e5_41 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "卫生和计划生育行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cd25b39cb4e5_41 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cd25b39cb4e5_41 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cd25b39cb4e5_41 (level office : String) (j a ex : Bool) :
    check_cd25b39cb4e5_41 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "卫生和计划生育行政部门" := by
  simp [check_cd25b39cb4e5_41, Bool.and_eq_true, and_assoc]

example : result_cd25b39cb4e5_41 "县级" "卫生和计划生育行政部门" true true false true = some "有履职记录" := rfl
example : result_cd25b39cb4e5_41 "县级" "卫生和计划生育行政部门" true true false false = some "未见履职记录" := rfl
example : result_cd25b39cb4e5_41 "县级" "卫生和计划生育行政部门" true false false true = none := rfl
example : check_cd25b39cb4e5_41 "省级" "卫生和计划生育行政部门" true true false = true := rfl
example : check_cd25b39cb4e5_41 "非列明层级" "卫生和计划生育行政部门" true true false = false := rfl
example : check_cd25b39cb4e5_41 "县级" "其他机关" true true false = false := rfl
example : check_cd25b39cb4e5_41 "县级" "卫生和计划生育行政部门" false true false = false := rfl
example : check_cd25b39cb4e5_41 "县级" "卫生和计划生育行政部门" true true true = false := rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十五条（节选）　县级以上人民政府应当对农村的艾滋病病人和城镇经济困难的艾滋病病人
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cd25b39cb4e5_45 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cd25b39cb4e5_45 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cd25b39cb4e5_45 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cd25b39cb4e5_45 (level office : String) (j a ex : Bool) :
    check_cd25b39cb4e5_45 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_cd25b39cb4e5_45, Bool.and_eq_true, and_assoc]

example : result_cd25b39cb4e5_45 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cd25b39cb4e5_45 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cd25b39cb4e5_45 "县级" "人民政府" true false false true = none := rfl
example : check_cd25b39cb4e5_45 "省级" "人民政府" true true false = true := rfl
example : check_cd25b39cb4e5_45 "非列明层级" "人民政府" true true false = false := rfl
example : check_cd25b39cb4e5_45 "县级" "其他机关" true true false = false := rfl
example : check_cd25b39cb4e5_45 "县级" "人民政府" false true false = false := rfl
example : check_cd25b39cb4e5_45 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
