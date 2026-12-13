import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第十二条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_aab7dead4818_12 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_aab7dead4818_12 (n : Nat) (b : String) :
    publicBody_aab7dead4818_12 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_aab7dead4818_12]
example : publicBody_aab7dead4818_12 4 "人民代表大会" true true = true := by decide
example : publicBody_aab7dead4818_12 4 "人民代表大会" true true = true := by decide
example : publicBody_aab7dead4818_12 3 "人民代表大会" true true = false := by decide
example : publicBody_aab7dead4818_12 5 "人民代表大会" true true = false := by decide
example : publicBody_aab7dead4818_12 4 "人民政府" true true = false := by decide
example : publicBody_aab7dead4818_12 4 "人民代表大会" false true = false := by decide

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十四条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_07c7abefa00e_24 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_07c7abefa00e_24 (n : Nat) (b : String) :
    publicBody_07c7abefa00e_24 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_07c7abefa00e_24]
example : publicBody_07c7abefa00e_24 4 "人民代表大会" true true = true := by decide
example : publicBody_07c7abefa00e_24 4 "人民代表大会" true true = true := by decide
example : publicBody_07c7abefa00e_24 3 "人民代表大会" true true = false := by decide
example : publicBody_07c7abefa00e_24 5 "人民代表大会" true true = false := by decide
example : publicBody_07c7abefa00e_24 4 "人民政府" true true = false := by decide
example : publicBody_07c7abefa00e_24 4 "人民代表大会" false true = false := by decide

end LocalLaw.Supplement
