import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第五十七条（节选）　县级以上人民政府有关部门应当按照国家规定
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bf5cddcf6d71_57 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bf5cddcf6d71_57 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bf5cddcf6d71_57 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bf5cddcf6d71_57 (level office : String) (j a ex : Bool) :
    check_bf5cddcf6d71_57 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府有关部门" := by
  simp [check_bf5cddcf6d71_57, Bool.and_eq_true, and_assoc]

example : result_bf5cddcf6d71_57 "县级" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_bf5cddcf6d71_57 "县级" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_bf5cddcf6d71_57 "县级" "人民政府有关部门" true false false true = none := rfl
example : check_bf5cddcf6d71_57 "省级" "人民政府有关部门" true true false = true := rfl
example : check_bf5cddcf6d71_57 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_bf5cddcf6d71_57 "县级" "其他机关" true true false = false := rfl
example : check_bf5cddcf6d71_57 "县级" "人民政府有关部门" false true false = false := rfl
example : check_bf5cddcf6d71_57 "县级" "人民政府有关部门" true true true = false := rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第十一条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_2a24444358fe_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_2a24444358fe_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_2a24444358fe_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_2a24444358fe_11 (level office : String) (j a ex : Bool) :
    check_2a24444358fe_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_2a24444358fe_11, Bool.and_eq_true, and_assoc]

example : result_2a24444358fe_11 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_2a24444358fe_11 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_2a24444358fe_11 "县级" "人民政府" true false false true = none := rfl
example : check_2a24444358fe_11 "省级" "人民政府" true true false = true := rfl
example : check_2a24444358fe_11 "非列明层级" "人民政府" true true false = false := rfl
example : check_2a24444358fe_11 "县级" "其他机关" true true false = false := rfl
example : check_2a24444358fe_11 "县级" "人民政府" false true false = false := rfl
example : check_2a24444358fe_11 "县级" "人民政府" true true true = false := rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_5c36008aaeb7_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5c36008aaeb7_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5c36008aaeb7_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_5c36008aaeb7_4 (level office : String) (j a ex : Bool) :
    check_5c36008aaeb7_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_5c36008aaeb7_4, Bool.and_eq_true, and_assoc]

example : result_5c36008aaeb7_4 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_5c36008aaeb7_4 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_5c36008aaeb7_4 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_5c36008aaeb7_4 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_5c36008aaeb7_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_5c36008aaeb7_4 "县级" "其他机关" true true false = false := rfl
example : check_5c36008aaeb7_4 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_5c36008aaeb7_4 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第五条（节选）　县级以上人民政府的动物卫生监督机构负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_5c36008aaeb7_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5c36008aaeb7_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5c36008aaeb7_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_5c36008aaeb7_5 (level office : String) (j a ex : Bool) :
    check_5c36008aaeb7_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_5c36008aaeb7_5, Bool.and_eq_true, and_assoc]

example : result_5c36008aaeb7_5 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_5c36008aaeb7_5 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_5c36008aaeb7_5 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_5c36008aaeb7_5 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_5c36008aaeb7_5 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_5c36008aaeb7_5 "县级" "其他机关" true true false = false := rfl
example : check_5c36008aaeb7_5 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_5c36008aaeb7_5 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5c36008aaeb7_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5c36008aaeb7_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5c36008aaeb7_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5c36008aaeb7_10 (level office : String) (j a ex : Bool) :
    check_5c36008aaeb7_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_5c36008aaeb7_10, Bool.and_eq_true, and_assoc]

example : result_5c36008aaeb7_10 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5c36008aaeb7_10 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5c36008aaeb7_10 "县级" "人民政府" true false false true = none := rfl
example : check_5c36008aaeb7_10 "省级" "人民政府" true true false = true := rfl
example : check_5c36008aaeb7_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_5c36008aaeb7_10 "县级" "其他机关" true true false = false := rfl
example : check_5c36008aaeb7_10 "县级" "人民政府" false true false = false := rfl
example : check_5c36008aaeb7_10 "县级" "人民政府" true true true = false := rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第五条（节选）　县级以上人民政府林业行政主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_60c97001bf12_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_60c97001bf12_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_60c97001bf12_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_60c97001bf12_5 (level office : String) (j a ex : Bool) :
    check_60c97001bf12_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业行政主管部门" := by
  simp [check_60c97001bf12_5, Bool.and_eq_true, and_assoc]

