import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十五条（节选）　实行告知承诺制的行政许可事项，由政务服务有关部门会同同级政务服务管理部门提出建议，
会同机构与办理环节
-/
def check_d835a1b409e5_25 : Rule :=
  ⟨"实行告知承诺制的行政许可事项，由政务服务有关部门", "同级政务服务管理部门", "提出建议", false⟩
theorem rule_d835a1b409e5_25 (e : Evidence) :
    review check_d835a1b409e5_25 e = .matched ↔ confirmed check_d835a1b409e5_25 e :=
  matched_iff check_d835a1b409e5_25 e
example : tests check_d835a1b409e5_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
