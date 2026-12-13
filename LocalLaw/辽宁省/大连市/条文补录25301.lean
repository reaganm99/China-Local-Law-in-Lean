import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第八条（节选）　市城市管理主管部门应当对《大连市绿地系统规划》中划定的公园绿地、防护绿地、附属绿地以及其他绿地控制线（绿线）严格管理，绿线内用地不得擅自占用
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_a3e1d093d421_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "城市管理主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a3e1d093d421_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a3e1d093d421_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_a3e1d093d421_8 (level office : String) (j a ex : Bool) :
    check_a3e1d093d421_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "城市管理主管部门" := by
  simp [check_a3e1d093d421_8, Bool.and_eq_true, and_assoc]

example : result_a3e1d093d421_8 "市" "城市管理主管部门" true true false true = some "有履职记录" := rfl
example : result_a3e1d093d421_8 "市" "城市管理主管部门" true true false false = some "未见履职记录" := rfl
example : result_a3e1d093d421_8 "市" "城市管理主管部门" true false false true = none := rfl
example : check_a3e1d093d421_8 "市" "城市管理主管部门" true true false = true := rfl
example : check_a3e1d093d421_8 "非列明层级" "城市管理主管部门" true true false = false := rfl
example : check_a3e1d093d421_8 "市" "其他机关" true true false = false := rfl
example : check_a3e1d093d421_8 "市" "城市管理主管部门" false true false = false := rfl
example : check_a3e1d093d421_8 "市" "城市管理主管部门" true true true = false := rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第四十六条（节选）　市旅游主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_fbac4d2b03b2_46 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "旅游主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_fbac4d2b03b2_46 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_fbac4d2b03b2_46 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_fbac4d2b03b2_46 (level office : String) (j a ex : Bool) :
    check_fbac4d2b03b2_46 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "旅游主管部门" := by
  simp [check_fbac4d2b03b2_46, Bool.and_eq_true, and_assoc]

example : result_fbac4d2b03b2_46 "市" "旅游主管部门" true true false true = some "有履职记录" := rfl
example : result_fbac4d2b03b2_46 "市" "旅游主管部门" true true false false = some "未见履职记录" := rfl
example : result_fbac4d2b03b2_46 "市" "旅游主管部门" true false false true = none := rfl
example : check_fbac4d2b03b2_46 "市" "旅游主管部门" true true false = true := rfl
example : check_fbac4d2b03b2_46 "非列明层级" "旅游主管部门" true true false = false := rfl
example : check_fbac4d2b03b2_46 "市" "其他机关" true true false = false := rfl
example : check_fbac4d2b03b2_46 "市" "旅游主管部门" false true false = false := rfl
example : check_fbac4d2b03b2_46 "市" "旅游主管部门" true true true = false := rfl

end LocalLaw.Supplement
