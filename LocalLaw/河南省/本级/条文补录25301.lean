import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第八条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_10eb2a81027e_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_10eb2a81027e_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_10eb2a81027e_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_10eb2a81027e_8 (level office : String) (j a ex : Bool) :
    check_10eb2a81027e_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_10eb2a81027e_8, Bool.and_eq_true, and_assoc]

example : result_10eb2a81027e_8 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_10eb2a81027e_8 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_10eb2a81027e_8 "省" "人民政府" true false false true = none := rfl
example : check_10eb2a81027e_8 "省" "人民政府" true true false = true := rfl
example : check_10eb2a81027e_8 "非列明层级" "人民政府" true true false = false := rfl
example : check_10eb2a81027e_8 "省" "其他机关" true true false = false := rfl
example : check_10eb2a81027e_8 "省" "人民政府" false true false = false := rfl
example : check_10eb2a81027e_8 "省" "人民政府" true true true = false := rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第二十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_10eb2a81027e_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_10eb2a81027e_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_10eb2a81027e_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_10eb2a81027e_28 (level office : String) (j a ex : Bool) :
    check_10eb2a81027e_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_10eb2a81027e_28, Bool.and_eq_true, and_assoc]

example : result_10eb2a81027e_28 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_10eb2a81027e_28 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_10eb2a81027e_28 "县级" "人民政府" true false false true = none := rfl
example : check_10eb2a81027e_28 "省级" "人民政府" true true false = true := rfl
example : check_10eb2a81027e_28 "非列明层级" "人民政府" true true false = false := rfl
example : check_10eb2a81027e_28 "县级" "其他机关" true true false = false := rfl
example : check_10eb2a81027e_28 "县级" "人民政府" false true false = false := rfl
example : check_10eb2a81027e_28 "县级" "人民政府" true true true = false := rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第十四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d03b0556b916_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d03b0556b916_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d03b0556b916_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d03b0556b916_14 (level office : String) (j a ex : Bool) :
    check_d03b0556b916_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_d03b0556b916_14, Bool.and_eq_true, and_assoc]

example : result_d03b0556b916_14 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d03b0556b916_14 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d03b0556b916_14 "县级" "人民政府" true false false true = none := rfl
example : check_d03b0556b916_14 "省级" "人民政府" true true false = true := rfl
example : check_d03b0556b916_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_d03b0556b916_14 "县级" "其他机关" true true false = false := rfl
example : check_d03b0556b916_14 "县级" "人民政府" false true false = false := rfl
example : check_d03b0556b916_14 "县级" "人民政府" true true true = false := rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十四条（节选）　省人民政府可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_d03b0556b916_24 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d03b0556b916_24 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d03b0556b916_24 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_d03b0556b916_24 (level office : String) (j a ex : Bool) :
    check_d03b0556b916_24 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_d03b0556b916_24, Bool.and_eq_true, and_assoc]

example : result_d03b0556b916_24 "省" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_d03b0556b916_24 "省" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_d03b0556b916_24 "省" "人民政府" true false false true = none := rfl
example : check_d03b0556b916_24 "省" "人民政府" true true false = true := rfl
example : check_d03b0556b916_24 "非列明层级" "人民政府" true true false = false := rfl
example : check_d03b0556b916_24 "省" "其他机关" true true false = false := rfl
example : check_d03b0556b916_24 "省" "人民政府" false true false = false := rfl
example : check_d03b0556b916_24 "省" "人民政府" true true true = false := rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d03b0556b916_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d03b0556b916_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d03b0556b916_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d03b0556b916_28 (level office : String) (j a ex : Bool) :
    check_d03b0556b916_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_d03b0556b916_28, Bool.and_eq_true, and_assoc]

example : result_d03b0556b916_28 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d03b0556b916_28 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d03b0556b916_28 "县级" "人民政府" true false false true = none := rfl
example : check_d03b0556b916_28 "省级" "人民政府" true true false = true := rfl
example : check_d03b0556b916_28 "非列明层级" "人民政府" true true false = false := rfl
example : check_d03b0556b916_28 "县级" "其他机关" true true false = false := rfl
example : check_d03b0556b916_28 "县级" "人民政府" false true false = false := rfl
example : check_d03b0556b916_28 "县级" "人民政府" true true true = false := rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第四条（节选）　县级以上畜牧兽医行政管理部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_7cfaf9c5b680_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "畜牧兽医行政管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7cfaf9c5b680_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7cfaf9c5b680_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_7cfaf9c5b680_4 (level office : String) (j a ex : Bool) :
    check_7cfaf9c5b680_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "畜牧兽医行政管理部门" := by
  simp [check_7cfaf9c5b680_4, Bool.and_eq_true, and_assoc]

