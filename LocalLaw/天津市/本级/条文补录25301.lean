import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十四条（节选）　市和区人民政府应当按照打防结合、整体防控、专群结合、群防群治的原则
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_28bde0b0a6f8_44 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市", "区"].contains areaLevel && (office == "人民政府")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_28bde0b0a6f8_44 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_28bde0b0a6f8_44 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_28bde0b0a6f8_44 (level office : String) (j a ex : Bool) :
    check_28bde0b0a6f8_44 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市", "区"] ∧ office = "人民政府" := by
  simp [check_28bde0b0a6f8_44, Bool.and_eq_true, and_assoc]

example : result_28bde0b0a6f8_44 "市" "人民政府" true true false true = some "有履职记录" := rfl
example : result_28bde0b0a6f8_44 "市" "人民政府" true true false false = some "未见履职记录" := rfl
example : result_28bde0b0a6f8_44 "市" "人民政府" true false false true = none := rfl
example : check_28bde0b0a6f8_44 "区" "人民政府" true true false = true := rfl
example : check_28bde0b0a6f8_44 "非列明层级" "人民政府" true true false = false := rfl
example : check_28bde0b0a6f8_44 "市" "其他机关" true true false = false := rfl
example : check_28bde0b0a6f8_44 "市" "人民政府" false true false = false := rfl
example : check_28bde0b0a6f8_44 "市" "人民政府" true true true = false := rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十一条（节选）　市建设行政主管部门应当依据国家有关规定，制定本市建筑节能技术、工艺、材料和设备的推广、限制、禁止使用目录，并向社会公布
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_733c1a1fa6bb_11 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "建设行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_733c1a1fa6bb_11 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_733c1a1fa6bb_11 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_733c1a1fa6bb_11 (level office : String) (j a ex : Bool) :
    check_733c1a1fa6bb_11 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "建设行政主管部门" := by
  simp [check_733c1a1fa6bb_11, Bool.and_eq_true, and_assoc]

example : result_733c1a1fa6bb_11 "市" "建设行政主管部门" true true false true = some "有履职记录" := rfl
example : result_733c1a1fa6bb_11 "市" "建设行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_733c1a1fa6bb_11 "市" "建设行政主管部门" true false false true = none := rfl
example : check_733c1a1fa6bb_11 "市" "建设行政主管部门" true true false = true := rfl
example : check_733c1a1fa6bb_11 "非列明层级" "建设行政主管部门" true true false = false := rfl
example : check_733c1a1fa6bb_11 "市" "其他机关" true true false = false := rfl
example : check_733c1a1fa6bb_11 "市" "建设行政主管部门" false true false = false := rfl
example : check_733c1a1fa6bb_11 "市" "建设行政主管部门" true true true = false := rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十三条（节选）　市畜牧兽医行政主管部门应当
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_51f6bbf57ecc_33 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "畜牧兽医行政主管部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_51f6bbf57ecc_33 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_51f6bbf57ecc_33 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_51f6bbf57ecc_33 (level office : String) (j a ex : Bool) :
    check_51f6bbf57ecc_33 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "畜牧兽医行政主管部门" := by
  simp [check_51f6bbf57ecc_33, Bool.and_eq_true, and_assoc]

example : result_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" true true false true = some "有履职记录" := rfl
example : result_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" true true false false = some "未见履职记录" := rfl
example : result_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" true false false true = none := rfl
example : check_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" true true false = true := rfl
example : check_51f6bbf57ecc_33 "非列明层级" "畜牧兽医行政主管部门" true true false = false := rfl
example : check_51f6bbf57ecc_33 "市" "其他机关" true true false = false := rfl
example : check_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" false true false = false := rfl
example : check_51f6bbf57ecc_33 "市" "畜牧兽医行政主管部门" true true true = false := rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十一条（节选）　市食品安全监督管理部门应当依据相关法律法规，结合本市地方传统食品特色、消费习惯和食品安全状况，制定禁止食品小作坊生产加工的食品目录管理制度，建立统一的禁止食品小作坊生产加工食品目录，向社会公布
按属地及机关层级核对义务主体
-/
-- 只检查这项“应当”规定的地方机关条件，其他机关及联合办理另核。
def check_19272fb95564_51 (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    ["市"].contains areaLevel && (office == "食品安全监督管理部门")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_19272fb95564_51 (level org : String) (j a ex observed : Bool) : Option String :=
  if check_19272fb95564_51 level org j a ex then
    some (if observed then "有履职记录" else "未见履职记录")
  else none

theorem rule_19272fb95564_51 (level office : String) (j a ex : Bool) :
    check_19272fb95564_51 level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ ["市"] ∧ office = "食品安全监督管理部门" := by
  simp [check_19272fb95564_51, Bool.and_eq_true, and_assoc]

example : result_19272fb95564_51 "市" "食品安全监督管理部门" true true false true = some "有履职记录" := rfl
example : result_19272fb95564_51 "市" "食品安全监督管理部门" true true false false = some "未见履职记录" := rfl
example : result_19272fb95564_51 "市" "食品安全监督管理部门" true false false true = none := rfl
example : check_19272fb95564_51 "市" "食品安全监督管理部门" true true false = true := rfl
example : check_19272fb95564_51 "非列明层级" "食品安全监督管理部门" true true false = false := rfl
example : check_19272fb95564_51 "市" "其他机关" true true false = false := rfl
example : check_19272fb95564_51 "市" "食品安全监督管理部门" false true false = false := rfl
example : check_19272fb95564_51 "市" "食品安全监督管理部门" true true true = false := rfl

end LocalLaw.Supplement
