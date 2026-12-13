import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十五条（节选）　县级以上人民政府司法行政部门应当会同工商业联合会、有关协会商会等团体
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ff516fa19743_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府司法行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ff516fa19743_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ff516fa19743_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ff516fa19743_25 (level office : String) (j a ex : Bool) :
    check_ff516fa19743_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府司法行政部门" := by
  simp [check_ff516fa19743_25, Bool.and_eq_true, and_assoc]

example : result_ff516fa19743_25 "县级" "人民政府司法行政部门" true true false true = some "有履职记录" := rfl
example : result_ff516fa19743_25 "县级" "人民政府司法行政部门" true true false false = some "未见履职记录" := rfl
example : result_ff516fa19743_25 "县级" "人民政府司法行政部门" true false false true = none := rfl
example : check_ff516fa19743_25 "省级" "人民政府司法行政部门" true true false = true := rfl
example : check_ff516fa19743_25 "非列明层级" "人民政府司法行政部门" true true false = false := rfl
example : check_ff516fa19743_25 "县级" "其他机关" true true false = false := rfl
example : check_ff516fa19743_25 "县级" "人民政府司法行政部门" false true false = false := rfl
example : check_ff516fa19743_25 "县级" "人民政府司法行政部门" true true true = false := rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_25adf47f94ad_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_25adf47f94ad_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_25adf47f94ad_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_25adf47f94ad_3 (level office : String) (j a ex : Bool) :
    check_25adf47f94ad_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_25adf47f94ad_3, Bool.and_eq_true, and_assoc]

example : result_25adf47f94ad_3 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_25adf47f94ad_3 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_25adf47f94ad_3 "县级" "人民政府" true false false true = none := rfl
example : check_25adf47f94ad_3 "省级" "人民政府" true true false = true := rfl
example : check_25adf47f94ad_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_25adf47f94ad_3 "县级" "其他机关" true true false = false := rfl
example : check_25adf47f94ad_3 "县级" "人民政府" false true false = false := rfl
example : check_25adf47f94ad_3 "县级" "人民政府" true true true = false := rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四条（节选）　县级以上人民政府主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_25adf47f94ad_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_25adf47f94ad_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_25adf47f94ad_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_25adf47f94ad_4 (level office : String) (j a ex : Bool) :
    check_25adf47f94ad_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_25adf47f94ad_4, Bool.and_eq_true, and_assoc]

example : result_25adf47f94ad_4 "县级" "人民政府" true true false true = some "有办理记录" := rfl
example : result_25adf47f94ad_4 "县级" "人民政府" true true false false = some "无办理记录" := rfl
example : result_25adf47f94ad_4 "县级" "人民政府" true false false true = none := rfl
example : check_25adf47f94ad_4 "省级" "人民政府" true true false = true := rfl
example : check_25adf47f94ad_4 "非列明层级" "人民政府" true true false = false := rfl
example : check_25adf47f94ad_4 "县级" "其他机关" true true false = false := rfl
example : check_25adf47f94ad_4 "县级" "人民政府" false true false = false := rfl
example : check_25adf47f94ad_4 "县级" "人民政府" true true true = false := rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十九条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_25adf47f94ad_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_25adf47f94ad_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_25adf47f94ad_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_25adf47f94ad_29 (level office : String) (j a ex : Bool) :
    check_25adf47f94ad_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_25adf47f94ad_29, Bool.and_eq_true, and_assoc]

example : result_25adf47f94ad_29 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_25adf47f94ad_29 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_25adf47f94ad_29 "县级" "人民政府" true false false true = none := rfl
example : check_25adf47f94ad_29 "省级" "人民政府" true true false = true := rfl
example : check_25adf47f94ad_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_25adf47f94ad_29 "县级" "其他机关" true true false = false := rfl
example : check_25adf47f94ad_29 "县级" "人民政府" false true false = false := rfl
example : check_25adf47f94ad_29 "县级" "人民政府" true true true = false := rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十四条（节选）　县级以上人民政府可以根据本行政区域的实际情况
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_3a96df763123_44 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3a96df763123_44 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3a96df763123_44 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_3a96df763123_44 (level office : String) (j a ex : Bool) :
    check_3a96df763123_44 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3a96df763123_44, Bool.and_eq_true, and_assoc]

example : result_3a96df763123_44 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_3a96df763123_44 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_3a96df763123_44 "县级" "人民政府" true false false true = none := rfl
example : check_3a96df763123_44 "省级" "人民政府" true true false = true := rfl
example : check_3a96df763123_44 "非列明层级" "人民政府" true true false = false := rfl
example : check_3a96df763123_44 "县级" "其他机关" true true false = false := rfl
example : check_3a96df763123_44 "县级" "人民政府" false true false = false := rfl
example : check_3a96df763123_44 "县级" "人民政府" true true true = false := rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ca9dd422bfcd_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ca9dd422bfcd_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ca9dd422bfcd_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ca9dd422bfcd_10 (level office : String) (j a ex : Bool) :
    check_ca9dd422bfcd_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_ca9dd422bfcd_10, Bool.and_eq_true, and_assoc]

