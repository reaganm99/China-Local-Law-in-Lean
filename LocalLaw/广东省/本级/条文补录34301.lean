import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第三十一条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_6697d04bee62_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_6697d04bee62_31 (n : Nat) (b : String) :
    publicBody_6697d04bee62_31 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_6697d04bee62_31]
example : publicBody_6697d04bee62_31 2 "人民政府" true true = true := by decide
example : publicBody_6697d04bee62_31 4 "人民政府" true true = true := by decide
example : publicBody_6697d04bee62_31 1 "人民政府" true true = false := by decide
example : publicBody_6697d04bee62_31 5 "人民政府" true true = false := by decide
example : publicBody_6697d04bee62_31 2 "人民代表大会" true true = false := by decide
example : publicBody_6697d04bee62_31 2 "人民政府" false true = false := by decide

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_2be31e462720_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_2be31e462720_8 (n : Nat) (b : String) :
    publicBody_2be31e462720_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_2be31e462720_8]
example : publicBody_2be31e462720_8 4 "人民政府" true true = true := by decide
example : publicBody_2be31e462720_8 4 "人民政府" true true = true := by decide
example : publicBody_2be31e462720_8 3 "人民政府" true true = false := by decide
example : publicBody_2be31e462720_8 5 "人民政府" true true = false := by decide
example : publicBody_2be31e462720_8 4 "人民代表大会" true true = false := by decide
example : publicBody_2be31e462720_8 4 "人民政府" false true = false := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十六条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_50cc24033005_36 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_50cc24033005_36 (n : Nat) (b : String) :
    publicBody_50cc24033005_36 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_50cc24033005_36]
example : publicBody_50cc24033005_36 1 "人民代表大会" true true = true := by decide
example : publicBody_50cc24033005_36 4 "人民代表大会" true true = true := by decide
example : publicBody_50cc24033005_36 0 "人民代表大会" true true = false := by decide
example : publicBody_50cc24033005_36 5 "人民代表大会" true true = false := by decide
example : publicBody_50cc24033005_36 1 "人民政府" true true = false := by decide
example : publicBody_50cc24033005_36 1 "人民代表大会" false true = false := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_effc2d126e0f_40 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_effc2d126e0f_40 (n : Nat) (b : String) :
    publicBody_effc2d126e0f_40 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_effc2d126e0f_40]
example : publicBody_effc2d126e0f_40 1 "人民政府" true true = true := by decide
example : publicBody_effc2d126e0f_40 4 "人民政府" true true = true := by decide
example : publicBody_effc2d126e0f_40 0 "人民政府" true true = false := by decide
example : publicBody_effc2d126e0f_40 5 "人民政府" true true = false := by decide
example : publicBody_effc2d126e0f_40 1 "人民代表大会" true true = false := by decide
example : publicBody_effc2d126e0f_40 1 "人民政府" false true = false := by decide

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十八条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_1606ed57b61b_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_1606ed57b61b_18 (n : Nat) (b : String) :
    publicBody_1606ed57b61b_18 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_1606ed57b61b_18]
example : publicBody_1606ed57b61b_18 2 "人民政府" true true = true := by decide
example : publicBody_1606ed57b61b_18 4 "人民政府" true true = true := by decide
example : publicBody_1606ed57b61b_18 1 "人民政府" true true = false := by decide
example : publicBody_1606ed57b61b_18 5 "人民政府" true true = false := by decide
example : publicBody_1606ed57b61b_18 2 "人民代表大会" true true = false := by decide
example : publicBody_1606ed57b61b_18 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
