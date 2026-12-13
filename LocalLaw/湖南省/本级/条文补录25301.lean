import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十五条（节选）　县级以上人民政府农业农村、林业主管部门可以
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_9e61bd5e16bb_15 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村、林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_9e61bd5e16bb_15 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_9e61bd5e16bb_15 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_9e61bd5e16bb_15 (level office : String) (j a ex : Bool) :
    check_9e61bd5e16bb_15 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村、林业主管部门" := by
  simp [check_9e61bd5e16bb_15, Bool.and_eq_true, and_assoc]

example : result_9e61bd5e16bb_15 "县级" "人民政府农业农村、林业主管部门" true true false true = some "已行使选择权" := rfl
example : result_9e61bd5e16bb_15 "县级" "人民政府农业农村、林业主管部门" true true false false = some "未行使选择权" := rfl
example : result_9e61bd5e16bb_15 "县级" "人民政府农业农村、林业主管部门" true false false true = none := rfl
example : check_9e61bd5e16bb_15 "省级" "人民政府农业农村、林业主管部门" true true false = true := rfl
example : check_9e61bd5e16bb_15 "非列明层级" "人民政府农业农村、林业主管部门" true true false = false := rfl
example : check_9e61bd5e16bb_15 "县级" "其他机关" true true false = false := rfl
example : check_9e61bd5e16bb_15 "县级" "人民政府农业农村、林业主管部门" false true false = false := rfl
example : check_9e61bd5e16bb_15 "县级" "人民政府农业农村、林业主管部门" true true true = false := rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十五条（节选）　设区的市、自治州、县（市、区）人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_c80f74b9c063_35 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "自治州", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_c80f74b9c063_35 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_c80f74b9c063_35 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_c80f74b9c063_35 (level office : String) (j a ex : Bool) :
    check_c80f74b9c063_35 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "自治州", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_c80f74b9c063_35, Bool.and_eq_true, and_assoc]

example : result_c80f74b9c063_35 "设区的市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_c80f74b9c063_35 "设区的市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_c80f74b9c063_35 "设区的市" "人民政府" true false false true = none := rfl
example : check_c80f74b9c063_35 "区" "人民政府" true true false = true := rfl
example : check_c80f74b9c063_35 "非列明层级" "人民政府" true true false = false := rfl
example : check_c80f74b9c063_35 "设区的市" "其他机关" true true false = false := rfl
example : check_c80f74b9c063_35 "设区的市" "人民政府" false true false = false := rfl
example : check_c80f74b9c063_35 "设区的市" "人民政府" true true true = false := rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十六条（节选）　设区的市、自治州、县（市、区）人民政府应当根据气象条件和大气环境质量状况
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_f247cf0f2efd_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "自治州", "县", "县级市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_f247cf0f2efd_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_f247cf0f2efd_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_f247cf0f2efd_26 (level office : String) (j a ex : Bool) :
    check_f247cf0f2efd_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "自治州", "县", "县级市", "区"] ∧ office = "人民政府" := by
  simp [check_f247cf0f2efd_26, Bool.and_eq_true, and_assoc]

example : result_f247cf0f2efd_26 "设区的市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_f247cf0f2efd_26 "设区的市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_f247cf0f2efd_26 "设区的市" "人民政府" true false false true = none := rfl
example : check_f247cf0f2efd_26 "区" "人民政府" true true false = true := rfl
example : check_f247cf0f2efd_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_f247cf0f2efd_26 "设区的市" "其他机关" true true false = false := rfl
example : check_f247cf0f2efd_26 "设区的市" "人民政府" false true false = false := rfl
example : check_f247cf0f2efd_26 "设区的市" "人民政府" true true true = false := rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第三条（节选）　县级以上人民政府中医药主管部门负责本行政区域的中医药管理工作
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_74c4c22163d5_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府中医药主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_74c4c22163d5_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_74c4c22163d5_3 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_74c4c22163d5_3 (level office : String) (j a ex : Bool) :
    check_74c4c22163d5_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府中医药主管部门" := by
  simp [check_74c4c22163d5_3, Bool.and_eq_true, and_assoc]

