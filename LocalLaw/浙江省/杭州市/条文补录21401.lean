import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十五条（节选）　政府有关部门及其工作人员对在实施特许经营监督管理工作中知悉的特许经营者的商业秘密、技术秘密负有保密义务。
特定人义务与承担记录
-/
def check_e7856c8760e3_35 : Rule :=
  ⟨"政府有关部门及其工作人员对在实施特许经营监督管理工作中知悉的特许经营者的商业秘密、技术秘密", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_e7856c8760e3_35 (e : Evidence) :
    review check_e7856c8760e3_35 e = outcome check_e7856c8760e3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7856c8760e3_35.context = .yes ∧ e.party check_e7856c8760e3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7856c8760e3_35.action = .yes ∧ qualification check_e7856c8760e3_35 e = .yes :=
  review_iff check_e7856c8760e3_35 e
example : tests check_e7856c8760e3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第二十二条（节选）　非公共场地的使用权人和非公共设施的所有权人依法享有该场地或者设施的户外商业广告设施使用权。
特定人享有权益或待遇的条件
-/
def check_614877fca674_22 : Rule :=
  ⟨"非公共场地的使用权人和非公共设施的所有权人依法", "本分句依上下文确定的适用主体", "", "该场地或者设施的户外商业广告设施使用权", .right⟩
theorem rule_614877fca674_22 (e : Evidence) :
    review check_614877fca674_22 e = outcome check_614877fca674_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_614877fca674_22.context = .yes ∧ e.party check_614877fca674_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_614877fca674_22.action = .yes ∧ qualification check_614877fca674_22 e = .yes :=
  review_iff check_614877fca674_22 e
example : tests check_614877fca674_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十五条（节选）　居住证是持有人在本市市区居住、作为常住人口享受基本公共服务和便利、申请登记本市市区常住户口的证明。
特定人享有权益或待遇的条件
-/
def check_d2bfdacd0b66_15 : Rule :=
  ⟨"居住证是持有人在本市市区居住、作为常住人口", "本分句依上下文确定的适用主体", "", "基本公共服务和便利、申请登记本市市区常住户口的证明", .right⟩
theorem rule_d2bfdacd0b66_15 (e : Evidence) :
    review check_d2bfdacd0b66_15 e = outcome check_d2bfdacd0b66_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2bfdacd0b66_15.context = .yes ∧ e.party check_d2bfdacd0b66_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2bfdacd0b66_15.action = .yes ∧ qualification check_d2bfdacd0b66_15 e = .yes :=
  review_iff check_d2bfdacd0b66_15 e
example : tests check_d2bfdacd0b66_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十七条（节选）　常务委员会对应当报备的本市政府规章和其他规范性文件进行主动审查，有权撤销市人民政府制定的不适当的规章与规范性文件。
特定人享有权益或待遇的条件
-/
def check_5a09125f22fb_67 : Rule :=
  ⟨"常务委员会对应当报备的本市政府规章和其他规范性文件进行主动审查，", "本分句依上下文确定的适用主体", "", "撤销市人民政府制定的不适当的规章与规范性文件", .right⟩
theorem rule_5a09125f22fb_67 (e : Evidence) :
    review check_5a09125f22fb_67 e = outcome check_5a09125f22fb_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a09125f22fb_67.context = .yes ∧ e.party check_5a09125f22fb_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a09125f22fb_67.action = .yes ∧ qualification check_5a09125f22fb_67 e = .yes :=
  review_iff check_5a09125f22fb_67 e
example : tests check_5a09125f22fb_67 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
