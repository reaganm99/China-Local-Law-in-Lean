import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第三十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_766e483c27e4_30 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_766e483c27e4_30 (n : Nat) (b : String) :
    publicBody_766e483c27e4_30 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_766e483c27e4_30]
example : publicBody_766e483c27e4_30 4 "人民政府" true true = true := by decide
example : publicBody_766e483c27e4_30 4 "人民政府" true true = true := by decide
example : publicBody_766e483c27e4_30 3 "人民政府" true true = false := by decide
example : publicBody_766e483c27e4_30 5 "人民政府" true true = false := by decide
example : publicBody_766e483c27e4_30 4 "人民代表大会" true true = false := by decide
example : publicBody_766e483c27e4_30 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
