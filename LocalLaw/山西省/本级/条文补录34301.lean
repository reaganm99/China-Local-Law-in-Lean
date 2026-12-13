import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第九条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3a8f10ad27ae_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3a8f10ad27ae_9 (n : Nat) (b : String) :
    publicBody_3a8f10ad27ae_9 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_3a8f10ad27ae_9]
example : publicBody_3a8f10ad27ae_9 2 "人民政府" true true = true := by decide
example : publicBody_3a8f10ad27ae_9 4 "人民政府" true true = true := by decide
example : publicBody_3a8f10ad27ae_9 1 "人民政府" true true = false := by decide
example : publicBody_3a8f10ad27ae_9 5 "人民政府" true true = false := by decide
example : publicBody_3a8f10ad27ae_9 2 "人民代表大会" true true = false := by decide
example : publicBody_3a8f10ad27ae_9 2 "人民政府" false true = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十七条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_c3ed34ecc74f_37 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_c3ed34ecc74f_37 (n : Nat) (b : String) :
    publicBody_c3ed34ecc74f_37 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_c3ed34ecc74f_37]
example : publicBody_c3ed34ecc74f_37 2 "人民政府" true true = true := by decide
example : publicBody_c3ed34ecc74f_37 4 "人民政府" true true = true := by decide
example : publicBody_c3ed34ecc74f_37 1 "人民政府" true true = false := by decide
example : publicBody_c3ed34ecc74f_37 5 "人民政府" true true = false := by decide
example : publicBody_c3ed34ecc74f_37 2 "人民代表大会" true true = false := by decide
example : publicBody_c3ed34ecc74f_37 2 "人民政府" false true = false := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三十八条（节选）　乡（镇）人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_496b186005d9_38 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_496b186005d9_38 (n : Nat) (b : String) :
    publicBody_496b186005d9_38 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_496b186005d9_38]
example : publicBody_496b186005d9_38 1 "人民政府" true true = true := by decide
example : publicBody_496b186005d9_38 1 "人民政府" true true = true := by decide
example : publicBody_496b186005d9_38 0 "人民政府" true true = false := by decide
example : publicBody_496b186005d9_38 2 "人民政府" true true = false := by decide
example : publicBody_496b186005d9_38 1 "人民代表大会" true true = false := by decide
example : publicBody_496b186005d9_38 1 "人民政府" false true = false := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十八条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_f0dd1ae32a6b_58 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f0dd1ae32a6b_58 (n : Nat) (b : String) :
    publicBody_f0dd1ae32a6b_58 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_f0dd1ae32a6b_58]
example : publicBody_f0dd1ae32a6b_58 2 "人民政府" true true = true := by decide
example : publicBody_f0dd1ae32a6b_58 2 "人民政府" true true = true := by decide
example : publicBody_f0dd1ae32a6b_58 1 "人民政府" true true = false := by decide
example : publicBody_f0dd1ae32a6b_58 3 "人民政府" true true = false := by decide
example : publicBody_f0dd1ae32a6b_58 2 "人民代表大会" true true = false := by decide
example : publicBody_f0dd1ae32a6b_58 2 "人民政府" false true = false := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第五条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_dadaa28b07cc_5 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_dadaa28b07cc_5 (n : Nat) (b : String) :
    publicBody_dadaa28b07cc_5 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_dadaa28b07cc_5]
example : publicBody_dadaa28b07cc_5 2 "人民政府" true true = true := by decide
example : publicBody_dadaa28b07cc_5 4 "人民政府" true true = true := by decide
example : publicBody_dadaa28b07cc_5 1 "人民政府" true true = false := by decide
example : publicBody_dadaa28b07cc_5 5 "人民政府" true true = false := by decide
example : publicBody_dadaa28b07cc_5 2 "人民代表大会" true true = false := by decide
example : publicBody_dadaa28b07cc_5 2 "人民政府" false true = false := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_b45f786b6136_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b45f786b6136_8 (n : Nat) (b : String) :
    publicBody_b45f786b6136_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_b45f786b6136_8]
example : publicBody_b45f786b6136_8 4 "人民政府" true true = true := by decide
example : publicBody_b45f786b6136_8 4 "人民政府" true true = true := by decide
example : publicBody_b45f786b6136_8 3 "人民政府" true true = false := by decide
example : publicBody_b45f786b6136_8 5 "人民政府" true true = false := by decide
example : publicBody_b45f786b6136_8 4 "人民代表大会" true true = false := by decide
example : publicBody_b45f786b6136_8 4 "人民政府" false true = false := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十六条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_b45f786b6136_36 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b45f786b6136_36 (n : Nat) (b : String) :
    publicBody_b45f786b6136_36 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_b45f786b6136_36]
example : publicBody_b45f786b6136_36 4 "人民政府" true true = true := by decide
example : publicBody_b45f786b6136_36 4 "人民政府" true true = true := by decide
example : publicBody_b45f786b6136_36 3 "人民政府" true true = false := by decide
example : publicBody_b45f786b6136_36 5 "人民政府" true true = false := by decide
example : publicBody_b45f786b6136_36 4 "人民代表大会" true true = false := by decide
example : publicBody_b45f786b6136_36 4 "人民政府" false true = false := by decide

end LocalLaw.Supplement
