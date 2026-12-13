import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第三十一条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_02d3bc83e797_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_02d3bc83e797_31 (n : Nat) (b : String) :
    publicBody_02d3bc83e797_31 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_02d3bc83e797_31]
example : publicBody_02d3bc83e797_31 2 "人民政府" true true = true := by decide
example : publicBody_02d3bc83e797_31 4 "人民政府" true true = true := by decide
example : publicBody_02d3bc83e797_31 1 "人民政府" true true = false := by decide
example : publicBody_02d3bc83e797_31 5 "人民政府" true true = false := by decide
example : publicBody_02d3bc83e797_31 2 "人民代表大会" true true = false := by decide
example : publicBody_02d3bc83e797_31 2 "人民政府" false true = false := by decide

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第二十条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_32cd9c7b7453_20 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_32cd9c7b7453_20 (n : Nat) (b : String) :
    publicBody_32cd9c7b7453_20 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_32cd9c7b7453_20]
example : publicBody_32cd9c7b7453_20 2 "人民政府" true true = true := by decide
example : publicBody_32cd9c7b7453_20 4 "人民政府" true true = true := by decide
example : publicBody_32cd9c7b7453_20 1 "人民政府" true true = false := by decide
example : publicBody_32cd9c7b7453_20 5 "人民政府" true true = false := by decide
example : publicBody_32cd9c7b7453_20 2 "人民代表大会" true true = false := by decide
example : publicBody_32cd9c7b7453_20 2 "人民政府" false true = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十八条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_42a50e4b00ba_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_42a50e4b00ba_18 (n : Nat) (b : String) :
    publicBody_42a50e4b00ba_18 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_42a50e4b00ba_18]
example : publicBody_42a50e4b00ba_18 2 "人民政府" true true = true := by decide
example : publicBody_42a50e4b00ba_18 2 "人民政府" true true = true := by decide
example : publicBody_42a50e4b00ba_18 1 "人民政府" true true = false := by decide
example : publicBody_42a50e4b00ba_18 3 "人民政府" true true = false := by decide
example : publicBody_42a50e4b00ba_18 2 "人民代表大会" true true = false := by decide
example : publicBody_42a50e4b00ba_18 2 "人民政府" false true = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_42a50e4b00ba_20 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_42a50e4b00ba_20 (n : Nat) (b : String) :
    publicBody_42a50e4b00ba_20 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_42a50e4b00ba_20]
example : publicBody_42a50e4b00ba_20 4 "人民政府" true true = true := by decide
example : publicBody_42a50e4b00ba_20 4 "人民政府" true true = true := by decide
example : publicBody_42a50e4b00ba_20 3 "人民政府" true true = false := by decide
example : publicBody_42a50e4b00ba_20 5 "人民政府" true true = false := by decide
example : publicBody_42a50e4b00ba_20 4 "人民代表大会" true true = false := by decide
example : publicBody_42a50e4b00ba_20 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
