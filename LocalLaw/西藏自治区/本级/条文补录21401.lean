import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第三条（节选）　凡在自治区行政区域内居住的具有中华人民共和国国籍的适龄儿童、少年，不分性别、民族、种族、家庭财产状况、宗教信仰等，依法享有平等接受义务教育的权利，并履行接受义务教育的义务。
特定人享有权益或待遇的条件
-/
def check_b7c3d480147a_3 : Rule :=
  ⟨"凡在自治区行政区域内居住的具有中华人民共和国国籍的适龄儿童、少年，不分性别、民族、种族、家庭财产状况、宗教信仰等，依法", "本分句依上下文确定的适用主体", "", "平等接受义务教育的权利", .right⟩
theorem rule_b7c3d480147a_3 (e : Evidence) :
    review check_b7c3d480147a_3 e = outcome check_b7c3d480147a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7c3d480147a_3.context = .yes ∧ e.party check_b7c3d480147a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7c3d480147a_3.action = .yes ∧ qualification check_b7c3d480147a_3 e = .yes :=
  review_iff check_b7c3d480147a_3 e
example : tests check_b7c3d480147a_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十九条（节选）　青年科学技术人员、少数民族科学技术人员、女性科学技术人员等在竞聘专业技术职务、参与科学技术评价、承担科学技术研究开发项目、接受继续教育等方面享有平等权利。
特定人享有权益或待遇的条件
-/
def check_54079843570b_39 : Rule :=
  ⟨"青年科学技术人员、少数民族科学技术人员、女性科学技术人员等在竞聘专业技术职务、参与科学技术评价、承担科学技术研究开发项目、接受继续教育等方面", "本分句依上下文确定的适用主体", "", "平等权利", .right⟩
theorem rule_54079843570b_39 (e : Evidence) :
    review check_54079843570b_39 e = outcome check_54079843570b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_54079843570b_39.context = .yes ∧ e.party check_54079843570b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54079843570b_39.action = .yes ∧ qualification check_54079843570b_39 e = .yes :=
  review_iff check_54079843570b_39 e
example : tests check_54079843570b_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
