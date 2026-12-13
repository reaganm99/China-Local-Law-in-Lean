import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第七条（节选）　市公安机关应当会同有关部门在核定的辅警用人额度内，制定辅警招聘计划，报同级人民政府批准，其辅警招聘使用情况，应当报省公安机关备案
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5a79a9060513_7 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "公安机关")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5a79a9060513_7 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5a79a9060513_7 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5a79a9060513_7 (level office : String) (j a ex : Bool) :
    check_5a79a9060513_7 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "公安机关" := by
  simp [check_5a79a9060513_7, Bool.and_eq_true, and_assoc]

example : result_5a79a9060513_7 "市" "公安机关" true true false true = some "有履职记录" := rfl
example : result_5a79a9060513_7 "市" "公安机关" true true false false = some "未见履职记录" := rfl
example : result_5a79a9060513_7 "市" "公安机关" true false false true = none := rfl
example : check_5a79a9060513_7 "市" "公安机关" true true false = true := rfl
example : check_5a79a9060513_7 "非列明层级" "公安机关" true true false = false := rfl
example : check_5a79a9060513_7 "市" "其他机关" true true false = false := rfl
example : check_5a79a9060513_7 "市" "公安机关" false true false = false := rfl
example : check_5a79a9060513_7 "市" "公安机关" true true true = false := rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第九条（节选）　省兽医主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_5f807ff1a5ba_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "兽医主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_5f807ff1a5ba_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_5f807ff1a5ba_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_5f807ff1a5ba_9 (level office : String) (j a ex : Bool) :
    check_5f807ff1a5ba_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "兽医主管部门" := by
  simp [check_5f807ff1a5ba_9, Bool.and_eq_true, and_assoc]

example : result_5f807ff1a5ba_9 "省" "兽医主管部门" true true false true = some "有履职记录" := rfl
example : result_5f807ff1a5ba_9 "省" "兽医主管部门" true true false false = some "未见履职记录" := rfl
example : result_5f807ff1a5ba_9 "省" "兽医主管部门" true false false true = none := rfl
example : check_5f807ff1a5ba_9 "省" "兽医主管部门" true true false = true := rfl
example : check_5f807ff1a5ba_9 "非列明层级" "兽医主管部门" true true false = false := rfl
example : check_5f807ff1a5ba_9 "省" "其他机关" true true false = false := rfl
example : check_5f807ff1a5ba_9 "省" "兽医主管部门" false true false = false := rfl
example : check_5f807ff1a5ba_9 "省" "兽医主管部门" true true true = false := rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第八条（节选）　省野生动物主管部门，应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_031e4642103b_8 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省"].contains areaLevel && (office == "野生动物主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_031e4642103b_8 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_031e4642103b_8 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_031e4642103b_8 (level office : String) (j a ex : Bool) :
    check_031e4642103b_8 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省"] ∧ office = "野生动物主管部门" := by
  simp [check_031e4642103b_8, Bool.and_eq_true, and_assoc]

example : result_031e4642103b_8 "省" "野生动物主管部门" true true false true = some "有履职记录" := rfl
example : result_031e4642103b_8 "省" "野生动物主管部门" true true false false = some "未见履职记录" := rfl
example : result_031e4642103b_8 "省" "野生动物主管部门" true false false true = none := rfl
example : check_031e4642103b_8 "省" "野生动物主管部门" true true false = true := rfl
example : check_031e4642103b_8 "非列明层级" "野生动物主管部门" true true false = false := rfl
example : check_031e4642103b_8 "省" "其他机关" true true false = false := rfl
example : check_031e4642103b_8 "省" "野生动物主管部门" false true false = false := rfl
example : check_031e4642103b_8 "省" "野生动物主管部门" true true true = false := rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第五条（节选）　省、市、县人民政府林业主管部门负责
按属地及机关层级核对办理主体
-/
-- 只检查这项“负责”规定的地方机关条件，其他机关及联合办理另核。
def check_a57b32c2d1d4_5 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府林业主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_a57b32c2d1d4_5 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_a57b32c2d1d4_5 level org j a ex then
    some (if observed then "有办理记录" else "无办理记录")
  else none

theorem rule_a57b32c2d1d4_5 (level office : String) (j a ex : Bool) :
    check_a57b32c2d1d4_5 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府林业主管部门" := by
  simp [check_a57b32c2d1d4_5, Bool.and_eq_true, and_assoc]

