import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第七十一条（节选）　县级以上人民政府中医药主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_4702428dd60a_71 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府中医药主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4702428dd60a_71 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4702428dd60a_71 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府中医药主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4702428dd60a_71]
example : tierCheck_4702428dd60a_71 true true "人民政府中医药主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4702428dd60a_71 true true "人民政府中医药主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4702428dd60a_71 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4702428dd60a_71 true false "人民政府中医药主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第三十一条（节选）　县级以上人民政府农业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_3e277fbdb6ae_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3e277fbdb6ae_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3e277fbdb6ae_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3e277fbdb6ae_31]
example : tierCheck_3e277fbdb6ae_31 true true "人民政府农业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3e277fbdb6ae_31 true true "人民政府农业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3e277fbdb6ae_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3e277fbdb6ae_31 true false "人民政府农业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第四十四条（节选）　县级以上人民政府渔业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_77cfc6987009_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_77cfc6987009_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_77cfc6987009_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_77cfc6987009_44]
example : tierCheck_77cfc6987009_44 true true "人民政府渔业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_77cfc6987009_44 true true "人民政府渔业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_77cfc6987009_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_77cfc6987009_44 true false "人民政府渔业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第九条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_dd21c7ed0347_9 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_dd21c7ed0347_9 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dd21c7ed0347_9 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_dd21c7ed0347_9]
example : tierCheck_dd21c7ed0347_9 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dd21c7ed0347_9 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_dd21c7ed0347_9 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dd21c7ed0347_9 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第六条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_e270f298d61e_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_e270f298d61e_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e270f298d61e_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_e270f298d61e_6]
example : tierCheck_e270f298d61e_6 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_e270f298d61e_6 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e270f298d61e_6 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_e270f298d61e_6 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第八条（节选）　上一级人民政府
上一级机关与直接上级的匹配
-/
def tierCheck_ac5a545a3520_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ directSuperior = some tier)
theorem rule_ac5a545a3520_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ac5a545a3520_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ directSuperior = some tier := by
  simp [tierCheck_ac5a545a3520_8]
example : tierCheck_ac5a545a3520_8 true true "人民政府" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_ac5a545a3520_8 true true "人民政府" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ac5a545a3520_8 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_ac5a545a3520_8 true false "人民政府" "地级" "县级" (some "地级") = false := by decide

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第三十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0cb752a9e8f6_36 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0cb752a9e8f6_36 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0cb752a9e8f6_36 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0cb752a9e8f6_36]
example : tierCheck_0cb752a9e8f6_36 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0cb752a9e8f6_36 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0cb752a9e8f6_36 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0cb752a9e8f6_36 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_662daf1c56b6_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_662daf1c56b6_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_662daf1c56b6_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_662daf1c56b6_12]
example : tierCheck_662daf1c56b6_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_662daf1c56b6_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_662daf1c56b6_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_662daf1c56b6_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_41498039b0bb_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_41498039b0bb_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_41498039b0bb_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_41498039b0bb_16]
example : tierCheck_41498039b0bb_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_41498039b0bb_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_41498039b0bb_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_41498039b0bb_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第八条（节选）　县级以上见义勇为工作管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_fd11b7e61055_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "见义勇为工作管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fd11b7e61055_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fd11b7e61055_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "见义勇为工作管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fd11b7e61055_8]
example : tierCheck_fd11b7e61055_8 true true "见义勇为工作管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fd11b7e61055_8 true true "见义勇为工作管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fd11b7e61055_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fd11b7e61055_8 true false "见义勇为工作管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e5c89c2fbe26_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e5c89c2fbe26_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e5c89c2fbe26_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e5c89c2fbe26_5]
example : tierCheck_e5c89c2fbe26_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e5c89c2fbe26_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e5c89c2fbe26_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e5c89c2fbe26_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e5c89c2fbe26_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e5c89c2fbe26_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e5c89c2fbe26_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e5c89c2fbe26_24]
example : tierCheck_e5c89c2fbe26_24 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e5c89c2fbe26_24 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e5c89c2fbe26_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e5c89c2fbe26_24 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十九条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_a817a50ad380_19 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_a817a50ad380_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a817a50ad380_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_a817a50ad380_19]
example : tierCheck_a817a50ad380_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a817a50ad380_19 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_a817a50ad380_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a817a50ad380_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_6cdc7d1cd61b_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_6cdc7d1cd61b_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_6cdc7d1cd61b_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_6cdc7d1cd61b_17]
example : tierCheck_6cdc7d1cd61b_17 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_6cdc7d1cd61b_17 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_6cdc7d1cd61b_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_6cdc7d1cd61b_17 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
