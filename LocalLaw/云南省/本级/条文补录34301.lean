import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第九条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e58606bd90ad_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e58606bd90ad_9 (n : Nat) (b : String) :
    publicBody_e58606bd90ad_9 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e58606bd90ad_9]
example : publicBody_e58606bd90ad_9 4 "人民政府" true true = true := by decide
example : publicBody_e58606bd90ad_9 4 "人民政府" true true = true := by decide
example : publicBody_e58606bd90ad_9 3 "人民政府" true true = false := by decide
example : publicBody_e58606bd90ad_9 5 "人民政府" true true = false := by decide
example : publicBody_e58606bd90ad_9 4 "人民代表大会" true true = false := by decide
example : publicBody_e58606bd90ad_9 4 "人民政府" false true = false := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第二十一条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d5fb545428a6_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d5fb545428a6_21 (n : Nat) (b : String) :
    publicBody_d5fb545428a6_21 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d5fb545428a6_21]
example : publicBody_d5fb545428a6_21 4 "人民政府" true true = true := by decide
example : publicBody_d5fb545428a6_21 4 "人民政府" true true = true := by decide
example : publicBody_d5fb545428a6_21 3 "人民政府" true true = false := by decide
example : publicBody_d5fb545428a6_21 5 "人民政府" true true = false := by decide
example : publicBody_d5fb545428a6_21 4 "人民代表大会" true true = false := by decide
example : publicBody_d5fb545428a6_21 4 "人民政府" false true = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十九条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_18edefbcb7cf_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_18edefbcb7cf_29 (n : Nat) (b : String) :
    publicBody_18edefbcb7cf_29 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_18edefbcb7cf_29]
example : publicBody_18edefbcb7cf_29 4 "人民政府" true true = true := by decide
example : publicBody_18edefbcb7cf_29 4 "人民政府" true true = true := by decide
example : publicBody_18edefbcb7cf_29 3 "人民政府" true true = false := by decide
example : publicBody_18edefbcb7cf_29 5 "人民政府" true true = false := by decide
example : publicBody_18edefbcb7cf_29 4 "人民代表大会" true true = false := by decide
example : publicBody_18edefbcb7cf_29 4 "人民政府" false true = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_476f89d34f92_44 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_476f89d34f92_44 (n : Nat) (b : String) :
    publicBody_476f89d34f92_44 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_476f89d34f92_44]
example : publicBody_476f89d34f92_44 2 "人民政府" true true = true := by decide
example : publicBody_476f89d34f92_44 4 "人民政府" true true = true := by decide
example : publicBody_476f89d34f92_44 1 "人民政府" true true = false := by decide
example : publicBody_476f89d34f92_44 5 "人民政府" true true = false := by decide
example : publicBody_476f89d34f92_44 2 "人民代表大会" true true = false := by decide
example : publicBody_476f89d34f92_44 2 "人民政府" false true = false := by decide

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第六条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_f6470282491c_6 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f6470282491c_6 (n : Nat) (b : String) :
    publicBody_f6470282491c_6 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_f6470282491c_6]
example : publicBody_f6470282491c_6 4 "人民政府" true true = true := by decide
example : publicBody_f6470282491c_6 4 "人民政府" true true = true := by decide
example : publicBody_f6470282491c_6 3 "人民政府" true true = false := by decide
example : publicBody_f6470282491c_6 5 "人民政府" true true = false := by decide
example : publicBody_f6470282491c_6 4 "人民代表大会" true true = false := by decide
example : publicBody_f6470282491c_6 4 "人民政府" false true = false := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十七条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_4cf538d97d2c_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_4cf538d97d2c_17 (n : Nat) (b : String) :
    publicBody_4cf538d97d2c_17 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_4cf538d97d2c_17]
example : publicBody_4cf538d97d2c_17 4 "人民政府" true true = true := by decide
example : publicBody_4cf538d97d2c_17 4 "人民政府" true true = true := by decide
example : publicBody_4cf538d97d2c_17 3 "人民政府" true true = false := by decide
example : publicBody_4cf538d97d2c_17 5 "人民政府" true true = false := by decide
example : publicBody_4cf538d97d2c_17 4 "人民代表大会" true true = false := by decide
example : publicBody_4cf538d97d2c_17 4 "人民政府" false true = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十一条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e18947a3f914_41 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e18947a3f914_41 (n : Nat) (b : String) :
    publicBody_e18947a3f914_41 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e18947a3f914_41]
example : publicBody_e18947a3f914_41 4 "人民政府" true true = true := by decide
example : publicBody_e18947a3f914_41 4 "人民政府" true true = true := by decide
example : publicBody_e18947a3f914_41 3 "人民政府" true true = false := by decide
example : publicBody_e18947a3f914_41 5 "人民政府" true true = false := by decide
example : publicBody_e18947a3f914_41 4 "人民代表大会" true true = false := by decide
example : publicBody_e18947a3f914_41 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
