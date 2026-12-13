import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第十六条（节选）　整改期限届满后，由城乡规划主管部门会同文物主管部门、住房和城乡建设主管部门组织专家进行审核。
会同机构与办理环节
-/
def check_cb9e1d1b3a21_16 : Rule :=
  ⟨"整改期限届满后，由城乡规划主管部门", "文物主管部门、住房和城乡建设主管部门", "组织专家进行审核", false⟩
theorem rule_cb9e1d1b3a21_16 (e : Evidence) :
    review check_cb9e1d1b3a21_16 e = .matched ↔ confirmed check_cb9e1d1b3a21_16 e :=
  matched_iff check_cb9e1d1b3a21_16 e
example : tests check_cb9e1d1b3a21_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