example : result_74c4c22163d5_3 "县级" "人民政府中医药主管部门" true true false true = some "有办理记录" := rfl
example : result_74c4c22163d5_3 "县级" "人民政府中医药主管部门" true true false false = some "无办理记录" := rfl
example : result_74c4c22163d5_3 "县级" "人民政府中医药主管部门" true false false true = none := rfl
example : check_74c4c22163d5_3 "省级" "人民政府中医药主管部门" true true false = true := rfl
example : check_74c4c22163d5_3 "非列明层级" "人民政府中医药主管部门" true true false = false := rfl
example : check_74c4c22163d5_3 "县级" "其他机关" true true false = false := rfl
example : check_74c4c22163d5_3 "县级" "人民政府中医药主管部门" false true false = false := rfl
example : check_74c4c22163d5_3 "县级" "人民政府中医药主管部门" true true true = false := rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第七条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_74c4c22163d5_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_74c4c22163d5_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_74c4c22163d5_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_74c4c22163d5_7 (level office : String) (j a ex : Bool) :
    check_74c4c22163d5_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_74c4c22163d5_7, Bool.and_eq_true, and_assoc]

example : result_74c4c22163d5_7 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_74c4c22163d5_7 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_74c4c22163d5_7 "县级" "人民政府" true false false true = none := rfl
example : check_74c4c22163d5_7 "省级" "人民政府" true true false = true := rfl
example : check_74c4c22163d5_7 "非列明层级" "人民政府" true true false = false := rfl
example : check_74c4c22163d5_7 "县级" "其他机关" true true false = false := rfl
example : check_74c4c22163d5_7 "县级" "人民政府" false true false = false := rfl
example : check_74c4c22163d5_7 "县级" "人民政府" true true true = false := rfl

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第二条（节选）　县级以上人民政府农业农村主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_44f9854dd5e5_2 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府农业农村主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_44f9854dd5e5_2 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_44f9854dd5e5_2 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_44f9854dd5e5_2 (level office : String) (j a ex : Bool) :
    check_44f9854dd5e5_2 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府农业农村主管部门" := by
  simp [check_44f9854dd5e5_2, Bool.and_eq_true, and_assoc]

example : result_44f9854dd5e5_2 "县级" "人民政府农业农村主管部门" true true false true = some "有办理记录" := rfl
example : result_44f9854dd5e5_2 "县级" "人民政府农业农村主管部门" true true false false = some "无办理记录" := rfl
example : result_44f9854dd5e5_2 "县级" "人民政府农业农村主管部门" true false false true = none := rfl
example : check_44f9854dd5e5_2 "省级" "人民政府农业农村主管部门" true true false = true := rfl
example : check_44f9854dd5e5_2 "非列明层级" "人民政府农业农村主管部门" true true false = false := rfl
example : check_44f9854dd5e5_2 "县级" "其他机关" true true false = false := rfl
example : check_44f9854dd5e5_2 "县级" "人民政府农业农村主管部门" false true false = false := rfl
example : check_44f9854dd5e5_2 "县级" "人民政府农业农村主管部门" true true true = false := rfl

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_44f9854dd5e5_10 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_44f9854dd5e5_10 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_44f9854dd5e5_10 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_44f9854dd5e5_10 (level office : String) (j a ex : Bool) :
    check_44f9854dd5e5_10 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_44f9854dd5e5_10, Bool.and_eq_true, and_assoc]

