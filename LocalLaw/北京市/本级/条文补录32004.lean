import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第五条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_233cc09763ac_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_233cc09763ac_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_233cc09763ac_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_233cc09763ac_5]
example : jurisdiction_233cc09763ac_5 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_233cc09763ac_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_233cc09763ac_5 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_233cc09763ac_5 false "人民政府" "机关本身" "市" = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十七条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_233cc09763ac_37 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_233cc09763ac_37 (withinArea : Bool) (body seat level : String) :
    jurisdiction_233cc09763ac_37 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_233cc09763ac_37]
example : jurisdiction_233cc09763ac_37 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_233cc09763ac_37 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_233cc09763ac_37 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_233cc09763ac_37 false "人民政府" "机关本身" "市" = false := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第十四条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_51829f9577e9_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_51829f9577e9_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_51829f9577e9_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_51829f9577e9_14]
example : jurisdiction_51829f9577e9_14 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_51829f9577e9_14 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_51829f9577e9_14 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_51829f9577e9_14 false "人民政府" "机关本身" "市" = false := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c5e5fcb31220_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c5e5fcb31220_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c5e5fcb31220_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c5e5fcb31220_10]
example : jurisdiction_c5e5fcb31220_10 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c5e5fcb31220_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c5e5fcb31220_10 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c5e5fcb31220_10 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十三条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c5e5fcb31220_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c5e5fcb31220_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c5e5fcb31220_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c5e5fcb31220_13]
example : jurisdiction_c5e5fcb31220_13 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c5e5fcb31220_13 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c5e5fcb31220_13 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c5e5fcb31220_13 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
