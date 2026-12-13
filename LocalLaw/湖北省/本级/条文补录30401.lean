import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_90ef4a6a5fc5_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_90ef4a6a5fc5_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_90ef4a6a5fc5_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_90ef4a6a5fc5_37]
example : tierCheck_90ef4a6a5fc5_37 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_90ef4a6a5fc5_37 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_90ef4a6a5fc5_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_90ef4a6a5fc5_37 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第三十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a4ed74d30762_39 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a4ed74d30762_39 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a4ed74d30762_39 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a4ed74d30762_39]
example : tierCheck_a4ed74d30762_39 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a4ed74d30762_39 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a4ed74d30762_39 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a4ed74d30762_39 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二条（节选）　县级以上气象主管机构
县级以上地方机关的种类和层级
-/
def tierCheck_cb57d4479c58_2 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_cb57d4479c58_2 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_cb57d4479c58_2 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_cb57d4479c58_2]
example : tierCheck_cb57d4479c58_2 true true "气象主管机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_cb57d4479c58_2 true true "气象主管机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_cb57d4479c58_2 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_cb57d4479c58_2 true false "气象主管机构" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第四条（节选）　县级以上人民政府渔业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_0cb718d21210_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0cb718d21210_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0cb718d21210_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0cb718d21210_4]
example : tierCheck_0cb718d21210_4 true true "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0cb718d21210_4 true true "人民政府渔业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0cb718d21210_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0cb718d21210_4 true false "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_5354f9d80627_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5354f9d80627_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5354f9d80627_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5354f9d80627_22]
example : tierCheck_5354f9d80627_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5354f9d80627_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5354f9d80627_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5354f9d80627_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十七条（节选）　县级以上野生动物行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_5354f9d80627_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "野生动物行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5354f9d80627_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5354f9d80627_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "野生动物行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5354f9d80627_27]
example : tierCheck_5354f9d80627_27 true true "野生动物行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5354f9d80627_27 true true "野生动物行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5354f9d80627_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5354f9d80627_27 true false "野生动物行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1b3e925060c1_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1b3e925060c1_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1b3e925060c1_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1b3e925060c1_28]
example : tierCheck_1b3e925060c1_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1b3e925060c1_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1b3e925060c1_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1b3e925060c1_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c678db679fa1_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c678db679fa1_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c678db679fa1_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c678db679fa1_40]
example : tierCheck_c678db679fa1_40 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c678db679fa1_40 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c678db679fa1_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c678db679fa1_40 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0292a1a33743_41 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0292a1a33743_41 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0292a1a33743_41 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0292a1a33743_41]
example : tierCheck_0292a1a33743_41 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0292a1a33743_41 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0292a1a33743_41 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0292a1a33743_41 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十四条（节选）　县级以上地质矿产管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_5816917c217b_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "地质矿产管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5816917c217b_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5816917c217b_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "地质矿产管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5816917c217b_24]
example : tierCheck_5816917c217b_24 true true "地质矿产管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5816917c217b_24 true true "地质矿产管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5816917c217b_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5816917c217b_24 true false "地质矿产管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ebb28f10c8a3_9 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ebb28f10c8a3_9 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ebb28f10c8a3_9 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ebb28f10c8a3_9]
example : tierCheck_ebb28f10c8a3_9 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ebb28f10c8a3_9 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ebb28f10c8a3_9 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ebb28f10c8a3_9 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十一条（节选）　县级以上人民政府地震工作主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_2a344d7569b3_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2a344d7569b3_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2a344d7569b3_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2a344d7569b3_21]
example : tierCheck_2a344d7569b3_21 true true "人民政府地震工作主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2a344d7569b3_21 true true "人民政府地震工作主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2a344d7569b3_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2a344d7569b3_21 true false "人民政府地震工作主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
