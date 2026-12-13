import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第四条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3954124550da_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_3954124550da_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3954124550da_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_3954124550da_4]
example : jurisdiction_3954124550da_4 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_3954124550da_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3954124550da_4 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_3954124550da_4 false "人民政府" "机关本身" "乡" = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_51d89eaec1fd_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_51d89eaec1fd_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_51d89eaec1fd_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_51d89eaec1fd_4]
example : jurisdiction_51d89eaec1fd_4 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_51d89eaec1fd_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_51d89eaec1fd_4 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_51d89eaec1fd_4 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第六条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_51d89eaec1fd_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_51d89eaec1fd_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_51d89eaec1fd_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_51d89eaec1fd_6]
example : jurisdiction_51d89eaec1fd_6 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_51d89eaec1fd_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_51d89eaec1fd_6 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_51d89eaec1fd_6 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第九条（节选）　设区的市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3c2745aeaba3_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"])
theorem rule_3c2745aeaba3_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3c2745aeaba3_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"] := by
  simp [jurisdiction_3c2745aeaba3_9]
example : jurisdiction_3c2745aeaba3_9 true "人民政府" "机关本身" "设区的市" = true := by decide
example : jurisdiction_3c2745aeaba3_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3c2745aeaba3_9 true "人民政府" "其他职务" "设区的市" = false := by decide
example : jurisdiction_3c2745aeaba3_9 false "人民政府" "机关本身" "设区的市" = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十九条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3c2745aeaba3_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_3c2745aeaba3_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3c2745aeaba3_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_3c2745aeaba3_19]
example : jurisdiction_3c2745aeaba3_19 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_3c2745aeaba3_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3c2745aeaba3_19 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_3c2745aeaba3_19 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第二十二条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3c2745aeaba3_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_3c2745aeaba3_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3c2745aeaba3_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_3c2745aeaba3_22]
example : jurisdiction_3c2745aeaba3_22 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_3c2745aeaba3_22 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3c2745aeaba3_22 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_3c2745aeaba3_22 false "人民政府" "机关本身" "乡" = false := by decide

end LocalLaw.Supplement
