import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第九条（节选）　任何单位和个人发现有畜禽、水产养殖污染环境的行为，有权向生态环境等有关部门或者乡镇人民政府、街道办事处举报，接到举报的部门和单位应当及时调查处理或者移交有管辖权的部门处理。
履行时间限定核对
-/
def check_dde632f7bb66_9 : Rule :=
  ⟨"任何单位和个人发现有畜禽、水产养殖污染环境的行为，有权向生态环境等有关部门或者乡镇人民政府、街道办事处举报，接到举报的部门和单位应当", "调查处理或者移交有管辖权的部门处理", .timely, none⟩
theorem rule_dde632f7bb66_9 (e : Evidence) :
    review check_dde632f7bb66_9 e = .met ↔ fulfilled check_dde632f7bb66_9 e :=
  met_iff check_dde632f7bb66_9 e
example : tests check_dde632f7bb66_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
