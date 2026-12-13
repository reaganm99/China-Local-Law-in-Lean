import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七十条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_c378060d1ceb_70 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_c378060d1ceb_70 (n : Nat) (b : String) :
    publicBody_c378060d1ceb_70 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_c378060d1ceb_70]
example : publicBody_c378060d1ceb_70 4 "人民代表大会" true true = true := by decide
example : publicBody_c378060d1ceb_70 4 "人民代表大会" true true = true := by decide
example : publicBody_c378060d1ceb_70 3 "人民代表大会" true true = false := by decide
example : publicBody_c378060d1ceb_70 5 "人民代表大会" true true = false := by decide
example : publicBody_c378060d1ceb_70 4 "人民政府" true true = false := by decide
example : publicBody_c378060d1ceb_70 4 "人民代表大会" false true = false := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第六条（节选）　县级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_9ec180083ac7_6 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_9ec180083ac7_6 (n : Nat) (b : String) :
    publicBody_9ec180083ac7_6 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民代表大会" := by simp [publicBody_9ec180083ac7_6]
example : publicBody_9ec180083ac7_6 2 "人民代表大会" true true = true := by decide
example : publicBody_9ec180083ac7_6 2 "人民代表大会" true true = true := by decide
example : publicBody_9ec180083ac7_6 1 "人民代表大会" true true = false := by decide
example : publicBody_9ec180083ac7_6 3 "人民代表大会" true true = false := by decide
example : publicBody_9ec180083ac7_6 2 "人民政府" true true = false := by decide
example : publicBody_9ec180083ac7_6 2 "人民代表大会" false true = false := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_476f77a6b93b_2 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_476f77a6b93b_2 (n : Nat) (b : String) :
    publicBody_476f77a6b93b_2 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_476f77a6b93b_2]
example : publicBody_476f77a6b93b_2 1 "人民代表大会" true true = true := by decide
example : publicBody_476f77a6b93b_2 4 "人民代表大会" true true = true := by decide
example : publicBody_476f77a6b93b_2 0 "人民代表大会" true true = false := by decide
example : publicBody_476f77a6b93b_2 5 "人民代表大会" true true = false := by decide
example : publicBody_476f77a6b93b_2 1 "人民政府" true true = false := by decide
example : publicBody_476f77a6b93b_2 1 "人民代表大会" false true = false := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十六条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_8466f6c8c5a3_66 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_8466f6c8c5a3_66 (n : Nat) (b : String) :
    publicBody_8466f6c8c5a3_66 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_8466f6c8c5a3_66]
example : publicBody_8466f6c8c5a3_66 1 "人民政府" true true = true := by decide
example : publicBody_8466f6c8c5a3_66 4 "人民政府" true true = true := by decide
example : publicBody_8466f6c8c5a3_66 0 "人民政府" true true = false := by decide
example : publicBody_8466f6c8c5a3_66 5 "人民政府" true true = false := by decide
example : publicBody_8466f6c8c5a3_66 1 "人民代表大会" true true = false := by decide
example : publicBody_8466f6c8c5a3_66 1 "人民政府" false true = false := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第六条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_2076f8be197a_6 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_2076f8be197a_6 (n : Nat) (b : String) :
    publicBody_2076f8be197a_6 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_2076f8be197a_6]
example : publicBody_2076f8be197a_6 4 "人民政府" true true = true := by decide
example : publicBody_2076f8be197a_6 4 "人民政府" true true = true := by decide
example : publicBody_2076f8be197a_6 3 "人民政府" true true = false := by decide
example : publicBody_2076f8be197a_6 5 "人民政府" true true = false := by decide
example : publicBody_2076f8be197a_6 4 "人民代表大会" true true = false := by decide
example : publicBody_2076f8be197a_6 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
