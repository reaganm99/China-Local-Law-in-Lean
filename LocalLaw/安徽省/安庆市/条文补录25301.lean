import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第二十六条（节选）　市、县人民政府可以根据本行政区域的实际情况
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_574d7433afa3_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_574d7433afa3_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_574d7433afa3_26 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_574d7433afa3_26 (level office : String) (j a ex : Bool) :
    check_574d7433afa3_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县"] ∧ office = "人民政府" := by
  simp [check_574d7433afa3_26, Bool.and_eq_true, and_assoc]

example : result_574d7433afa3_26 "市" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_574d7433afa3_26 "市" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_574d7433afa3_26 "市" "人民政府" true false false true = none := rfl
example : check_574d7433afa3_26 "县" "人民政府" true true false = true := rfl
example : check_574d7433afa3_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_574d7433afa3_26 "市" "其他机关" true true false = false := rfl
example : check_574d7433afa3_26 "市" "人民政府" false true false = false := rfl
example : check_574d7433afa3_26 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
