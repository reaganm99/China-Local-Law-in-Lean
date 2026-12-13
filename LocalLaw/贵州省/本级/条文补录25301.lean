import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十一条（节选）　省人民政府医保主管部门应当按照国家规定
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4702428dd60a_61 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府医保主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4702428dd60a_61 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4702428dd60a_61 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4702428dd60a_61 (level office : String) (j a ex : Bool) :
    check_4702428dd60a_61 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府医保主管部门" := by
  simp [check_4702428dd60a_61, Bool.and_eq_true, and_assoc]

example : result_4702428dd60a_61 "省" "人民政府医保主管部门" true true false true = some "有履职记录" := rfl
example : result_4702428dd60a_61 "省" "人民政府医保主管部门" true true false false = some "未见履职记录" := rfl
example : result_4702428dd60a_61 "省" "人民政府医保主管部门" true false false true = none := rfl
example : check_4702428dd60a_61 "省" "人民政府医保主管部门" true true false = true := rfl
example : check_4702428dd60a_61 "非列明层级" "人民政府医保主管部门" true true false = false := rfl
example : check_4702428dd60a_61 "省" "其他机关" true true false = false := rfl
example : check_4702428dd60a_61 "省" "人民政府医保主管部门" false true false = false := rfl
example : check_4702428dd60a_61 "省" "人民政府医保主管部门" true true true = false := rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第九条（节选）　省人民政府大数据主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ab2b47c563df_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府大数据主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ab2b47c563df_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ab2b47c563df_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ab2b47c563df_9 (level office : String) (j a ex : Bool) :
    check_ab2b47c563df_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府大数据主管部门" := by
  simp [check_ab2b47c563df_9, Bool.and_eq_true, and_assoc]

example : result_ab2b47c563df_9 "省" "人民政府大数据主管部门" true true false true = some "有履职记录" := rfl
example : result_ab2b47c563df_9 "省" "人民政府大数据主管部门" true true false false = some "未见履职记录" := rfl
example : result_ab2b47c563df_9 "省" "人民政府大数据主管部门" true false false true = none := rfl
example : check_ab2b47c563df_9 "省" "人民政府大数据主管部门" true true false = true := rfl
example : check_ab2b47c563df_9 "非列明层级" "人民政府大数据主管部门" true true false = false := rfl
example : check_ab2b47c563df_9 "省" "其他机关" true true false = false := rfl
example : check_ab2b47c563df_9 "省" "人民政府大数据主管部门" false true false = false := rfl
example : check_ab2b47c563df_9 "省" "人民政府大数据主管部门" true true true = false := rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十八条（节选）　县级以上人民政府农业农村主管部门应当根据当地产业发展情况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b2202d0dd9e2_38 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b2202d0dd9e2_38 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b2202d0dd9e2_38 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b2202d0dd9e2_38 (level office : String) (j a ex : Bool) :
    check_b2202d0dd9e2_38 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_b2202d0dd9e2_38, Bool.and_eq_true, and_assoc]

example : result_b2202d0dd9e2_38 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_b2202d0dd9e2_38 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_b2202d0dd9e2_38 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_b2202d0dd9e2_38 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_b2202d0dd9e2_38 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_b2202d0dd9e2_38 "县级" "其他机关" true true false = false := rfl
example : check_b2202d0dd9e2_38 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_b2202d0dd9e2_38 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_77cfc6987009_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_77cfc6987009_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_77cfc6987009_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_77cfc6987009_6 (level office : String) (j a ex : Bool) :
    check_77cfc6987009_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_77cfc6987009_6, Bool.and_eq_true, and_assoc]

example : result_77cfc6987009_6 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_77cfc6987009_6 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_77cfc6987009_6 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_77cfc6987009_6 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_77cfc6987009_6 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_77cfc6987009_6 "县级" "其他机关" true true false = false := rfl
example : check_77cfc6987009_6 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_77cfc6987009_6 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第七条（节选）　县级以上人民政府动物卫生监督机构负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_77cfc6987009_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_77cfc6987009_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_77cfc6987009_7 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_77cfc6987009_7 (level office : String) (j a ex : Bool) :
    check_77cfc6987009_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府动物卫生监督机构" := by
  simp [check_77cfc6987009_7, Bool.and_eq_true, and_assoc]

