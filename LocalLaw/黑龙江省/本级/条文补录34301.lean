import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十一条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_0637f9d1bc83_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_0637f9d1bc83_21 (n : Nat) (b : String) :
    publicBody_0637f9d1bc83_21 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_0637f9d1bc83_21]
example : publicBody_0637f9d1bc83_21 4 "人民代表大会" true true = true := by decide
example : publicBody_0637f9d1bc83_21 4 "人民代表大会" true true = true := by decide
example : publicBody_0637f9d1bc83_21 3 "人民代表大会" true true = false := by decide
example : publicBody_0637f9d1bc83_21 5 "人民代表大会" true true = false := by decide
example : publicBody_0637f9d1bc83_21 4 "人民政府" true true = false := by decide
example : publicBody_0637f9d1bc83_21 4 "人民代表大会" false true = false := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十八条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_9f51e910a6a9_38 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_9f51e910a6a9_38 (n : Nat) (b : String) :
    publicBody_9f51e910a6a9_38 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_9f51e910a6a9_38]
example : publicBody_9f51e910a6a9_38 2 "人民政府" true true = true := by decide
example : publicBody_9f51e910a6a9_38 2 "人民政府" true true = true := by decide
example : publicBody_9f51e910a6a9_38 1 "人民政府" true true = false := by decide
example : publicBody_9f51e910a6a9_38 3 "人民政府" true true = false := by decide
example : publicBody_9f51e910a6a9_38 2 "人民代表大会" true true = false := by decide
example : publicBody_9f51e910a6a9_38 2 "人民政府" false true = false := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十五条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d327951cded6_35 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d327951cded6_35 (n : Nat) (b : String) :
    publicBody_d327951cded6_35 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d327951cded6_35]
example : publicBody_d327951cded6_35 2 "人民政府" true true = true := by decide
example : publicBody_d327951cded6_35 4 "人民政府" true true = true := by decide
example : publicBody_d327951cded6_35 1 "人民政府" true true = false := by decide
example : publicBody_d327951cded6_35 5 "人民政府" true true = false := by decide
example : publicBody_d327951cded6_35 2 "人民代表大会" true true = false := by decide
example : publicBody_d327951cded6_35 2 "人民政府" false true = false := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_99e94f673fd2_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_99e94f673fd2_4 (n : Nat) (b : String) :
    publicBody_99e94f673fd2_4 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_99e94f673fd2_4]
example : publicBody_99e94f673fd2_4 2 "人民政府" true true = true := by decide
example : publicBody_99e94f673fd2_4 4 "人民政府" true true = true := by decide
example : publicBody_99e94f673fd2_4 1 "人民政府" true true = false := by decide
example : publicBody_99e94f673fd2_4 5 "人民政府" true true = false := by decide
example : publicBody_99e94f673fd2_4 2 "人民代表大会" true true = false := by decide
example : publicBody_99e94f673fd2_4 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
