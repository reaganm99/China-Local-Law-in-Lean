import Std

/- 《拉萨市中心城区水系保护条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2023-12-06
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市中心城区水系保护条例»

/- 原文
第六条　各级河湖长定期开展水系巡查，加强水污染防治和水环境治理，协调、督促解决水系保护中的重大问题。
-/

/- 河湖长水系保护职责。定期巡查，加强水污染防治和水环境治理，对重大问题协调并督促解决。协调与督促以存在重大问题为前提。 -/
def waterSystemResponsibilities
    (regularInspection prevention governance hasMajorProblem coordinated followedUp : Bool) : Bool :=
  regularInspection && prevention && governance && (!hasMajorProblem || (coordinated && followedUp))

theorem majorProblemsRequireFollowUp (inspection prevention governance coordinated : Bool) :
    waterSystemResponsibilities inspection prevention governance true coordinated false = false := by
  simp [waterSystemResponsibilities]

example : waterSystemResponsibilities true true true false false false = true := rfl
example : waterSystemResponsibilities true true true true false true = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市中心城区水系保护条例»
