import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十七条（节选）　农业农村、林业主管部门会同生态环境、自然资源等主管部门对还田利用、规模化养殖的农用地进行重点监测，
会同机构与办理环节
-/
def check_6d3924ce6023_27 : Rule :=
  ⟨"农业农村、林业主管部门", "生态环境、自然资源等主管部门", "对还田利用、规模化养殖的农用地进行重点监测", false⟩
theorem rule_6d3924ce6023_27 (e : Evidence) :
    review check_6d3924ce6023_27 e = .matched ↔ confirmed check_6d3924ce6023_27 e :=
  matched_iff check_6d3924ce6023_27 e
example : tests check_6d3924ce6023_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
