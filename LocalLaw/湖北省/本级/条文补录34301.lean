import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十二条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_bed2130fce79_12 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_bed2130fce79_12 (n : Nat) (b : String) :
    publicBody_bed2130fce79_12 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_bed2130fce79_12]
example : publicBody_bed2130fce79_12 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_12 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_12 3 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_12 5 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_12 4 "人民代表大会" true true = false := by decide
example : publicBody_bed2130fce79_12 4 "人民政府" false true = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十三条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_bed2130fce79_13 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_bed2130fce79_13 (n : Nat) (b : String) :
    publicBody_bed2130fce79_13 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_bed2130fce79_13]
example : publicBody_bed2130fce79_13 2 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_13 2 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_13 1 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_13 3 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_13 2 "人民代表大会" true true = false := by decide
example : publicBody_bed2130fce79_13 2 "人民政府" false true = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十一条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_bed2130fce79_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_bed2130fce79_21 (n : Nat) (b : String) :
    publicBody_bed2130fce79_21 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_bed2130fce79_21]
example : publicBody_bed2130fce79_21 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_21 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_21 3 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_21 5 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_21 4 "人民代表大会" true true = false := by decide
example : publicBody_bed2130fce79_21 4 "人民政府" false true = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十九条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_bed2130fce79_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_bed2130fce79_29 (n : Nat) (b : String) :
    publicBody_bed2130fce79_29 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_bed2130fce79_29]
example : publicBody_bed2130fce79_29 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_29 4 "人民政府" true true = true := by decide
example : publicBody_bed2130fce79_29 3 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_29 5 "人民政府" true true = false := by decide
example : publicBody_bed2130fce79_29 4 "人民代表大会" true true = false := by decide
example : publicBody_bed2130fce79_29 4 "人民政府" false true = false := by decide

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十九条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_65e679f0a48d_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_65e679f0a48d_29 (n : Nat) (b : String) :
    publicBody_65e679f0a48d_29 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_65e679f0a48d_29]
example : publicBody_65e679f0a48d_29 4 "人民政府" true true = true := by decide
example : publicBody_65e679f0a48d_29 4 "人民政府" true true = true := by decide
example : publicBody_65e679f0a48d_29 3 "人民政府" true true = false := by decide
example : publicBody_65e679f0a48d_29 5 "人民政府" true true = false := by decide
example : publicBody_65e679f0a48d_29 4 "人民代表大会" true true = false := by decide
example : publicBody_65e679f0a48d_29 4 "人民政府" false true = false := by decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_6d0701d9bc1f_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_6d0701d9bc1f_4 (n : Nat) (b : String) :
    publicBody_6d0701d9bc1f_4 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_6d0701d9bc1f_4]
example : publicBody_6d0701d9bc1f_4 1 "人民代表大会" true true = true := by decide
example : publicBody_6d0701d9bc1f_4 4 "人民代表大会" true true = true := by decide
example : publicBody_6d0701d9bc1f_4 0 "人民代表大会" true true = false := by decide
example : publicBody_6d0701d9bc1f_4 5 "人民代表大会" true true = false := by decide
example : publicBody_6d0701d9bc1f_4 1 "人民政府" true true = false := by decide
example : publicBody_6d0701d9bc1f_4 1 "人民代表大会" false true = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十一条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_34a2ba448c9c_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_34a2ba448c9c_31 (n : Nat) (b : String) :
    publicBody_34a2ba448c9c_31 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_34a2ba448c9c_31]
example : publicBody_34a2ba448c9c_31 2 "人民政府" true true = true := by decide
example : publicBody_34a2ba448c9c_31 2 "人民政府" true true = true := by decide
example : publicBody_34a2ba448c9c_31 1 "人民政府" true true = false := by decide
example : publicBody_34a2ba448c9c_31 3 "人民政府" true true = false := by decide
example : publicBody_34a2ba448c9c_31 2 "人民代表大会" true true = false := by decide
example : publicBody_34a2ba448c9c_31 2 "人民政府" false true = false := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十六条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_b04108c9d107_26 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b04108c9d107_26 (n : Nat) (b : String) :
    publicBody_b04108c9d107_26 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_b04108c9d107_26]
example : publicBody_b04108c9d107_26 1 "人民政府" true true = true := by decide
example : publicBody_b04108c9d107_26 4 "人民政府" true true = true := by decide
example : publicBody_b04108c9d107_26 0 "人民政府" true true = false := by decide
example : publicBody_b04108c9d107_26 5 "人民政府" true true = false := by decide
example : publicBody_b04108c9d107_26 1 "人民代表大会" true true = false := by decide
example : publicBody_b04108c9d107_26 1 "人民政府" false true = false := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十七条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_968c326561c4_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_968c326561c4_17 (n : Nat) (b : String) :
    publicBody_968c326561c4_17 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_968c326561c4_17]
example : publicBody_968c326561c4_17 2 "人民政府" true true = true := by decide
example : publicBody_968c326561c4_17 2 "人民政府" true true = true := by decide
example : publicBody_968c326561c4_17 1 "人民政府" true true = false := by decide
example : publicBody_968c326561c4_17 3 "人民政府" true true = false := by decide
example : publicBody_968c326561c4_17 2 "人民代表大会" true true = false := by decide
example : publicBody_968c326561c4_17 2 "人民政府" false true = false := by decide

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_a92d71086f35_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_a92d71086f35_4 (n : Nat) (b : String) :
    publicBody_a92d71086f35_4 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_a92d71086f35_4]
example : publicBody_a92d71086f35_4 2 "人民政府" true true = true := by decide
example : publicBody_a92d71086f35_4 4 "人民政府" true true = true := by decide
example : publicBody_a92d71086f35_4 1 "人民政府" true true = false := by decide
example : publicBody_a92d71086f35_4 5 "人民政府" true true = false := by decide
example : publicBody_a92d71086f35_4 2 "人民代表大会" true true = false := by decide
example : publicBody_a92d71086f35_4 2 "人民政府" false true = false := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十二条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_2a344d7569b3_42 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_2a344d7569b3_42 (n : Nat) (b : String) :
    publicBody_2a344d7569b3_42 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_2a344d7569b3_42]
example : publicBody_2a344d7569b3_42 2 "人民政府" true true = true := by decide
example : publicBody_2a344d7569b3_42 4 "人民政府" true true = true := by decide
example : publicBody_2a344d7569b3_42 1 "人民政府" true true = false := by decide
example : publicBody_2a344d7569b3_42 5 "人民政府" true true = false := by decide
example : publicBody_2a344d7569b3_42 2 "人民代表大会" true true = false := by decide
example : publicBody_2a344d7569b3_42 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