example : result_77cfc6987009_7 "县级" "人民政府动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_77cfc6987009_7 "县级" "人民政府动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_77cfc6987009_7 "县级" "人民政府动物卫生监督机构" true false false true = none := rfl
example : check_77cfc6987009_7 "省级" "人民政府动物卫生监督机构" true true false = true := rfl
example : check_77cfc6987009_7 "非列明层级" "人民政府动物卫生监督机构" true true false = false := rfl
example : check_77cfc6987009_7 "县级" "其他机关" true true false = false := rfl
example : check_77cfc6987009_7 "县级" "人民政府动物卫生监督机构" false true false = false := rfl
example : check_77cfc6987009_7 "县级" "人民政府动物卫生监督机构" true true true = false := rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十六条（节选）　县级以上人民政府农业农村、卫生健康和野生动物保护等主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_77cfc6987009_16 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村、卫生健康和野生动物保护等主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_77cfc6987009_16 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_77cfc6987009_16 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_77cfc6987009_16 (level office : String) (j a ex : Bool) :
    check_77cfc6987009_16 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村、卫生健康和野生动物保护等主管部门" := by
  simp [check_77cfc6987009_16, Bool.and_eq_true, and_assoc]

example : result_77cfc6987009_16 "县级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true true false true = some "有履职记录" := rfl
example : result_77cfc6987009_16 "县级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true true false false = some "未见履职记录" := rfl
example : result_77cfc6987009_16 "县级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true false false true = none := rfl
example : check_77cfc6987009_16 "省级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true true false = true := rfl
example : check_77cfc6987009_16 "非列明层级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true true false = false := rfl
example : check_77cfc6987009_16 "县级" "其他机关" true true false = false := rfl
example : check_77cfc6987009_16 "县级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" false true false = false := rfl
example : check_77cfc6987009_16 "县级" "人民政府农业农村、卫生健康和野生动物保护等主管部门" true true true = false := rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十条（节选）　县级以上公安机关应当合理布置警力，接警人员应当24小时值班，并在接到技防系统的报警后迅速出警，及时制止违法犯罪活动
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5f40d56fd4fe_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5f40d56fd4fe_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5f40d56fd4fe_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5f40d56fd4fe_10 (level office : String) (j a ex : Bool) :
    check_5f40d56fd4fe_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "公安机关" := by
  simp [check_5f40d56fd4fe_10, Bool.and_eq_true, and_assoc]

example : result_5f40d56fd4fe_10 "县级" "公安机关" true true false true = some "有履职记录" := rfl
example : result_5f40d56fd4fe_10 "县级" "公安机关" true true false false = some "未见履职记录" := rfl
example : result_5f40d56fd4fe_10 "县级" "公安机关" true false false true = none := rfl
example : check_5f40d56fd4fe_10 "省级" "公安机关" true true false = true := rfl
example : check_5f40d56fd4fe_10 "非列明层级" "公安机关" true true false = false := rfl
example : check_5f40d56fd4fe_10 "县级" "其他机关" true true false = false := rfl
example : check_5f40d56fd4fe_10 "县级" "公安机关" false true false = false := rfl
example : check_5f40d56fd4fe_10 "县级" "公安机关" true true true = false := rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第八条（节选）　县级人民政府渔业行政主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_b1f26de35566_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府渔业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b1f26de35566_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b1f26de35566_8 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_b1f26de35566_8 (level office : String) (j a ex : Bool) :
    check_b1f26de35566_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府渔业行政主管部门" := by
  simp [check_b1f26de35566_8, Bool.and_eq_true, and_assoc]

example : result_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" true true false true = some "有办理记录" := rfl
example : result_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" true true false false = some "无办理记录" := rfl
example : result_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" true false false true = none := rfl
example : check_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" true true false = true := rfl
example : check_b1f26de35566_8 "非列明层级" "人民政府渔业行政主管部门" true true false = false := rfl
example : check_b1f26de35566_8 "县级" "其他机关" true true false = false := rfl
example : check_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" false true false = false := rfl
example : check_b1f26de35566_8 "县级" "人民政府渔业行政主管部门" true true true = false := rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十九条（节选）　县级人民政府农业农村主管部门应当按照规定足额配备农业农村主管部门任命的兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a05095de9da9_19 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a05095de9da9_19 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a05095de9da9_19 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a05095de9da9_19 (level office : String) (j a ex : Bool) :
    check_a05095de9da9_19 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_a05095de9da9_19, Bool.and_eq_true, and_assoc]

example : result_a05095de9da9_19 "县级" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_a05095de9da9_19 "县级" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_a05095de9da9_19 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_a05095de9da9_19 "县级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_a05095de9da9_19 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_a05095de9da9_19 "县级" "其他机关" true true false = false := rfl
example : check_a05095de9da9_19 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_a05095de9da9_19 "县级" "人民政府农业农村主管部门" true true true = false := rfl

end LocalLaw.Supplement
