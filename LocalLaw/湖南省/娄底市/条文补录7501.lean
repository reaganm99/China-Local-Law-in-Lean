import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十五条（节选）　娄底市人民政府生态环境部门应当会同仙女寨区域管理机构和其他有关部门加强对仙女寨区域内排污口和污染源的排查、清理。
会同机构与办理环节
-/
def check_4f09f67f024d_15 : Rule :=
  ⟨"娄底市人民政府生态环境部门应当", "仙女寨区域管理机构和其他有关部门", "加强对仙女寨区域内排污口和污染源的排查、清理", false⟩
theorem rule_4f09f67f024d_15 (e : Evidence) :
    review check_4f09f67f024d_15 e = .matched ↔ confirmed check_4f09f67f024d_15 e :=
  matched_iff check_4f09f67f024d_15 e
example : tests check_4f09f67f024d_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
