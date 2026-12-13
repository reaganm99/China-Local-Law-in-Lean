import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第八条（节选）　乡镇人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_337714c0de42_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 1 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_337714c0de42_8 (n : Nat) (b : String) :
    publicBody_337714c0de42_8 n b true true = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ b = "人民代表大会" := by simp [publicBody_337714c0de42_8]
example : publicBody_337714c0de42_8 1 "人民代表大会" true true = true := by decide
example : publicBody_337714c0de42_8 1 "人民代表大会" true true = true := by decide
example : publicBody_337714c0de42_8 0 "人民代表大会" true true = false := by decide
example : publicBody_337714c0de42_8 2 "人民代表大会" true true = false := by decide
example : publicBody_337714c0de42_8 1 "人民政府" true true = false := by decide
example : publicBody_337714c0de42_8 1 "人民代表大会" false true = false := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第四十三条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_e3d8dc5376ba_43 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e3d8dc5376ba_43 (n : Nat) (b : String) :
    publicBody_e3d8dc5376ba_43 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_e3d8dc5376ba_43]
example : publicBody_e3d8dc5376ba_43 2 "人民政府" true true = true := by decide
example : publicBody_e3d8dc5376ba_43 4 "人民政府" true true = true := by decide
example : publicBody_e3d8dc5376ba_43 1 "人民政府" true true = false := by decide
example : publicBody_e3d8dc5376ba_43 5 "人民政府" true true = false := by decide
example : publicBody_e3d8dc5376ba_43 2 "人民代表大会" true true = false := by decide
example : publicBody_e3d8dc5376ba_43 2 "人民政府" false true = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十七条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_896b435b3e96_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_896b435b3e96_17 (n : Nat) (b : String) :
    publicBody_896b435b3e96_17 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_896b435b3e96_17]
example : publicBody_896b435b3e96_17 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_17 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_17 3 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_17 5 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_17 4 "人民政府" true true = false := by decide
example : publicBody_896b435b3e96_17 4 "人民代表大会" false true = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十五条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_896b435b3e96_35 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_896b435b3e96_35 (n : Nat) (b : String) :
    publicBody_896b435b3e96_35 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_896b435b3e96_35]
example : publicBody_896b435b3e96_35 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_35 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_35 3 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_35 5 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_35 4 "人民政府" true true = false := by decide
example : publicBody_896b435b3e96_35 4 "人民代表大会" false true = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十九条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_896b435b3e96_39 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_896b435b3e96_39 (n : Nat) (b : String) :
    publicBody_896b435b3e96_39 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_896b435b3e96_39]
example : publicBody_896b435b3e96_39 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_39 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_39 3 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_39 5 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_39 4 "人民政府" true true = false := by decide
example : publicBody_896b435b3e96_39 4 "人民代表大会" false true = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十一条（节选）　省人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_896b435b3e96_41 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_896b435b3e96_41 (n : Nat) (b : String) :
    publicBody_896b435b3e96_41 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_896b435b3e96_41]
example : publicBody_896b435b3e96_41 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_41 4 "人民代表大会" true true = true := by decide
example : publicBody_896b435b3e96_41 3 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_41 5 "人民代表大会" true true = false := by decide
example : publicBody_896b435b3e96_41 4 "人民政府" true true = false := by decide
example : publicBody_896b435b3e96_41 4 "人民代表大会" false true = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第七条（节选）　省人大常委会
政府或议事机关在地方层级中的位置
-/
def publicBody_9dd387639822_7 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_9dd387639822_7 (n : Nat) (b : String) :
    publicBody_9dd387639822_7 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_9dd387639822_7]
example : publicBody_9dd387639822_7 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_9dd387639822_7 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_9dd387639822_7 3 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_9dd387639822_7 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_9dd387639822_7 4 "人民代表大会" true true = false := by decide
example : publicBody_9dd387639822_7 4 "人民代表大会常务委员会" false true = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_9dd387639822_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_9dd387639822_8 (n : Nat) (b : String) :
    publicBody_9dd387639822_8 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_9dd387639822_8]
example : publicBody_9dd387639822_8 4 "人民政府" true true = true := by decide
example : publicBody_9dd387639822_8 4 "人民政府" true true = true := by decide
example : publicBody_9dd387639822_8 3 "人民政府" true true = false := by decide
example : publicBody_9dd387639822_8 5 "人民政府" true true = false := by decide
example : publicBody_9dd387639822_8 4 "人民代表大会" true true = false := by decide
example : publicBody_9dd387639822_8 4 "人民政府" false true = false := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第九条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d11e8bc92dbf_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d11e8bc92dbf_9 (n : Nat) (b : String) :
    publicBody_d11e8bc92dbf_9 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d11e8bc92dbf_9]
