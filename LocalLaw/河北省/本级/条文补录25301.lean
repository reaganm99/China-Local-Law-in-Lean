import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十四条（节选）　乡（镇）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_53829ec33b70_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["乡", "镇"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_53829ec33b70_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_53829ec33b70_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_53829ec33b70_14 (level office : String) (j a ex : Bool) :
    check_53829ec33b70_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["乡", "镇"] ∧ office = "人民政府" := by
  simp [check_53829ec33b70_14, Bool.and_eq_true, and_assoc]

example : result_53829ec33b70_14 "乡" "人民政府" true true false true = some "有履职记录" := rfl
example : result_53829ec33b70_14 "乡" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_53829ec33b70_14 "乡" "人民政府" true false false true = none := rfl
example : check_53829ec33b70_14 "镇" "人民政府" true true false = true := rfl
example : check_53829ec33b70_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_53829ec33b70_14 "乡" "其他机关" true true false = false := rfl
example : check_53829ec33b70_14 "乡" "人民政府" false true false = false := rfl
example : check_53829ec33b70_14 "乡" "人民政府" true true true = false := rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十五条（节选）　省、市、县人民政府林业和草原主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_53829ec33b70_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府林业和草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_53829ec33b70_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_53829ec33b70_15 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_53829ec33b70_15 (level office : String) (j a ex : Bool) :
    check_53829ec33b70_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府林业和草原主管部门" := by
  simp [check_53829ec33b70_15, Bool.and_eq_true, and_assoc]

example : result_53829ec33b70_15 "省" "人民政府林业和草原主管部门" true true false true = some "有办理记录" := rfl
example : result_53829ec33b70_15 "省" "人民政府林业和草原主管部门" true true false false = some "无办理记录" := rfl
example : result_53829ec33b70_15 "省" "人民政府林业和草原主管部门" true false false true = none := rfl
example : check_53829ec33b70_15 "县" "人民政府林业和草原主管部门" true true false = true := rfl
example : check_53829ec33b70_15 "非列明层级" "人民政府林业和草原主管部门" true true false = false := rfl
example : check_53829ec33b70_15 "省" "其他机关" true true false = false := rfl
example : check_53829ec33b70_15 "省" "人民政府林业和草原主管部门" false true false = false := rfl
example : check_53829ec33b70_15 "省" "人民政府林业和草原主管部门" true true true = false := rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十五条（节选）　省人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_53829ec33b70_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_53829ec33b70_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_53829ec33b70_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_53829ec33b70_25 (level office : String) (j a ex : Bool) :
    check_53829ec33b70_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_53829ec33b70_25, Bool.and_eq_true, and_assoc]

example : result_53829ec33b70_25 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_53829ec33b70_25 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_53829ec33b70_25 "省" "人民政府" true false false true = none := rfl
example : check_53829ec33b70_25 "省" "人民政府" true true false = true := rfl
example : check_53829ec33b70_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_53829ec33b70_25 "省" "其他机关" true true false = false := rfl
example : check_53829ec33b70_25 "省" "人民政府" false true false = false := rfl
example : check_53829ec33b70_25 "省" "人民政府" true true true = false := rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第三十二条（节选）　县级以上人民政府应当将中医药科学研究和技术开发纳入当地科技发展规划
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d4b8ae194634_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d4b8ae194634_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d4b8ae194634_32 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d4b8ae194634_32 (level office : String) (j a ex : Bool) :
    check_d4b8ae194634_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_d4b8ae194634_32, Bool.and_eq_true, and_assoc]

example : result_d4b8ae194634_32 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d4b8ae194634_32 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d4b8ae194634_32 "县级" "人民政府" true false false true = none := rfl
example : check_d4b8ae194634_32 "省级" "人民政府" true true false = true := rfl
example : check_d4b8ae194634_32 "非列明层级" "人民政府" true true false = false := rfl
example : check_d4b8ae194634_32 "县级" "其他机关" true true false = false := rfl
example : check_d4b8ae194634_32 "县级" "人民政府" false true false = false := rfl
example : check_d4b8ae194634_32 "县级" "人民政府" true true true = false := rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_91cccdceef71_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_91cccdceef71_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_91cccdceef71_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_91cccdceef71_4 (level office : String) (j a ex : Bool) :
    check_91cccdceef71_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_91cccdceef71_4, Bool.and_eq_true, and_assoc]

