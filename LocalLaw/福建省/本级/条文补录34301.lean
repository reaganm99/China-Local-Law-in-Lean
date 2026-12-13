import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第五十条（节选）　县级以上地方人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_6d460a97e7f6_50 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_6d460a97e7f6_50 (n : Nat) (b : String) :
    publicBody_6d460a97e7f6_50 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_6d460a97e7f6_50]
example : publicBody_6d460a97e7f6_50 2 "人民政府" true true = true := by decide
example : publicBody_6d460a97e7f6_50 4 "人民政府" true true = true := by decide
example : publicBody_6d460a97e7f6_50 1 "人民政府" true true = false := by decide
example : publicBody_6d460a97e7f6_50 5 "人民政府" true true = false := by decide
example : publicBody_6d460a97e7f6_50 2 "人民代表大会" true true = false := by decide
example : publicBody_6d460a97e7f6_50 2 "人民政府" false true = false := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第八条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_5c39907991c8_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_5c39907991c8_8 (n : Nat) (b : String) :
    publicBody_5c39907991c8_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_5c39907991c8_8]
example : publicBody_5c39907991c8_8 4 "人民代表大会" true true = true := by decide
example : publicBody_5c39907991c8_8 4 "人民代表大会" true true = true := by decide
example : publicBody_5c39907991c8_8 3 "人民代表大会" true true = false := by decide
example : publicBody_5c39907991c8_8 5 "人民代表大会" true true = false := by decide
example : publicBody_5c39907991c8_8 4 "人民政府" true true = false := by decide
example : publicBody_5c39907991c8_8 4 "人民代表大会" false true = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第六条（节选）　县级以上地方人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_491f1fac0240_6 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_491f1fac0240_6 (n : Nat) (b : String) :
    publicBody_491f1fac0240_6 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_491f1fac0240_6]
example : publicBody_491f1fac0240_6 2 "人民政府" true true = true := by decide
example : publicBody_491f1fac0240_6 4 "人民政府" true true = true := by decide
example : publicBody_491f1fac0240_6 1 "人民政府" true true = false := by decide
example : publicBody_491f1fac0240_6 5 "人民政府" true true = false := by decide
example : publicBody_491f1fac0240_6 2 "人民代表大会" true true = false := by decide
example : publicBody_491f1fac0240_6 2 "人民政府" false true = false := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_258f51bbffcd_20 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_258f51bbffcd_20 (n : Nat) (b : String) :
    publicBody_258f51bbffcd_20 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_258f51bbffcd_20]
example : publicBody_258f51bbffcd_20 4 "人民政府" true true = true := by decide
example : publicBody_258f51bbffcd_20 4 "人民政府" true true = true := by decide
example : publicBody_258f51bbffcd_20 3 "人民政府" true true = false := by decide
example : publicBody_258f51bbffcd_20 5 "人民政府" true true = false := by decide
example : publicBody_258f51bbffcd_20 4 "人民代表大会" true true = false := by decide
example : publicBody_258f51bbffcd_20 4 "人民政府" false true = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十一条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d3a595e3c30e_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d3a595e3c30e_31 (n : Nat) (b : String) :
    publicBody_d3a595e3c30e_31 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_d3a595e3c30e_31]
example : publicBody_d3a595e3c30e_31 2 "人民政府" true true = true := by decide
example : publicBody_d3a595e3c30e_31 2 "人民政府" true true = true := by decide
example : publicBody_d3a595e3c30e_31 1 "人民政府" true true = false := by decide
example : publicBody_d3a595e3c30e_31 3 "人民政府" true true = false := by decide
example : publicBody_d3a595e3c30e_31 2 "人民代表大会" true true = false := by decide
example : publicBody_d3a595e3c30e_31 2 "人民政府" false true = false := by decide

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十五条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_a67a2579b4a4_35 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_a67a2579b4a4_35 (n : Nat) (b : String) :
    publicBody_a67a2579b4a4_35 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_a67a2579b4a4_35]
example : publicBody_a67a2579b4a4_35 4 "人民政府" true true = true := by decide
example : publicBody_a67a2579b4a4_35 4 "人民政府" true true = true := by decide
example : publicBody_a67a2579b4a4_35 3 "人民政府" true true = false := by decide
example : publicBody_a67a2579b4a4_35 5 "人民政府" true true = false := by decide
example : publicBody_a67a2579b4a4_35 4 "人民代表大会" true true = false := by decide
example : publicBody_a67a2579b4a4_35 4 "人民政府" false true = false := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_79188b42c64e_2 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_79188b42c64e_2 (n : Nat) (b : String) :
    publicBody_79188b42c64e_2 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_79188b42c64e_2]
example : publicBody_79188b42c64e_2 1 "人民代表大会" true true = true := by decide
example : publicBody_79188b42c64e_2 4 "人民代表大会" true true = true := by decide
example : publicBody_79188b42c64e_2 0 "人民代表大会" true true = false := by decide
example : publicBody_79188b42c64e_2 5 "人民代表大会" true true = false := by decide
example : publicBody_79188b42c64e_2 1 "人民政府" true true = false := by decide
example : publicBody_79188b42c64e_2 1 "人民代表大会" false true = false := by decide

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第二十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_7cdcbcab7822_20 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_7cdcbcab7822_20 (n : Nat) (b : String) :
    publicBody_7cdcbcab7822_20 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_7cdcbcab7822_20]
example : publicBody_7cdcbcab7822_20 4 "人民政府" true true = true := by decide
example : publicBody_7cdcbcab7822_20 4 "人民政府" true true = true := by decide
example : publicBody_7cdcbcab7822_20 3 "人民政府" true true = false := by decide
example : publicBody_7cdcbcab7822_20 5 "人民政府" true true = false := by decide
example : publicBody_7cdcbcab7822_20 4 "人民代表大会" true true = false := by decide
example : publicBody_7cdcbcab7822_20 4 "人民政府" false true = false := by decide

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第八条（节选）　县级以上地方人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d3d7983851b4_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d3d7983851b4_8 (n : Nat) (b : String) :
    publicBody_d3d7983851b4_8 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d3d7983851b4_8]
example : publicBody_d3d7983851b4_8 2 "人民政府" true true = true := by decide
example : publicBody_d3d7983851b4_8 4 "人民政府" true true = true := by decide
example : publicBody_d3d7983851b4_8 1 "人民政府" true true = false := by decide
example : publicBody_d3d7983851b4_8 5 "人民政府" true true = false := by decide
example : publicBody_d3d7983851b4_8 2 "人民代表大会" true true = false := by decide
example : publicBody_d3d7983851b4_8 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
