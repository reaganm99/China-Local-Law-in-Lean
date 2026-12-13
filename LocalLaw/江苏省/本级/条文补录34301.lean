import Std

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十三条（节选）　省人民代表大会常务委员会
政府或议事机关在地方层级中的位置
-/
def publicBody_e2fabd448f96_23 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_e2fabd448f96_23 (n : Nat) (b : String) :
    publicBody_e2fabd448f96_23 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_e2fabd448f96_23]
example : publicBody_e2fabd448f96_23 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_e2fabd448f96_23 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_e2fabd448f96_23 3 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_e2fabd448f96_23 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_e2fabd448f96_23 4 "人民代表大会" true true = false := by decide
example : publicBody_e2fabd448f96_23 4 "人民代表大会常务委员会" false true = false := by decide

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第四条（节选）　各级人大常委会
政府或议事机关在地方层级中的位置
-/
def publicBody_b945cfbd49e3_4 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会常务委员会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_b945cfbd49e3_4 (n : Nat) (b : String) :
    publicBody_b945cfbd49e3_4 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会常务委员会" := by simp [publicBody_b945cfbd49e3_4]
example : publicBody_b945cfbd49e3_4 1 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_b945cfbd49e3_4 4 "人民代表大会常务委员会" true true = true := by decide
example : publicBody_b945cfbd49e3_4 0 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_b945cfbd49e3_4 5 "人民代表大会常务委员会" true true = false := by decide
example : publicBody_b945cfbd49e3_4 1 "人民代表大会" true true = false := by decide
example : publicBody_b945cfbd49e3_4 1 "人民代表大会常务委员会" false true = false := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十七条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_85a0262c198f_17 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_85a0262c198f_17 (n : Nat) (b : String) :
    publicBody_85a0262c198f_17 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_85a0262c198f_17]
example : publicBody_85a0262c198f_17 1 "人民政府" true true = true := by decide
example : publicBody_85a0262c198f_17 4 "人民政府" true true = true := by decide
example : publicBody_85a0262c198f_17 0 "人民政府" true true = false := by decide
example : publicBody_85a0262c198f_17 5 "人民政府" true true = false := by decide
example : publicBody_85a0262c198f_17 1 "人民代表大会" true true = false := by decide
example : publicBody_85a0262c198f_17 1 "人民政府" false true = false := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第七十条（节选）　县级以上地方各级人民代表大会
政府或议事机关在地方层级中的位置
-/
def publicBody_85a0262c198f_70 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民代表大会" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_85a0262c198f_70 (n : Nat) (b : String) :
    publicBody_85a0262c198f_70 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民代表大会" := by simp [publicBody_85a0262c198f_70]
example : publicBody_85a0262c198f_70 2 "人民代表大会" true true = true := by decide
example : publicBody_85a0262c198f_70 4 "人民代表大会" true true = true := by decide
example : publicBody_85a0262c198f_70 1 "人民代表大会" true true = false := by decide
example : publicBody_85a0262c198f_70 5 "人民代表大会" true true = false := by decide
example : publicBody_85a0262c198f_70 2 "人民政府" true true = false := by decide
example : publicBody_85a0262c198f_70 2 "人民代表大会" false true = false := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二十一条（节选）　省人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_53d5586fa099_21 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (4 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_53d5586fa099_21 (n : Nat) (b : String) :
    publicBody_53d5586fa099_21 n b true true = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_53d5586fa099_21]
example : publicBody_53d5586fa099_21 4 "人民政府" true true = true := by decide
example : publicBody_53d5586fa099_21 4 "人民政府" true true = true := by decide
example : publicBody_53d5586fa099_21 3 "人民政府" true true = false := by decide
example : publicBody_53d5586fa099_21 5 "人民政府" true true = false := by decide
example : publicBody_53d5586fa099_21 4 "人民代表大会" true true = false := by decide
example : publicBody_53d5586fa099_21 4 "人民政府" false true = false := by decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十八条（节选）　各级人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_2f536304f663_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (1 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_2f536304f663_18 (n : Nat) (b : String) :
    publicBody_2f536304f663_18 n b true true = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_2f536304f663_18]
example : publicBody_2f536304f663_18 1 "人民政府" true true = true := by decide
example : publicBody_2f536304f663_18 4 "人民政府" true true = true := by decide
example : publicBody_2f536304f663_18 0 "人民政府" true true = false := by decide
example : publicBody_2f536304f663_18 5 "人民政府" true true = false := by decide
example : publicBody_2f536304f663_18 1 "人民代表大会" true true = false := by decide
example : publicBody_2f536304f663_18 1 "人民政府" false true = false := by decide

end LocalLaw.Supplement
