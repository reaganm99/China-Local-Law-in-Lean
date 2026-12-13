import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_233cc09763ac_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_233cc09763ac_3 (n : Nat) (b : String) :
    publicBody_233cc09763ac_3 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_233cc09763ac_3]
example : publicBody_233cc09763ac_3 2 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_3 2 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_3 1 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_3 3 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_3 2 "人民代表大会" true true = false := by decide
example : publicBody_233cc09763ac_3 2 "人民政府" false true = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十二条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_233cc09763ac_32 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_233cc09763ac_32 (n : Nat) (b : String) :
    publicBody_233cc09763ac_32 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_233cc09763ac_32]
example : publicBody_233cc09763ac_32 1 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_32 4 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_32 0 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_32 5 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_32 1 "人民代表大会" true true = false := by decide
example : publicBody_233cc09763ac_32 1 "人民政府" false true = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第四十条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_233cc09763ac_40 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_233cc09763ac_40 (n : Nat) (b : String) :
    publicBody_233cc09763ac_40 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_233cc09763ac_40]
example : publicBody_233cc09763ac_40 2 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_40 2 "人民政府" true true = true := by decide
example : publicBody_233cc09763ac_40 1 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_40 3 "人民政府" true true = false := by decide
example : publicBody_233cc09763ac_40 2 "人民代表大会" true true = false := by decide
example : publicBody_233cc09763ac_40 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
