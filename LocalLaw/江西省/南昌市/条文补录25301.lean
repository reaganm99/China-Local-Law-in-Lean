import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十三条（节选）　市、县（区）人民政府农业农村主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_738bdd90df0a_43 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "区"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_738bdd90df0a_43 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_738bdd90df0a_43 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_738bdd90df0a_43 (level office : String) (j a ex : Bool) :
    check_738bdd90df0a_43 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "区"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_738bdd90df0a_43, Bool.and_eq_true, and_assoc]

example : result_738bdd90df0a_43 "市" "人民政府农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_738bdd90df0a_43 "市" "人民政府农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_738bdd90df0a_43 "市" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_738bdd90df0a_43 "区" "人民政府农业农村主管部门" true true false = true := rfl
example : check_738bdd90df0a_43 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_738bdd90df0a_43 "市" "其他机关" true true false = false := rfl
example : check_738bdd90df0a_43 "市" "人民政府农业农村主管部门" false true false = false := rfl
example : check_738bdd90df0a_43 "市" "人民政府农业农村主管部门" true true true = false := rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十七条（节选）　市、区（县）人民政府房产主管部门应当加强对既有建筑幕墙安全检查监督管理，督促房屋使用安全责任人、物业服务企业或者其他管理人依据相关标准和规范，开展日常维护巡查工作
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_b95c3b1f5bf4_37 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区", "县"].contains areaLevel && (office == "人民政府房产主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b95c3b1f5bf4_37 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b95c3b1f5bf4_37 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_b95c3b1f5bf4_37 (level office : String) (j a ex : Bool) :
    check_b95c3b1f5bf4_37 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区", "县"] ∧ office = "人民政府房产主管部门" := by
  simp [check_b95c3b1f5bf4_37, Bool.and_eq_true, and_assoc]

example : result_b95c3b1f5bf4_37 "市" "人民政府房产主管部门" true true false true = some "有履职记录" := rfl
example : result_b95c3b1f5bf4_37 "市" "人民政府房产主管部门" true true false false = some "未见履职记录" := rfl
example : result_b95c3b1f5bf4_37 "市" "人民政府房产主管部门" true false false true = none := rfl
example : check_b95c3b1f5bf4_37 "县" "人民政府房产主管部门" true true false = true := rfl
example : check_b95c3b1f5bf4_37 "非列明层级" "人民政府房产主管部门" true true false = false := rfl
example : check_b95c3b1f5bf4_37 "市" "其他机关" true true false = false := rfl
example : check_b95c3b1f5bf4_37 "市" "人民政府房产主管部门" false true false = false := rfl
example : check_b95c3b1f5bf4_37 "市" "人民政府房产主管部门" true true true = false := rfl

end LocalLaw.Supplement
