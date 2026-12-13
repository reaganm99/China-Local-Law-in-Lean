import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_8f1bbb8eef54_10 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_8f1bbb8eef54_10 (n : Nat) (b : String) :
    publicBody_8f1bbb8eef54_10 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_8f1bbb8eef54_10]
example : publicBody_8f1bbb8eef54_10 4 "人民政府" true true = true := by decide
example : publicBody_8f1bbb8eef54_10 4 "人民政府" true true = true := by decide
example : publicBody_8f1bbb8eef54_10 3 "人民政府" true true = false := by decide
example : publicBody_8f1bbb8eef54_10 5 "人民政府" true true = false := by decide
example : publicBody_8f1bbb8eef54_10 4 "人民代表大会" true true = false := by decide
example : publicBody_8f1bbb8eef54_10 4 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第六十条（节选）　自治区人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_f8fbae7d799a_60 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f8fbae7d799a_60 (n : Nat) (b : String) :
    publicBody_f8fbae7d799a_60 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_f8fbae7d799a_60]
example : publicBody_f8fbae7d799a_60 4 "人民代表大会" true true = true := by decide
example : publicBody_f8fbae7d799a_60 4 "人民代表大会" true true = true := by decide
example : publicBody_f8fbae7d799a_60 3 "人民代表大会" true true = false := by decide
example : publicBody_f8fbae7d799a_60 5 "人民代表大会" true true = false := by decide
example : publicBody_f8fbae7d799a_60 4 "人民政府" true true = false := by decide
example : publicBody_f8fbae7d799a_60 4 "人民代表大会" false true = false := by decide

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十七条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_651d17aa03ad_67 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_651d17aa03ad_67 (n : Nat) (b : String) :
    publicBody_651d17aa03ad_67 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_651d17aa03ad_67]
example : publicBody_651d17aa03ad_67 4 "人民政府" true true = true := by decide
example : publicBody_651d17aa03ad_67 4 "人民政府" true true = true := by decide
example : publicBody_651d17aa03ad_67 3 "人民政府" true true = false := by decide
example : publicBody_651d17aa03ad_67 5 "人民政府" true true = false := by decide
example : publicBody_651d17aa03ad_67 4 "人民代表大会" true true = false := by decide
example : publicBody_651d17aa03ad_67 4 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第四条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_949a73e321a1_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_949a73e321a1_4 (n : Nat) (b : String) :
    publicBody_949a73e321a1_4 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_949a73e321a1_4]
example : publicBody_949a73e321a1_4 2 "人民政府" true true = true := by decide
example : publicBody_949a73e321a1_4 4 "人民政府" true true = true := by decide
example : publicBody_949a73e321a1_4 1 "人民政府" true true = false := by decide
example : publicBody_949a73e321a1_4 5 "人民政府" true true = false := by decide
example : publicBody_949a73e321a1_4 2 "人民代表大会" true true = false := by decide
example : publicBody_949a73e321a1_4 2 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十八条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_63e1be03f22c_28 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_63e1be03f22c_28 (n : Nat) (b : String) :
    publicBody_63e1be03f22c_28 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_63e1be03f22c_28]
example : publicBody_63e1be03f22c_28 2 "人民政府" true true = true := by decide
example : publicBody_63e1be03f22c_28 2 "人民政府" true true = true := by decide
example : publicBody_63e1be03f22c_28 1 "人民政府" true true = false := by decide
example : publicBody_63e1be03f22c_28 3 "人民政府" true true = false := by decide
example : publicBody_63e1be03f22c_28 2 "人民代表大会" true true = false := by decide
example : publicBody_63e1be03f22c_28 2 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十九条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_63e1be03f22c_29 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_63e1be03f22c_29 (n : Nat) (b : String) :
    publicBody_63e1be03f22c_29 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_63e1be03f22c_29]
example : publicBody_63e1be03f22c_29 2 "人民政府" true true = true := by decide
example : publicBody_63e1be03f22c_29 2 "人民政府" true true = true := by decide
example : publicBody_63e1be03f22c_29 1 "人民政府" true true = false := by decide
example : publicBody_63e1be03f22c_29 3 "人民政府" true true = false := by decide
example : publicBody_63e1be03f22c_29 2 "人民代表大会" true true = false := by decide
example : publicBody_63e1be03f22c_29 2 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十五条（节选）　县人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e7cb6bfaa6d1_25 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e7cb6bfaa6d1_25 (n : Nat) (b : String) :
    publicBody_e7cb6bfaa6d1_25 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_e7cb6bfaa6d1_25]
example : publicBody_e7cb6bfaa6d1_25 2 "人民政府" true true = true := by decide
example : publicBody_e7cb6bfaa6d1_25 2 "人民政府" true true = true := by decide
example : publicBody_e7cb6bfaa6d1_25 1 "人民政府" true true = false := by decide
example : publicBody_e7cb6bfaa6d1_25 3 "人民政府" true true = false := by decide
example : publicBody_e7cb6bfaa6d1_25 2 "人民代表大会" true true = false := by decide
example : publicBody_e7cb6bfaa6d1_25 2 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_4d2536d2ddb1_10 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_4d2536d2ddb1_10 (n : Nat) (b : String) :
    publicBody_4d2536d2ddb1_10 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_4d2536d2ddb1_10]
example : publicBody_4d2536d2ddb1_10 2 "人民政府" true true = true := by decide
example : publicBody_4d2536d2ddb1_10 4 "人民政府" true true = true := by decide
example : publicBody_4d2536d2ddb1_10 1 "人民政府" true true = false := by decide
example : publicBody_4d2536d2ddb1_10 5 "人民政府" true true = false := by decide
example : publicBody_4d2536d2ddb1_10 2 "人民代表大会" true true = false := by decide
example : publicBody_4d2536d2ddb1_10 2 "人民政府" false true = false := by decide

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十八条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_411e0661be46_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_411e0661be46_18 (n : Nat) (b : String) :
    publicBody_411e0661be46_18 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_411e0661be46_18]
example : publicBody_411e0661be46_18 2 "人民政府" true true = true := by decide
example : publicBody_411e0661be46_18 4 "人民政府" true true = true := by decide
example : publicBody_411e0661be46_18 1 "人民政府" true true = false := by decide
example : publicBody_411e0661be46_18 5 "人民政府" true true = false := by decide
example : publicBody_411e0661be46_18 2 "人民代表大会" true true = false := by decide
example : publicBody_411e0661be46_18 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
