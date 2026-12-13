import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十三条（节选）　市水行政主管部门应当会同有关部门划定地下水限制开采区和禁止开采区，报市人民政府批准，并向社会公布
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d381e2ed950a_13 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "水行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d381e2ed950a_13 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d381e2ed950a_13 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d381e2ed950a_13 (level office : String) (j a ex : Bool) :
    check_d381e2ed950a_13 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "水行政主管部门" := by
  simp [check_d381e2ed950a_13, Bool.and_eq_true, and_assoc]

example : result_d381e2ed950a_13 "市" "水行政主管部门" true true false true = some "有履职记录" := rfl
example : result_d381e2ed950a_13 "市" "水行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_d381e2ed950a_13 "市" "水行政主管部门" true false false true = none := rfl
example : check_d381e2ed950a_13 "市" "水行政主管部门" true true false = true := rfl
example : check_d381e2ed950a_13 "非列明层级" "水行政主管部门" true true false = false := rfl
example : check_d381e2ed950a_13 "市" "其他机关" true true false = false := rfl
example : check_d381e2ed950a_13 "市" "水行政主管部门" false true false = false := rfl
example : check_d381e2ed950a_13 "市" "水行政主管部门" true true true = false := rfl

end LocalLaw.Supplement
