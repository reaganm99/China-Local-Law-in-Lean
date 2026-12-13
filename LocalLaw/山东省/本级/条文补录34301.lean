import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第七条（节选）　乡镇人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_f76d631a3164_7 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_f76d631a3164_7 (n : Nat) (b : String) :
    publicBody_f76d631a3164_7 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民代表大会" := by simp [publicBody_f76d631a3164_7]
example : publicBody_f76d631a3164_7 1 "人民代表大会" true true = true := by decide
example : publicBody_f76d631a3164_7 1 "人民代表大会" true true = true := by decide
example : publicBody_f76d631a3164_7 0 "人民代表大会" true true = false := by decide
example : publicBody_f76d631a3164_7 2 "人民代表大会" true true = false := by decide
example : publicBody_f76d631a3164_7 1 "人民政府" true true = false := by decide
example : publicBody_f76d631a3164_7 1 "人民代表大会" false true = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第五条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_ff7f1656ee46_5 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_ff7f1656ee46_5 (n : Nat) (b : String) :
    publicBody_ff7f1656ee46_5 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_ff7f1656ee46_5]
example : publicBody_ff7f1656ee46_5 2 "人民政府" true true = true := by decide
example : publicBody_ff7f1656ee46_5 4 "人民政府" true true = true := by decide
example : publicBody_ff7f1656ee46_5 1 "人民政府" true true = false := by decide
example : publicBody_ff7f1656ee46_5 5 "人民政府" true true = false := by decide
example : publicBody_ff7f1656ee46_5 2 "人民代表大会" true true = false := by decide
example : publicBody_ff7f1656ee46_5 2 "人民政府" false true = false := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第十八条（节选）　省人民代表大会常务委员会
政府或议事机关在地方层级中的位置
-/
def publicBody_97c81e100efc_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_97c81e100efc_18 (n : Nat) (b : String) :
    publicBody_97c81e100efc_18 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_97c81e100efc_18]
example : publicBody_97c81e100efc_18 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_97c81e100efc_18 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_97c81e100efc_18 3 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_97c81e100efc_18 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_97c81e100efc_18 4 "人民代表大会" true true = false := by decide
example : publicBody_97c81e100efc_18 4 "人民代表大会常务委员会" false true = false := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十三条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_766ff4c17d8e_13 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_766ff4c17d8e_13 (n : Nat) (b : String) :
    publicBody_766ff4c17d8e_13 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_766ff4c17d8e_13]
example : publicBody_766ff4c17d8e_13 2 "人民政府" true true = true := by decide
example : publicBody_766ff4c17d8e_13 4 "人民政府" true true = true := by decide
example : publicBody_766ff4c17d8e_13 1 "人民政府" true true = false := by decide
example : publicBody_766ff4c17d8e_13 5 "人民政府" true true = false := by decide
example : publicBody_766ff4c17d8e_13 2 "人民代表大会" true true = false := by decide
example : publicBody_766ff4c17d8e_13 2 "人民政府" false true = false := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十二条（节选）　乡镇人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_4a45af942e52_72 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_4a45af942e52_72 (n : Nat) (b : String) :
    publicBody_4a45af942e52_72 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_4a45af942e52_72]
example : publicBody_4a45af942e52_72 1 "人民政府" true true = true := by decide
example : publicBody_4a45af942e52_72 1 "人民政府" true true = true := by decide
example : publicBody_4a45af942e52_72 0 "人民政府" true true = false := by decide
example : publicBody_4a45af942e52_72 2 "人民政府" true true = false := by decide
example : publicBody_4a45af942e52_72 1 "人民代表大会" true true = false := by decide
example : publicBody_4a45af942e52_72 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
