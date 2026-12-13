import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十九条（节选）　辅警依法参加工会组织，享有相应权利，承担相应义务。
特定人享有权益或待遇的条件
-/
def check_5a79a9060513_29 : Rule :=
  ⟨"辅警依法参加工会组织，", "本分句依上下文确定的适用主体", "", "相应权利", .right⟩
theorem rule_5a79a9060513_29 (e : Evidence) :
    review check_5a79a9060513_29 e = outcome check_5a79a9060513_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_29.context = .yes ∧ e.party check_5a79a9060513_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_29.action = .yes ∧ qualification check_5a79a9060513_29 e = .yes :=
  review_iff check_5a79a9060513_29 e
example : tests check_5a79a9060513_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十一条（节选）　任何单位和个人均有权对违反本规定的养犬行为进行劝阻或者举报，公安机关接到举报后应当及时处理。
特定人享有权益或待遇的条件
-/
def check_484b83c44705_21 : Rule :=
  ⟨"任何单位和个人均", "本分句依上下文确定的适用主体", "", "对违反本规定的养犬行为进行劝阻或者举报", .right⟩
theorem rule_484b83c44705_21 (e : Evidence) :
    review check_484b83c44705_21 e = outcome check_484b83c44705_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_484b83c44705_21.context = .yes ∧ e.party check_484b83c44705_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_484b83c44705_21.action = .yes ∧ qualification check_484b83c44705_21 e = .yes :=
  review_iff check_484b83c44705_21 e
example : tests check_484b83c44705_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十六条（节选）　民办幼儿园在申请许可、评估定级、表彰奖励等方面，与公办幼儿园享有同等权利。
特定人享有权益或待遇的条件
-/
def check_c9f258317277_36 : Rule :=
  ⟨"民办幼儿园在申请许可、评估定级、表彰奖励等方面，与公办幼儿园", "本分句依上下文确定的适用主体", "", "同等权利", .right⟩
theorem rule_c9f258317277_36 (e : Evidence) :
    review check_c9f258317277_36 e = outcome check_c9f258317277_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9f258317277_36.context = .yes ∧ e.party check_c9f258317277_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9f258317277_36.action = .yes ∧ qualification check_c9f258317277_36 e = .yes :=
  review_iff check_c9f258317277_36 e
example : tests check_c9f258317277_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五条（节选）　各级人民政府及其有关部门的主要负责人是本行政区域、本部门职责范围内安全生产工作的第一责任人，对安全生产工作负有全面领导责任；
特定人义务与承担记录
-/
def check_bc112a34703f_5 : Rule :=
  ⟨"各级人民政府及其有关部门的主要负责人是本行政区域、本部门职责范围内安全生产工作的第一责任人", "对安全生产工作", "", "全面领导责任", .duty⟩
theorem rule_bc112a34703f_5 (e : Evidence) :
    review check_bc112a34703f_5 e = outcome check_bc112a34703f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_5.context = .yes ∧ e.party check_bc112a34703f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_5.action = .yes ∧ qualification check_bc112a34703f_5 e = .yes :=
  review_iff check_bc112a34703f_5 e
example : tests check_bc112a34703f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十二条（节选）　中小学教师和中等职业学校教师享受教龄津贴、班主任津贴、特殊教育津贴、特级教师津贴以及国家和省确定设立的其他津贴。
特定人享有权益或待遇的条件
-/
def check_1f943f699e04_22 : Rule :=
  ⟨"中小学教师和中等职业学校教师", "本分句依上下文确定的适用主体", "", "教龄津贴、班主任津贴、特殊教育津贴、特级教师津贴以及国家和省确定设立的其他津贴", .right⟩
theorem rule_1f943f699e04_22 (e : Evidence) :
    review check_1f943f699e04_22 e = outcome check_1f943f699e04_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f943f699e04_22.context = .yes ∧ e.party check_1f943f699e04_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f943f699e04_22.action = .yes ∧ qualification check_1f943f699e04_22 e = .yes :=
  review_iff check_1f943f699e04_22 e
example : tests check_1f943f699e04_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