example : publicBody_d11e8bc92dbf_9 2 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_9 4 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_9 1 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_9 5 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_9 2 "人民代表大会" true true = false := by decide
example : publicBody_d11e8bc92dbf_9 2 "人民政府" false true = false := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第二十条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d11e8bc92dbf_20 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d11e8bc92dbf_20 (n : Nat) (b : String) :
    publicBody_d11e8bc92dbf_20 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d11e8bc92dbf_20]
example : publicBody_d11e8bc92dbf_20 4 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_20 4 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_20 3 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_20 5 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_20 4 "人民代表大会" true true = false := by decide
example : publicBody_d11e8bc92dbf_20 4 "人民政府" false true = false := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第二十一条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d11e8bc92dbf_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d11e8bc92dbf_21 (n : Nat) (b : String) :
    publicBody_d11e8bc92dbf_21 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d11e8bc92dbf_21]
example : publicBody_d11e8bc92dbf_21 1 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_21 4 "人民政府" true true = true := by decide
example : publicBody_d11e8bc92dbf_21 0 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_21 5 "人民政府" true true = false := by decide
example : publicBody_d11e8bc92dbf_21 1 "人民代表大会" true true = false := by decide
example : publicBody_d11e8bc92dbf_21 1 "人民政府" false true = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十八条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_d7341324dec9_38 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_d7341324dec9_38 (n : Nat) (b : String) :
    publicBody_d7341324dec9_38 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_d7341324dec9_38]
example : publicBody_d7341324dec9_38 4 "人民政府" true true = true := by decide
example : publicBody_d7341324dec9_38 4 "人民政府" true true = true := by decide
example : publicBody_d7341324dec9_38 3 "人民政府" true true = false := by decide
example : publicBody_d7341324dec9_38 5 "人民政府" true true = false := by decide
example : publicBody_d7341324dec9_38 4 "人民代表大会" true true = false := by decide
example : publicBody_d7341324dec9_38 4 "人民政府" false true = false := by decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二十七条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3e23d8a78fae_27 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3e23d8a78fae_27 (n : Nat) (b : String) :
    publicBody_3e23d8a78fae_27 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_3e23d8a78fae_27]
example : publicBody_3e23d8a78fae_27 4 "人民政府" true true = true := by decide
example : publicBody_3e23d8a78fae_27 4 "人民政府" true true = true := by decide
example : publicBody_3e23d8a78fae_27 3 "人民政府" true true = false := by decide
example : publicBody_3e23d8a78fae_27 5 "人民政府" true true = false := by decide
example : publicBody_3e23d8a78fae_27 4 "人民代表大会" true true = false := by decide
example : publicBody_3e23d8a78fae_27 4 "人民政府" false true = false := by decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二条（节选）　各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_1ff4c66268bc_2 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_1ff4c66268bc_2 (n : Nat) (b : String) :
    publicBody_1ff4c66268bc_2 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_1ff4c66268bc_2]
example : publicBody_1ff4c66268bc_2 1 "人民代表大会" true true = true := by decide
example : publicBody_1ff4c66268bc_2 4 "人民代表大会" true true = true := by decide
example : publicBody_1ff4c66268bc_2 0 "人民代表大会" true true = false := by decide
example : publicBody_1ff4c66268bc_2 5 "人民代表大会" true true = false := by decide
example : publicBody_1ff4c66268bc_2 1 "人民政府" true true = false := by decide
example : publicBody_1ff4c66268bc_2 1 "人民代表大会" false true = false := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第二十一条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_78b7ebe0ec96_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_78b7ebe0ec96_21 (n : Nat) (b : String) :
    publicBody_78b7ebe0ec96_21 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_78b7ebe0ec96_21]
example : publicBody_78b7ebe0ec96_21 2 "人民政府" true true = true := by decide
example : publicBody_78b7ebe0ec96_21 4 "人民政府" true true = true := by decide
example : publicBody_78b7ebe0ec96_21 1 "人民政府" true true = false := by decide
example : publicBody_78b7ebe0ec96_21 5 "人民政府" true true = false := by decide
example : publicBody_78b7ebe0ec96_21 2 "人民代表大会" true true = false := by decide
example : publicBody_78b7ebe0ec96_21 2 "人民政府" false true = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第九条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_788e56ce49a4_9 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_788e56ce49a4_9 (n : Nat) (b : String) :
    publicBody_788e56ce49a4_9 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_788e56ce49a4_9]
