import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第七条（节选）　市人民政府应当会同萍乡市人民政府建立信息共享机制，
会同机构与办理环节
-/
def check_2f6d0f1aee5e_7 : Rule :=
  ⟨"市人民政府应当", "萍乡市人民政府", "建立信息共享机制", false⟩
theorem rule_2f6d0f1aee5e_7 (e : Evidence) :
    review check_2f6d0f1aee5e_7 e = .matched ↔ confirmed check_2f6d0f1aee5e_7 e :=
  matched_iff check_2f6d0f1aee5e_7 e
example : tests check_2f6d0f1aee5e_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
