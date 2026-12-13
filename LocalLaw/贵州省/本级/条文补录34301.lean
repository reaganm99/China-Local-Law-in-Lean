import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十九条（节选）　省人大常委会
政府或议事机关在地方层级中的位置
-/
def publicBody_50fde4d989b9_19 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_50fde4d989b9_19 (n : Nat) (b : String) :
    publicBody_50fde4d989b9_19 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_50fde4d989b9_19]
example : publicBody_50fde4d989b9_19 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_50fde4d989b9_19 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_50fde4d989b9_19 3 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_50fde4d989b9_19 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_50fde4d989b9_19 4 "人民代表大会" true true = false := by decide
example : publicBody_50fde4d989b9_19 4 "人民代表大会常务委员会" false true = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第五条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_73200ebca73d_5 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_73200ebca73d_5 (n : Nat) (b : String) :
    publicBody_73200ebca73d_5 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_73200ebca73d_5]
example : publicBody_73200ebca73d_5 4 "人民政府" true true = true := by decide
example : publicBody_73200ebca73d_5 4 "人民政府" true true = true := by decide
example : publicBody_73200ebca73d_5 3 "人民政府" true true = false := by decide
example : publicBody_73200ebca73d_5 5 "人民政府" true true = false := by decide
example : publicBody_73200ebca73d_5 4 "人民代表大会" true true = false := by decide
example : publicBody_73200ebca73d_5 4 "人民政府" false true = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第十二条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_73200ebca73d_12 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_73200ebca73d_12 (n : Nat) (b : String) :
    publicBody_73200ebca73d_12 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_73200ebca73d_12]
example : publicBody_73200ebca73d_12 2 "人民政府" true true = true := by decide
example : publicBody_73200ebca73d_12 4 "人民政府" true true = true := by decide
example : publicBody_73200ebca73d_12 1 "人民政府" true true = false := by decide
example : publicBody_73200ebca73d_12 5 "人民政府" true true = false := by decide
example : publicBody_73200ebca73d_12 2 "人民代表大会" true true = false := by decide
example : publicBody_73200ebca73d_12 2 "人民政府" false true = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十六条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_77cfc6987009_26 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_77cfc6987009_26 (n : Nat) (b : String) :
    publicBody_77cfc6987009_26 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_77cfc6987009_26]
example : publicBody_77cfc6987009_26 2 "人民政府" true true = true := by decide
example : publicBody_77cfc6987009_26 2 "人民政府" true true = true := by decide
example : publicBody_77cfc6987009_26 1 "人民政府" true true = false := by decide
example : publicBody_77cfc6987009_26 3 "人民政府" true true = false := by decide
example : publicBody_77cfc6987009_26 2 "人民代表大会" true true = false := by decide
example : publicBody_77cfc6987009_26 2 "人民政府" false true = false := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十七条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_26decd41d314_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_26decd41d314_17 (n : Nat) (b : String) :
    publicBody_26decd41d314_17 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_26decd41d314_17]
example : publicBody_26decd41d314_17 2 "人民政府" true true = true := by decide
example : publicBody_26decd41d314_17 4 "人民政府" true true = true := by decide
example : publicBody_26decd41d314_17 1 "人民政府" true true = false := by decide
example : publicBody_26decd41d314_17 5 "人民政府" true true = false := by decide
example : publicBody_26decd41d314_17 2 "人民代表大会" true true = false := by decide
example : publicBody_26decd41d314_17 2 "人民政府" false true = false := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十一条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_5cb2b48239ab_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_5cb2b48239ab_21 (n : Nat) (b : String) :
    publicBody_5cb2b48239ab_21 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_5cb2b48239ab_21]
example : publicBody_5cb2b48239ab_21 2 "人民政府" true true = true := by decide
example : publicBody_5cb2b48239ab_21 4 "人民政府" true true = true := by decide
example : publicBody_5cb2b48239ab_21 1 "人民政府" true true = false := by decide
example : publicBody_5cb2b48239ab_21 5 "人民政府" true true = false := by decide
example : publicBody_5cb2b48239ab_21 2 "人民代表大会" true true = false := by decide
example : publicBody_5cb2b48239ab_21 2 "人民政府" false true = false := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十七条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e5c89c2fbe26_37 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e5c89c2fbe26_37 (n : Nat) (b : String) :
    publicBody_e5c89c2fbe26_37 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e5c89c2fbe26_37]
example : publicBody_e5c89c2fbe26_37 2 "人民政府" true true = true := by decide
example : publicBody_e5c89c2fbe26_37 4 "人民政府" true true = true := by decide
example : publicBody_e5c89c2fbe26_37 1 "人民政府" true true = false := by decide
example : publicBody_e5c89c2fbe26_37 5 "人民政府" true true = false := by decide
example : publicBody_e5c89c2fbe26_37 2 "人民代表大会" true true = false := by decide
example : publicBody_e5c89c2fbe26_37 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
