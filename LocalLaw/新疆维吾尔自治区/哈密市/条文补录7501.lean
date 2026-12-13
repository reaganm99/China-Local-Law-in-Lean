import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十四条（节选）　市、区（县）住房和城乡建设部门会同有关部门建立城市更新项目库，
会同机构与办理环节
-/
def check_cf8fad24ff9a_14 : Rule :=
  ⟨"市、区（县）住房和城乡建设部门", "有关部门", "建立城市更新项目库", false⟩
theorem rule_cf8fad24ff9a_14 (e : Evidence) :
    review check_cf8fad24ff9a_14 e = .matched ↔ confirmed check_cf8fad24ff9a_14 e :=
  matched_iff check_cf8fad24ff9a_14 e
example : tests check_cf8fad24ff9a_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十五条（节选）　市、区（县）住房和城乡建设部门会同有关部门编制城市更新单元（片区）策划方案，
会同机构与办理环节
-/
def check_cf8fad24ff9a_15 : Rule :=
  ⟨"市、区（县）住房和城乡建设部门", "有关部门", "编制城市更新单元（片区）策划方案", false⟩
theorem rule_cf8fad24ff9a_15 (e : Evidence) :
    review check_cf8fad24ff9a_15 e = .matched ↔ confirmed check_cf8fad24ff9a_15 e :=
  matched_iff check_cf8fad24ff9a_15 e
example : tests check_cf8fad24ff9a_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
