import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十八条（节选）　市、县（市、区）城市绿化行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_aa8f62a46f6d_28 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "县", "县级市", "区"].contains areaLevel && (office == "城市绿化行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_aa8f62a46f6d_28 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_aa8f62a46f6d_28 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_aa8f62a46f6d_28 (level office : String) (j a ex : Bool) :
    check_aa8f62a46f6d_28 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "县", "县级市", "区"] ∧ office = "城市绿化行政主管部门" := by
  simp [check_aa8f62a46f6d_28, Bool.and_eq_true, and_assoc]

example : result_aa8f62a46f6d_28 "市" "城市绿化行政主管部门" true true false true = some "有履职记录" := rfl
example : result_aa8f62a46f6d_28 "市" "城市绿化行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_aa8f62a46f6d_28 "市" "城市绿化行政主管部门" true false false true = none := rfl
example : check_aa8f62a46f6d_28 "区" "城市绿化行政主管部门" true true false = true := rfl
example : check_aa8f62a46f6d_28 "非列明层级" "城市绿化行政主管部门" true true false = false := rfl
example : check_aa8f62a46f6d_28 "市" "其他机关" true true false = false := rfl
example : check_aa8f62a46f6d_28 "市" "城市绿化行政主管部门" false true false = false := rfl
example : check_aa8f62a46f6d_28 "市" "城市绿化行政主管部门" true true true = false := rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十三条（节选）　市、县级人民政府应当健全公共卫生体系
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bb1eab8ac1fa_23 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市级", "县级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bb1eab8ac1fa_23 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bb1eab8ac1fa_23 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bb1eab8ac1fa_23 (level office : String) (j a ex : Bool) :
    check_bb1eab8ac1fa_23 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市级", "县级"] ∧ office = "人民政府" := by
  simp [check_bb1eab8ac1fa_23, Bool.and_eq_true, and_assoc]

example : result_bb1eab8ac1fa_23 "市级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_bb1eab8ac1fa_23 "市级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_bb1eab8ac1fa_23 "市级" "人民政府" true false false true = none := rfl
example : check_bb1eab8ac1fa_23 "县级" "人民政府" true true false = true := rfl
example : check_bb1eab8ac1fa_23 "非列明层级" "人民政府" true true false = false := rfl
example : check_bb1eab8ac1fa_23 "市级" "其他机关" true true false = false := rfl
example : check_bb1eab8ac1fa_23 "市级" "人民政府" false true false = false := rfl
example : check_bb1eab8ac1fa_23 "市级" "人民政府" true true true = false := rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第三条（节选）　市、县级人民政府可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_5e5745a157e6_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市级", "县级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5e5745a157e6_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5e5745a157e6_3 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_5e5745a157e6_3 (level office : String) (j a ex : Bool) :
    check_5e5745a157e6_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市级", "县级"] ∧ office = "人民政府" := by
  simp [check_5e5745a157e6_3, Bool.and_eq_true, and_assoc]

example : result_5e5745a157e6_3 "市级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_5e5745a157e6_3 "市级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_5e5745a157e6_3 "市级" "人民政府" true false false true = none := rfl
example : check_5e5745a157e6_3 "县级" "人民政府" true true false = true := rfl
example : check_5e5745a157e6_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_5e5745a157e6_3 "市级" "其他机关" true true false = false := rfl
example : check_5e5745a157e6_3 "市级" "人民政府" false true false = false := rfl
example : check_5e5745a157e6_3 "市级" "人民政府" true true true = false := rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第五条（节选）　市人民政府应当依据重污染天气预警级别
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5e5745a157e6_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5e5745a157e6_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5e5745a157e6_5 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5e5745a157e6_5 (level office : String) (j a ex : Bool) :
    check_5e5745a157e6_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "人民政府" := by
  simp [check_5e5745a157e6_5, Bool.and_eq_true, and_assoc]

example : result_5e5745a157e6_5 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_5e5745a157e6_5 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_5e5745a157e6_5 "市" "人民政府" true false false true = none := rfl
example : check_5e5745a157e6_5 "市" "人民政府" true true false = true := rfl
example : check_5e5745a157e6_5 "非列明层级" "人民政府" true true false = false := rfl
example : check_5e5745a157e6_5 "市" "其他机关" true true false = false := rfl
example : check_5e5745a157e6_5 "市" "人民政府" false true false = false := rfl
example : check_5e5745a157e6_5 "市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
