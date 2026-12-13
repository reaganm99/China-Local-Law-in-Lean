import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_75335300d542_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_75335300d542_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_75335300d542_3 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_75335300d542_3 (level office : String) (j a ex : Bool) :
    check_75335300d542_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_75335300d542_3, Bool.and_eq_true, and_assoc]

example : result_75335300d542_3 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_75335300d542_3 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_75335300d542_3 "县级" "人民政府" true false false true = none := rfl
example : check_75335300d542_3 "省级" "人民政府" true true false = true := rfl
example : check_75335300d542_3 "非列明层级" "人民政府" true true false = false := rfl
example : check_75335300d542_3 "县级" "其他机关" true true false = false := rfl
example : check_75335300d542_3 "县级" "人民政府" false true false = false := rfl
example : check_75335300d542_3 "县级" "人民政府" true true true = false := rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十七条（节选）　省公共信用工作机构应当通过省公共信用信息服务平台向社会公开依法应当公开的公共信用信息
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9254a041d75b_17 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "公共信用工作机构")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9254a041d75b_17 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9254a041d75b_17 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9254a041d75b_17 (level office : String) (j a ex : Bool) :
    check_9254a041d75b_17 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "公共信用工作机构" := by
  simp [check_9254a041d75b_17, Bool.and_eq_true, and_assoc]

example : result_9254a041d75b_17 "省" "公共信用工作机构" true true false true = some "有履职记录" := rfl
example : result_9254a041d75b_17 "省" "公共信用工作机构" true true false false = some "未见履职记录" := rfl
example : result_9254a041d75b_17 "省" "公共信用工作机构" true false false true = none := rfl
example : check_9254a041d75b_17 "省" "公共信用工作机构" true true false = true := rfl
example : check_9254a041d75b_17 "非列明层级" "公共信用工作机构" true true false = false := rfl
example : check_9254a041d75b_17 "省" "其他机关" true true false = false := rfl
example : check_9254a041d75b_17 "省" "公共信用工作机构" false true false = false := rfl
example : check_9254a041d75b_17 "省" "公共信用工作机构" true true true = false := rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_25fcea670052_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_25fcea670052_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_25fcea670052_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_25fcea670052_5 (level office : String) (j a ex : Bool) :
    check_25fcea670052_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_25fcea670052_5, Bool.and_eq_true, and_assoc]

example : result_25fcea670052_5 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_25fcea670052_5 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_25fcea670052_5 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_25fcea670052_5 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_25fcea670052_5 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_25fcea670052_5 "县级" "其他机关" true true false = false := rfl
example : check_25fcea670052_5 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_25fcea670052_5 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第九条（节选）　设区的市、县（市、区）农业农村主管部门，应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_9948e00ffb02_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9948e00ffb02_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9948e00ffb02_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_9948e00ffb02_9 (level office : String) (j a ex : Bool) :
    check_9948e00ffb02_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "农业农村主管部门" := by
  simp [check_9948e00ffb02_9, Bool.and_eq_true, and_assoc]

example : result_9948e00ffb02_9 "设区的市" "农业农村主管部门" true true false true = some "有履职记录" := rfl
example : result_9948e00ffb02_9 "设区的市" "农业农村主管部门" true true false false = some "未见履职记录" := rfl
example : result_9948e00ffb02_9 "设区的市" "农业农村主管部门" true false false true = none := rfl
example : check_9948e00ffb02_9 "区" "农业农村主管部门" true true false = true := rfl
example : check_9948e00ffb02_9 "非列明层级" "农业农村主管部门" true true false = false := rfl
example : check_9948e00ffb02_9 "设区的市" "其他机关" true true false = false := rfl
example : check_9948e00ffb02_9 "设区的市" "农业农村主管部门" false true false = false := rfl
example : check_9948e00ffb02_9 "设区的市" "农业农村主管部门" true true true = false := rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第五十三条（节选）　县级以上人民政府应当根据重污染天气预警等级
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_54f0da2e9810_53 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_54f0da2e9810_53 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_54f0da2e9810_53 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_54f0da2e9810_53 (level office : String) (j a ex : Bool) :
    check_54f0da2e9810_53 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_54f0da2e9810_53, Bool.and_eq_true, and_assoc]

example : result_54f0da2e9810_53 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_54f0da2e9810_53 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_54f0da2e9810_53 "县级" "人民政府" true false false true = none := rfl
example : check_54f0da2e9810_53 "省级" "人民政府" true true false = true := rfl
example : check_54f0da2e9810_53 "非列明层级" "人民政府" true true false = false := rfl
example : check_54f0da2e9810_53 "县级" "其他机关" true true false = false := rfl
example : check_54f0da2e9810_53 "县级" "人民政府" false true false = false := rfl
example : check_54f0da2e9810_53 "县级" "人民政府" true true true = false := rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十五条（节选）　省人民政府医疗保障、卫生健康主管部门应当根据国家和省有关规定
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c27d52a2c860_45 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府医疗保障、卫生健康主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c27d52a2c860_45 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c27d52a2c860_45 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c27d52a2c860_45 (level office : String) (j a ex : Bool) :
    check_c27d52a2c860_45 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府医疗保障、卫生健康主管部门" := by
  simp [check_c27d52a2c860_45, Bool.and_eq_true, and_assoc]

example : result_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" true true false true = some "有履职记录" := rfl
example : result_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" true true false false = some "未见履职记录" := rfl
example : result_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" true false false true = none := rfl
example : check_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" true true false = true := rfl
example : check_c27d52a2c860_45 "非列明层级" "人民政府医疗保障、卫生健康主管部门" true true false = false := rfl
example : check_c27d52a2c860_45 "省" "其他机关" true true false = false := rfl
example : check_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" false true false = false := rfl
example : check_c27d52a2c860_45 "省" "人民政府医疗保障、卫生健康主管部门" true true true = false := rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_eadb481e1c82_12 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_eadb481e1c82_12 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_eadb481e1c82_12 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_eadb481e1c82_12 (level office : String) (j a ex : Bool) :
    check_eadb481e1c82_12 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_eadb481e1c82_12, Bool.and_eq_true, and_assoc]

example : result_eadb481e1c82_12 "设区的市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_eadb481e1c82_12 "设区的市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_eadb481e1c82_12 "设区的市" "人民政府" true false false true = none := rfl
example : check_eadb481e1c82_12 "区" "人民政府" true true false = true := rfl
example : check_eadb481e1c82_12 "非列明层级" "人民政府" true true false = false := rfl
example : check_eadb481e1c82_12 "设区的市" "其他机关" true true false = false := rfl
example : check_eadb481e1c82_12 "设区的市" "人民政府" false true false = false := rfl
example : check_eadb481e1c82_12 "设区的市" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
