import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十七条（节选）　本级人民代表大会主席
本地机关的归属和特定职务
-/
def jurisdiction_e99c62bae113_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["本级"])
theorem rule_e99c62bae113_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e99c62bae113_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_e99c62bae113_27]
example : jurisdiction_e99c62bae113_27 true "人民代表大会" "主席" "本级" = true := by decide
example : jurisdiction_e99c62bae113_27 true "人民代表大会" "主席" "其他层级" = false := by decide
example : jurisdiction_e99c62bae113_27 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_e99c62bae113_27 false "人民代表大会" "主席" "本级" = false := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十九条（节选）　本级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c747a087ce4a_49 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"])
theorem rule_c747a087ce4a_49 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c747a087ce4a_49 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_c747a087ce4a_49]
example : jurisdiction_c747a087ce4a_49 true "人民政府" "机关本身" "本级" = true := by decide
example : jurisdiction_c747a087ce4a_49 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c747a087ce4a_49 true "人民政府" "其他职务" "本级" = false := by decide
example : jurisdiction_c747a087ce4a_49 false "人民政府" "机关本身" "本级" = false := by decide

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第八条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_41920b4784ac_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_41920b4784ac_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_41920b4784ac_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_41920b4784ac_8]
example : jurisdiction_41920b4784ac_8 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_41920b4784ac_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_41920b4784ac_8 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_41920b4784ac_8 false "人民政府" "机关本身" "市" = false := by decide

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十一条（节选）　区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_38d40b066a52_41 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["区"])
theorem rule_38d40b066a52_41 (withinArea : Bool) (body seat level : String) :
    jurisdiction_38d40b066a52_41 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["区"] := by
  simp [jurisdiction_38d40b066a52_41]
example : jurisdiction_38d40b066a52_41 true "人民政府" "机关本身" "区" = true := by decide
example : jurisdiction_38d40b066a52_41 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_38d40b066a52_41 true "人民政府" "其他职务" "区" = false := by decide
example : jurisdiction_38d40b066a52_41 false "人民政府" "机关本身" "区" = false := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第五条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_fcc798a40ffb_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_fcc798a40ffb_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_fcc798a40ffb_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_fcc798a40ffb_5]
example : jurisdiction_fcc798a40ffb_5 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_fcc798a40ffb_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_fcc798a40ffb_5 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_fcc798a40ffb_5 false "人民政府" "机关本身" "市" = false := by decide

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二十三条（节选）　区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3c0366df0d92_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["区"])
theorem rule_3c0366df0d92_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3c0366df0d92_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["区"] := by
  simp [jurisdiction_3c0366df0d92_23]
example : jurisdiction_3c0366df0d92_23 true "人民政府" "机关本身" "区" = true := by decide
example : jurisdiction_3c0366df0d92_23 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3c0366df0d92_23 true "人民政府" "其他职务" "区" = false := by decide
example : jurisdiction_3c0366df0d92_23 false "人民政府" "机关本身" "区" = false := by decide

end LocalLaw.Supplement
