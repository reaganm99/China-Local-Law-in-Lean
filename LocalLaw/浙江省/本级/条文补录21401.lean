import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四条（节选）　工会享有工会法等法律、法规以及本办法规定的各项权利，同时履行规定的各项职责和义务。
特定人享有权益或待遇的条件
-/
def check_685ed0246023_4 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "工会法等法律、法规以及本办法规定的各项权利", .right⟩
theorem rule_685ed0246023_4 (e : Evidence) :
    review check_685ed0246023_4 e = outcome check_685ed0246023_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_685ed0246023_4.context = .yes ∧ e.party check_685ed0246023_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685ed0246023_4.action = .yes ∧ qualification check_685ed0246023_4 e = .yes :=
  review_iff check_685ed0246023_4 e
example : tests check_685ed0246023_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十八条（节选）　其配偶、父母和子女享受第二项规定的待遇，献血量按照捐献一次折合全血八百毫升计算；
特定人享有权益或待遇的条件
-/
def check_652dc64df345_18 : Rule :=
  ⟨"其配偶、父母和子女", "本分句依上下文确定的适用主体", "", "第二项规定的待遇，献血量按照捐献一次折合全血八百毫升计算", .right⟩
theorem rule_652dc64df345_18 (e : Evidence) :
    review check_652dc64df345_18 e = outcome check_652dc64df345_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_652dc64df345_18.context = .yes ∧ e.party check_652dc64df345_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_652dc64df345_18.action = .yes ∧ qualification check_652dc64df345_18 e = .yes :=
  review_iff check_652dc64df345_18 e
example : tests check_652dc64df345_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十条（节选）　献血者享有优先用血权利。
特定人享有权益或待遇的条件
-/
def check_652dc64df345_20 : Rule :=
  ⟨"献血者", "本分句依上下文确定的适用主体", "", "优先用血权利", .right⟩
theorem rule_652dc64df345_20 (e : Evidence) :
    review check_652dc64df345_20 e = outcome check_652dc64df345_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_652dc64df345_20.context = .yes ∧ e.party check_652dc64df345_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_652dc64df345_20.action = .yes ∧ qualification check_652dc64df345_20 e = .yes :=
  review_iff check_652dc64df345_20 e
example : tests check_652dc64df345_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十七条（节选）　申请认定登记人持技术合同认定登记机构的认定登记证明，到所在地税务部门办理手续，其技术交易的收入享受国家规定的税收优惠。
特定人享有权益或待遇的条件
-/
def check_ab5d506e1e08_17 : Rule :=
  ⟨"申请认定登记人持技术合同认定登记机构的认定登记证明，到所在地税务部门办理手续，其技术交易的收入", "本分句依上下文确定的适用主体", "", "国家规定的税收优惠", .right⟩
theorem rule_ab5d506e1e08_17 (e : Evidence) :
    review check_ab5d506e1e08_17 e = outcome check_ab5d506e1e08_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab5d506e1e08_17.context = .yes ∧ e.party check_ab5d506e1e08_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab5d506e1e08_17.action = .yes ∧ qualification check_ab5d506e1e08_17 e = .yes :=
  review_iff check_ab5d506e1e08_17 e
example : tests check_ab5d506e1e08_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二十条（节选）　从事与技术开发、技术转让、技术许可相关的技术交易服务收入，经认定登记，享受国家和本省规定的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_ab5d506e1e08_20 : Rule :=
  ⟨"从事与技术开发、技术转让、技术许可相关的技术交易服务收入，经认定登记，", "本分句依上下文确定的适用主体", "", "国家和本省规定的优惠待遇", .right⟩
theorem rule_ab5d506e1e08_20 (e : Evidence) :
    review check_ab5d506e1e08_20 e = outcome check_ab5d506e1e08_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab5d506e1e08_20.context = .yes ∧ e.party check_ab5d506e1e08_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab5d506e1e08_20.action = .yes ∧ qualification check_ab5d506e1e08_20 e = .yes :=
  review_iff check_ab5d506e1e08_20 e
example : tests check_ab5d506e1e08_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十一条（节选）　单位和个人对在标准化工作中知悉的商业秘密，负有保密义务。
特定人义务与承担记录
-/
def check_93dc882ded32_51 : Rule :=
  ⟨"单位和个人对在标准化工作中知悉的商业秘密，", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_93dc882ded32_51 (e : Evidence) :
    review check_93dc882ded32_51 e = outcome check_93dc882ded32_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_93dc882ded32_51.context = .yes ∧ e.party check_93dc882ded32_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93dc882ded32_51.action = .yes ∧ qualification check_93dc882ded32_51 e = .yes :=
  review_iff check_93dc882ded32_51 e
example : tests check_93dc882ded32_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第十五条（节选）　《浙江省居住证》是持有人在居住地居住、作为常住人口享受基本公共服务和便利、申请登记常住户口的证明。
特定人享有权益或待遇的条件
-/
def check_cd41d87a21bb_15 : Rule :=
  ⟨"《浙江省居住证》是持有人在居住地居住、作为常住人口", "本分句依上下文确定的适用主体", "", "基本公共服务和便利、申请登记常住户口的证明", .right⟩
theorem rule_cd41d87a21bb_15 (e : Evidence) :
    review check_cd41d87a21bb_15 e = outcome check_cd41d87a21bb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd41d87a21bb_15.context = .yes ∧ e.party check_cd41d87a21bb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd41d87a21bb_15.action = .yes ∧ qualification check_cd41d87a21bb_15 e = .yes :=
  review_iff check_cd41d87a21bb_15 e
example : tests check_cd41d87a21bb_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
