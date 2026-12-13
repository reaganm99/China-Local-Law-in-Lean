import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_3a8f10ad27ae_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3a8f10ad27ae_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3a8f10ad27ae_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3a8f10ad27ae_33]
example : tierCheck_3a8f10ad27ae_33 true true "人民政府农业农村主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3a8f10ad27ae_33 true true "人民政府农业农村主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3a8f10ad27ae_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3a8f10ad27ae_33 true false "人民政府农业农村主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二十一条（节选）　县级以上人大常委会
县级以上地方机关的种类和层级
-/
def tierCheck_53cb005f1437_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人大常委会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_53cb005f1437_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_53cb005f1437_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人大常委会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_53cb005f1437_21]
example : tierCheck_53cb005f1437_21 true true "人大常委会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_53cb005f1437_21 true true "人大常委会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_53cb005f1437_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_53cb005f1437_21 true false "人大常委会" "县级" "县级" (some "地级") = false := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a3f3f8843a0e_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a3f3f8843a0e_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a3f3f8843a0e_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a3f3f8843a0e_22]
example : tierCheck_a3f3f8843a0e_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a3f3f8843a0e_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a3f3f8843a0e_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a3f3f8843a0e_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十条（节选）　县级以上人民政府建设行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_b38087747f40_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府建设行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b38087747f40_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b38087747f40_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府建设行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b38087747f40_20]
example : tierCheck_b38087747f40_20 true true "人民政府建设行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b38087747f40_20 true true "人民政府建设行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b38087747f40_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b38087747f40_20 true false "人民政府建设行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十四条（节选）　县级以上机关事务管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_4f43aa8b1966_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "机关事务管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4f43aa8b1966_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4f43aa8b1966_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "机关事务管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4f43aa8b1966_24]
example : tierCheck_4f43aa8b1966_24 true true "机关事务管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4f43aa8b1966_24 true true "机关事务管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4f43aa8b1966_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4f43aa8b1966_24 true false "机关事务管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十八条（节选）　同级人民政府公安机关
同级机关与参照层级的匹配
-/
def tierCheck_71629d58bdc4_18 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier = reference)
theorem rule_71629d58bdc4_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_71629d58bdc4_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier = reference := by
  simp [tierCheck_71629d58bdc4_18]
example : tierCheck_71629d58bdc4_18 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_71629d58bdc4_18 true true "人民政府公安机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_71629d58bdc4_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_71629d58bdc4_18 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
