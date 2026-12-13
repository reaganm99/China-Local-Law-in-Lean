import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第三条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_724feb0f9d73_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_724feb0f9d73_3 (n : Nat) (b : String) :
    publicBody_724feb0f9d73_3 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_724feb0f9d73_3]
example : publicBody_724feb0f9d73_3 4 "人民政府" true true = true := by decide
example : publicBody_724feb0f9d73_3 4 "人民政府" true true = true := by decide
example : publicBody_724feb0f9d73_3 3 "人民政府" true true = false := by decide
example : publicBody_724feb0f9d73_3 5 "人民政府" true true = false := by decide
example : publicBody_724feb0f9d73_3 4 "人民代表大会" true true = false := by decide
example : publicBody_724feb0f9d73_3 4 "人民政府" false true = false := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十九条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_169e13b00238_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_169e13b00238_29 (n : Nat) (b : String) :
    publicBody_169e13b00238_29 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_169e13b00238_29]
example : publicBody_169e13b00238_29 2 "人民政府" true true = true := by decide
example : publicBody_169e13b00238_29 4 "人民政府" true true = true := by decide
example : publicBody_169e13b00238_29 1 "人民政府" true true = false := by decide
example : publicBody_169e13b00238_29 5 "人民政府" true true = false := by decide
example : publicBody_169e13b00238_29 2 "人民代表大会" true true = false := by decide
example : publicBody_169e13b00238_29 2 "人民政府" false true = false := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_169e13b00238_44 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_169e13b00238_44 (n : Nat) (b : String) :
    publicBody_169e13b00238_44 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_169e13b00238_44]
example : publicBody_169e13b00238_44 2 "人民政府" true true = true := by decide
example : publicBody_169e13b00238_44 4 "人民政府" true true = true := by decide
example : publicBody_169e13b00238_44 1 "人民政府" true true = false := by decide
example : publicBody_169e13b00238_44 5 "人民政府" true true = false := by decide
example : publicBody_169e13b00238_44 2 "人民代表大会" true true = false := by decide
example : publicBody_169e13b00238_44 2 "人民政府" false true = false := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第六十一条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_8ce0bf711ffe_61 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_8ce0bf711ffe_61 (n : Nat) (b : String) :
    publicBody_8ce0bf711ffe_61 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_8ce0bf711ffe_61]
example : publicBody_8ce0bf711ffe_61 2 "人民政府" true true = true := by decide
example : publicBody_8ce0bf711ffe_61 4 "人民政府" true true = true := by decide
example : publicBody_8ce0bf711ffe_61 1 "人民政府" true true = false := by decide
example : publicBody_8ce0bf711ffe_61 5 "人民政府" true true = false := by decide
example : publicBody_8ce0bf711ffe_61 2 "人民代表大会" true true = false := by decide
example : publicBody_8ce0bf711ffe_61 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
