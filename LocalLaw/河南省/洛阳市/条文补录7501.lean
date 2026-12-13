import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第九条（节选）　公园规划由市规划行政主管部门会同市园林行政主管部门、水行政主管部门编制，
会同机构与办理环节
-/
def check_2c8faa8e105d_9 : Rule :=
  ⟨"公园规划由市规划行政主管部门", "市园林行政主管部门、水行政主管部门", "编制", false⟩
theorem rule_2c8faa8e105d_9 (e : Evidence) :
    review check_2c8faa8e105d_9 e = .matched ↔ confirmed check_2c8faa8e105d_9 e :=
  matched_iff check_2c8faa8e105d_9 e
example : tests check_2c8faa8e105d_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
