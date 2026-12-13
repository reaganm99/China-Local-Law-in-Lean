import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十九条（节选）　同级动物卫生监督机构
同级机关与参照层级的匹配
-/
def tierCheck_4a2c796ccf81_19 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "动物卫生监督机构" ∧ tier = reference)
theorem rule_4a2c796ccf81_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4a2c796ccf81_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "动物卫生监督机构" ∧ tier = reference := by
  simp [tierCheck_4a2c796ccf81_19]
example : tierCheck_4a2c796ccf81_19 true true "动物卫生监督机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4a2c796ccf81_19 true true "动物卫生监督机构" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_4a2c796ccf81_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4a2c796ccf81_19 true false "动物卫生监督机构" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_4a2c796ccf81_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4a2c796ccf81_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4a2c796ccf81_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4a2c796ccf81_22]
example : tierCheck_4a2c796ccf81_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4a2c796ccf81_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4a2c796ccf81_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4a2c796ccf81_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十七条（节选）　县级以上人民政府粮食和储备行政管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_1fdda9137c3d_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府粮食和储备行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1fdda9137c3d_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1fdda9137c3d_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府粮食和储备行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1fdda9137c3d_17]
example : tierCheck_1fdda9137c3d_17 true true "人民政府粮食和储备行政管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1fdda9137c3d_17 true true "人民政府粮食和储备行政管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1fdda9137c3d_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1fdda9137c3d_17 true false "人民政府粮食和储备行政管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十三条（节选）　县级以上人民政府土地行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_8cc958491582_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府土地行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8cc958491582_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8cc958491582_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府土地行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8cc958491582_33]
example : tierCheck_8cc958491582_33 true true "人民政府土地行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8cc958491582_33 true true "人民政府土地行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8cc958491582_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8cc958491582_33 true false "人民政府土地行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十六条（节选）　县级以上矿山安全行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_0e915245e41b_36 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "矿山安全行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0e915245e41b_36 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0e915245e41b_36 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "矿山安全行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0e915245e41b_36]
example : tierCheck_0e915245e41b_36 true true "矿山安全行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0e915245e41b_36 true true "矿山安全行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0e915245e41b_36 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0e915245e41b_36 true false "矿山安全行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第五条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_a9b58b671801_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_a9b58b671801_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a9b58b671801_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_a9b58b671801_5]
example : tierCheck_a9b58b671801_5 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_a9b58b671801_5 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a9b58b671801_5 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_a9b58b671801_5 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第九条（节选）　县级以上人民政府审计机关
县级以上地方机关的种类和层级
-/
def tierCheck_4fb2fbdb2a09_9 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府审计机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4fb2fbdb2a09_9 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4fb2fbdb2a09_9 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府审计机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4fb2fbdb2a09_9]
example : tierCheck_4fb2fbdb2a09_9 true true "人民政府审计机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4fb2fbdb2a09_9 true true "人民政府审计机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4fb2fbdb2a09_9 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4fb2fbdb2a09_9 true false "人民政府审计机关" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第六条（节选）　县级以上地方各级人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_03e8974e4416_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_03e8974e4416_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_03e8974e4416_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_03e8974e4416_6]
example : tierCheck_03e8974e4416_6 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_03e8974e4416_6 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_03e8974e4416_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_03e8974e4416_6 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十七条（节选）　县级以上人民政府市场监督管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_acb9fa39af93_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府市场监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_acb9fa39af93_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_acb9fa39af93_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府市场监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_acb9fa39af93_47]
example : tierCheck_acb9fa39af93_47 true true "人民政府市场监督管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_acb9fa39af93_47 true true "人民政府市场监督管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_acb9fa39af93_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_acb9fa39af93_47 true false "人民政府市场监督管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第三条（节选）　县级以上气象主管机构
县级以上地方机关的种类和层级
-/
def tierCheck_4f0ce48c8e81_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4f0ce48c8e81_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4f0ce48c8e81_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4f0ce48c8e81_3]
example : tierCheck_4f0ce48c8e81_3 true true "气象主管机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4f0ce48c8e81_3 true true "气象主管机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4f0ce48c8e81_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4f0ce48c8e81_3 true false "气象主管机构" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十九条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_26f009961dfc_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_26f009961dfc_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_26f009961dfc_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_26f009961dfc_19]
example : tierCheck_26f009961dfc_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_26f009961dfc_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_26f009961dfc_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_26f009961dfc_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十一条（节选）　县级以上人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_26f009961dfc_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_26f009961dfc_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_26f009961dfc_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_26f009961dfc_21]
example : tierCheck_26f009961dfc_21 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_26f009961dfc_21 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_26f009961dfc_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_26f009961dfc_21 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7927c0488fde_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7927c0488fde_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7927c0488fde_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7927c0488fde_26]
example : tierCheck_7927c0488fde_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7927c0488fde_26 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7927c0488fde_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7927c0488fde_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十三条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1c587638c036_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1c587638c036_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1c587638c036_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1c587638c036_33]
example : tierCheck_1c587638c036_33 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1c587638c036_33 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_33 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十八条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1c587638c036_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1c587638c036_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1c587638c036_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1c587638c036_38]
example : tierCheck_1c587638c036_38 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1c587638c036_38 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_38 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十二条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1c587638c036_42 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1c587638c036_42 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1c587638c036_42 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1c587638c036_42]
example : tierCheck_1c587638c036_42 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1c587638c036_42 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_42 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_42 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十四条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1c587638c036_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1c587638c036_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1c587638c036_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1c587638c036_44]
example : tierCheck_1c587638c036_44 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1c587638c036_44 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1c587638c036_44 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_719fa6e5c2d3_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_719fa6e5c2d3_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_719fa6e5c2d3_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_719fa6e5c2d3_44]
example : tierCheck_719fa6e5c2d3_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_719fa6e5c2d3_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_719fa6e5c2d3_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_719fa6e5c2d3_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十三条（节选）　县级以上人民政府交通运输主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_3e211e1dfab8_43 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3e211e1dfab8_43 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3e211e1dfab8_43 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3e211e1dfab8_43]
example : tierCheck_3e211e1dfab8_43 true true "人民政府交通运输主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3e211e1dfab8_43 true true "人民政府交通运输主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3e211e1dfab8_43 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3e211e1dfab8_43 true false "人民政府交通运输主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
