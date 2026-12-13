import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_06ea8b6e57bf_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_06ea8b6e57bf_3 (n : Nat) (b : String) :
    publicBody_06ea8b6e57bf_3 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_06ea8b6e57bf_3]
example : publicBody_06ea8b6e57bf_3 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_3 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_3 3 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_3 5 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_3 4 "人民代表大会" true true = false := by decide
example : publicBody_06ea8b6e57bf_3 4 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第八条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_06ea8b6e57bf_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_06ea8b6e57bf_8 (n : Nat) (b : String) :
    publicBody_06ea8b6e57bf_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_06ea8b6e57bf_8]
example : publicBody_06ea8b6e57bf_8 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_8 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_8 3 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_8 5 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_8 4 "人民代表大会" true true = false := by decide
example : publicBody_06ea8b6e57bf_8 4 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十三条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_06ea8b6e57bf_33 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_06ea8b6e57bf_33 (n : Nat) (b : String) :
    publicBody_06ea8b6e57bf_33 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_06ea8b6e57bf_33]
example : publicBody_06ea8b6e57bf_33 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_33 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_33 3 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_33 5 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_33 4 "人民代表大会" true true = false := by decide
example : publicBody_06ea8b6e57bf_33 4 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第五十条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_06ea8b6e57bf_50 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_06ea8b6e57bf_50 (n : Nat) (b : String) :
    publicBody_06ea8b6e57bf_50 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_06ea8b6e57bf_50]
example : publicBody_06ea8b6e57bf_50 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_50 4 "人民政府" true true = true := by decide
example : publicBody_06ea8b6e57bf_50 3 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_50 5 "人民政府" true true = false := by decide
example : publicBody_06ea8b6e57bf_50 4 "人民代表大会" true true = false := by decide
example : publicBody_06ea8b6e57bf_50 4 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十七条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_ba9b2324490a_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_ba9b2324490a_17 (n : Nat) (b : String) :
    publicBody_ba9b2324490a_17 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_ba9b2324490a_17]
example : publicBody_ba9b2324490a_17 2 "人民政府" true true = true := by decide
example : publicBody_ba9b2324490a_17 4 "人民政府" true true = true := by decide
example : publicBody_ba9b2324490a_17 1 "人民政府" true true = false := by decide
example : publicBody_ba9b2324490a_17 5 "人民政府" true true = false := by decide
example : publicBody_ba9b2324490a_17 2 "人民代表大会" true true = false := by decide
example : publicBody_ba9b2324490a_17 2 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十五条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_ff32757226c4_45 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_ff32757226c4_45 (n : Nat) (b : String) :
    publicBody_ff32757226c4_45 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_ff32757226c4_45]
example : publicBody_ff32757226c4_45 4 "人民政府" true true = true := by decide
example : publicBody_ff32757226c4_45 4 "人民政府" true true = true := by decide
example : publicBody_ff32757226c4_45 3 "人民政府" true true = false := by decide
example : publicBody_ff32757226c4_45 5 "人民政府" true true = false := by decide
example : publicBody_ff32757226c4_45 4 "人民代表大会" true true = false := by decide
example : publicBody_ff32757226c4_45 4 "人民政府" false true = false := by decide

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十九条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_ccf0a55f88fc_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_ccf0a55f88fc_29 (n : Nat) (b : String) :
    publicBody_ccf0a55f88fc_29 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_ccf0a55f88fc_29]
example : publicBody_ccf0a55f88fc_29 1 "人民政府" true true = true := by decide
example : publicBody_ccf0a55f88fc_29 4 "人民政府" true true = true := by decide
example : publicBody_ccf0a55f88fc_29 0 "人民政府" true true = false := by decide
example : publicBody_ccf0a55f88fc_29 5 "人民政府" true true = false := by decide
example : publicBody_ccf0a55f88fc_29 1 "人民代表大会" true true = false := by decide
example : publicBody_ccf0a55f88fc_29 1 "人民政府" false true = false := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_9964549933cd_34 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_9964549933cd_34 (n : Nat) (b : String) :
    publicBody_9964549933cd_34 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_9964549933cd_34]
example : publicBody_9964549933cd_34 2 "人民政府" true true = true := by decide
example : publicBody_9964549933cd_34 4 "人民政府" true true = true := by decide
example : publicBody_9964549933cd_34 1 "人民政府" true true = false := by decide
example : publicBody_9964549933cd_34 5 "人民政府" true true = false := by decide
example : publicBody_9964549933cd_34 2 "人民代表大会" true true = false := by decide
example : publicBody_9964549933cd_34 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
