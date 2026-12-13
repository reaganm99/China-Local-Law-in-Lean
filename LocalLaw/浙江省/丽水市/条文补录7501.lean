import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十一条（节选）　传统建筑保护名录，由县（市、区）住房和城乡建设主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_7902e4e621f0_21 : Rule :=
  ⟨"传统建筑保护名录，由县（市、区）住房和城乡建设主管部门", "有关部门", "编制", false⟩
theorem rule_7902e4e621f0_21 (e : Evidence) :
    review check_7902e4e621f0_21 e = .matched ↔ confirmed check_7902e4e621f0_21 e :=
  matched_iff check_7902e4e621f0_21 e
example : tests check_7902e4e621f0_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