example : result_44f9854dd5e5_10 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_44f9854dd5e5_10 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_44f9854dd5e5_10 "县级" "人民政府" true false false true = none := rfl
example : check_44f9854dd5e5_10 "省级" "人民政府" true true false = true := rfl
example : check_44f9854dd5e5_10 "非列明层级" "人民政府" true true false = false := rfl
example : check_44f9854dd5e5_10 "县级" "其他机关" true true false = false := rfl
example : check_44f9854dd5e5_10 "县级" "人民政府" false true false = false := rfl
example : check_44f9854dd5e5_10 "县级" "人民政府" true true true = false := rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第四条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_60933b87521f_4 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_60933b87521f_4 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_60933b87521f_4 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_60933b87521f_4 (level office : String) (j a ex : Bool) :
    check_60933b87521f_4 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_60933b87521f_4, Bool.and_eq_true, and_assoc]

example : result_60933b87521f_4 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_60933b87521f_4 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_60933b87521f_4 "县级" "人民政府" true false false true = none := rfl
example : check_60933b87521f_4 "省级" "人民政府" true true false = true := rfl
example : check_60933b87521f_4 "非列明层级" "人民政府" true true false = false := rfl
example : check_60933b87521f_4 "县级" "其他机关" true true false = false := rfl
example : check_60933b87521f_4 "县级" "人民政府" false true false = false := rfl
example : check_60933b87521f_4 "县级" "人民政府" true true true = false := rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第六条（节选）　设区的市、自治州、县（市、区）人民政府卫生行政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_47a5c4ea0190_6 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["设区的市", "自治州", "县", "县级市", "区"].contains areaLevel && (office == "人民政府卫生行政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_47a5c4ea0190_6 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_47a5c4ea0190_6 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_47a5c4ea0190_6 (level office : String) (j a ex : Bool) :
    check_47a5c4ea0190_6 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["设区的市", "自治州", "县", "县级市", "区"] ∧ office = "人民政府卫生行政部门" := by
  simp [check_47a5c4ea0190_6, Bool.and_eq_true, and_assoc]

example : result_47a5c4ea0190_6 "设区的市" "人民政府卫生行政部门" true true false true = some "有履职记录" := rfl
example : result_47a5c4ea0190_6 "设区的市" "人民政府卫生行政部门" true true false false = some "未见履职记录" := rfl
example : result_47a5c4ea0190_6 "设区的市" "人民政府卫生行政部门" true false false true = none := rfl
example : check_47a5c4ea0190_6 "区" "人民政府卫生行政部门" true true false = true := rfl
example : check_47a5c4ea0190_6 "非列明层级" "人民政府卫生行政部门" true true false = false := rfl
example : check_47a5c4ea0190_6 "设区的市" "其他机关" true true false = false := rfl
example : check_47a5c4ea0190_6 "设区的市" "人民政府卫生行政部门" false true false = false := rfl
example : check_47a5c4ea0190_6 "设区的市" "人民政府卫生行政部门" true true true = false := rfl

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第三条（节选）　县级以上人民政府科学技术主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_6541e4dba106_3 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府科学技术主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_6541e4dba106_3 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_6541e4dba106_3 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_6541e4dba106_3 (level office : String) (j a ex : Bool) :
    check_6541e4dba106_3 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府科学技术主管部门" := by
  simp [check_6541e4dba106_3, Bool.and_eq_true, and_assoc]

example : result_6541e4dba106_3 "县级" "人民政府科学技术主管部门" true true false true = some "有办理记录" := rfl
example : result_6541e4dba106_3 "县级" "人民政府科学技术主管部门" true true false false = some "无办理记录" := rfl
example : result_6541e4dba106_3 "县级" "人民政府科学技术主管部门" true false false true = none := rfl
example : check_6541e4dba106_3 "省级" "人民政府科学技术主管部门" true true false = true := rfl
example : check_6541e4dba106_3 "非列明层级" "人民政府科学技术主管部门" true true false = false := rfl
example : check_6541e4dba106_3 "县级" "其他机关" true true false = false := rfl
example : check_6541e4dba106_3 "县级" "人民政府科学技术主管部门" false true false = false := rfl
example : check_6541e4dba106_3 "县级" "人民政府科学技术主管部门" true true true = false := rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第五条（节选）　县级以上人民政府林业主管部门主管
按属地及机关层级核对办理主体
-/
-- 只检查这项“主管”规定的地方机关条件，其他机关及联合办理另核。
def check_0dada6e1046a_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0dada6e1046a_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0dada6e1046a_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_0dada6e1046a_5 (level office : String) (j a ex : Bool) :
    check_0dada6e1046a_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府林业主管部门" := by
  simp [check_0dada6e1046a_5, Bool.and_eq_true, and_assoc]

example : result_0dada6e1046a_5 "县级" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_0dada6e1046a_5 "县级" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_0dada6e1046a_5 "县级" "人民政府林业主管部门" true false false true = none := rfl
example : check_0dada6e1046a_5 "省级" "人民政府林业主管部门" true true false = true := rfl
example : check_0dada6e1046a_5 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_0dada6e1046a_5 "县级" "其他机关" true true false = false := rfl
example : check_0dada6e1046a_5 "县级" "人民政府林业主管部门" false true false = false := rfl
example : check_0dada6e1046a_5 "县级" "人民政府林业主管部门" true true true = false := rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十五条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_0dada6e1046a_25 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_0dada6e1046a_25 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_0dada6e1046a_25 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_0dada6e1046a_25 (level office : String) (j a ex : Bool) :
    check_0dada6e1046a_25 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_0dada6e1046a_25, Bool.and_eq_true, and_assoc]

