import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第十七条（节选）　传统风貌建筑区的认定，由市人民政府住房城乡建设主管部门会同同级城乡规划、文物等有关部门提出，
会同机构与办理环节
-/
def check_05671ee0ffd9_17 : Rule :=
  ⟨"传统风貌建筑区的认定，由市人民政府住房城乡建设主管部门", "同级城乡规划、文物等有关部门", "提出", false⟩
theorem rule_05671ee0ffd9_17 (e : Evidence) :
    review check_05671ee0ffd9_17 e = .matched ↔ confirmed check_05671ee0ffd9_17 e :=
  matched_iff check_05671ee0ffd9_17 e
example : tests check_05671ee0ffd9_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
