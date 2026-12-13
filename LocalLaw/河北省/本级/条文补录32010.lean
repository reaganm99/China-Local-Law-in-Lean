import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_a614a187900b_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_a614a187900b_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a614a187900b_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_a614a187900b_6]
example : jurisdiction_a614a187900b_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_a614a187900b_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a614a187900b_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_a614a187900b_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第八条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_028a31227bda_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_028a31227bda_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_028a31227bda_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_028a31227bda_8]
example : jurisdiction_028a31227bda_8 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_028a31227bda_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_028a31227bda_8 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_028a31227bda_8 false "人民政府" "机关本身" "市" = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第十二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_028a31227bda_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_028a31227bda_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_028a31227bda_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_028a31227bda_12]
example : jurisdiction_028a31227bda_12 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_028a31227bda_12 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_028a31227bda_12 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_028a31227bda_12 false "人民政府" "机关本身" "省" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7b8bcce6671f_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_7b8bcce6671f_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7b8bcce6671f_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_7b8bcce6671f_6]
example : jurisdiction_7b8bcce6671f_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_7b8bcce6671f_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7b8bcce6671f_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_7b8bcce6671f_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十条（节选）　乡人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7b8bcce6671f_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡"])
theorem rule_7b8bcce6671f_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7b8bcce6671f_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡"] := by
  simp [jurisdiction_7b8bcce6671f_10]
example : jurisdiction_7b8bcce6671f_10 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_7b8bcce6671f_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7b8bcce6671f_10 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_7b8bcce6671f_10 false "人民政府" "机关本身" "乡" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7b8bcce6671f_32 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_7b8bcce6671f_32 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7b8bcce6671f_32 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_7b8bcce6671f_32]
example : jurisdiction_7b8bcce6671f_32 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_7b8bcce6671f_32 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7b8bcce6671f_32 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_7b8bcce6671f_32 false "人民政府" "机关本身" "省" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十三条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7b8bcce6671f_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_7b8bcce6671f_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7b8bcce6671f_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_7b8bcce6671f_33]
example : jurisdiction_7b8bcce6671f_33 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_7b8bcce6671f_33 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7b8bcce6671f_33 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_7b8bcce6671f_33 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
