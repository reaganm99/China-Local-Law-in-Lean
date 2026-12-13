import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第八条（节选）　专业技术人员有接受继续教育的权利和义务。
明文权利的行使记录
-/
def check_b2edb1bc5388_8 : Rule :=
  ⟨"本条适用范围与共同条件", "专业技术人员", "", "接受继续教育", .right⟩
theorem rule_b2edb1bc5388_8 (e : Evidence) :
    review check_b2edb1bc5388_8 e = outcome check_b2edb1bc5388_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2edb1bc5388_8.context = .yes ∧ e.party check_b2edb1bc5388_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2edb1bc5388_8.action = .yes ∧ qualification check_b2edb1bc5388_8 e = .yes :=
  review_iff check_b2edb1bc5388_8 e
example : tests check_b2edb1bc5388_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十一条（节选）　公民、法人和其他组织都有依法保护文物的义务，
明文义务的履行记录
-/
def check_796684305ebc_11 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "依法保护文物", .duty⟩
theorem rule_796684305ebc_11 (e : Evidence) :
    review check_796684305ebc_11 e = outcome check_796684305ebc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_796684305ebc_11.context = .yes ∧ e.party check_796684305ebc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_796684305ebc_11.action = .yes ∧ qualification check_796684305ebc_11 e = .yes :=
  review_iff check_796684305ebc_11 e
example : tests check_796684305ebc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第七条（节选）　公民、法人和其他组织有参与社会科学普及活动的权利。
明文权利的行使记录
-/
def check_c2e25f8bfe74_7 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "参与社会科学普及活动", .right⟩
theorem rule_c2e25f8bfe74_7 (e : Evidence) :
    review check_c2e25f8bfe74_7 e = outcome check_c2e25f8bfe74_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2e25f8bfe74_7.context = .yes ∧ e.party check_c2e25f8bfe74_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2e25f8bfe74_7.action = .yes ∧ qualification check_c2e25f8bfe74_7 e = .yes :=
  review_iff check_c2e25f8bfe74_7 e
example : tests check_c2e25f8bfe74_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第四条（节选）　经济组织依法享有参加和组织行业协会的权利。
明文权利的行使记录
-/
def check_1ed78d4841c5_4 : Rule :=
  ⟨"本条适用范围与共同条件", "经济组织", "", "参加和组织行业协会", .right⟩
theorem rule_1ed78d4841c5_4 (e : Evidence) :
    review check_1ed78d4841c5_4 e = outcome check_1ed78d4841c5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ed78d4841c5_4.context = .yes ∧ e.party check_1ed78d4841c5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ed78d4841c5_4.action = .yes ∧ qualification check_1ed78d4841c5_4 e = .yes :=
  review_iff check_1ed78d4841c5_4 e
example : tests check_1ed78d4841c5_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
