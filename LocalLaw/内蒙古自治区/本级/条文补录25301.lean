import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五条（节选）　旗县级以上人民政府的动物卫生监督机构，负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_5ece0de69ede_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府的动物卫生监督机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5ece0de69ede_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5ece0de69ede_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_5ece0de69ede_5 (level office : String) (j a ex : Bool) :
    check_5ece0de69ede_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府的动物卫生监督机构" := by
  simp [check_5ece0de69ede_5, Bool.and_eq_true, and_assoc]

example : result_5ece0de69ede_5 "县级" "人民政府的动物卫生监督机构" true true false true = some "有办理记录" := rfl
example : result_5ece0de69ede_5 "县级" "人民政府的动物卫生监督机构" true true false false = some "无办理记录" := rfl
example : result_5ece0de69ede_5 "县级" "人民政府的动物卫生监督机构" true false false true = none := rfl
example : check_5ece0de69ede_5 "省级" "人民政府的动物卫生监督机构" true true false = true := rfl
example : check_5ece0de69ede_5 "非列明层级" "人民政府的动物卫生监督机构" true true false = false := rfl
example : check_5ece0de69ede_5 "县级" "其他机关" true true false = false := rfl
example : check_5ece0de69ede_5 "县级" "人民政府的动物卫生监督机构" false true false = false := rfl
example : check_5ece0de69ede_5 "县级" "人民政府的动物卫生监督机构" true true true = false := rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十一条（节选）　旗县级以上人民政府应当优化竞技体育项目布局和资源配置
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_35eaa63dfc74_31 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_35eaa63dfc74_31 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_35eaa63dfc74_31 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_35eaa63dfc74_31 (level office : String) (j a ex : Bool) :
    check_35eaa63dfc74_31 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_35eaa63dfc74_31, Bool.and_eq_true, and_assoc]

example : result_35eaa63dfc74_31 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_35eaa63dfc74_31 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_35eaa63dfc74_31 "县级" "人民政府" true false false true = none := rfl
example : check_35eaa63dfc74_31 "省级" "人民政府" true true false = true := rfl
example : check_35eaa63dfc74_31 "非列明层级" "人民政府" true true false = false := rfl
example : check_35eaa63dfc74_31 "县级" "其他机关" true true false = false := rfl
example : check_35eaa63dfc74_31 "县级" "人民政府" false true false = false := rfl
example : check_35eaa63dfc74_31 "县级" "人民政府" true true true = false := rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十一条（节选）　自治区人民政府林业和草原主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_b5fc6387a56f_21 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["自治区"].contains areaLevel && (office == "人民政府林业和草原主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_b5fc6387a56f_21 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_b5fc6387a56f_21 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_b5fc6387a56f_21 (level office : String) (j a ex : Bool) :
    check_b5fc6387a56f_21 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["自治区"] ∧ office = "人民政府林业和草原主管部门" := by
  simp [check_b5fc6387a56f_21, Bool.and_eq_true, and_assoc]

example : result_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" true true false true = some "有办理记录" := rfl
example : result_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" true true false false = some "无办理记录" := rfl
example : result_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" true false false true = none := rfl
example : check_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" true true false = true := rfl
example : check_b5fc6387a56f_21 "非列明层级" "人民政府林业和草原主管部门" true true false = false := rfl
example : check_b5fc6387a56f_21 "自治区" "其他机关" true true false = false := rfl
example : check_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" false true false = false := rfl
example : check_b5fc6387a56f_21 "自治区" "人民政府林业和草原主管部门" true true true = false := rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第四十八条（节选）　旗县级以上人民政府农牧、科学技术等行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_27724aaca072_48 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农牧、科学技术等行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_27724aaca072_48 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_27724aaca072_48 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_27724aaca072_48 (level office : String) (j a ex : Bool) :
    check_27724aaca072_48 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农牧、科学技术等行政主管部门" := by
  simp [check_27724aaca072_48, Bool.and_eq_true, and_assoc]

example : result_27724aaca072_48 "县级" "人民政府农牧、科学技术等行政主管部门" true true false true = some "有履职记录" := rfl
example : result_27724aaca072_48 "县级" "人民政府农牧、科学技术等行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_27724aaca072_48 "县级" "人民政府农牧、科学技术等行政主管部门" true false false true = none := rfl
example : check_27724aaca072_48 "省级" "人民政府农牧、科学技术等行政主管部门" true true false = true := rfl
example : check_27724aaca072_48 "非列明层级" "人民政府农牧、科学技术等行政主管部门" true true false = false := rfl
example : check_27724aaca072_48 "县级" "其他机关" true true false = false := rfl
example : check_27724aaca072_48 "县级" "人民政府农牧、科学技术等行政主管部门" false true false = false := rfl
example : check_27724aaca072_48 "县级" "人民政府农牧、科学技术等行政主管部门" true true true = false := rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六十四条（节选）　旗县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_27724aaca072_64 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_27724aaca072_64 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_27724aaca072_64 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_27724aaca072_64 (level office : String) (j a ex : Bool) :
    check_27724aaca072_64 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_27724aaca072_64, Bool.and_eq_true, and_assoc]

