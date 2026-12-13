import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第八条（节选）　乡镇人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_c2c6ff74b783_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_c2c6ff74b783_8 (n : Nat) (b : String) :
    publicBody_c2c6ff74b783_8 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民代表大会" := by simp [publicBody_c2c6ff74b783_8]
example : publicBody_c2c6ff74b783_8 1 "人民代表大会" true true = true := by decide
example : publicBody_c2c6ff74b783_8 1 "人民代表大会" true true = true := by decide
example : publicBody_c2c6ff74b783_8 0 "人民代表大会" true true = false := by decide
example : publicBody_c2c6ff74b783_8 2 "人民代表大会" true true = false := by decide
example : publicBody_c2c6ff74b783_8 1 "人民政府" true true = false := by decide
example : publicBody_c2c6ff74b783_8 1 "人民代表大会" false true = false := by decide

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第二条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_0d81353fb96d_2 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_0d81353fb96d_2 (n : Nat) (b : String) :
    publicBody_0d81353fb96d_2 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_0d81353fb96d_2]
example : publicBody_0d81353fb96d_2 4 "人民代表大会" true true = true := by decide
example : publicBody_0d81353fb96d_2 4 "人民代表大会" true true = true := by decide
example : publicBody_0d81353fb96d_2 3 "人民代表大会" true true = false := by decide
example : publicBody_0d81353fb96d_2 5 "人民代表大会" true true = false := by decide
example : publicBody_0d81353fb96d_2 4 "人民政府" true true = false := by decide
example : publicBody_0d81353fb96d_2 4 "人民代表大会" false true = false := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十三条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_8238333422ae_13 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_8238333422ae_13 (n : Nat) (b : String) :
    publicBody_8238333422ae_13 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_8238333422ae_13]
example : publicBody_8238333422ae_13 1 "人民代表大会" true true = true := by decide
example : publicBody_8238333422ae_13 4 "人民代表大会" true true = true := by decide
example : publicBody_8238333422ae_13 0 "人民代表大会" true true = false := by decide
example : publicBody_8238333422ae_13 5 "人民代表大会" true true = false := by decide
example : publicBody_8238333422ae_13 1 "人民政府" true true = false := by decide
example : publicBody_8238333422ae_13 1 "人民代表大会" false true = false := by decide

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_18ed021294cb_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_18ed021294cb_3 (n : Nat) (b : String) :
    publicBody_18ed021294cb_3 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_18ed021294cb_3]
example : publicBody_18ed021294cb_3 1 "人民代表大会" true true = true := by decide
example : publicBody_18ed021294cb_3 4 "人民代表大会" true true = true := by decide
example : publicBody_18ed021294cb_3 0 "人民代表大会" true true = false := by decide
example : publicBody_18ed021294cb_3 5 "人民代表大会" true true = false := by decide
example : publicBody_18ed021294cb_3 1 "人民政府" true true = false := by decide
example : publicBody_18ed021294cb_3 1 "人民代表大会" false true = false := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第七条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_e5efa481b26e_7 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e5efa481b26e_7 (n : Nat) (b : String) :
    publicBody_e5efa481b26e_7 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_e5efa481b26e_7]
example : publicBody_e5efa481b26e_7 4 "人民代表大会" true true = true := by decide
example : publicBody_e5efa481b26e_7 4 "人民代表大会" true true = true := by decide
example : publicBody_e5efa481b26e_7 3 "人民代表大会" true true = false := by decide
example : publicBody_e5efa481b26e_7 5 "人民代表大会" true true = false := by decide
example : publicBody_e5efa481b26e_7 4 "人民政府" true true = false := by decide
example : publicBody_e5efa481b26e_7 4 "人民代表大会" false true = false := by decide

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_13b2d9a92c3e_10 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_13b2d9a92c3e_10 (n : Nat) (b : String) :
    publicBody_13b2d9a92c3e_10 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_13b2d9a92c3e_10]
example : publicBody_13b2d9a92c3e_10 2 "人民政府" true true = true := by decide
example : publicBody_13b2d9a92c3e_10 2 "人民政府" true true = true := by decide
example : publicBody_13b2d9a92c3e_10 1 "人民政府" true true = false := by decide
example : publicBody_13b2d9a92c3e_10 3 "人民政府" true true = false := by decide
example : publicBody_13b2d9a92c3e_10 2 "人民代表大会" true true = false := by decide
example : publicBody_13b2d9a92c3e_10 2 "人民政府" false true = false := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十五条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_57076d6f3e8a_15 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_57076d6f3e8a_15 (n : Nat) (b : String) :
    publicBody_57076d6f3e8a_15 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_57076d6f3e8a_15]
example : publicBody_57076d6f3e8a_15 2 "人民政府" true true = true := by decide
example : publicBody_57076d6f3e8a_15 2 "人民政府" true true = true := by decide
example : publicBody_57076d6f3e8a_15 1 "人民政府" true true = false := by decide
example : publicBody_57076d6f3e8a_15 3 "人民政府" true true = false := by decide
example : publicBody_57076d6f3e8a_15 2 "人民代表大会" true true = false := by decide
example : publicBody_57076d6f3e8a_15 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
