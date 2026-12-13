import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第八条（节选）　出让地块的位置、面积、用途、年限和其它条件，由自然资源主管部门会同规划、建设管理和房产管理部门共同拟定方案，
会同机构与办理环节
-/
def check_a7efacf4f037_8 : Rule :=
  ⟨"出让地块的位置、面积、用途、年限和其它条件，由自然资源主管部门", "规划、建设管理和房产管理部门", "共同拟定方案", false⟩
theorem rule_a7efacf4f037_8 (e : Evidence) :
    review check_a7efacf4f037_8 e = .matched ↔ confirmed check_a7efacf4f037_8 e :=
  matched_iff check_a7efacf4f037_8 e
example : tests check_a7efacf4f037_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