example : result_60c97001bf12_5 "县级" "人民政府林业行政主管部门" true true false true = some "有办理记录" := rfl
example : result_60c97001bf12_5 "县级" "人民政府林业行政主管部门" true true false false = some "无办理记录" := rfl
example : result_60c97001bf12_5 "县级" "人民政府林业行政主管部门" true false false true = none := rfl
example : check_60c97001bf12_5 "省级" "人民政府林业行政主管部门" true true false = true := rfl
example : check_60c97001bf12_5 "非列明层级" "人民政府林业行政主管部门" true true false = false := rfl
example : check_60c97001bf12_5 "县级" "其他机关" true true false = false := rfl
example : check_60c97001bf12_5 "县级" "人民政府林业行政主管部门" false true false = false := rfl
example : check_60c97001bf12_5 "县级" "人民政府林业行政主管部门" true true true = false := rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第十四条（节选）　县级以上人民政府林业行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_60c97001bf12_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_60c97001bf12_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_60c97001bf12_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_60c97001bf12_14 (level office : String) (j a ex : Bool) :
    check_60c97001bf12_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业行政主管部门" := by
  simp [check_60c97001bf12_14, Bool.and_eq_true, and_assoc]

example : result_60c97001bf12_14 "县级" "人民政府林业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_60c97001bf12_14 "县级" "人民政府林业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_60c97001bf12_14 "县级" "人民政府林业行政主管部门" true false false true = none := rfl
example : check_60c97001bf12_14 "省级" "人民政府林业行政主管部门" true true false = true := rfl
example : check_60c97001bf12_14 "非列明层级" "人民政府林业行政主管部门" true true false = false := rfl
example : check_60c97001bf12_14 "县级" "其他机关" true true false = false := rfl
example : check_60c97001bf12_14 "县级" "人民政府林业行政主管部门" false true false = false := rfl
example : check_60c97001bf12_14 "县级" "人民政府林业行政主管部门" true true true = false := rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第十六条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9caecd392556_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9caecd392556_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9caecd392556_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9caecd392556_16 (level office : String) (j a ex : Bool) :
    check_9caecd392556_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_9caecd392556_16, Bool.and_eq_true, and_assoc]

example : result_9caecd392556_16 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_9caecd392556_16 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_9caecd392556_16 "县级" "人民政府" true false false true = none := rfl
example : check_9caecd392556_16 "省级" "人民政府" true true false = true := rfl
example : check_9caecd392556_16 "非列明层级" "人民政府" true true false = false := rfl
example : check_9caecd392556_16 "县级" "其他机关" true true false = false := rfl
example : check_9caecd392556_16 "县级" "人民政府" false true false = false := rfl
example : check_9caecd392556_16 "县级" "人民政府" true true true = false := rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第二十条（节选）　省人民政府卫生健康主管部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_03ed492b3fcc_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府卫生健康主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_03ed492b3fcc_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_03ed492b3fcc_20 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_03ed492b3fcc_20 (level office : String) (j a ex : Bool) :
    check_03ed492b3fcc_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府卫生健康主管部门" := by
  simp [check_03ed492b3fcc_20, Bool.and_eq_true, and_assoc]

example : result_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" true true false true = some "已行使选择权" := rfl
example : result_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" true true false false = some "未行使选择权" := rfl
example : result_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" true false false true = none := rfl
example : check_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" true true false = true := rfl
example : check_03ed492b3fcc_20 "非列明层级" "人民政府卫生健康主管部门" true true false = false := rfl
example : check_03ed492b3fcc_20 "省" "其他机关" true true false = false := rfl
example : check_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" false true false = false := rfl
example : check_03ed492b3fcc_20 "省" "人民政府卫生健康主管部门" true true true = false := rfl

end LocalLaw.Supplement
