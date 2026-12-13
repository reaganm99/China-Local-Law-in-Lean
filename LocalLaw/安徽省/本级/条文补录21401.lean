import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第七条（节选）　在本省投资的台湾同胞与本省居民享有同等待遇，并享有国家和本省规定的其他优惠待遇。
特定人享有权益或待遇的条件
-/
def check_e4eaec802e44_7 : Rule :=
  ⟨"本条适用范围与共同条件", "在本省投资的台湾同胞与本省居民", "", "同等待遇", .right⟩
theorem rule_e4eaec802e44_7 (e : Evidence) :
    review check_e4eaec802e44_7 e = outcome check_e4eaec802e44_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4eaec802e44_7.context = .yes ∧ e.party check_e4eaec802e44_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4eaec802e44_7.action = .yes ∧ qualification check_e4eaec802e44_7 e = .yes :=
  review_iff check_e4eaec802e44_7 e
example : tests check_e4eaec802e44_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十六条（节选）　地方志书、地方综合年鉴属职务作品，参与编纂人员依法享有署名权。
特定人享有权益或待遇的条件
-/
def check_bb83bd2a6dde_16 : Rule :=
  ⟨"地方志书、地方综合年鉴属职务作品，参与编纂人员依法", "本分句依上下文确定的适用主体", "", "署名权", .right⟩
theorem rule_bb83bd2a6dde_16 (e : Evidence) :
    review check_bb83bd2a6dde_16 e = outcome check_bb83bd2a6dde_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb83bd2a6dde_16.context = .yes ∧ e.party check_bb83bd2a6dde_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb83bd2a6dde_16.action = .yes ∧ qualification check_bb83bd2a6dde_16 e = .yes :=
  review_iff check_bb83bd2a6dde_16 e
example : tests check_bb83bd2a6dde_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二条（节选）　各级人民政府侨务办公室是同级人民政府管理侨务工作的职能部门，对保护归侨、侨眷合法权益的工作负有指导、协调、督促、检查的职责。
特定人义务与承担记录
-/
def check_e5efa481b26e_2 : Rule :=
  ⟨"各级人民政府侨务办公室是同级人民政府管理侨务工作的职能部门", "对保护归侨、侨眷合法权益的工作", "", "指导、协调、督促、检查的职责", .duty⟩
theorem rule_e5efa481b26e_2 (e : Evidence) :
    review check_e5efa481b26e_2 e = outcome check_e5efa481b26e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5efa481b26e_2.context = .yes ∧ e.party check_e5efa481b26e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5efa481b26e_2.action = .yes ∧ qualification check_e5efa481b26e_2 e = .yes :=
  review_iff check_e5efa481b26e_2 e
example : tests check_e5efa481b26e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十五条（节选）　归侨、侨眷享受所在单位实施的住房公积金、集资建房等政策；
特定人享有权益或待遇的条件
-/
def check_e5efa481b26e_15 : Rule :=
  ⟨"归侨、侨眷", "本分句依上下文确定的适用主体", "", "所在单位实施的住房公积金、集资建房等政策", .right⟩
theorem rule_e5efa481b26e_15 (e : Evidence) :
    review check_e5efa481b26e_15 e = outcome check_e5efa481b26e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5efa481b26e_15.context = .yes ∧ e.party check_e5efa481b26e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5efa481b26e_15.action = .yes ∧ qualification check_e5efa481b26e_15 e = .yes :=
  review_iff check_e5efa481b26e_15 e
example : tests check_e5efa481b26e_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