example : result_a57b32c2d1d4_5 "省" "人民政府林业主管部门" true true false true = some "有办理记录" := rfl
example : result_a57b32c2d1d4_5 "省" "人民政府林业主管部门" true true false false = some "无办理记录" := rfl
example : result_a57b32c2d1d4_5 "省" "人民政府林业主管部门" true false false true = none := rfl
example : check_a57b32c2d1d4_5 "县" "人民政府林业主管部门" true true false = true := rfl
example : check_a57b32c2d1d4_5 "非列明层级" "人民政府林业主管部门" true true false = false := rfl
example : check_a57b32c2d1d4_5 "省" "其他机关" true true false = false := rfl
example : check_a57b32c2d1d4_5 "省" "人民政府林业主管部门" false true false = false := rfl
example : check_a57b32c2d1d4_5 "省" "人民政府林业主管部门" true true true = false := rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第十九条（节选）　省、市、县人民政府有关部门应当按照职责分工
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_bf7631348d3d_19 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府有关部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_bf7631348d3d_19 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_bf7631348d3d_19 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_bf7631348d3d_19 (level office : String) (j a ex : Bool) :
    check_bf7631348d3d_19 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府有关部门" := by
  simp [check_bf7631348d3d_19, Bool.and_eq_true, and_assoc]

example : result_bf7631348d3d_19 "省" "人民政府有关部门" true true false true = some "有履职记录" := rfl
example : result_bf7631348d3d_19 "省" "人民政府有关部门" true true false false = some "未见履职记录" := rfl
example : result_bf7631348d3d_19 "省" "人民政府有关部门" true false false true = none := rfl
example : check_bf7631348d3d_19 "县" "人民政府有关部门" true true false = true := rfl
example : check_bf7631348d3d_19 "非列明层级" "人民政府有关部门" true true false = false := rfl
example : check_bf7631348d3d_19 "省" "其他机关" true true false = false := rfl
example : check_bf7631348d3d_19 "省" "人民政府有关部门" false true false = false := rfl
example : check_bf7631348d3d_19 "省" "人民政府有关部门" true true true = false := rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十四条（节选）　省、市、县人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_cb6b65fc9be5_34 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_cb6b65fc9be5_34 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_cb6b65fc9be5_34 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_cb6b65fc9be5_34 (level office : String) (j a ex : Bool) :
    check_cb6b65fc9be5_34 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府" := by
  simp [check_cb6b65fc9be5_34, Bool.and_eq_true, and_assoc]

example : result_cb6b65fc9be5_34 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_cb6b65fc9be5_34 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_cb6b65fc9be5_34 "省" "人民政府" true false false true = none := rfl
example : check_cb6b65fc9be5_34 "县" "人民政府" true true false = true := rfl
example : check_cb6b65fc9be5_34 "非列明层级" "人民政府" true true false = false := rfl
example : check_cb6b65fc9be5_34 "省" "其他机关" true true false = false := rfl
example : check_cb6b65fc9be5_34 "省" "人民政府" false true false = false := rfl
example : check_cb6b65fc9be5_34 "省" "人民政府" true true true = false := rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十六条（节选）　省、市、县人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d8ce8b1f2201_26 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d8ce8b1f2201_26 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d8ce8b1f2201_26 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d8ce8b1f2201_26 (level office : String) (j a ex : Bool) :
    check_d8ce8b1f2201_26 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府" := by
  simp [check_d8ce8b1f2201_26, Bool.and_eq_true, and_assoc]

example : result_d8ce8b1f2201_26 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d8ce8b1f2201_26 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d8ce8b1f2201_26 "省" "人民政府" true false false true = none := rfl
example : check_d8ce8b1f2201_26 "县" "人民政府" true true false = true := rfl
example : check_d8ce8b1f2201_26 "非列明层级" "人民政府" true true false = false := rfl
example : check_d8ce8b1f2201_26 "省" "其他机关" true true false = false := rfl
example : check_d8ce8b1f2201_26 "省" "人民政府" false true false = false := rfl
example : check_d8ce8b1f2201_26 "省" "人民政府" true true true = false := rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第九条（节选）　省、市、县人民政府应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_d502d5820df7_9 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["省", "市", "县"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_d502d5820df7_9 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_d502d5820df7_9 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_d502d5820df7_9 (level office : String) (j a ex : Bool) :
    check_d502d5820df7_9 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["省", "市", "县"] ∧ office = "人民政府" := by
  simp [check_d502d5820df7_9, Bool.and_eq_true, and_assoc]

example : result_d502d5820df7_9 "省" "人民政府" true true false true = some "有履职记录" := rfl
example : result_d502d5820df7_9 "省" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_d502d5820df7_9 "省" "人民政府" true false false true = none := rfl
example : check_d502d5820df7_9 "县" "人民政府" true true false = true := rfl
example : check_d502d5820df7_9 "非列明层级" "人民政府" true true false = false := rfl
example : check_d502d5820df7_9 "省" "其他机关" true true false = false := rfl
example : check_d502d5820df7_9 "省" "人民政府" false true false = false := rfl
example : check_d502d5820df7_9 "省" "人民政府" true true true = false := rfl

end LocalLaw.Supplement
