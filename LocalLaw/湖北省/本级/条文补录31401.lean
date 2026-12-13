import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十二条（节选）　省人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_84590a6880d3_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_84590a6880d3_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_84590a6880d3_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_84590a6880d3_12]
example : jurisdiction_84590a6880d3_12 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_84590a6880d3_12 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_84590a6880d3_12 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_84590a6880d3_12 false "人民政府" "组成人员" "省" = false := by decide

end LocalLaw.Supplement
