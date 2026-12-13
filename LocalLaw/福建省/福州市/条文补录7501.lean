import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十九条（节选）　建筑垃圾运输费、处置费实行政府指导价，由市市容环境卫生行政主管部门会同市物价部门制定。
会同机构与办理环节
-/
def check_f4ed72f05a64_19 : Rule :=
  ⟨"建筑垃圾运输费、处置费实行政府指导价，由市市容环境卫生行政主管部门", "市物价部门", "制定", false⟩
theorem rule_f4ed72f05a64_19 (e : Evidence) :
    review check_f4ed72f05a64_19 e = .matched ↔ confirmed check_f4ed72f05a64_19 e :=
  matched_iff check_f4ed72f05a64_19 e
example : tests check_f4ed72f05a64_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
