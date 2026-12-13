import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十二条（节选）　省农业行政主管部门应当适时向社会公开发布在一定区域内或者作物上推广、轮换、限制和禁止销售、使用的农药品种目录
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_7d44156e580f_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "农业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_7d44156e580f_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_7d44156e580f_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_7d44156e580f_12 (level office : String) (j a ex : Bool) :
    check_7d44156e580f_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "农业行政主管部门" := by
  simp [check_7d44156e580f_12, Bool.and_eq_true, and_assoc]

example : result_7d44156e580f_12 "省" "农业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_7d44156e580f_12 "省" "农业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_7d44156e580f_12 "省" "农业行政主管部门" true false false true = none := rfl
example : check_7d44156e580f_12 "省" "农业行政主管部门" true true false = true := rfl
example : check_7d44156e580f_12 "非列明层级" "农业行政主管部门" true true false = false := rfl
example : check_7d44156e580f_12 "省" "其他机关" true true false = false := rfl
example : check_7d44156e580f_12 "省" "农业行政主管部门" false true false = false := rfl
example : check_7d44156e580f_12 "省" "农业行政主管部门" true true true = false := rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第四条（节选）　县级以上人民政府畜牧兽医行政管理部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_423421a802a5_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府畜牧兽医行政管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_423421a802a5_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_423421a802a5_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_423421a802a5_4 (level office : String) (j a ex : Bool) :
    check_423421a802a5_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府畜牧兽医行政管理部门" := by
  simp [check_423421a802a5_4, Bool.and_eq_true, and_assoc]

example : result_423421a802a5_4 "县级" "人民政府畜牧兽医行政管理部门" true true false true = some "有办理记录" := rfl
example : result_423421a802a5_4 "县级" "人民政府畜牧兽医行政管理部门" true true false false = some "无办理记录" := rfl
example : result_423421a802a5_4 "县级" "人民政府畜牧兽医行政管理部门" true false false true = none := rfl
example : check_423421a802a5_4 "省级" "人民政府畜牧兽医行政管理部门" true true false = true := rfl
example : check_423421a802a5_4 "非列明层级" "人民政府畜牧兽医行政管理部门" true true false = false := rfl
example : check_423421a802a5_4 "县级" "其他机关" true true false = false := rfl
example : check_423421a802a5_4 "县级" "人民政府畜牧兽医行政管理部门" false true false = false := rfl
example : check_423421a802a5_4 "县级" "人民政府畜牧兽医行政管理部门" true true true = false := rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十条（节选）　省农业行政主管部门应当根据本省实际情况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9db4b5cfef9b_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "农业行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9db4b5cfef9b_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9db4b5cfef9b_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9db4b5cfef9b_10 (level office : String) (j a ex : Bool) :
    check_9db4b5cfef9b_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "农业行政主管部门" := by
  simp [check_9db4b5cfef9b_10, Bool.and_eq_true, and_assoc]

example : result_9db4b5cfef9b_10 "省" "农业行政主管部门" true true false true = some "有履职记录" := rfl
example : result_9db4b5cfef9b_10 "省" "农业行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_9db4b5cfef9b_10 "省" "农业行政主管部门" true false false true = none := rfl
example : check_9db4b5cfef9b_10 "省" "农业行政主管部门" true true false = true := rfl
example : check_9db4b5cfef9b_10 "非列明层级" "农业行政主管部门" true true false = false := rfl
example : check_9db4b5cfef9b_10 "省" "其他机关" true true false = false := rfl
example : check_9db4b5cfef9b_10 "省" "农业行政主管部门" false true false = false := rfl
example : check_9db4b5cfef9b_10 "省" "农业行政主管部门" true true true = false := rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第四条（节选）　省人民政府科学技术行政主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_401aef5601ea_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府科学技术行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_401aef5601ea_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_401aef5601ea_4 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_401aef5601ea_4 (level office : String) (j a ex : Bool) :
    check_401aef5601ea_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府科学技术行政主管部门" := by
  simp [check_401aef5601ea_4, Bool.and_eq_true, and_assoc]

example : result_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" true true false true = some "有办理记录" := rfl
example : result_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" true true false false = some "无办理记录" := rfl
example : result_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" true false false true = none := rfl
example : check_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" true true false = true := rfl
example : check_401aef5601ea_4 "非列明层级" "人民政府科学技术行政主管部门" true true false = false := rfl
example : check_401aef5601ea_4 "省" "其他机关" true true false = false := rfl
example : check_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" false true false = false := rfl
example : check_401aef5601ea_4 "省" "人民政府科学技术行政主管部门" true true true = false := rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0b7bf317dc4a_55 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0b7bf317dc4a_55 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0b7bf317dc4a_55 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0b7bf317dc4a_55 (level office : String) (j a ex : Bool) :
    check_0b7bf317dc4a_55 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_0b7bf317dc4a_55, Bool.and_eq_true, and_assoc]

example : result_0b7bf317dc4a_55 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0b7bf317dc4a_55 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0b7bf317dc4a_55 "县级" "人民政府" true false false true = none := rfl
example : check_0b7bf317dc4a_55 "省级" "人民政府" true true false = true := rfl
example : check_0b7bf317dc4a_55 "非列明层级" "人民政府" true true false = false := rfl
example : check_0b7bf317dc4a_55 "县级" "其他机关" true true false = false := rfl
example : check_0b7bf317dc4a_55 "县级" "人民政府" false true false = false := rfl
example : check_0b7bf317dc4a_55 "县级" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
