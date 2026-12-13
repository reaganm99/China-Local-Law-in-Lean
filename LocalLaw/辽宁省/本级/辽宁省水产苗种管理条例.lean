import Std

/- 《辽宁省水产苗种管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612853c711135b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省水产苗种管理条例»

/- 原文
第六条　县级以上人民政府设立专项资金，用于扶持水产优良品种的引种、选育和推广。
-/

/- 专项资金的设立。县级以上人民政府设立专项资金。 -/
inductive GovernmentLevel where
  | township | county | prefecture | province

def fundDuty : GovernmentLevel → Bool
  | .township => false
  | .county | .prefecture | .province => true

theorem countyAndProvinceHaveFundDuty : fundDuty .county = true ∧ fundDuty .province = true := by decide

example : fundDuty .prefecture = true := rfl
example : fundDuty .township = false := rfl

/- 原文
第十九条　水产苗种实行产地检疫制度。水产苗种取得检疫证明后方可销售，从省外引进水产苗种必须持有产地检疫证明后方可运输和销售。
水产苗种检疫具体办法和检疫证明的格式由省渔业行政主管部门制定。
-/

/- 销售和省外引进的证明要求。销售须取得检疫证明。从省外引进涉及运输或销售的，须持有产地检疫证明。 -/
inductive Certificate where
  | absent | inspection | originInspection

def certificateCondition (fromOutsideProvince isSale : Bool) (certificate : Certificate) : Bool :=
  match fromOutsideProvince, isSale, certificate with
  | true, _, .originInspection => true
  | true, _, _ => false
  | false, true, .absent => false
  | false, _, _ => true

theorem outOfProvinceRequiresOriginCertificate (isSale : Bool) :
    certificateCondition true isSale .inspection = false := rfl

example : certificateCondition true false .originInspection = true := rfl
example : certificateCondition false true .absent = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省水产苗种管理条例»
