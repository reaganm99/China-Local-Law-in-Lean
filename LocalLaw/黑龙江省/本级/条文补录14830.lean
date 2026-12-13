import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第四条（节选）　各级人民政府的对外贸易经济合作主管部门会同台湾事务主管部门负责本条例实施。
会同机构与办理环节
-/
def check_8c060a090c18_4 : Rule :=
  ⟨"各级人民政府的对外贸易经济合作主管部门", "台湾事务主管部门", "负责本条例实施", false⟩
theorem rule_8c060a090c18_4 (e : Evidence) :
    review check_8c060a090c18_4 e = .matched ↔ confirmed check_8c060a090c18_4 e :=
  matched_iff check_8c060a090c18_4 e
example : tests check_8c060a090c18_4 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
