import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十八条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_6b30b4b9e108_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_6b30b4b9e108_18 (n : Nat) (b : String) :
    publicBody_6b30b4b9e108_18 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_6b30b4b9e108_18]
example : publicBody_6b30b4b9e108_18 4 "人民代表大会" true true = true := by decide
example : publicBody_6b30b4b9e108_18 4 "人民代表大会" true true = true := by decide
example : publicBody_6b30b4b9e108_18 3 "人民代表大会" true true = false := by decide
example : publicBody_6b30b4b9e108_18 5 "人民代表大会" true true = false := by decide
example : publicBody_6b30b4b9e108_18 4 "人民政府" true true = false := by decide
example : publicBody_6b30b4b9e108_18 4 "人民代表大会" false true = false := by decide

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第六条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_86fa7b368847_6 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_86fa7b368847_6 (n : Nat) (b : String) :
    publicBody_86fa7b368847_6 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_86fa7b368847_6]
example : publicBody_86fa7b368847_6 2 "人民政府" true true = true := by decide
example : publicBody_86fa7b368847_6 4 "人民政府" true true = true := by decide
example : publicBody_86fa7b368847_6 1 "人民政府" true true = false := by decide
example : publicBody_86fa7b368847_6 5 "人民政府" true true = false := by decide
example : publicBody_86fa7b368847_6 2 "人民代表大会" true true = false := by decide
example : publicBody_86fa7b368847_6 2 "人民政府" false true = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十四条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e41c11b29d9b_14 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e41c11b29d9b_14 (n : Nat) (b : String) :
    publicBody_e41c11b29d9b_14 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e41c11b29d9b_14]
example : publicBody_e41c11b29d9b_14 4 "人民政府" true true = true := by decide
example : publicBody_e41c11b29d9b_14 4 "人民政府" true true = true := by decide
example : publicBody_e41c11b29d9b_14 3 "人民政府" true true = false := by decide
example : publicBody_e41c11b29d9b_14 5 "人民政府" true true = false := by decide
example : publicBody_e41c11b29d9b_14 4 "人民代表大会" true true = false := by decide
example : publicBody_e41c11b29d9b_14 4 "人民政府" false true = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十二条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_99c123dc9228_32 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_99c123dc9228_32 (n : Nat) (b : String) :
    publicBody_99c123dc9228_32 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_99c123dc9228_32]
example : publicBody_99c123dc9228_32 2 "人民政府" true true = true := by decide
example : publicBody_99c123dc9228_32 2 "人民政府" true true = true := by decide
example : publicBody_99c123dc9228_32 1 "人民政府" true true = false := by decide
example : publicBody_99c123dc9228_32 3 "人民政府" true true = false := by decide
example : publicBody_99c123dc9228_32 2 "人民代表大会" true true = false := by decide
example : publicBody_99c123dc9228_32 2 "人民政府" false true = false := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四十五条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_796b1feae33f_45 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_796b1feae33f_45 (n : Nat) (b : String) :
    publicBody_796b1feae33f_45 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_796b1feae33f_45]
example : publicBody_796b1feae33f_45 4 "人民政府" true true = true := by decide
example : publicBody_796b1feae33f_45 4 "人民政府" true true = true := by decide
example : publicBody_796b1feae33f_45 3 "人民政府" true true = false := by decide
example : publicBody_796b1feae33f_45 5 "人民政府" true true = false := by decide
example : publicBody_796b1feae33f_45 4 "人民代表大会" true true = false := by decide
example : publicBody_796b1feae33f_45 4 "人民政府" false true = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十八条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_872ae7fb70a9_38 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_872ae7fb70a9_38 (n : Nat) (b : String) :
    publicBody_872ae7fb70a9_38 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_872ae7fb70a9_38]
example : publicBody_872ae7fb70a9_38 2 "人民政府" true true = true := by decide
example : publicBody_872ae7fb70a9_38 4 "人民政府" true true = true := by decide
example : publicBody_872ae7fb70a9_38 1 "人民政府" true true = false := by decide
example : publicBody_872ae7fb70a9_38 5 "人民政府" true true = false := by decide
example : publicBody_872ae7fb70a9_38 2 "人民代表大会" true true = false := by decide
example : publicBody_872ae7fb70a9_38 2 "人民政府" false true = false := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十二条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d85874de50f2_32 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d85874de50f2_32 (n : Nat) (b : String) :
    publicBody_d85874de50f2_32 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d85874de50f2_32]
example : publicBody_d85874de50f2_32 4 "人民政府" true true = true := by decide
example : publicBody_d85874de50f2_32 4 "人民政府" true true = true := by decide
example : publicBody_d85874de50f2_32 3 "人民政府" true true = false := by decide
example : publicBody_d85874de50f2_32 5 "人民政府" true true = false := by decide
example : publicBody_d85874de50f2_32 4 "人民代表大会" true true = false := by decide
example : publicBody_d85874de50f2_32 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
