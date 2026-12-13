import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十条（节选）　滨河公园总体规划由市城市规划管理部门会同市滨河公园行政主管部门、水行政主管部门等部门编制，
会同机构与办理环节
-/
def check_2e5743afd033_10 : Rule :=
  ⟨"滨河公园总体规划由市城市规划管理部门", "市滨河公园行政主管部门、水行政主管部门等部门", "编制", false⟩
theorem rule_2e5743afd033_10 (e : Evidence) :
    review check_2e5743afd033_10 e = .matched ↔ confirmed check_2e5743afd033_10 e :=
  matched_iff check_2e5743afd033_10 e
example : tests check_2e5743afd033_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