example : result_ca9dd422bfcd_10 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_ca9dd422bfcd_10 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_ca9dd422bfcd_10 "县级" "人民政府" true false false true = none := rfl
example : check_ca9dd422bfcd_10 "省级" "人民政府" true true false = true := rfl
example : check_ca9dd422bfcd_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_ca9dd422bfcd_10 "县级" "其他机关" true true false = false := rfl
example : check_ca9dd422bfcd_10 "县级" "人民政府" false true false = false := rfl
example : check_ca9dd422bfcd_10 "县级" "人民政府" true true true = false := rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第十四条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4b91f803c4ce_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4b91f803c4ce_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4b91f803c4ce_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4b91f803c4ce_14 (level office : String) (j a ex : Bool) :
    check_4b91f803c4ce_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_4b91f803c4ce_14, Bool.and_eq_true, and_assoc]

example : result_4b91f803c4ce_14 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4b91f803c4ce_14 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4b91f803c4ce_14 "省" "人民政府" true false false true = none := rfl
example : check_4b91f803c4ce_14 "省" "人民政府" true true false = true := rfl
example : check_4b91f803c4ce_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_4b91f803c4ce_14 "省" "其他机关" true true false = false := rfl
example : check_4b91f803c4ce_14 "省" "人民政府" false true false = false := rfl
example : check_4b91f803c4ce_14 "省" "人民政府" true true true = false := rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第六十七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b3e14f148fa0_67 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b3e14f148fa0_67 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b3e14f148fa0_67 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b3e14f148fa0_67 (level office : String) (j a ex : Bool) :
    check_b3e14f148fa0_67 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_b3e14f148fa0_67, Bool.and_eq_true, and_assoc]

example : result_b3e14f148fa0_67 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_b3e14f148fa0_67 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_b3e14f148fa0_67 "县级" "人民政府" true false false true = none := rfl
example : check_b3e14f148fa0_67 "省级" "人民政府" true true false = true := rfl
example : check_b3e14f148fa0_67 "非列明层级" "人民政府" true true false = false := rfl
example : check_b3e14f148fa0_67 "县级" "其他机关" true true false = false := rfl
example : check_b3e14f148fa0_67 "县级" "人民政府" false true false = false := rfl
example : check_b3e14f148fa0_67 "县级" "人民政府" true true true = false := rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十一条（节选）　县级以上人民政府应当采取措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_da4d6a09815e_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_da4d6a09815e_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_da4d6a09815e_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_da4d6a09815e_11 (level office : String) (j a ex : Bool) :
    check_da4d6a09815e_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_da4d6a09815e_11, Bool.and_eq_true, and_assoc]

example : result_da4d6a09815e_11 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_da4d6a09815e_11 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_da4d6a09815e_11 "县级" "人民政府" true false false true = none := rfl
example : check_da4d6a09815e_11 "省级" "人民政府" true true false = true := rfl
example : check_da4d6a09815e_11 "非列明层级" "人民政府" true true false = false := rfl
example : check_da4d6a09815e_11 "县级" "其他机关" true true false = false := rfl
example : check_da4d6a09815e_11 "县级" "人民政府" false true false = false := rfl
example : check_da4d6a09815e_11 "县级" "人民政府" true true true = false := rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十一条（节选）　县级以上人民政府司法行政部门应当在公共法律服务机构开辟绿色通道
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_264d51e8f2ad_51 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府司法行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_264d51e8f2ad_51 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_264d51e8f2ad_51 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_264d51e8f2ad_51 (level office : String) (j a ex : Bool) :
    check_264d51e8f2ad_51 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府司法行政部门" := by
  simp [check_264d51e8f2ad_51, Bool.and_eq_true, and_assoc]

example : result_264d51e8f2ad_51 "县级" "人民政府司法行政部门" true true false true = some "有履职记录" := rfl
example : result_264d51e8f2ad_51 "县级" "人民政府司法行政部门" true true false false = some "未见履职记录" := rfl
example : result_264d51e8f2ad_51 "县级" "人民政府司法行政部门" true false false true = none := rfl
example : check_264d51e8f2ad_51 "省级" "人民政府司法行政部门" true true false = true := rfl
example : check_264d51e8f2ad_51 "非列明层级" "人民政府司法行政部门" true true false = false := rfl
example : check_264d51e8f2ad_51 "县级" "其他机关" true true false = false := rfl
example : check_264d51e8f2ad_51 "县级" "人民政府司法行政部门" false true false = false := rfl
example : check_264d51e8f2ad_51 "县级" "人民政府司法行政部门" true true true = false := rfl

end LocalLaw.Supplement
