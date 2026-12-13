import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十九条（节选）　自治区人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_0dc394c97bb9_19 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_0dc394c97bb9_19 (n : Nat) (b : String) :
    publicBody_0dc394c97bb9_19 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_0dc394c97bb9_19]
example : publicBody_0dc394c97bb9_19 4 "人民代表大会" true true = true := by decide
example : publicBody_0dc394c97bb9_19 4 "人民代表大会" true true = true := by decide
example : publicBody_0dc394c97bb9_19 3 "人民代表大会" true true = false := by decide
example : publicBody_0dc394c97bb9_19 5 "人民代表大会" true true = false := by decide
example : publicBody_0dc394c97bb9_19 4 "人民政府" true true = false := by decide
example : publicBody_0dc394c97bb9_19 4 "人民代表大会" false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第八条（节选）　自治区人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_46bc5766f329_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_46bc5766f329_8 (n : Nat) (b : String) :
    publicBody_46bc5766f329_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_46bc5766f329_8]
example : publicBody_46bc5766f329_8 4 "人民政府" true true = true := by decide
example : publicBody_46bc5766f329_8 4 "人民政府" true true = true := by decide
example : publicBody_46bc5766f329_8 3 "人民政府" true true = false := by decide
example : publicBody_46bc5766f329_8 5 "人民政府" true true = false := by decide
example : publicBody_46bc5766f329_8 4 "人民代表大会" true true = false := by decide
example : publicBody_46bc5766f329_8 4 "人民政府" false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_ffa403c61c12_2 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_ffa403c61c12_2 (n : Nat) (b : String) :
    publicBody_ffa403c61c12_2 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_ffa403c61c12_2]
example : publicBody_ffa403c61c12_2 1 "人民代表大会" true true = true := by decide
example : publicBody_ffa403c61c12_2 4 "人民代表大会" true true = true := by decide
example : publicBody_ffa403c61c12_2 0 "人民代表大会" true true = false := by decide
example : publicBody_ffa403c61c12_2 5 "人民代表大会" true true = false := by decide
example : publicBody_ffa403c61c12_2 1 "人民政府" true true = false := by decide
example : publicBody_ffa403c61c12_2 1 "人民代表大会" false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十九条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_a284f41ce930_19 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_a284f41ce930_19 (n : Nat) (b : String) :
    publicBody_a284f41ce930_19 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_a284f41ce930_19]
example : publicBody_a284f41ce930_19 2 "人民政府" true true = true := by decide
example : publicBody_a284f41ce930_19 4 "人民政府" true true = true := by decide
example : publicBody_a284f41ce930_19 1 "人民政府" true true = false := by decide
example : publicBody_a284f41ce930_19 5 "人民政府" true true = false := by decide
example : publicBody_a284f41ce930_19 2 "人民代表大会" true true = false := by decide
example : publicBody_a284f41ce930_19 2 "人民政府" false true = false := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十三条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e77a4d17dba5_13 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e77a4d17dba5_13 (n : Nat) (b : String) :
    publicBody_e77a4d17dba5_13 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_e77a4d17dba5_13]
example : publicBody_e77a4d17dba5_13 2 "人民政府" true true = true := by decide
example : publicBody_e77a4d17dba5_13 2 "人民政府" true true = true := by decide
example : publicBody_e77a4d17dba5_13 1 "人民政府" true true = false := by decide
example : publicBody_e77a4d17dba5_13 3 "人民政府" true true = false := by decide
example : publicBody_e77a4d17dba5_13 2 "人民代表大会" true true = false := by decide
example : publicBody_e77a4d17dba5_13 2 "人民政府" false true = false := by decide

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十四条（节选）　乡镇人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_cc06983fe49c_14 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_cc06983fe49c_14 (n : Nat) (b : String) :
    publicBody_cc06983fe49c_14 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民政府" := by simp [publicBody_cc06983fe49c_14]
example : publicBody_cc06983fe49c_14 1 "人民政府" true true = true := by decide
example : publicBody_cc06983fe49c_14 1 "人民政府" true true = true := by decide
example : publicBody_cc06983fe49c_14 0 "人民政府" true true = false := by decide
example : publicBody_cc06983fe49c_14 2 "人民政府" true true = false := by decide
example : publicBody_cc06983fe49c_14 1 "人民代表大会" true true = false := by decide
example : publicBody_cc06983fe49c_14 1 "人民政府" false true = false := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十三条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_50dd268ac7a5_13 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_50dd268ac7a5_13 (n : Nat) (b : String) :
    publicBody_50dd268ac7a5_13 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_50dd268ac7a5_13]
example : publicBody_50dd268ac7a5_13 1 "人民政府" true true = true := by decide
example : publicBody_50dd268ac7a5_13 4 "人民政府" true true = true := by decide
example : publicBody_50dd268ac7a5_13 0 "人民政府" true true = false := by decide
example : publicBody_50dd268ac7a5_13 5 "人民政府" true true = false := by decide
example : publicBody_50dd268ac7a5_13 1 "人民代表大会" true true = false := by decide
example : publicBody_50dd268ac7a5_13 1 "人民政府" false true = false := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三十二条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3d2ad24e5d8b_32 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3d2ad24e5d8b_32 (n : Nat) (b : String) :
    publicBody_3d2ad24e5d8b_32 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_3d2ad24e5d8b_32]
example : publicBody_3d2ad24e5d8b_32 2 "人民政府" true true = true := by decide
example : publicBody_3d2ad24e5d8b_32 2 "人民政府" true true = true := by decide
example : publicBody_3d2ad24e5d8b_32 1 "人民政府" true true = false := by decide
example : publicBody_3d2ad24e5d8b_32 3 "人民政府" true true = false := by decide
example : publicBody_3d2ad24e5d8b_32 2 "人民代表大会" true true = false := by decide
example : publicBody_3d2ad24e5d8b_32 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement
