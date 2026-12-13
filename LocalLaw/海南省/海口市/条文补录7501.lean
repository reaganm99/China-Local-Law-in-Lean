import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十五条（节选）　具有一定历史、艺术或科学价值的近现代建筑、传统民居、商铺及构筑物，由市住房和城乡建设行政主管部门会同市旅游和文化行政主管部门组织调查、征求有关方面意见，
会同机构与办理环节
-/
def check_606fdc3be4c2_25 : Rule :=
  ⟨"具有一定历史、艺术或科学价值的近现代建筑、传统民居、商铺及构筑物，由市住房和城乡建设行政主管部门", "市旅游和文化行政主管部门", "组织调查、征求有关方面意见", false⟩
theorem rule_606fdc3be4c2_25 (e : Evidence) :
    review check_606fdc3be4c2_25 e = .matched ↔ confirmed check_606fdc3be4c2_25 e :=
  matched_iff check_606fdc3be4c2_25 e
example : tests check_606fdc3be4c2_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
