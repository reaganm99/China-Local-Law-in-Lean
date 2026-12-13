import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第三十一条（节选）　生态环境主管部门可以会同有关部门建立联合防治工作机制，
可选会同办理环节
-/
def check_a7ad57ee3bcb_31 : Rule :=
  ⟨"生态环境主管部门可以", "有关部门", "建立联合防治工作机制", true⟩
theorem rule_a7ad57ee3bcb_31 (e : Evidence) :
    review check_a7ad57ee3bcb_31 e = .matched ↔ confirmed check_a7ad57ee3bcb_31 e :=
  matched_iff check_a7ad57ee3bcb_31 e
example : tests check_a7ad57ee3bcb_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
