import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五条（节选）　农村股份合作企业是依法享有民事权利，以其全部资产独立承担民事责任的企业法人。
特定人享有权益或待遇的条件
-/
def check_60370634f57d_5 : Rule :=
  ⟨"农村股份合作企业是依法", "本分句依上下文确定的适用主体", "", "民事权利，以其全部资产独立承担民事责任的企业法人", .right⟩
theorem rule_60370634f57d_5 (e : Evidence) :
    review check_60370634f57d_5 e = outcome check_60370634f57d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_60370634f57d_5.context = .yes ∧ e.party check_60370634f57d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60370634f57d_5.action = .yes ∧ qualification check_60370634f57d_5 e = .yes :=
  review_iff check_60370634f57d_5 e
example : tests check_60370634f57d_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二十九条（节选）　实施机关及其工作人员对在实施特许经营活动和监督管理工作中知悉的特许经营者的商业秘密、技术秘密负有保密义务。
特定人义务与承担记录
-/
def check_fa34ceb6e8d4_29 : Rule :=
  ⟨"实施机关及其工作人员对在实施特许经营活动和监督管理工作中知悉的特许经营者的商业秘密、技术秘密", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_fa34ceb6e8d4_29 (e : Evidence) :
    review check_fa34ceb6e8d4_29 e = outcome check_fa34ceb6e8d4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa34ceb6e8d4_29.context = .yes ∧ e.party check_fa34ceb6e8d4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa34ceb6e8d4_29.action = .yes ∧ qualification check_fa34ceb6e8d4_29 e = .yes :=
  review_iff check_fa34ceb6e8d4_29 e
example : tests check_fa34ceb6e8d4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十六条（节选）　企业事业单位和其他生产经营者都有义务采取措施，防治生产建设或者其他活动对大气环境造成的污染。
特定人义务与承担记录
-/
def check_070b03337fb1_26 : Rule :=
  ⟨"企业事业单位和其他生产经营者都", "本分句依上下文确定的适用主体", "", "采取措施，防治生产建设或者其他活动对大气环境造成的污染", .duty⟩
theorem rule_070b03337fb1_26 (e : Evidence) :
    review check_070b03337fb1_26 e = outcome check_070b03337fb1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_070b03337fb1_26.context = .yes ∧ e.party check_070b03337fb1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_070b03337fb1_26.action = .yes ∧ qualification check_070b03337fb1_26 e = .yes :=
  review_iff check_070b03337fb1_26 e
example : tests check_070b03337fb1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十九条（节选）　农民专业合作社享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠。
特定人享有权益或待遇的条件
-/
def check_964a54902e2e_39 : Rule :=
  ⟨"农民专业合作社", "本分句依上下文确定的适用主体", "", "国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠", .right⟩
theorem rule_964a54902e2e_39 (e : Evidence) :
    review check_964a54902e2e_39 e = outcome check_964a54902e2e_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_964a54902e2e_39.context = .yes ∧ e.party check_964a54902e2e_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964a54902e2e_39.action = .yes ∧ qualification check_964a54902e2e_39 e = .yes :=
  review_iff check_964a54902e2e_39 e
example : tests check_964a54902e2e_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十五条（节选）　技术交易当事人持技术合同登记机构的登记证明，向主管财政、税务部门提出申请，经审核批准，其技术交易的收入享受国家规定的税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_c045ca4c6261_25 : Rule :=
  ⟨"技术交易当事人持技术合同登记机构的登记证明，向主管财政、税务部门提出申请，经审核批准，其技术交易的收入", "本分句依上下文确定的适用主体", "", "国家规定的税收优惠政策", .right⟩
theorem rule_c045ca4c6261_25 (e : Evidence) :
    review check_c045ca4c6261_25 e = outcome check_c045ca4c6261_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c045ca4c6261_25.context = .yes ∧ e.party check_c045ca4c6261_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c045ca4c6261_25.action = .yes ∧ qualification check_c045ca4c6261_25 e = .yes :=
  review_iff check_c045ca4c6261_25 e
example : tests check_c045ca4c6261_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第八条（节选）　未成年人的监护人有责任使未成年人接受科普教育。
特定人义务与承担记录
-/
def check_d02355c26278_8 : Rule :=
  ⟨"未成年人的监护人", "本分句依上下文确定的适用主体", "", "使未成年人接受科普教育", .duty⟩
theorem rule_d02355c26278_8 (e : Evidence) :
    review check_d02355c26278_8 e = outcome check_d02355c26278_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d02355c26278_8.context = .yes ∧ e.party check_d02355c26278_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d02355c26278_8.action = .yes ∧ qualification check_d02355c26278_8 e = .yes :=
  review_iff check_d02355c26278_8 e
example : tests check_d02355c26278_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
