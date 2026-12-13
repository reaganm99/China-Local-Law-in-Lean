import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十九条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_4b8f453a6c21_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_4b8f453a6c21_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4b8f453a6c21_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_4b8f453a6c21_39]
example : jurisdiction_4b8f453a6c21_39 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_4b8f453a6c21_39 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_4b8f453a6c21_39 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_4b8f453a6c21_39 false "人民代表大会" "常委会" "省" = false := by decide

end LocalLaw.Supplement
