import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十一条（节选）　乡（镇）人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_53829ec33b70_11 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_53829ec33b70_11 (n : Nat) (b : String) :
    publicBody_53829ec33b70_11 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_53829ec33b70_11]
example : publicBody_53829ec33b70_11 1 "人民政府" true true = true := by decide
example : publicBody_53829ec33b70_11 1 "人民政府" true true = true := by decide
example : publicBody_53829ec33b70_11 0 "人民政府" true true = false := by decide
example : publicBody_53829ec33b70_11 2 "人民政府" true true = false := by decide
example : publicBody_53829ec33b70_11 1 "人民代表大会" true true = false := by decide
example : publicBody_53829ec33b70_11 1 "人民政府" false true = false := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_4a7ff8c618e2_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_4a7ff8c618e2_3 (n : Nat) (b : String) :
    publicBody_4a7ff8c618e2_3 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_4a7ff8c618e2_3]
example : publicBody_4a7ff8c618e2_3 4 "人民代表大会" true true = true := by decide
example : publicBody_4a7ff8c618e2_3 4 "人民代表大会" true true = true := by decide
example : publicBody_4a7ff8c618e2_3 3 "人民代表大会" true true = false := by decide
example : publicBody_4a7ff8c618e2_3 5 "人民代表大会" true true = false := by decide
example : publicBody_4a7ff8c618e2_3 4 "人民政府" true true = false := by decide
example : publicBody_4a7ff8c618e2_3 4 "人民代表大会" false true = false := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_72943cdb3206_48 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_72943cdb3206_48 (n : Nat) (b : String) :
    publicBody_72943cdb3206_48 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_72943cdb3206_48]
example : publicBody_72943cdb3206_48 4 "人民政府" true true = true := by decide
example : publicBody_72943cdb3206_48 4 "人民政府" true true = true := by decide
example : publicBody_72943cdb3206_48 3 "人民政府" true true = false := by decide
example : publicBody_72943cdb3206_48 5 "人民政府" true true = false := by decide
example : publicBody_72943cdb3206_48 4 "人民代表大会" true true = false := by decide
example : publicBody_72943cdb3206_48 4 "人民政府" false true = false := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十二条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e6db9c955604_22 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e6db9c955604_22 (n : Nat) (b : String) :
    publicBody_e6db9c955604_22 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_e6db9c955604_22]
example : publicBody_e6db9c955604_22 2 "人民政府" true true = true := by decide
example : publicBody_e6db9c955604_22 2 "人民政府" true true = true := by decide
example : publicBody_e6db9c955604_22 1 "人民政府" true true = false := by decide
example : publicBody_e6db9c955604_22 3 "人民政府" true true = false := by decide
example : publicBody_e6db9c955604_22 2 "人民代表大会" true true = false := by decide
example : publicBody_e6db9c955604_22 2 "人民政府" false true = false := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十二条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e6db9c955604_42 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e6db9c955604_42 (n : Nat) (b : String) :
    publicBody_e6db9c955604_42 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e6db9c955604_42]
example : publicBody_e6db9c955604_42 4 "人民政府" true true = true := by decide
example : publicBody_e6db9c955604_42 4 "人民政府" true true = true := by decide
example : publicBody_e6db9c955604_42 3 "人民政府" true true = false := by decide
example : publicBody_e6db9c955604_42 5 "人民政府" true true = false := by decide
example : publicBody_e6db9c955604_42 4 "人民代表大会" true true = false := by decide
example : publicBody_e6db9c955604_42 4 "人民政府" false true = false := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十六条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_7e0768fe959d_36 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_7e0768fe959d_36 (n : Nat) (b : String) :
    publicBody_7e0768fe959d_36 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_7e0768fe959d_36]
example : publicBody_7e0768fe959d_36 2 "人民政府" true true = true := by decide
example : publicBody_7e0768fe959d_36 4 "人民政府" true true = true := by decide
example : publicBody_7e0768fe959d_36 1 "人民政府" true true = false := by decide
example : publicBody_7e0768fe959d_36 5 "人民政府" true true = false := by decide
example : publicBody_7e0768fe959d_36 2 "人民代表大会" true true = false := by decide
example : publicBody_7e0768fe959d_36 2 "人民政府" false true = false := by decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十五条（节选）　乡（镇）人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_3a2385d78f22_15 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3a2385d78f22_15 (n : Nat) (b : String) :
    publicBody_3a2385d78f22_15 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民代表大会" := by simp [publicBody_3a2385d78f22_15]
example : publicBody_3a2385d78f22_15 1 "人民代表大会" true true = true := by decide
example : publicBody_3a2385d78f22_15 1 "人民代表大会" true true = true := by decide
example : publicBody_3a2385d78f22_15 0 "人民代表大会" true true = false := by decide
example : publicBody_3a2385d78f22_15 2 "人民代表大会" true true = false := by decide
example : publicBody_3a2385d78f22_15 1 "人民政府" true true = false := by decide
example : publicBody_3a2385d78f22_15 1 "人民代表大会" false true = false := by decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十八条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3a2385d78f22_28 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3a2385d78f22_28 (n : Nat) (b : String) :
    publicBody_3a2385d78f22_28 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_3a2385d78f22_28]
example : publicBody_3a2385d78f22_28 1 "人民政府" true true = true := by decide
example : publicBody_3a2385d78f22_28 4 "人民政府" true true = true := by decide
example : publicBody_3a2385d78f22_28 0 "人民政府" true true = false := by decide
example : publicBody_3a2385d78f22_28 5 "人民政府" true true = false := by decide
example : publicBody_3a2385d78f22_28 1 "人民代表大会" true true = false := by decide
example : publicBody_3a2385d78f22_28 1 "人民政府" false true = false := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十六条（节选）　乡级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_861609c9625e_46 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_861609c9625e_46 (n : Nat) (b : String) :
    publicBody_861609c9625e_46 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_861609c9625e_46]
example : publicBody_861609c9625e_46 1 "人民政府" true true = true := by decide
example : publicBody_861609c9625e_46 1 "人民政府" true true = true := by decide
example : publicBody_861609c9625e_46 0 "人民政府" true true = false := by decide
example : publicBody_861609c9625e_46 2 "人民政府" true true = false := by decide
example : publicBody_861609c9625e_46 1 "人民代表大会" true true = false := by decide
example : publicBody_861609c9625e_46 1 "人民政府" false true = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十八条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_7b8bcce6671f_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_7b8bcce6671f_18 (n : Nat) (b : String) :
    publicBody_7b8bcce6671f_18 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_7b8bcce6671f_18]
example : publicBody_7b8bcce6671f_18 2 "人民政府" true true = true := by decide
example : publicBody_7b8bcce6671f_18 2 "人民政府" true true = true := by decide
example : publicBody_7b8bcce6671f_18 1 "人民政府" true true = false := by decide
example : publicBody_7b8bcce6671f_18 3 "人民政府" true true = false := by decide
example : publicBody_7b8bcce6671f_18 2 "人民代表大会" true true = false := by decide
example : publicBody_7b8bcce6671f_18 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
