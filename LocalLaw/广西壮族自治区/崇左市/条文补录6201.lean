import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十一条（节选）　市、县级人民政府及其有关部门、开发区管理机构应当主动对接国家发展战略，
履行方式限定核对
-/
def check_cca7a7a95ac1_11 : Rule :=
  ⟨"市、县级人民政府及其有关部门、开发区管理机构应当", "对接国家发展战略", .proactive, none⟩
theorem rule_cca7a7a95ac1_11 (e : Evidence) :
    review check_cca7a7a95ac1_11 e = .met ↔ fulfilled check_cca7a7a95ac1_11 e :=
  met_iff check_cca7a7a95ac1_11 e
example : tests check_cca7a7a95ac1_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第二十五条（节选）　任何单位和个人有权对违法处置建筑垃圾的行为进行劝阻、投诉和举报，市容环境卫生行政主管部门收到投诉、举报后，应当及时核查处理。
履行时间限定核对
-/
def check_7f7b2673f39b_25 : Rule :=
  ⟨"任何单位和个人有权对违法处置建筑垃圾的行为进行劝阻、投诉和举报，市容环境卫生行政主管部门收到投诉、举报后，应当", "核查处理", .timely, none⟩
theorem rule_7f7b2673f39b_25 (e : Evidence) :
    review check_7f7b2673f39b_25 e = .met ↔ fulfilled check_7f7b2673f39b_25 e :=
  met_iff check_7f7b2673f39b_25 e
example : tests check_7f7b2673f39b_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十二条（节选）　公民、法人和其他组织在栖息地内依法开展经营活动，应当优先雇用符合条件的当地村民。
履行方式限定核对
-/
def check_719c4c6a3d9c_12 : Rule :=
  ⟨"公民、法人和其他组织在栖息地内依法开展经营活动，应当", "雇用符合条件的当地村民", .priority, none⟩
theorem rule_719c4c6a3d9c_12 (e : Evidence) :
    review check_719c4c6a3d9c_12 e = .met ↔ fulfilled check_719c4c6a3d9c_12 e :=
  met_iff check_719c4c6a3d9c_12 e
example : tests check_719c4c6a3d9c_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
