import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十一条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_21da0d8f9015_31 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_21da0d8f9015_31 (n : Nat) (b : String) :
    publicBody_21da0d8f9015_31 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_21da0d8f9015_31]
example : publicBody_21da0d8f9015_31 4 "人民政府" true true = true := by decide
example : publicBody_21da0d8f9015_31 4 "人民政府" true true = true := by decide
example : publicBody_21da0d8f9015_31 3 "人民政府" true true = false := by decide
example : publicBody_21da0d8f9015_31 5 "人民政府" true true = false := by decide
example : publicBody_21da0d8f9015_31 4 "人民代表大会" true true = false := by decide
example : publicBody_21da0d8f9015_31 4 "人民政府" false true = false := by decide

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第九条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d7b5c707d80f_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d7b5c707d80f_9 (n : Nat) (b : String) :
    publicBody_d7b5c707d80f_9 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_d7b5c707d80f_9]
example : publicBody_d7b5c707d80f_9 2 "人民政府" true true = true := by decide
example : publicBody_d7b5c707d80f_9 2 "人民政府" true true = true := by decide
example : publicBody_d7b5c707d80f_9 1 "人民政府" true true = false := by decide
example : publicBody_d7b5c707d80f_9 3 "人民政府" true true = false := by decide
example : publicBody_d7b5c707d80f_9 2 "人民代表大会" true true = false := by decide
example : publicBody_d7b5c707d80f_9 2 "人民政府" false true = false := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十六条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_017f367cf7cb_16 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_017f367cf7cb_16 (n : Nat) (b : String) :
    publicBody_017f367cf7cb_16 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_017f367cf7cb_16]
example : publicBody_017f367cf7cb_16 4 "人民政府" true true = true := by decide
example : publicBody_017f367cf7cb_16 4 "人民政府" true true = true := by decide
example : publicBody_017f367cf7cb_16 3 "人民政府" true true = false := by decide
example : publicBody_017f367cf7cb_16 5 "人民政府" true true = false := by decide
example : publicBody_017f367cf7cb_16 4 "人民代表大会" true true = false := by decide
example : publicBody_017f367cf7cb_16 4 "人民政府" false true = false := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十二条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e7b1b9dea823_22 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e7b1b9dea823_22 (n : Nat) (b : String) :
    publicBody_e7b1b9dea823_22 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e7b1b9dea823_22]
example : publicBody_e7b1b9dea823_22 2 "人民政府" true true = true := by decide
example : publicBody_e7b1b9dea823_22 4 "人民政府" true true = true := by decide
example : publicBody_e7b1b9dea823_22 1 "人民政府" true true = false := by decide
example : publicBody_e7b1b9dea823_22 5 "人民政府" true true = false := by decide
example : publicBody_e7b1b9dea823_22 2 "人民代表大会" true true = false := by decide
example : publicBody_e7b1b9dea823_22 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
