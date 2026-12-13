import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十三条（节选）　市人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_c1021ec9d121_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["市"])
theorem rule_c1021ec9d121_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c1021ec9d121_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["市"] := by
  simp [jurisdiction_c1021ec9d121_13]
example : jurisdiction_c1021ec9d121_13 true "人民政府" "组成人员" "市" = true := by decide
example : jurisdiction_c1021ec9d121_13 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_c1021ec9d121_13 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_c1021ec9d121_13 false "人民政府" "组成人员" "市" = false := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十七条（节选）　县人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_347b81e41c5a_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县"])
theorem rule_347b81e41c5a_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_347b81e41c5a_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县"] := by
  simp [jurisdiction_347b81e41c5a_17]
example : jurisdiction_347b81e41c5a_17 true "人民政府" "机关本身" "县" = true := by decide
example : jurisdiction_347b81e41c5a_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_347b81e41c5a_17 true "人民政府" "其他职务" "县" = false := by decide
example : jurisdiction_347b81e41c5a_17 false "人民政府" "机关本身" "县" = false := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十二条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_347b81e41c5a_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_347b81e41c5a_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_347b81e41c5a_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_347b81e41c5a_22]
example : jurisdiction_347b81e41c5a_22 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_347b81e41c5a_22 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_347b81e41c5a_22 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_347b81e41c5a_22 false "人民政府" "机关本身" "市" = false := by decide

end LocalLaw.Supplement
