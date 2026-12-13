import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第三条（节选）　市、县级市（区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0e1e336e9ed1_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0e1e336e9ed1_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0e1e336e9ed1_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0e1e336e9ed1_3 (level office : String) (j a ex : Bool) :
    check_0e1e336e9ed1_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_0e1e336e9ed1_3, Bool.and_eq_true, and_assoc]

example : result_0e1e336e9ed1_3 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0e1e336e9ed1_3 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0e1e336e9ed1_3 "市" "人民政府" true false false true = none := rfl
example : check_0e1e336e9ed1_3 "区" "人民政府" true true false = true := rfl
example : check_0e1e336e9ed1_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_0e1e336e9ed1_3 "市" "其他机关" true true false = false := rfl
example : check_0e1e336e9ed1_3 "市" "人民政府" false true false = false := rfl
example : check_0e1e336e9ed1_3 "市" "人民政府" true true true = false := rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第七条（节选）　市、县级市（区）公安机关负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_0e1e336e9ed1_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县级市", "区"].contains areaLevel && (office == "公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0e1e336e9ed1_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0e1e336e9ed1_7 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_0e1e336e9ed1_7 (level office : String) (j a ex : Bool) :
    check_0e1e336e9ed1_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县级市", "区"] ∧ office = "公安机关" := by
  simp [check_0e1e336e9ed1_7, Bool.and_eq_true, and_assoc]

example : result_0e1e336e9ed1_7 "市" "公安机关" true true false true = some "有办理记录" := rfl
example : result_0e1e336e9ed1_7 "市" "公安机关" true true false false = some "无办理记录" := rfl
example : result_0e1e336e9ed1_7 "市" "公安机关" true false false true = none := rfl
example : check_0e1e336e9ed1_7 "区" "公安机关" true true false = true := rfl
example : check_0e1e336e9ed1_7 "非列明层级" "公安机关" true true false = false := rfl
example : check_0e1e336e9ed1_7 "市" "其他机关" true true false = false := rfl
example : check_0e1e336e9ed1_7 "市" "公安机关" false true false = false := rfl
example : check_0e1e336e9ed1_7 "市" "公安机关" true true true = false := rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十三条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_89dce6e46fe9_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_89dce6e46fe9_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_89dce6e46fe9_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_89dce6e46fe9_23 (level office : String) (j a ex : Bool) :
    check_89dce6e46fe9_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_89dce6e46fe9_23, Bool.and_eq_true, and_assoc]

example : result_89dce6e46fe9_23 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_89dce6e46fe9_23 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_89dce6e46fe9_23 "市" "人民政府" true false false true = none := rfl
example : check_89dce6e46fe9_23 "市" "人民政府" true true false = true := rfl
example : check_89dce6e46fe9_23 "非列明层级" "人民政府" true true false = false := rfl
example : check_89dce6e46fe9_23 "市" "其他机关" true true false = false := rfl
example : check_89dce6e46fe9_23 "市" "人民政府" false true false = false := rfl
example : check_89dce6e46fe9_23 "市" "人民政府" true true true = false := rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十四条（节选）　市、县级市（区）卫生健康行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d5bf01dbb330_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县级市", "区"].contains areaLevel && (office == "卫生健康行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d5bf01dbb330_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d5bf01dbb330_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d5bf01dbb330_14 (level office : String) (j a ex : Bool) :
    check_d5bf01dbb330_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县级市", "区"] ∧ office = "卫生健康行政部门" := by
  simp [check_d5bf01dbb330_14, Bool.and_eq_true, and_assoc]

example : result_d5bf01dbb330_14 "市" "卫生健康行政部门" true true false true = some "有履职记录" := rfl
example : result_d5bf01dbb330_14 "市" "卫生健康行政部门" true true false false = some "未见履职记录" := rfl
example : result_d5bf01dbb330_14 "市" "卫生健康行政部门" true false false true = none := rfl
example : check_d5bf01dbb330_14 "区" "卫生健康行政部门" true true false = true := rfl
example : check_d5bf01dbb330_14 "非列明层级" "卫生健康行政部门" true true false = false := rfl
example : check_d5bf01dbb330_14 "市" "其他机关" true true false = false := rfl
example : check_d5bf01dbb330_14 "市" "卫生健康行政部门" false true false = false := rfl
example : check_d5bf01dbb330_14 "市" "卫生健康行政部门" true true true = false := rfl

end LocalLaw.Supplement
