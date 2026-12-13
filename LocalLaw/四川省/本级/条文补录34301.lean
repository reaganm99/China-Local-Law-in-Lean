import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第九条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_b7a8eaecd83d_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b7a8eaecd83d_9 (n : Nat) (b : String) :
    publicBody_b7a8eaecd83d_9 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_b7a8eaecd83d_9]
example : publicBody_b7a8eaecd83d_9 1 "人民代表大会" true true = true := by decide
example : publicBody_b7a8eaecd83d_9 4 "人民代表大会" true true = true := by decide
example : publicBody_b7a8eaecd83d_9 0 "人民代表大会" true true = false := by decide
example : publicBody_b7a8eaecd83d_9 5 "人民代表大会" true true = false := by decide
example : publicBody_b7a8eaecd83d_9 1 "人民政府" true true = false := by decide
example : publicBody_b7a8eaecd83d_9 1 "人民代表大会" false true = false := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_09cb5b8524e2_48 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_09cb5b8524e2_48 (n : Nat) (b : String) :
    publicBody_09cb5b8524e2_48 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_09cb5b8524e2_48]
example : publicBody_09cb5b8524e2_48 4 "人民政府" true true = true := by decide
example : publicBody_09cb5b8524e2_48 4 "人民政府" true true = true := by decide
example : publicBody_09cb5b8524e2_48 3 "人民政府" true true = false := by decide
example : publicBody_09cb5b8524e2_48 5 "人民政府" true true = false := by decide
example : publicBody_09cb5b8524e2_48 4 "人民代表大会" true true = false := by decide
example : publicBody_09cb5b8524e2_48 4 "人民政府" false true = false := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第十条（节选）　乡镇人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_54a20cbc41e7_10 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_54a20cbc41e7_10 (n : Nat) (b : String) :
    publicBody_54a20cbc41e7_10 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_54a20cbc41e7_10]
example : publicBody_54a20cbc41e7_10 1 "人民政府" true true = true := by decide
example : publicBody_54a20cbc41e7_10 1 "人民政府" true true = true := by decide
example : publicBody_54a20cbc41e7_10 0 "人民政府" true true = false := by decide
example : publicBody_54a20cbc41e7_10 2 "人民政府" true true = false := by decide
example : publicBody_54a20cbc41e7_10 1 "人民代表大会" true true = false := by decide
example : publicBody_54a20cbc41e7_10 1 "人民政府" false true = false := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第四条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_4e3d0b87b23a_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_4e3d0b87b23a_4 (n : Nat) (b : String) :
    publicBody_4e3d0b87b23a_4 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_4e3d0b87b23a_4]
example : publicBody_4e3d0b87b23a_4 2 "人民政府" true true = true := by decide
example : publicBody_4e3d0b87b23a_4 2 "人民政府" true true = true := by decide
example : publicBody_4e3d0b87b23a_4 1 "人民政府" true true = false := by decide
example : publicBody_4e3d0b87b23a_4 3 "人民政府" true true = false := by decide
example : publicBody_4e3d0b87b23a_4 2 "人民代表大会" true true = false := by decide
example : publicBody_4e3d0b87b23a_4 2 "人民政府" false true = false := by decide

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第六十二条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3442ad3a94db_62 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3442ad3a94db_62 (n : Nat) (b : String) :
    publicBody_3442ad3a94db_62 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_3442ad3a94db_62]
example : publicBody_3442ad3a94db_62 1 "人民政府" true true = true := by decide
example : publicBody_3442ad3a94db_62 4 "人民政府" true true = true := by decide
example : publicBody_3442ad3a94db_62 0 "人民政府" true true = false := by decide
example : publicBody_3442ad3a94db_62 5 "人民政府" true true = false := by decide
example : publicBody_3442ad3a94db_62 1 "人民代表大会" true true = false := by decide
example : publicBody_3442ad3a94db_62 1 "人民政府" false true = false := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第八条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_034771c40f9d_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_034771c40f9d_8 (n : Nat) (b : String) :
    publicBody_034771c40f9d_8 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_034771c40f9d_8]
example : publicBody_034771c40f9d_8 2 "人民政府" true true = true := by decide
example : publicBody_034771c40f9d_8 2 "人民政府" true true = true := by decide
example : publicBody_034771c40f9d_8 1 "人民政府" true true = false := by decide
example : publicBody_034771c40f9d_8 3 "人民政府" true true = false := by decide
example : publicBody_034771c40f9d_8 2 "人民代表大会" true true = false := by decide
example : publicBody_034771c40f9d_8 2 "人民政府" false true = false := by decide

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第三十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_f741a7a60715_30 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f741a7a60715_30 (n : Nat) (b : String) :
    publicBody_f741a7a60715_30 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_f741a7a60715_30]
example : publicBody_f741a7a60715_30 4 "人民政府" true true = true := by decide
example : publicBody_f741a7a60715_30 4 "人民政府" true true = true := by decide
example : publicBody_f741a7a60715_30 3 "人民政府" true true = false := by decide
example : publicBody_f741a7a60715_30 5 "人民政府" true true = false := by decide
example : publicBody_f741a7a60715_30 4 "人民代表大会" true true = false := by decide
example : publicBody_f741a7a60715_30 4 "人民政府" false true = false := by decide

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第四条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_98b3c83a6de2_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_98b3c83a6de2_4 (n : Nat) (b : String) :
    publicBody_98b3c83a6de2_4 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_98b3c83a6de2_4]
example : publicBody_98b3c83a6de2_4 1 "人民政府" true true = true := by decide
example : publicBody_98b3c83a6de2_4 4 "人民政府" true true = true := by decide
example : publicBody_98b3c83a6de2_4 0 "人民政府" true true = false := by decide
example : publicBody_98b3c83a6de2_4 5 "人民政府" true true = false := by decide
example : publicBody_98b3c83a6de2_4 1 "人民代表大会" true true = false := by decide
example : publicBody_98b3c83a6de2_4 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
