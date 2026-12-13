import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d5e54530b5b8_14 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d5e54530b5b8_14 (n : Nat) (b : String) :
    publicBody_d5e54530b5b8_14 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d5e54530b5b8_14]
example : publicBody_d5e54530b5b8_14 2 "人民政府" true true = true := by decide
example : publicBody_d5e54530b5b8_14 4 "人民政府" true true = true := by decide
example : publicBody_d5e54530b5b8_14 1 "人民政府" true true = false := by decide
example : publicBody_d5e54530b5b8_14 5 "人民政府" true true = false := by decide
example : publicBody_d5e54530b5b8_14 2 "人民代表大会" true true = false := by decide
example : publicBody_d5e54530b5b8_14 2 "人民政府" false true = false := by decide

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第八条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_8ced354526ef_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_8ced354526ef_8 (n : Nat) (b : String) :
    publicBody_8ced354526ef_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_8ced354526ef_8]
example : publicBody_8ced354526ef_8 4 "人民政府" true true = true := by decide
example : publicBody_8ced354526ef_8 4 "人民政府" true true = true := by decide
example : publicBody_8ced354526ef_8 3 "人民政府" true true = false := by decide
example : publicBody_8ced354526ef_8 5 "人民政府" true true = false := by decide
example : publicBody_8ced354526ef_8 4 "人民代表大会" true true = false := by decide
example : publicBody_8ced354526ef_8 4 "人民政府" false true = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十四条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_256171ac2db3_34 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_256171ac2db3_34 (n : Nat) (b : String) :
    publicBody_256171ac2db3_34 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_256171ac2db3_34]
example : publicBody_256171ac2db3_34 4 "人民政府" true true = true := by decide
example : publicBody_256171ac2db3_34 4 "人民政府" true true = true := by decide
example : publicBody_256171ac2db3_34 3 "人民政府" true true = false := by decide
example : publicBody_256171ac2db3_34 5 "人民政府" true true = false := by decide
example : publicBody_256171ac2db3_34 4 "人民代表大会" true true = false := by decide
example : publicBody_256171ac2db3_34 4 "人民政府" false true = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四十一条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_256171ac2db3_41 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_256171ac2db3_41 (n : Nat) (b : String) :
    publicBody_256171ac2db3_41 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_256171ac2db3_41]
example : publicBody_256171ac2db3_41 2 "人民政府" true true = true := by decide
example : publicBody_256171ac2db3_41 2 "人民政府" true true = true := by decide
example : publicBody_256171ac2db3_41 1 "人民政府" true true = false := by decide
example : publicBody_256171ac2db3_41 3 "人民政府" true true = false := by decide
example : publicBody_256171ac2db3_41 2 "人民代表大会" true true = false := by decide
example : publicBody_256171ac2db3_41 2 "人民政府" false true = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_da67b11b6fa3_5 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_da67b11b6fa3_5 (n : Nat) (b : String) :
    publicBody_da67b11b6fa3_5 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_da67b11b6fa3_5]
example : publicBody_da67b11b6fa3_5 1 "人民代表大会" true true = true := by decide
example : publicBody_da67b11b6fa3_5 4 "人民代表大会" true true = true := by decide
example : publicBody_da67b11b6fa3_5 0 "人民代表大会" true true = false := by decide
example : publicBody_da67b11b6fa3_5 5 "人民代表大会" true true = false := by decide
example : publicBody_da67b11b6fa3_5 1 "人民政府" true true = false := by decide
example : publicBody_da67b11b6fa3_5 1 "人民代表大会" false true = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十四条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_26f009961dfc_14 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_26f009961dfc_14 (n : Nat) (b : String) :
    publicBody_26f009961dfc_14 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_26f009961dfc_14]
example : publicBody_26f009961dfc_14 2 "人民政府" true true = true := by decide
example : publicBody_26f009961dfc_14 2 "人民政府" true true = true := by decide
example : publicBody_26f009961dfc_14 1 "人民政府" true true = false := by decide
example : publicBody_26f009961dfc_14 3 "人民政府" true true = false := by decide
example : publicBody_26f009961dfc_14 2 "人民代表大会" true true = false := by decide
example : publicBody_26f009961dfc_14 2 "人民政府" false true = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十七条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_1563c21dc89d_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_1563c21dc89d_17 (n : Nat) (b : String) :
    publicBody_1563c21dc89d_17 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_1563c21dc89d_17]
example : publicBody_1563c21dc89d_17 1 "人民政府" true true = true := by decide
example : publicBody_1563c21dc89d_17 4 "人民政府" true true = true := by decide
example : publicBody_1563c21dc89d_17 0 "人民政府" true true = false := by decide
example : publicBody_1563c21dc89d_17 5 "人民政府" true true = false := by decide
example : publicBody_1563c21dc89d_17 1 "人民代表大会" true true = false := by decide
example : publicBody_1563c21dc89d_17 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
