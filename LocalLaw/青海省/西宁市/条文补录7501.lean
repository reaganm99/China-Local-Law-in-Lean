import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十九条（节选）　城市供水价格由市价格主管部门会同市城市供水主管部门制定。
会同机构与办理环节
-/
def check_a9b90ffd6e59_29 : Rule :=
  ⟨"城市供水价格由市价格主管部门", "市城市供水主管部门", "制定", false⟩
theorem rule_a9b90ffd6e59_29 (e : Evidence) :
    review check_a9b90ffd6e59_29 e = .matched ↔ confirmed check_a9b90ffd6e59_29 e :=
  matched_iff check_a9b90ffd6e59_29 e
example : tests check_a9b90ffd6e59_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
