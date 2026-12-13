import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第二十四条（节选）　县级以上人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_8654a3aeaf9c_24 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_8654a3aeaf9c_24 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_8654a3aeaf9c_24 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_8654a3aeaf9c_24 (level office : String) (j a ex : Bool) :
    check_8654a3aeaf9c_24 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_8654a3aeaf9c_24, Bool.and_eq_true, and_assoc]

example : result_8654a3aeaf9c_24 "县级" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_8654a3aeaf9c_24 "县级" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_8654a3aeaf9c_24 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_8654a3aeaf9c_24 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_8654a3aeaf9c_24 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_8654a3aeaf9c_24 "县级" "其他机关" true true false = false := rfl
example : check_8654a3aeaf9c_24 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_8654a3aeaf9c_24 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_e318118f0e45_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e318118f0e45_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e318118f0e45_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e318118f0e45_5 (level office : String) (j a ex : Bool) :
    check_e318118f0e45_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_e318118f0e45_5, Bool.and_eq_true, and_assoc]

example : result_e318118f0e45_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_e318118f0e45_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_e318118f0e45_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_e318118f0e45_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_e318118f0e45_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_e318118f0e45_5 "县级" "其他机关" true true false = false := rfl
example : check_e318118f0e45_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_e318118f0e45_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第六条（节选）　县级以上人民政府的动物卫生监督机构，负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e318118f0e45_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e318118f0e45_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e318118f0e45_6 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e318118f0e45_6 (level office : String) (j a ex : Bool) :
    check_e318118f0e45_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_e318118f0e45_6, Bool.and_eq_true, and_assoc]

example : result_e318118f0e45_6 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_e318118f0e45_6 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_e318118f0e45_6 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_e318118f0e45_6 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_e318118f0e45_6 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_e318118f0e45_6 "县级" "其他机关" true true false = false := rfl
example : check_e318118f0e45_6 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_e318118f0e45_6 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十二条（节选）　县级以上人民政府林业、农业农村主管部门，应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_e318118f0e45_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业、农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e318118f0e45_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e318118f0e45_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_e318118f0e45_12 (level office : String) (j a ex : Bool) :
    check_e318118f0e45_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业、农业农村主管部门" := by
  simp [check_e318118f0e45_12, Bool.and_eq_true, and_assoc]

example : result_e318118f0e45_12 "县级" "人民政府林业、农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_e318118f0e45_12 "县级" "人民政府林业、农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_e318118f0e45_12 "县级" "人民政府林业、农业农村主管部门" true false false true = none := rfl
example : check_e318118f0e45_12 "省级" "人民政府林业、农业农村主管部门" true true false = true := rfl
example : check_e318118f0e45_12 "非列明层级" "人民政府林业、农业农村主管部门" true true false = false := rfl
example : check_e318118f0e45_12 "县级" "其他机关" true true false = false := rfl
example : check_e318118f0e45_12 "县级" "人民政府林业、农业农村主管部门" false true false = false := rfl
example : check_e318118f0e45_12 "县级" "人民政府林业、农业农村主管部门" true true true = false := rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第四十四条（节选）　设区的市、县（市、区）人民政府可以根据当地实际
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_22c0a992b1de_44 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_22c0a992b1de_44 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_22c0a992b1de_44 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_22c0a992b1de_44 (level office : String) (j a ex : Bool) :
    check_22c0a992b1de_44 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_22c0a992b1de_44, Bool.and_eq_true, and_assoc]

example : result_22c0a992b1de_44 "设区的市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_22c0a992b1de_44 "设区的市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_22c0a992b1de_44 "设区的市" "人民政府" true false false true = none := rfl
example : check_22c0a992b1de_44 "区" "人民政府" true true false = true := rfl
example : check_22c0a992b1de_44 "非列明层级" "人民政府" true true false = false := rfl
example : check_22c0a992b1de_44 "设区的市" "其他机关" true true false = false := rfl
example : check_22c0a992b1de_44 "设区的市" "人民政府" false true false = false := rfl
example : check_22c0a992b1de_44 "设区的市" "人民政府" true true true = false := rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三十五条（节选）　县级以上人民政府应当根据本行政区域内的安全生产状况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3dc590c7f321_35 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3dc590c7f321_35 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3dc590c7f321_35 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3dc590c7f321_35 (level office : String) (j a ex : Bool) :
    check_3dc590c7f321_35 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_3dc590c7f321_35, Bool.and_eq_true, and_assoc]