example : result_7cfaf9c5b680_4 "县级" "畜牧兽医行政管理部门" true true false true = some "有办理记录" := rfl
example : result_7cfaf9c5b680_4 "县级" "畜牧兽医行政管理部门" true true false false = some "无办理记录" := rfl
example : result_7cfaf9c5b680_4 "县级" "畜牧兽医行政管理部门" true false false true = none := rfl
example : check_7cfaf9c5b680_4 "省级" "畜牧兽医行政管理部门" true true false = true := rfl
example : check_7cfaf9c5b680_4 "非列明层级" "畜牧兽医行政管理部门" true true false = false := rfl
example : check_7cfaf9c5b680_4 "县级" "其他机关" true true false = false := rfl
example : check_7cfaf9c5b680_4 "县级" "畜牧兽医行政管理部门" false true false = false := rfl
example : check_7cfaf9c5b680_4 "县级" "畜牧兽医行政管理部门" true true true = false := rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第七条（节选）　省畜牧兽医行政管理部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_7cfaf9c5b680_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "畜牧兽医行政管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7cfaf9c5b680_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7cfaf9c5b680_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_7cfaf9c5b680_7 (level office : String) (j a ex : Bool) :
    check_7cfaf9c5b680_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "畜牧兽医行政管理部门" := by
  simp [check_7cfaf9c5b680_7, Bool.and_eq_true, and_assoc]

example : result_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" true true false true = some "有履职记录" := rfl
example : result_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" true true false false = some "未见履职记录" := rfl
example : result_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" true false false true = none := rfl
example : check_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" true true false = true := rfl
example : check_7cfaf9c5b680_7 "非列明层级" "畜牧兽医行政管理部门" true true false = false := rfl
example : check_7cfaf9c5b680_7 "省" "其他机关" true true false = false := rfl
example : check_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" false true false = false := rfl
example : check_7cfaf9c5b680_7 "省" "畜牧兽医行政管理部门" true true true = false := rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十一条（节选）　县级以上人民政府林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e22dfacb51db_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e22dfacb51db_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e22dfacb51db_21 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e22dfacb51db_21 (level office : String) (j a ex : Bool) :
    check_e22dfacb51db_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_e22dfacb51db_21, Bool.and_eq_true, and_assoc]

example : result_e22dfacb51db_21 "县级" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_e22dfacb51db_21 "县级" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_e22dfacb51db_21 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_e22dfacb51db_21 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_e22dfacb51db_21 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_e22dfacb51db_21 "县级" "其他机关" true true false = false := rfl
example : check_e22dfacb51db_21 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_e22dfacb51db_21 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第九条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1674a4dea68b_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1674a4dea68b_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1674a4dea68b_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1674a4dea68b_9 (level office : String) (j a ex : Bool) :
    check_1674a4dea68b_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_1674a4dea68b_9, Bool.and_eq_true, and_assoc]

example : result_1674a4dea68b_9 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_1674a4dea68b_9 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_1674a4dea68b_9 "县级" "人民政府" true false false true = none := rfl
example : check_1674a4dea68b_9 "省级" "人民政府" true true false = true := rfl
example : check_1674a4dea68b_9 "非列明层级" "人民政府" true true false = false := rfl
example : check_1674a4dea68b_9 "县级" "其他机关" true true false = false := rfl
example : check_1674a4dea68b_9 "县级" "人民政府" false true false = false := rfl
example : check_1674a4dea68b_9 "县级" "人民政府" true true true = false := rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第三条（节选）　省农业行政主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_1dfc8830a085_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "农业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1dfc8830a085_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1dfc8830a085_3 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_1dfc8830a085_3 (level office : String) (j a ex : Bool) :
    check_1dfc8830a085_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "农业行政主管部门" := by
  simp [check_1dfc8830a085_3, Bool.and_eq_true, and_assoc]

