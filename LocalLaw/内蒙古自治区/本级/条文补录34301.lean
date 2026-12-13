import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十九条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_f5708e579131_39 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f5708e579131_39 (n : Nat) (b : String) :
    publicBody_f5708e579131_39 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_f5708e579131_39]
example : publicBody_f5708e579131_39 4 "人民政府" true true = true := by decide
example : publicBody_f5708e579131_39 4 "人民政府" true true = true := by decide
example : publicBody_f5708e579131_39 3 "人民政府" true true = false := by decide
example : publicBody_f5708e579131_39 5 "人民政府" true true = false := by decide
example : publicBody_f5708e579131_39 4 "人民代表大会" true true = false := by decide
example : publicBody_f5708e579131_39 4 "人民政府" false true = false := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第十二条（节选）　县级以上人民代表大会常务委员会
政府或议事机关在地方层级中的位置
-/
def publicBody_db7642a8880c_12 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_db7642a8880c_12 (n : Nat) (b : String) :
    publicBody_db7642a8880c_12 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_db7642a8880c_12]
example : publicBody_db7642a8880c_12 2 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_db7642a8880c_12 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_db7642a8880c_12 1 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_db7642a8880c_12 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_db7642a8880c_12 2 "人民代表大会" true true = false := by decide
example : publicBody_db7642a8880c_12 2 "人民代表大会常务委员会" false true = false := by decide

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五十三条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_32c322bcd58d_53 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_32c322bcd58d_53 (n : Nat) (b : String) :
    publicBody_32c322bcd58d_53 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_32c322bcd58d_53]
example : publicBody_32c322bcd58d_53 4 "人民政府" true true = true := by decide
example : publicBody_32c322bcd58d_53 4 "人民政府" true true = true := by decide
example : publicBody_32c322bcd58d_53 3 "人民政府" true true = false := by decide
example : publicBody_32c322bcd58d_53 5 "人民政府" true true = false := by decide
example : publicBody_32c322bcd58d_53 4 "人民代表大会" true true = false := by decide
example : publicBody_32c322bcd58d_53 4 "人民政府" false true = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十二条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d307f81e550e_22 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d307f81e550e_22 (n : Nat) (b : String) :
    publicBody_d307f81e550e_22 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d307f81e550e_22]
example : publicBody_d307f81e550e_22 1 "人民政府" true true = true := by decide
example : publicBody_d307f81e550e_22 4 "人民政府" true true = true := by decide
example : publicBody_d307f81e550e_22 0 "人民政府" true true = false := by decide
example : publicBody_d307f81e550e_22 5 "人民政府" true true = false := by decide
example : publicBody_d307f81e550e_22 1 "人民代表大会" true true = false := by decide
example : publicBody_d307f81e550e_22 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