example : result_91cccdceef71_4 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_91cccdceef71_4 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_91cccdceef71_4 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_91cccdceef71_4 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_91cccdceef71_4 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_91cccdceef71_4 "县级" "其他机关" true true false = false := rfl
example : check_91cccdceef71_4 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_91cccdceef71_4 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_91cccdceef71_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_91cccdceef71_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_91cccdceef71_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_91cccdceef71_18 (level office : String) (j a ex : Bool) :
    check_91cccdceef71_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_91cccdceef71_18, Bool.and_eq_true, and_assoc]

example : result_91cccdceef71_18 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_91cccdceef71_18 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_91cccdceef71_18 "县级" "人民政府" true false false true = none := rfl
example : check_91cccdceef71_18 "省级" "人民政府" true true false = true := rfl
example : check_91cccdceef71_18 "非列明层级" "人民政府" true true false = false := rfl
example : check_91cccdceef71_18 "县级" "其他机关" true true false = false := rfl
example : check_91cccdceef71_18 "县级" "人民政府" false true false = false := rfl
example : check_91cccdceef71_18 "县级" "人民政府" true true true = false := rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第四十六条（节选）　县级以上人民政府应当支持兽医社会化服务组织发展
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_91cccdceef71_46 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_91cccdceef71_46 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_91cccdceef71_46 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_91cccdceef71_46 (level office : String) (j a ex : Bool) :
    check_91cccdceef71_46 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_91cccdceef71_46, Bool.and_eq_true, and_assoc]

example : result_91cccdceef71_46 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_91cccdceef71_46 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_91cccdceef71_46 "县级" "人民政府" true false false true = none := rfl
example : check_91cccdceef71_46 "省级" "人民政府" true true false = true := rfl
example : check_91cccdceef71_46 "非列明层级" "人民政府" true true false = false := rfl
example : check_91cccdceef71_46 "县级" "其他机关" true true false = false := rfl
example : check_91cccdceef71_46 "县级" "人民政府" false true false = false := rfl
example : check_91cccdceef71_46 "县级" "人民政府" true true true = false := rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第五十条（节选）　县级以上人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_91cccdceef71_50 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_91cccdceef71_50 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_91cccdceef71_50 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_91cccdceef71_50 (level office : String) (j a ex : Bool) :
    check_91cccdceef71_50 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_91cccdceef71_50, Bool.and_eq_true, and_assoc]

example : result_91cccdceef71_50 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_91cccdceef71_50 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_91cccdceef71_50 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_91cccdceef71_50 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_91cccdceef71_50 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_91cccdceef71_50 "县级" "其他机关" true true false = false := rfl
example : check_91cccdceef71_50 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_91cccdceef71_50 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第十一条（节选）　省人民政府水行政主管部门应当会同自然资源等有关部门，统筹考虑地下水超采区划定、地下水利用情况以及地质环境条件等因素，依法组织划定本行政区域地下水禁止开采区、限制开采区，经省人民政府批准后公布，并报国务院水行政主管部门备案
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_128de23a49b2_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府水行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_128de23a49b2_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_128de23a49b2_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_128de23a49b2_11 (level office : String) (j a ex : Bool) :
    check_128de23a49b2_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府水行政主管部门" := by
  simp [check_128de23a49b2_11, Bool.and_eq_true, and_assoc]

example : result_128de23a49b2_11 "省" "人民政府水行政主管部门" true true false true = some "有履职记录" := rfl
example : result_128de23a49b2_11 "省" "人民政府水行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_128de23a49b2_11 "省" "人民政府水行政主管部门" true false false true = none := rfl
example : check_128de23a49b2_11 "省" "人民政府水行政主管部门" true true false = true := rfl
example : check_128de23a49b2_11 "非列明层级" "人民政府水行政主管部门" true true false = false := rfl
example : check_128de23a49b2_11 "省" "其他机关" true true false = false := rfl
example : check_128de23a49b2_11 "省" "人民政府水行政主管部门" false true false = false := rfl
example : check_128de23a49b2_11 "省" "人民政府水行政主管部门" true true true = false := rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十六条（节选）　县级以上人民政府有关部门应当按照国家有关规定畅通人体捐献器官、造血干细胞转运绿色通道
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a338067dce67_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a338067dce67_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a338067dce67_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a338067dce67_16 (level office : String) (j a ex : Bool) :
    check_a338067dce67_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府有关部门" := by
  simp [check_a338067dce67_16, Bool.and_eq_true, and_assoc]

