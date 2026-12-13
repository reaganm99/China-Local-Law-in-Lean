import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十五条（节选）　市、县（市）区人民政府有关部门应当按照国家规定，简化工程建设项目审批手续，实行多测合一、并联审批、多图联审、联合竣工验收等方式，特殊工程和交通、水利、能源等领域的重大工程除外
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b99e924cb398_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b99e924cb398_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b99e924cb398_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b99e924cb398_25 (level office : String) (j a ex : Bool) :
    check_b99e924cb398_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府有关部门" := by
  simp [check_b99e924cb398_25, Bool.and_eq_true, and_assoc]

example : result_b99e924cb398_25 "市" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_b99e924cb398_25 "市" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_b99e924cb398_25 "市" "人民政府有关部门" true false false true = none := rfl
example : check_b99e924cb398_25 "区" "人民政府有关部门" true true false = true := rfl
example : check_b99e924cb398_25 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_b99e924cb398_25 "市" "其他机关" true true false = false := rfl
example : check_b99e924cb398_25 "市" "人民政府有关部门" false true false = false := rfl
example : check_b99e924cb398_25 "市" "人民政府有关部门" true true true = false := rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十四条（节选）　市、县（市）区人民政府应当分级分类配置各类城市公园
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d615cb1ded8d_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d615cb1ded8d_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d615cb1ded8d_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d615cb1ded8d_14 (level office : String) (j a ex : Bool) :
    check_d615cb1ded8d_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_d615cb1ded8d_14, Bool.and_eq_true, and_assoc]

example : result_d615cb1ded8d_14 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d615cb1ded8d_14 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d615cb1ded8d_14 "市" "人民政府" true false false true = none := rfl
example : check_d615cb1ded8d_14 "区" "人民政府" true true false = true := rfl
example : check_d615cb1ded8d_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_d615cb1ded8d_14 "市" "其他机关" true true false = false := rfl
example : check_d615cb1ded8d_14 "市" "人民政府" false true false = false := rfl
example : check_d615cb1ded8d_14 "市" "人民政府" true true true = false := rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十六条（节选）　市、县（市）人民政府应当按照实际需要
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0ed234e1bec3_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0ed234e1bec3_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0ed234e1bec3_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0ed234e1bec3_26 (level office : String) (j a ex : Bool) :
    check_0ed234e1bec3_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市"] ∧ office = "人民政府" := by
  simp [check_0ed234e1bec3_26, Bool.and_eq_true, and_assoc]

example : result_0ed234e1bec3_26 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0ed234e1bec3_26 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0ed234e1bec3_26 "市" "人民政府" true false false true = none := rfl
example : check_0ed234e1bec3_26 "县级市" "人民政府" true true false = true := rfl
example : check_0ed234e1bec3_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_0ed234e1bec3_26 "市" "其他机关" true true false = false := rfl
example : check_0ed234e1bec3_26 "市" "人民政府" false true false = false := rfl
example : check_0ed234e1bec3_26 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
