import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十九条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_0abbfd823baa_19 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_0abbfd823baa_19 (n : Nat) (b : String) :
    publicBody_0abbfd823baa_19 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_0abbfd823baa_19]
example : publicBody_0abbfd823baa_19 4 "人民政府" true true = true := by decide
example : publicBody_0abbfd823baa_19 4 "人民政府" true true = true := by decide
example : publicBody_0abbfd823baa_19 3 "人民政府" true true = false := by decide
example : publicBody_0abbfd823baa_19 5 "人民政府" true true = false := by decide
example : publicBody_0abbfd823baa_19 4 "人民代表大会" true true = false := by decide
example : publicBody_0abbfd823baa_19 4 "人民政府" false true = false := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十一条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_bed25dc007e5_41 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_bed25dc007e5_41 (n : Nat) (b : String) :
    publicBody_bed25dc007e5_41 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_bed25dc007e5_41]
example : publicBody_bed25dc007e5_41 2 "人民政府" true true = true := by decide
example : publicBody_bed25dc007e5_41 2 "人民政府" true true = true := by decide
example : publicBody_bed25dc007e5_41 1 "人民政府" true true = false := by decide
example : publicBody_bed25dc007e5_41 3 "人民政府" true true = false := by decide
example : publicBody_bed25dc007e5_41 2 "人民代表大会" true true = false := by decide
example : publicBody_bed25dc007e5_41 2 "人民政府" false true = false := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d4eb0b0ee6bd_50 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d4eb0b0ee6bd_50 (n : Nat) (b : String) :
    publicBody_d4eb0b0ee6bd_50 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d4eb0b0ee6bd_50]
example : publicBody_d4eb0b0ee6bd_50 4 "人民政府" true true = true := by decide
example : publicBody_d4eb0b0ee6bd_50 4 "人民政府" true true = true := by decide
example : publicBody_d4eb0b0ee6bd_50 3 "人民政府" true true = false := by decide
example : publicBody_d4eb0b0ee6bd_50 5 "人民政府" true true = false := by decide
example : publicBody_d4eb0b0ee6bd_50 4 "人民代表大会" true true = false := by decide
example : publicBody_d4eb0b0ee6bd_50 4 "人民政府" false true = false := by decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十三条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_0fe6b905fee2_33 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_0fe6b905fee2_33 (n : Nat) (b : String) :
    publicBody_0fe6b905fee2_33 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_0fe6b905fee2_33]
example : publicBody_0fe6b905fee2_33 1 "人民政府" true true = true := by decide
example : publicBody_0fe6b905fee2_33 4 "人民政府" true true = true := by decide
example : publicBody_0fe6b905fee2_33 0 "人民政府" true true = false := by decide
example : publicBody_0fe6b905fee2_33 5 "人民政府" true true = false := by decide
example : publicBody_0fe6b905fee2_33 1 "人民代表大会" true true = false := by decide
example : publicBody_0fe6b905fee2_33 1 "人民政府" false true = false := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十八条（节选）　省人民代表大会常务委员会
政府或议事机关在地方层级中的位置
-/
def publicBody_a67d45cffd37_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_a67d45cffd37_18 (n : Nat) (b : String) :
    publicBody_a67d45cffd37_18 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_a67d45cffd37_18]
example : publicBody_a67d45cffd37_18 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_a67d45cffd37_18 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_a67d45cffd37_18 3 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_a67d45cffd37_18 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_a67d45cffd37_18 4 "人民代表大会" true true = false := by decide
example : publicBody_a67d45cffd37_18 4 "人民代表大会常务委员会" false true = false := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十八条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d5a3e04a9e1a_28 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d5a3e04a9e1a_28 (n : Nat) (b : String) :
    publicBody_d5a3e04a9e1a_28 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_d5a3e04a9e1a_28]
example : publicBody_d5a3e04a9e1a_28 2 "人民政府" true true = true := by decide
example : publicBody_d5a3e04a9e1a_28 2 "人民政府" true true = true := by decide
example : publicBody_d5a3e04a9e1a_28 1 "人民政府" true true = false := by decide
example : publicBody_d5a3e04a9e1a_28 3 "人民政府" true true = false := by decide
example : publicBody_d5a3e04a9e1a_28 2 "人民代表大会" true true = false := by decide
example : publicBody_d5a3e04a9e1a_28 2 "人民政府" false true = false := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十条（节选）　县级以上人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_6fa6cdae210a_10 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_6fa6cdae210a_10 (n : Nat) (b : String) :
    publicBody_6fa6cdae210a_10 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_6fa6cdae210a_10]
example : publicBody_6fa6cdae210a_10 2 "人民代表大会" true true = true := by decide
example : publicBody_6fa6cdae210a_10 4 "人民代表大会" true true = true := by decide
example : publicBody_6fa6cdae210a_10 1 "人民代表大会" true true = false := by decide
example : publicBody_6fa6cdae210a_10 5 "人民代表大会" true true = false := by decide
example : publicBody_6fa6cdae210a_10 2 "人民政府" true true = false := by decide
example : publicBody_6fa6cdae210a_10 2 "人民代表大会" false true = false := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十一条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_28b65dc24aef_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_28b65dc24aef_31 (n : Nat) (b : String) :
    publicBody_28b65dc24aef_31 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_28b65dc24aef_31]
example : publicBody_28b65dc24aef_31 1 "人民政府" true true = true := by decide
example : publicBody_28b65dc24aef_31 4 "人民政府" true true = true := by decide
example : publicBody_28b65dc24aef_31 0 "人民政府" true true = false := by decide
example : publicBody_28b65dc24aef_31 5 "人民政府" true true = false := by decide
example : publicBody_28b65dc24aef_31 1 "人民代表大会" true true = false := by decide
example : publicBody_28b65dc24aef_31 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
