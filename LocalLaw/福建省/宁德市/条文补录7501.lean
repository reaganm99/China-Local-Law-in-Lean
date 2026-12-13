import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十五条（节选）　畲族非物质文化遗产代表性项目的代表性传承人和保护单位的具体认定与管理办法，由本级人民政府文化行政主管部门会同民族事务部门制定。
会同机构与办理环节
-/
def check_d8a11a7b0d59_15 : Rule :=
  ⟨"畲族非物质文化遗产代表性项目的代表性传承人和保护单位的具体认定与管理办法，由本级人民政府文化行政主管部门", "民族事务部门", "制定", false⟩
theorem rule_d8a11a7b0d59_15 (e : Evidence) :
    review check_d8a11a7b0d59_15 e = .matched ↔ confirmed check_d8a11a7b0d59_15 e :=
  matched_iff check_d8a11a7b0d59_15 e
example : tests check_d8a11a7b0d59_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
