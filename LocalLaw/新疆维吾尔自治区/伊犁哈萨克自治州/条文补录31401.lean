import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十六条（节选）　自治州人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9a4910c22a0c_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"])
theorem rule_9a4910c22a0c_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a4910c22a0c_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"] := by
  simp [jurisdiction_9a4910c22a0c_16]
example : jurisdiction_9a4910c22a0c_16 true "人民政府" "机关本身" "自治州" = true := by decide
example : jurisdiction_9a4910c22a0c_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9a4910c22a0c_16 true "人民政府" "其他职务" "自治州" = false := by decide
example : jurisdiction_9a4910c22a0c_16 false "人民政府" "机关本身" "自治州" = false := by decide

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十九条（节选）　自治州人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9a4910c22a0c_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"])
theorem rule_9a4910c22a0c_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a4910c22a0c_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"] := by
  simp [jurisdiction_9a4910c22a0c_19]
example : jurisdiction_9a4910c22a0c_19 true "人民政府" "机关本身" "自治州" = true := by decide
example : jurisdiction_9a4910c22a0c_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9a4910c22a0c_19 true "人民政府" "其他职务" "自治州" = false := by decide
example : jurisdiction_9a4910c22a0c_19 false "人民政府" "机关本身" "自治州" = false := by decide

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第二十条（节选）　自治州人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9a4910c22a0c_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"])
theorem rule_9a4910c22a0c_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a4910c22a0c_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"] := by
  simp [jurisdiction_9a4910c22a0c_20]
example : jurisdiction_9a4910c22a0c_20 true "人民政府" "机关本身" "自治州" = true := by decide
example : jurisdiction_9a4910c22a0c_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9a4910c22a0c_20 true "人民政府" "其他职务" "自治州" = false := by decide
example : jurisdiction_9a4910c22a0c_20 false "人民政府" "机关本身" "自治州" = false := by decide

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十七条（节选）　自治州人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_276688aa370e_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"])
theorem rule_276688aa370e_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_276688aa370e_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治州"] := by
  simp [jurisdiction_276688aa370e_17]
example : jurisdiction_276688aa370e_17 true "人民政府" "机关本身" "自治州" = true := by decide
example : jurisdiction_276688aa370e_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_276688aa370e_17 true "人民政府" "其他职务" "自治州" = false := by decide
example : jurisdiction_276688aa370e_17 false "人民政府" "机关本身" "自治州" = false := by decide

end LocalLaw.Supplement
