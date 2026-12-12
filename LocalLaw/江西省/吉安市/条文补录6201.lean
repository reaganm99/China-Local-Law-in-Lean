import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第三十三条（节选）　市政、电力、电信、园林、绿化等工程建设或者养护中产生的渣土、树枝、树叶等废弃物，作业人应当及时清除。
履行时间限定核对
-/
def check_8c7b31f3f7b5_33 : Rule :=
  ⟨"市政、电力、电信、园林、绿化等工程建设或者养护中产生的渣土、树枝、树叶等废弃物，作业人应当", "清除", .timely, none⟩
theorem rule_8c7b31f3f7b5_33 (e : Evidence) :
    review check_8c7b31f3f7b5_33 e = .met ↔ fulfilled check_8c7b31f3f7b5_33 e :=
  met_iff check_8c7b31f3f7b5_33 e
example : tests check_8c7b31f3f7b5_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
