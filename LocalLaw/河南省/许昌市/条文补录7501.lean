import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十九条（节选）　市、县（市）城乡规划主管部门应当会同住房和城乡建设等行政主管部门和城乡规划行政执法部门建立规划编制、测绘、勘察设计、开发建设等单位的信用档案，
会同机构与办理环节
-/
def check_751fefcb07a5_39 : Rule :=
  ⟨"市、县（市）城乡规划主管部门应当", "住房和城乡建设等行政主管部门和城乡规划行政执法部门", "建立规划编制、测绘、勘察设计、开发建设等单位的信用档案", false⟩
theorem rule_751fefcb07a5_39 (e : Evidence) :
    review check_751fefcb07a5_39 e = .matched ↔ confirmed check_751fefcb07a5_39 e :=
  matched_iff check_751fefcb07a5_39 e
example : tests check_751fefcb07a5_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