example : result_27724aaca072_64 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_27724aaca072_64 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_27724aaca072_64 "县级" "人民政府" true false false true = none := rfl
example : check_27724aaca072_64 "省级" "人民政府" true true false = true := rfl
example : check_27724aaca072_64 "非列明层级" "人民政府" true true false = false := rfl
example : check_27724aaca072_64 "县级" "其他机关" true true false = false := rfl
example : check_27724aaca072_64 "县级" "人民政府" false true false = false := rfl
example : check_27724aaca072_64 "县级" "人民政府" true true true = false := rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第十七条（节选）　旗县级以上人民政府卫生健康主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_4cac192cc90b_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府卫生健康主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_4cac192cc90b_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_4cac192cc90b_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_4cac192cc90b_17 (level office : String) (j a ex : Bool) :
    check_4cac192cc90b_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府卫生健康主管部门" := by
  simp [check_4cac192cc90b_17, Bool.and_eq_true, and_assoc]

example : result_4cac192cc90b_17 "县级" "人民政府卫生健康主管部门" true true false true = some "有履职记录" := rfl
example : result_4cac192cc90b_17 "县级" "人民政府卫生健康主管部门" true true false false = some "未见履职记录" := rfl
example : result_4cac192cc90b_17 "县级" "人民政府卫生健康主管部门" true false false true = none := rfl
example : check_4cac192cc90b_17 "省级" "人民政府卫生健康主管部门" true true false = true := rfl
example : check_4cac192cc90b_17 "非列明层级" "人民政府卫生健康主管部门" true true false = false := rfl
example : check_4cac192cc90b_17 "县级" "其他机关" true true false = false := rfl
example : check_4cac192cc90b_17 "县级" "人民政府卫生健康主管部门" false true false = false := rfl
example : check_4cac192cc90b_17 "县级" "人民政府卫生健康主管部门" true true true = false := rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十八条（节选）　旗县级以上人民政府农牧主管部门应当按照规定配备官方兽医
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d307f81e550e_18 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农牧主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d307f81e550e_18 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d307f81e550e_18 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d307f81e550e_18 (level office : String) (j a ex : Bool) :
    check_d307f81e550e_18 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农牧主管部门" := by
  simp [check_d307f81e550e_18, Bool.and_eq_true, and_assoc]

example : result_d307f81e550e_18 "县级" "人民政府农牧主管部门" true true false true = some "有履职记录" := rfl
example : result_d307f81e550e_18 "县级" "人民政府农牧主管部门" true true false false = some "未见履职记录" := rfl
example : result_d307f81e550e_18 "县级" "人民政府农牧主管部门" true false false true = none := rfl
example : check_d307f81e550e_18 "省级" "人民政府农牧主管部门" true true false = true := rfl
example : check_d307f81e550e_18 "非列明层级" "人民政府农牧主管部门" true true false = false := rfl
example : check_d307f81e550e_18 "县级" "其他机关" true true false = false := rfl
example : check_d307f81e550e_18 "县级" "人民政府农牧主管部门" false true false = false := rfl
example : check_d307f81e550e_18 "县级" "人民政府农牧主管部门" true true true = false := rfl

end LocalLaw.Supplement
