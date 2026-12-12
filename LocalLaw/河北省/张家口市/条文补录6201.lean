import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十一条（节选）　废弃的线（缆）、杆、管、箱等设施，应当及时清除。
履行时间限定核对
-/
def check_7241e41a0088_21 : Rule :=
  ⟨"废弃的线（缆）、杆、管、箱等设施，应当", "清除", .timely, none⟩
theorem rule_7241e41a0088_21 (e : Evidence) :
    review check_7241e41a0088_21 e = .met ↔ fulfilled check_7241e41a0088_21 e :=
  met_iff check_7241e41a0088_21 e
example : tests check_7241e41a0088_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第十四条（节选）　任何单位和个人有权对破坏、侵占湿地的行为进行投诉举报，有关部门应当及时处理。
履行时间限定核对
-/
def check_9c9a72f5d49e_14 : Rule :=
  ⟨"任何单位和个人有权对破坏、侵占湿地的行为进行投诉举报，有关部门应当", "处理", .timely, none⟩
theorem rule_9c9a72f5d49e_14 (e : Evidence) :
    review check_9c9a72f5d49e_14 e = .met ↔ fulfilled check_9c9a72f5d49e_14 e :=
  met_iff check_9c9a72f5d49e_14 e
example : tests check_9c9a72f5d49e_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
