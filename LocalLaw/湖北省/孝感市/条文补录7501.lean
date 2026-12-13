import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十二条（节选）　市级饮用水水源保护区的划定，由市生态环境主管部门会同水利、城乡建设等主管部门拟定方案，
会同机构与办理环节
-/
def check_0e4efea901d2_12 : Rule :=
  ⟨"市级饮用水水源保护区的划定，由市生态环境主管部门", "水利、城乡建设等主管部门", "拟定方案", false⟩
theorem rule_0e4efea901d2_12 (e : Evidence) :
    review check_0e4efea901d2_12 e = .matched ↔ confirmed check_0e4efea901d2_12 e :=
  matched_iff check_0e4efea901d2_12 e
example : tests check_0e4efea901d2_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