example : result_3dc590c7f321_35 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3dc590c7f321_35 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3dc590c7f321_35 "县级" "人民政府" true false false true = none := rfl
example : check_3dc590c7f321_35 "省级" "人民政府" true true false = true := rfl
example : check_3dc590c7f321_35 "非列明层级" "人民政府" true true false = false := rfl
example : check_3dc590c7f321_35 "县级" "其他机关" true true false = false := rfl
example : check_3dc590c7f321_35 "县级" "人民政府" false true false = false := rfl
example : check_3dc590c7f321_35 "县级" "人民政府" true true true = false := rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第五条（节选）　县级以上人民政府林业主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_bbfd0346473f_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bbfd0346473f_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bbfd0346473f_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_bbfd0346473f_5 (level office : String) (j a ex : Bool) :
    check_bbfd0346473f_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_bbfd0346473f_5, Bool.and_eq_true, and_assoc]

example : result_bbfd0346473f_5 "县级" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_bbfd0346473f_5 "县级" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_bbfd0346473f_5 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_bbfd0346473f_5 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_bbfd0346473f_5 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_bbfd0346473f_5 "县级" "其他机关" true true false = false := rfl
example : check_bbfd0346473f_5 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_bbfd0346473f_5 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第十七条（节选）　省人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bbfd0346473f_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bbfd0346473f_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bbfd0346473f_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bbfd0346473f_17 (level office : String) (j a ex : Bool) :
    check_bbfd0346473f_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府林业主管部门" := by
  simp [check_bbfd0346473f_17, Bool.and_eq_true, and_assoc]

example : result_bbfd0346473f_17 "省" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_bbfd0346473f_17 "省" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_bbfd0346473f_17 "省" "人民政府林业主管部门" true false false true = none := rfl
example : check_bbfd0346473f_17 "省" "人民政府林业主管部门" true true false = true := rfl
example : check_bbfd0346473f_17 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_bbfd0346473f_17 "省" "其他机关" true true false = false := rfl
example : check_bbfd0346473f_17 "省" "人民政府林业主管部门" false true false = false := rfl
example : check_bbfd0346473f_17 "省" "人民政府林业主管部门" true true true = false := rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十二条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bbfd0346473f_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bbfd0346473f_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bbfd0346473f_32 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bbfd0346473f_32 (level office : String) (j a ex : Bool) :
    check_bbfd0346473f_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_bbfd0346473f_32, Bool.and_eq_true, and_assoc]

example : result_bbfd0346473f_32 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_bbfd0346473f_32 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_bbfd0346473f_32 "县级" "人民政府" true false false true = none := rfl
example : check_bbfd0346473f_32 "省级" "人民政府" true true false = true := rfl
example : check_bbfd0346473f_32 "非列明层级" "人民政府" true true false = false := rfl
example : check_bbfd0346473f_32 "县级" "其他机关" true true false = false := rfl
example : check_bbfd0346473f_32 "县级" "人民政府" false true false = false := rfl
example : check_bbfd0346473f_32 "县级" "人民政府" true true true = false := rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十二条（节选）　省人民政府标准化主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_21da0d8f9015_32 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府标准化主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_21da0d8f9015_32 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_21da0d8f9015_32 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_21da0d8f9015_32 (level office : String) (j a ex : Bool) :
    check_21da0d8f9015_32 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府标准化主管部门" := by
  simp [check_21da0d8f9015_32, Bool.and_eq_true, and_assoc]

example : result_21da0d8f9015_32 "省" "人民政府标准化主管部门" true true false true = some "有履职记录" := rfl
example : result_21da0d8f9015_32 "省" "人民政府标准化主管部门" true true false false = some "未见履职记录" := rfl
example : result_21da0d8f9015_32 "省" "人民政府标准化主管部门" true false false true = none := rfl
example : check_21da0d8f9015_32 "省" "人民政府标准化主管部门" true true false = true := rfl
example : check_21da0d8f9015_32 "非列明层级" "人民政府标准化主管部门" true true false = false := rfl
example : check_21da0d8f9015_32 "省" "其他机关" true true false = false := rfl
example : check_21da0d8f9015_32 "省" "人民政府标准化主管部门" false true false = false := rfl
example : check_21da0d8f9015_32 "省" "人民政府标准化主管部门" true true true = false := rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二十一条（节选）　县级以上人民政府林业主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_793c1186639c_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_793c1186639c_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_793c1186639c_21 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_793c1186639c_21 (level office : String) (j a ex : Bool) :
    check_793c1186639c_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_793c1186639c_21, Bool.and_eq_true, and_assoc]

