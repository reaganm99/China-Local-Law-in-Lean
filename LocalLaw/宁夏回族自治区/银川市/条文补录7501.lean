import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第三十一条（节选）　市、县（区、市）机关事务管理部门应当会同住房保障、建设、商务、教育、卫生、文化等相关部门加强对既有公共建筑的运行节能管理，
会同机构与办理环节
-/
def check_7a9044e63150_31 : Rule :=
  ⟨"市、县（区、市）机关事务管理部门应当", "住房保障、建设、商务、教育、卫生、文化等相关部门", "加强对既有公共建筑的运行节能管理", false⟩
theorem rule_7a9044e63150_31 (e : Evidence) :
    review check_7a9044e63150_31 e = .matched ↔ confirmed check_7a9044e63150_31 e :=
  matched_iff check_7a9044e63150_31 e
example : tests check_7a9044e63150_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