example : result_1dfc8830a085_3 "省" "农业行政主管部门" true true false true = some "有办理记录" := rfl
example : result_1dfc8830a085_3 "省" "农业行政主管部门" true true false false = some "无办理记录" := rfl
example : result_1dfc8830a085_3 "省" "农业行政主管部门" true false false true = none := rfl
example : check_1dfc8830a085_3 "省" "农业行政主管部门" true true false = true := rfl
example : check_1dfc8830a085_3 "非列明层级" "农业行政主管部门" true true false = false := rfl
example : check_1dfc8830a085_3 "省" "其他机关" true true false = false := rfl
example : check_1dfc8830a085_3 "省" "农业行政主管部门" false true false = false := rfl
example : check_1dfc8830a085_3 "省" "农业行政主管部门" true true true = false := rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十一条（节选）　省农业、林业行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_1dfc8830a085_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "农业、林业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_1dfc8830a085_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_1dfc8830a085_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_1dfc8830a085_11 (level office : String) (j a ex : Bool) :
    check_1dfc8830a085_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "农业、林业行政主管部门" := by
  simp [check_1dfc8830a085_11, Bool.and_eq_true, and_assoc]

example : result_1dfc8830a085_11 "省" "农业、林业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_1dfc8830a085_11 "省" "农业、林业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_1dfc8830a085_11 "省" "农业、林业行政主管部门" true false false true = none := rfl
example : check_1dfc8830a085_11 "省" "农业、林业行政主管部门" true true false = true := rfl
example : check_1dfc8830a085_11 "非列明层级" "农业、林业行政主管部门" true true false = false := rfl
example : check_1dfc8830a085_11 "省" "其他机关" true true false = false := rfl
example : check_1dfc8830a085_11 "省" "农业、林业行政主管部门" false true false = false := rfl
example : check_1dfc8830a085_11 "省" "农业、林业行政主管部门" true true true = false := rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cfdbd5f9f651_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cfdbd5f9f651_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cfdbd5f9f651_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cfdbd5f9f651_17 (level office : String) (j a ex : Bool) :
    check_cfdbd5f9f651_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_cfdbd5f9f651_17, Bool.and_eq_true, and_assoc]

example : result_cfdbd5f9f651_17 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cfdbd5f9f651_17 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cfdbd5f9f651_17 "县级" "人民政府" true false false true = none := rfl
example : check_cfdbd5f9f651_17 "省级" "人民政府" true true false = true := rfl
example : check_cfdbd5f9f651_17 "非列明层级" "人民政府" true true false = false := rfl
example : check_cfdbd5f9f651_17 "县级" "其他机关" true true false = false := rfl
example : check_cfdbd5f9f651_17 "县级" "人民政府" false true false = false := rfl
example : check_cfdbd5f9f651_17 "县级" "人民政府" true true true = false := rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十九条（节选）　县级以上人民政府应当根据工作需要
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cfdbd5f9f651_39 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cfdbd5f9f651_39 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cfdbd5f9f651_39 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cfdbd5f9f651_39 (level office : String) (j a ex : Bool) :
    check_cfdbd5f9f651_39 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_cfdbd5f9f651_39, Bool.and_eq_true, and_assoc]

example : result_cfdbd5f9f651_39 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cfdbd5f9f651_39 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cfdbd5f9f651_39 "县级" "人民政府" true false false true = none := rfl
example : check_cfdbd5f9f651_39 "省级" "人民政府" true true false = true := rfl
example : check_cfdbd5f9f651_39 "非列明层级" "人民政府" true true false = false := rfl
example : check_cfdbd5f9f651_39 "县级" "其他机关" true true false = false := rfl
example : check_cfdbd5f9f651_39 "县级" "人民政府" false true false = false := rfl
example : check_cfdbd5f9f651_39 "县级" "人民政府" true true true = false := rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十九条（节选）　省、设区的市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_55b46a71c163_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "设区的市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_55b46a71c163_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_55b46a71c163_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_55b46a71c163_29 (level office : String) (j a ex : Bool) :
    check_55b46a71c163_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "设区的市"] ∧ office = "人民政府" := by
  simp [check_55b46a71c163_29, Bool.and_eq_true, and_assoc]

example : result_55b46a71c163_29 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_55b46a71c163_29 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_55b46a71c163_29 "省" "人民政府" true false false true = none := rfl
example : check_55b46a71c163_29 "设区的市" "人民政府" true true false = true := rfl
example : check_55b46a71c163_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_55b46a71c163_29 "省" "其他机关" true true false = false := rfl
example : check_55b46a71c163_29 "省" "人民政府" false true false = false := rfl
example : check_55b46a71c163_29 "省" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
