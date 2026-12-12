import Std

/- 《宁夏回族自治区城市房地产开发经营管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城市房地产开发经营管理条例»

/- 原文
第六条　设立房地产开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：
（一）有一百万元以上的注册资本；
（二）有四名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，二名以上持有资格证书的专职会计人员。
-/

/- 房地产开发企业设立条件。除一般法定设立条件外，注册资本至少一百万元，符合资格的专职技术人员至少四名，符合资格的专职会计人员至少二名。 -/
def article6Establishment (generalConditions : Prop)
    (registeredCapitalYuan qualifiedTechnicalStaff qualifiedAccountants : Nat) : Prop :=
  generalConditions ∧ 1000000 ≤ registeredCapitalYuan ∧
    4 ≤ qualifiedTechnicalStaff ∧ 2 ≤ qualifiedAccountants

theorem article6_minimum_requirements (generalConditions : Prop)
    (hGeneral : generalConditions) : article6Establishment generalConditions 1000000 4 2 :=
  ⟨hGeneral, Nat.le_refl _, Nat.le_refl _, Nat.le_refl _⟩

example : article6Establishment True 1000000 4 2 := by
  unfold article6Establishment
  decide

example : ¬ article6Establishment True 1000000 4 1 := by
  unfold article6Establishment
  decide

/- 原文
第十条　房地产开发企业资质按照企业条件分为一级资质、二级资质，承担相应规模的房地产开发项目：
（一）一级资质的房地产开发企业承担的开发项目规模不受限制；
（二）二级资质的房地产开发企业承担的开发项目建筑面积不得超过二十五万平方米；
房地产开发项目分期开发的，其建筑面积按总规模计算。
房地产开发企业不得越级承担开发项目。
房地产开发企业的资质等级核定标准，按照国家和自治区有关规定执行。
-/

/- 房地产开发企业资质等级与项目建设规模。一级资质无规模限制。二级资质的建筑面积上限为二十五万平方米，分期开发按各期合计计算。 -/
inductive Article10Grade where
  | first
  | second

def article10ProjectScale (grade : Article10Grade) (phaseAreasSquareMeters : List Nat) : Prop :=
  match grade with
  | .first => True
  | .second => phaseAreasSquareMeters.sum ≤ 250000

theorem article10_grade_two_over_limit (phaseAreasSquareMeters : List Nat)
    (hOver : 250000 < phaseAreasSquareMeters.sum) :
    ¬ article10ProjectScale .second phaseAreasSquareMeters :=
  Nat.not_le_of_lt hOver

example : article10ProjectScale .second [150000, 100000] := by
  unfold article10ProjectScale
  decide

example : ¬ article10ProjectScale .second [150000, 100001] := by
  unfold article10ProjectScale
  decide

example : article10ProjectScale .first [150000, 100001] := by
  unfold article10ProjectScale
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城市房地产开发经营管理条例»