example : result_0dada6e1046a_25 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_0dada6e1046a_25 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_0dada6e1046a_25 "县级" "人民政府" true false false true = none := rfl
example : check_0dada6e1046a_25 "省级" "人民政府" true true false = true := rfl
example : check_0dada6e1046a_25 "非列明层级" "人民政府" true true false = false := rfl
example : check_0dada6e1046a_25 "县级" "其他机关" true true false = false := rfl
example : check_0dada6e1046a_25 "县级" "人民政府" false true false = false := rfl
example : check_0dada6e1046a_25 "县级" "人民政府" true true true = false := rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十四条（节选）　市、区人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_74947b0dd3d5_14 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_74947b0dd3d5_14 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_74947b0dd3d5_14 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_74947b0dd3d5_14 (level office : String) (j a ex : Bool) :
    check_74947b0dd3d5_14 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_74947b0dd3d5_14, Bool.and_eq_true, and_assoc]

example : result_74947b0dd3d5_14 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_74947b0dd3d5_14 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_74947b0dd3d5_14 "市" "人民政府" true false false true = none := rfl
example : check_74947b0dd3d5_14 "区" "人民政府" true true false = true := rfl
example : check_74947b0dd3d5_14 "非列明层级" "人民政府" true true false = false := rfl
example : check_74947b0dd3d5_14 "市" "其他机关" true true false = false := rfl
example : check_74947b0dd3d5_14 "市" "人民政府" false true false = false := rfl
example : check_74947b0dd3d5_14 "市" "人民政府" true true true = false := rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十二条（节选）　县级以上人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_93489db5f353_22 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_93489db5f353_22 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_93489db5f353_22 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_93489db5f353_22 (level office : String) (j a ex : Bool) :
    check_93489db5f353_22 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_93489db5f353_22, Bool.and_eq_true, and_assoc]