example : result_a338067dce67_16 "县级" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_a338067dce67_16 "县级" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_a338067dce67_16 "县级" "人民政府有关部门" true false false true = none := rfl
example : check_a338067dce67_16 "省级" "人民政府有关部门" true true false = true := rfl
example : check_a338067dce67_16 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_a338067dce67_16 "县级" "其他机关" true true false = false := rfl
example : check_a338067dce67_16 "县级" "人民政府有关部门" false true false = false := rfl
example : check_a338067dce67_16 "县级" "人民政府有关部门" true true true = false := rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f605177db084_19 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f605177db084_19 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f605177db084_19 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f605177db084_19 (level office : String) (j a ex : Bool) :
    check_f605177db084_19 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_f605177db084_19, Bool.and_eq_true, and_assoc]

example : result_f605177db084_19 "设区的市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f605177db084_19 "设区的市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f605177db084_19 "设区的市" "人民政府" true false false true = none := rfl
example : check_f605177db084_19 "区" "人民政府" true true false = true := rfl
example : check_f605177db084_19 "非列明层级" "人民政府" true true false = false := rfl
example : check_f605177db084_19 "设区的市" "其他机关" true true false = false := rfl
example : check_f605177db084_19 "设区的市" "人民政府" false true false = false := rfl
example : check_f605177db084_19 "设区的市" "人民政府" true true true = false := rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4797477adf6c_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4797477adf6c_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4797477adf6c_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4797477adf6c_20 (level office : String) (j a ex : Bool) :
    check_4797477adf6c_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4797477adf6c_20, Bool.and_eq_true, and_assoc]

example : result_4797477adf6c_20 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4797477adf6c_20 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4797477adf6c_20 "县级" "人民政府" true false false true = none := rfl
example : check_4797477adf6c_20 "省级" "人民政府" true true false = true := rfl
example : check_4797477adf6c_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_4797477adf6c_20 "县级" "其他机关" true true false = false := rfl
example : check_4797477adf6c_20 "县级" "人民政府" false true false = false := rfl
example : check_4797477adf6c_20 "县级" "人民政府" true true true = false := rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十八条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4797477adf6c_48 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4797477adf6c_48 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4797477adf6c_48 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4797477adf6c_48 (level office : String) (j a ex : Bool) :
    check_4797477adf6c_48 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_4797477adf6c_48, Bool.and_eq_true, and_assoc]

example : result_4797477adf6c_48 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_4797477adf6c_48 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_4797477adf6c_48 "县级" "人民政府" true false false true = none := rfl
example : check_4797477adf6c_48 "省级" "人民政府" true true false = true := rfl
example : check_4797477adf6c_48 "非列明层级" "人民政府" true true false = false := rfl
example : check_4797477adf6c_48 "县级" "其他机关" true true false = false := rfl
example : check_4797477adf6c_48 "县级" "人民政府" false true false = false := rfl
example : check_4797477adf6c_48 "县级" "人民政府" true true true = false := rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十八条（节选）　县级以上人民政府教育行政部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_9542cafb405c_58 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府教育行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9542cafb405c_58 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9542cafb405c_58 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_9542cafb405c_58 (level office : String) (j a ex : Bool) :
    check_9542cafb405c_58 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府教育行政部门" := by
  simp [check_9542cafb405c_58, Bool.and_eq_true, and_assoc]

example : result_9542cafb405c_58 "县级" "人民政府教育行政部门" true true false true = some "已行使选择权" := rfl
example : result_9542cafb405c_58 "县级" "人民政府教育行政部门" true true false false = some "未行使选择权" := rfl
example : result_9542cafb405c_58 "县级" "人民政府教育行政部门" true false false true = none := rfl
example : check_9542cafb405c_58 "省级" "人民政府教育行政部门" true true false = true := rfl
example : check_9542cafb405c_58 "非列明层级" "人民政府教育行政部门" true true false = false := rfl
example : check_9542cafb405c_58 "县级" "其他机关" true true false = false := rfl
example : check_9542cafb405c_58 "县级" "人民政府教育行政部门" false true false = false := rfl
example : check_9542cafb405c_58 "县级" "人民政府教育行政部门" true true true = false := rfl

end LocalLaw.Supplement
