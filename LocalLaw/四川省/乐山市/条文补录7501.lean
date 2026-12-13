import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十一条（节选）　市、县级精神文明建设工作机构会同有关部门制定文明引导员相关规定。
会同机构与办理环节
-/
def check_c7e8ba34d264_31 : Rule :=
  ⟨"市、县级精神文明建设工作机构", "有关部门", "制定文明引导员相关规定", false⟩
theorem rule_c7e8ba34d264_31 (e : Evidence) :
    review check_c7e8ba34d264_31 e = .matched ↔ confirmed check_c7e8ba34d264_31 e :=
  matched_iff check_c7e8ba34d264_31 e
example : tests check_c7e8ba34d264_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
