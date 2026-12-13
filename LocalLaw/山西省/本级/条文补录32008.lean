import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十六条（节选）　各级政府
地方机关的辖区与机构类别
-/
def jurisdiction_ca579b765dad_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_ca579b765dad_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ca579b765dad_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_ca579b765dad_16]
example : jurisdiction_ca579b765dad_16 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_ca579b765dad_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_ca579b765dad_16 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_ca579b765dad_16 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_aa4864d0c08a_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_aa4864d0c08a_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aa4864d0c08a_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_aa4864d0c08a_4]
example : jurisdiction_aa4864d0c08a_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_aa4864d0c08a_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_aa4864d0c08a_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_aa4864d0c08a_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第六条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_aa4864d0c08a_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_aa4864d0c08a_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aa4864d0c08a_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_aa4864d0c08a_6]
example : jurisdiction_aa4864d0c08a_6 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_aa4864d0c08a_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_aa4864d0c08a_6 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_aa4864d0c08a_6 false "人民政府" "机关本身" "乡" = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_aa4864d0c08a_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_aa4864d0c08a_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aa4864d0c08a_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_aa4864d0c08a_25]
example : jurisdiction_aa4864d0c08a_25 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_aa4864d0c08a_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_aa4864d0c08a_25 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_aa4864d0c08a_25 false "人民政府" "机关本身" "省" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第五条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_eee1ab8ac9ee_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_eee1ab8ac9ee_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_eee1ab8ac9ee_5]
example : jurisdiction_eee1ab8ac9ee_5 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_eee1ab8ac9ee_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_5 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_eee1ab8ac9ee_5 false "人民政府" "机关本身" "市" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十二条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_eee1ab8ac9ee_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_eee1ab8ac9ee_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_eee1ab8ac9ee_12]
example : jurisdiction_eee1ab8ac9ee_12 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_eee1ab8ac9ee_12 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_12 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_eee1ab8ac9ee_12 false "人民政府" "机关本身" "市" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_eee1ab8ac9ee_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_eee1ab8ac9ee_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_eee1ab8ac9ee_22]
example : jurisdiction_eee1ab8ac9ee_22 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_eee1ab8ac9ee_22 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_22 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_eee1ab8ac9ee_22 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第九条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c3ed34ecc74f_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c3ed34ecc74f_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c3ed34ecc74f_9]
example : jurisdiction_c3ed34ecc74f_9 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c3ed34ecc74f_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c3ed34ecc74f_9 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c3ed34ecc74f_9 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c3ed34ecc74f_42 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_42 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c3ed34ecc74f_42 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c3ed34ecc74f_42]
example : jurisdiction_c3ed34ecc74f_42 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c3ed34ecc74f_42 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c3ed34ecc74f_42 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c3ed34ecc74f_42 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c3ed34ecc74f_47 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_c3ed34ecc74f_47 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c3ed34ecc74f_47 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c3ed34ecc74f_47]
example : jurisdiction_c3ed34ecc74f_47 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_c3ed34ecc74f_47 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c3ed34ecc74f_47 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_c3ed34ecc74f_47 false "人民政府" "机关本身" "省" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c3ed34ecc74f_49 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_c3ed34ecc74f_49 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c3ed34ecc74f_49 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c3ed34ecc74f_49]
example : jurisdiction_c3ed34ecc74f_49 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_c3ed34ecc74f_49 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c3ed34ecc74f_49 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_c3ed34ecc74f_49 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
