import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十三条（节选）　县级以上人民政府有关部门
县级以上机关的属地与职能
-/
def jurisdiction_aa4864d0c08a_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_aa4864d0c08a_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aa4864d0c08a_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_aa4864d0c08a_23]
example : jurisdiction_aa4864d0c08a_23 true "人民政府" "有关部门" "县级" = true := by decide
example : jurisdiction_aa4864d0c08a_23 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_aa4864d0c08a_23 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_aa4864d0c08a_23 false "人民政府" "有关部门" "县级" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_eee1ab8ac9ee_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_eee1ab8ac9ee_4]
example : jurisdiction_eee1ab8ac9ee_4 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_eee1ab8ac9ee_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_4 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_4 false "人民政府" "机关本身" "县级" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十二条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_eee1ab8ac9ee_32 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_32 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_32 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_eee1ab8ac9ee_32]
example : jurisdiction_eee1ab8ac9ee_32 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_eee1ab8ac9ee_32 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_32 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_32 false "人民政府" "机关本身" "县级" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十三条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_eee1ab8ac9ee_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_eee1ab8ac9ee_33]
example : jurisdiction_eee1ab8ac9ee_33 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_eee1ab8ac9ee_33 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_33 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_33 false "人民政府" "机关本身" "县级" = false := by decide

end LocalLaw.Supplement