example : result_93489db5f353_22 "县级" "人民政府" true true false true = some "有履职记录" := rfl
example : result_93489db5f353_22 "县级" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_93489db5f353_22 "县级" "人民政府" true false false true = none := rfl
example : check_93489db5f353_22 "省级" "人民政府" true true false = true := rfl
example : check_93489db5f353_22 "非列明层级" "人民政府" true true false = false := rfl
example : check_93489db5f353_22 "县级" "其他机关" true true false = false := rfl
example : check_93489db5f353_22 "县级" "人民政府" false true false = false := rfl
example : check_93489db5f353_22 "县级" "人民政府" true true true = false := rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十七条（节选）　省人民政府应当科学规划、统筹布局
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_93489db5f353_27 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_93489db5f353_27 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_93489db5f353_27 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_93489db5f353_27 (level office : String) (j a ex : Bool) :
    check_93489db5f353_27 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "人民政府" := by
  simp [check_93489db5f353_27, Bool.and_eq_true, and_assoc]

example : result_93489db5f353_27 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_93489db5f353_27 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_93489db5f353_27 "省" "人民政府" true false false true = none := rfl
example : check_93489db5f353_27 "省" "人民政府" true true false = true := rfl
example : check_93489db5f353_27 "非列明层级" "人民政府" true true false = false := rfl
example : check_93489db5f353_27 "省" "其他机关" true true false = false := rfl
example : check_93489db5f353_27 "省" "人民政府" false true false = false := rfl
example : check_93489db5f353_27 "省" "人民政府" true true true = false := rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十条（节选）　县级以上人民政府可以根据红色资源保护和利用需要，在自愿、平等协商的基础上通过购买、产权置换、接受捐赠等方式取得红色资源所有权，或者在产权不变的条件下通过合理补偿、租赁等方式保护和利用红色资源
按属地及机关层级核对可选权限主体
-/
-- 只检查这项“可以”规定的地方机关条件，其他机关及联合办理另核。
def check_01b09441d620_20 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_01b09441d620_20 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_01b09441d620_20 level org j a ex then
    some (if observed then "已行使选择权" else "未行使选择权")
  else none

theorem rule_01b09441d620_20 (level office : String) (j a ex : Bool) :
    check_01b09441d620_20 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府" := by
  simp [check_01b09441d620_20, Bool.and_eq_true, and_assoc]

example : result_01b09441d620_20 "县级" "人民政府" true true false true = some "已行使选择权" := rfl
example : result_01b09441d620_20 "县级" "人民政府" true true false false = some "未行使选择权" := rfl
example : result_01b09441d620_20 "县级" "人民政府" true false false true = none := rfl
example : check_01b09441d620_20 "省级" "人民政府" true true false = true := rfl
example : check_01b09441d620_20 "非列明层级" "人民政府" true true false = false := rfl
example : check_01b09441d620_20 "县级" "其他机关" true true false = false := rfl
example : check_01b09441d620_20 "县级" "人民政府" false true false = false := rfl
example : check_01b09441d620_20 "县级" "人民政府" true true true = false := rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第八条（节选）　县级以上人民政府财政部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_08176057a61a_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["县级", "地级", "省级"].contains areaLevel && (office == "人民政府财政部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_08176057a61a_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_08176057a61a_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_08176057a61a_8 (level office : String) (j a ex : Bool) :
    check_08176057a61a_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["县级", "地级", "省级"] ∧ office = "人民政府财政部门" := by
  simp [check_08176057a61a_8, Bool.and_eq_true, and_assoc]

example : result_08176057a61a_8 "县级" "人民政府财政部门" true true false true = some "有履职记录" := rfl
example : result_08176057a61a_8 "县级" "人民政府财政部门" true true false false = some "未见履职记录" := rfl
example : result_08176057a61a_8 "县级" "人民政府财政部门" true false false true = none := rfl
example : check_08176057a61a_8 "省级" "人民政府财政部门" true true false = true := rfl
example : check_08176057a61a_8 "非列明层级" "人民政府财政部门" true true false = false := rfl
example : check_08176057a61a_8 "县级" "其他机关" true true false = false := rfl
example : check_08176057a61a_8 "县级" "人民政府财政部门" false true false = false := rfl
example : check_08176057a61a_8 "县级" "人民政府财政部门" true true true = false := rfl

end LocalLaw.Supplement
