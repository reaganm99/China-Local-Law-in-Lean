import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第九条（节选）　市、区人民政府应当采取措施
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b4a32d80851a_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b4a32d80851a_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b4a32d80851a_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b4a32d80851a_9 (level office : String) (j a ex : Bool) :
    check_b4a32d80851a_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_b4a32d80851a_9, Bool.and_eq_true, and_assoc]

example : result_b4a32d80851a_9 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_b4a32d80851a_9 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_b4a32d80851a_9 "市" "人民政府" true false false true = none := rfl
example : check_b4a32d80851a_9 "区" "人民政府" true true false = true := rfl
example : check_b4a32d80851a_9 "非列明层级" "人民政府" true true false = false := rfl
example : check_b4a32d80851a_9 "市" "其他机关" true true false = false := rfl
example : check_b4a32d80851a_9 "市" "人民政府" false true false = false := rfl
example : check_b4a32d80851a_9 "市" "人民政府" true true true = false := rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十一条（节选）　市、区卫生健康部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_ebc060a6c84f_31 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "卫生健康部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_ebc060a6c84f_31 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_ebc060a6c84f_31 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_ebc060a6c84f_31 (level office : String) (j a ex : Bool) :
    check_ebc060a6c84f_31 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "卫生健康部门" := by
  simp [check_ebc060a6c84f_31, Bool.and_eq_true, and_assoc]

example : result_ebc060a6c84f_31 "市" "卫生健康部门" true true false true = some "有履职记录" := rfl
example : result_ebc060a6c84f_31 "市" "卫生健康部门" true true false false = some "未见履职记录" := rfl
example : result_ebc060a6c84f_31 "市" "卫生健康部门" true false false true = none := rfl
example : check_ebc060a6c84f_31 "区" "卫生健康部门" true true false = true := rfl
example : check_ebc060a6c84f_31 "非列明层级" "卫生健康部门" true true false = false := rfl
example : check_ebc060a6c84f_31 "市" "其他机关" true true false = false := rfl
example : check_ebc060a6c84f_31 "市" "卫生健康部门" false true false = false := rfl
example : check_ebc060a6c84f_31 "市" "卫生健康部门" true true true = false := rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十九条（节选）　区人民政府应当组织相关部门定期对学校的校舍、场地、设施设备等进行安全检查
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_3cfef4b3db1f_29 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_3cfef4b3db1f_29 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_3cfef4b3db1f_29 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_3cfef4b3db1f_29 (level office : String) (j a ex : Bool) :
    check_3cfef4b3db1f_29 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["区"] ∧ office = "人民政府" := by
  simp [check_3cfef4b3db1f_29, Bool.and_eq_true, and_assoc]

example : result_3cfef4b3db1f_29 "区" "人民政府" true true false true = some "有履职记录" := rfl
example : result_3cfef4b3db1f_29 "区" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_3cfef4b3db1f_29 "区" "人民政府" true false false true = none := rfl
example : check_3cfef4b3db1f_29 "区" "人民政府" true true false = true := rfl
example : check_3cfef4b3db1f_29 "非列明层级" "人民政府" true true false = false := rfl
example : check_3cfef4b3db1f_29 "区" "其他机关" true true false = false := rfl
example : check_3cfef4b3db1f_29 "区" "人民政府" false true false = false := rfl
example : check_3cfef4b3db1f_29 "区" "人民政府" true true true = false := rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十条（节选）　市卫生健康部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0b9a2e7e1cb4_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "卫生健康部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0b9a2e7e1cb4_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0b9a2e7e1cb4_20 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0b9a2e7e1cb4_20 (level office : String) (j a ex : Bool) :
    check_0b9a2e7e1cb4_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "卫生健康部门" := by
  simp [check_0b9a2e7e1cb4_20, Bool.and_eq_true, and_assoc]

example : result_0b9a2e7e1cb4_20 "市" "卫生健康部门" true true false true = some "有履职记录" := rfl
example : result_0b9a2e7e1cb4_20 "市" "卫生健康部门" true true false false = some "未见履职记录" := rfl
example : result_0b9a2e7e1cb4_20 "市" "卫生健康部门" true false false true = none := rfl
example : check_0b9a2e7e1cb4_20 "市" "卫生健康部门" true true false = true := rfl
example : check_0b9a2e7e1cb4_20 "非列明层级" "卫生健康部门" true true false = false := rfl
example : check_0b9a2e7e1cb4_20 "市" "其他机关" true true false = false := rfl
example : check_0b9a2e7e1cb4_20 "市" "卫生健康部门" false true false = false := rfl
example : check_0b9a2e7e1cb4_20 "市" "卫生健康部门" true true true = false := rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十五条（节选）　市人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5afeaa5b644d_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5afeaa5b644d_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5afeaa5b644d_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5afeaa5b644d_25 (level office : String) (j a ex : Bool) :
    check_5afeaa5b644d_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_5afeaa5b644d_25, Bool.and_eq_true, and_assoc]

example : result_5afeaa5b644d_25 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5afeaa5b644d_25 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5afeaa5b644d_25 "市" "人民政府" true false false true = none := rfl
example : check_5afeaa5b644d_25 "市" "人民政府" true true false = true := rfl
example : check_5afeaa5b644d_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_5afeaa5b644d_25 "市" "其他机关" true true false = false := rfl
example : check_5afeaa5b644d_25 "市" "人民政府" false true false = false := rfl
example : check_5afeaa5b644d_25 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