example : publicBody_788e56ce49a4_9 1 "人民政府" true true = true := by decide
example : publicBody_788e56ce49a4_9 4 "人民政府" true true = true := by decide
example : publicBody_788e56ce49a4_9 0 "人民政府" true true = false := by decide
example : publicBody_788e56ce49a4_9 5 "人民政府" true true = false := by decide
example : publicBody_788e56ce49a4_9 1 "人民代表大会" true true = false := by decide
example : publicBody_788e56ce49a4_9 1 "人民政府" false true = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第四十六条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_49e360636412_46 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_49e360636412_46 (n : Nat) (b : String) :
    publicBody_49e360636412_46 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_49e360636412_46]
example : publicBody_49e360636412_46 2 "人民政府" true true = true := by decide
example : publicBody_49e360636412_46 4 "人民政府" true true = true := by decide
example : publicBody_49e360636412_46 1 "人民政府" true true = false := by decide
example : publicBody_49e360636412_46 5 "人民政府" true true = false := by decide
example : publicBody_49e360636412_46 2 "人民代表大会" true true = false := by decide
example : publicBody_49e360636412_46 2 "人民政府" false true = false := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_686679d1da66_3 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_686679d1da66_3 (n : Nat) (b : String) :
    publicBody_686679d1da66_3 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_686679d1da66_3]
example : publicBody_686679d1da66_3 1 "人民政府" true true = true := by decide
example : publicBody_686679d1da66_3 4 "人民政府" true true = true := by decide
example : publicBody_686679d1da66_3 0 "人民政府" true true = false := by decide
example : publicBody_686679d1da66_3 5 "人民政府" true true = false := by decide
example : publicBody_686679d1da66_3 1 "人民代表大会" true true = false := by decide
example : publicBody_686679d1da66_3 1 "人民政府" false true = false := by decide

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十四条（节选）　县级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_3fee857051a3_14 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 2 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_3fee857051a3_14 (n : Nat) (b : String) :
    publicBody_3fee857051a3_14 n b true true = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ b = "人民政府" := by simp [publicBody_3fee857051a3_14]
example : publicBody_3fee857051a3_14 2 "人民政府" true true = true := by decide
example : publicBody_3fee857051a3_14 2 "人民政府" true true = true := by decide
example : publicBody_3fee857051a3_14 1 "人民政府" true true = false := by decide
example : publicBody_3fee857051a3_14 3 "人民政府" true true = false := by decide
example : publicBody_3fee857051a3_14 2 "人民代表大会" true true = false := by decide
example : publicBody_3fee857051a3_14 2 "人民政府" false true = false := by decide

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第八条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_b7f3355d82a7_8 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b7f3355d82a7_8 (n : Nat) (b : String) :
    publicBody_b7f3355d82a7_8 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_b7f3355d82a7_8]
example : publicBody_b7f3355d82a7_8 1 "人民政府" true true = true := by decide
example : publicBody_b7f3355d82a7_8 4 "人民政府" true true = true := by decide
example : publicBody_b7f3355d82a7_8 0 "人民政府" true true = false := by decide
example : publicBody_b7f3355d82a7_8 5 "人民政府" true true = false := by decide
example : publicBody_b7f3355d82a7_8 1 "人民代表大会" true true = false := by decide
example : publicBody_b7f3355d82a7_8 1 "人民政府" false true = false := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十六条（节选）　县级以上人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_18f635aab24a_46 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_18f635aab24a_46 (n : Nat) (b : String) :
    publicBody_18f635aab24a_46 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_18f635aab24a_46]
example : publicBody_18f635aab24a_46 2 "人民代表大会" true true = true := by decide
example : publicBody_18f635aab24a_46 4 "人民代表大会" true true = true := by decide
example : publicBody_18f635aab24a_46 1 "人民代表大会" true true = false := by decide
example : publicBody_18f635aab24a_46 5 "人民代表大会" true true = false := by decide
example : publicBody_18f635aab24a_46 2 "人民政府" true true = false := by decide
example : publicBody_18f635aab24a_46 2 "人民代表大会" false true = false := by decide

end LocalLaw.Supplement