example : result_793c1186639c_21 "县级" "人民政府林业主管部门" true true false true = some "有履职记录" := rfl
example : result_793c1186639c_21 "县级" "人民政府林业主管部门" true true false false = some "未见履职记录" := rfl
example : result_793c1186639c_21 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_793c1186639c_21 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_793c1186639c_21 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_793c1186639c_21 "县级" "其他机关" true true false = false := rfl
example : check_793c1186639c_21 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_793c1186639c_21 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第八条（节选）　县级以上人民政府公安机关可以根据治安管理工作需要，在船舶集中停靠等治安情况复杂的水域，以及港口、码头、渡口等重点场所，设置水域警务室或者巡逻执勤站（点），配备必要的水域交通工具、救生设施、信息化设备等装备，开展水域治安巡逻、检查
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_a45a8e9afb35_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a45a8e9afb35_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a45a8e9afb35_8 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_a45a8e9afb35_8 (level office : String) (j a ex : Bool) :
    check_a45a8e9afb35_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府公安机关" := by
  simp [check_a45a8e9afb35_8, Bool.and_eq_true, and_assoc]

example : result_a45a8e9afb35_8 "县级" "人民政府公安机关" true true false true = some "已行使选择权" := rfl
example : result_a45a8e9afb35_8 "县级" "人民政府公安机关" true true false false = some "未行使选择权" := rfl
example : result_a45a8e9afb35_8 "县级" "人民政府公安机关" true false false true = none := rfl
example : check_a45a8e9afb35_8 "省级" "人民政府公安机关" true true false = true := rfl
example : check_a45a8e9afb35_8 "非列明层级" "人民政府公安机关" true true false = false := rfl
example : check_a45a8e9afb35_8 "县级" "其他机关" true true false = false := rfl
example : check_a45a8e9afb35_8 "县级" "人民政府公安机关" false true false = false := rfl
example : check_a45a8e9afb35_8 "县级" "人民政府公安机关" true true true = false := rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十条（节选）　县级以上人民政府卫生健康主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4cf6228e3d8f_30 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4cf6228e3d8f_30 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4cf6228e3d8f_30 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4cf6228e3d8f_30 (level office : String) (j a ex : Bool) :
    check_4cf6228e3d8f_30 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康主管部门" := by
  simp [check_4cf6228e3d8f_30, Bool.and_eq_true, and_assoc]

example : result_4cf6228e3d8f_30 "县级" "人民政府卫生健康主管部门" true true false true = some "有履职记录" := rfl
example : result_4cf6228e3d8f_30 "县级" "人民政府卫生健康主管部门" true true false false = some "未见履职记录" := rfl
example : result_4cf6228e3d8f_30 "县级" "人民政府卫生健康主管部门" true false false true = none := rfl
example : check_4cf6228e3d8f_30 "省级" "人民政府卫生健康主管部门" true true false = true := rfl
example : check_4cf6228e3d8f_30 "非列明层级" "人民政府卫生健康主管部门" true true false = false := rfl
example : check_4cf6228e3d8f_30 "县级" "其他机关" true true false = false := rfl
example : check_4cf6228e3d8f_30 "县级" "人民政府卫生健康主管部门" false true false = false := rfl
example : check_4cf6228e3d8f_30 "县级" "人民政府卫生健康主管部门" true true true = false := rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第五条（节选）　县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域的禁毒工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_e7b1b9dea823_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府禁毒委员会")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_e7b1b9dea823_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_e7b1b9dea823_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_e7b1b9dea823_5 (level office : String) (j a ex : Bool) :
    check_e7b1b9dea823_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府禁毒委员会" := by
  simp [check_e7b1b9dea823_5, Bool.and_eq_true, and_assoc]

example : result_e7b1b9dea823_5 "县级" "人民政府禁毒委员会" true true false true = some "有办理记录" := rfl
example : result_e7b1b9dea823_5 "县级" "人民政府禁毒委员会" true true false false = some "无办理记录" := rfl
example : result_e7b1b9dea823_5 "县级" "人民政府禁毒委员会" true false false true = none := rfl
example : check_e7b1b9dea823_5 "省级" "人民政府禁毒委员会" true true false = true := rfl
example : check_e7b1b9dea823_5 "非列明层级" "人民政府禁毒委员会" true true false = false := rfl
example : check_e7b1b9dea823_5 "县级" "其他机关" true true false = false := rfl
example : check_e7b1b9dea823_5 "县级" "人民政府禁毒委员会" false true false = false := rfl
example : check_e7b1b9dea823_5 "县级" "人民政府禁毒委员会" true true true = false := rfl

end LocalLaw.Supplement
