import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十五条（节选）　单位和个人从事发明创造、专利权转让、专利权质押、专利实施、专利许可和与之相关的专利咨询、专利服务等取得的收入，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_8ba98cc32898_15 : Rule :=
  ⟨"单位和个人从事发明创造、专利权转让、专利权质押、专利实施、专利许可和与之相关的专利咨询、专利服务等取得的收入，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_8ba98cc32898_15 (e : Evidence) :
    review check_8ba98cc32898_15 e = outcome check_8ba98cc32898_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ba98cc32898_15.context = .yes ∧ e.party check_8ba98cc32898_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ba98cc32898_15.action = .yes ∧ qualification check_8ba98cc32898_15 e = .yes :=
  review_iff check_8ba98cc32898_15 e
example : tests check_8ba98cc32898_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十五条（节选）　经营集体资产的单位或者个人，享有合同规定的经营权和收益分配权。
特定人享有权益或待遇的条件
-/
def check_4837add5bd72_15 : Rule :=
  ⟨"经营集体资产的单位或者个人，", "本分句依上下文确定的适用主体", "", "合同规定的经营权和收益分配权", .right⟩
theorem rule_4837add5bd72_15 (e : Evidence) :
    review check_4837add5bd72_15 e = outcome check_4837add5bd72_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4837add5bd72_15.context = .yes ∧ e.party check_4837add5bd72_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4837add5bd72_15.action = .yes ∧ qualification check_4837add5bd72_15 e = .yes :=
  review_iff check_4837add5bd72_15 e
example : tests check_4837add5bd72_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十三条（节选）　农民专业合作社享受有关行政事业性规费减免的优惠政策。
特定人享有权益或待遇的条件
-/
def check_9b3e29d2d188_43 : Rule :=
  ⟨"农民专业合作社", "本分句依上下文确定的适用主体", "", "有关行政事业性规费减免的优惠政策", .right⟩
theorem rule_9b3e29d2d188_43 (e : Evidence) :
    review check_9b3e29d2d188_43 e = outcome check_9b3e29d2d188_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3e29d2d188_43.context = .yes ∧ e.party check_9b3e29d2d188_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3e29d2d188_43.action = .yes ∧ qualification check_9b3e29d2d188_43 e = .yes :=
  review_iff check_9b3e29d2d188_43 e
example : tests check_9b3e29d2d188_43 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第十条（节选）　散居少数民族享有使用和发展本民族语言文字的权利。
特定人享有权益或待遇的条件
-/
def check_510bd08061f5_10 : Rule :=
  ⟨"散居少数民族", "本分句依上下文确定的适用主体", "", "使用和发展本民族语言文字的权利", .right⟩
theorem rule_510bd08061f5_10 (e : Evidence) :
    review check_510bd08061f5_10 e = outcome check_510bd08061f5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_510bd08061f5_10.context = .yes ∧ e.party check_510bd08061f5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510bd08061f5_10.action = .yes ∧ qualification check_510bd08061f5_10 e = .yes :=
  review_iff check_510bd08061f5_10 e
example : tests check_510bd08061f5_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十二条（节选）　从事标准化管理和服务工作的单位和个人，对工作中获悉的商业秘密负有保密义务。
特定人义务与承担记录
-/
def check_ba6f621dd53e_52 : Rule :=
  ⟨"从事标准化管理和服务工作的单位和个人，对工作中获悉的商业秘密", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_ba6f621dd53e_52 (e : Evidence) :
    review check_ba6f621dd53e_52 e = outcome check_ba6f621dd53e_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba6f621dd53e_52.context = .yes ∧ e.party check_ba6f621dd53e_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba6f621dd53e_52.action = .yes ∧ qualification check_ba6f621dd53e_52 e = .yes :=
  review_iff check_ba6f621dd53e_52 e
example : tests check_ba6f621dd53e_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十九条（节选）　人民法院、人民检察院、公安机关在办理案件过程中，应当及时告知符合法律援助条件的当事人有权申请法律援助。
特定人享有权益或待遇的条件
-/
def check_b04da6b8ebff_19 : Rule :=
  ⟨"人民法院、人民检察院、公安机关在办理案件过程中", "应当及时告知符合法律援助条件的当事人", "", "申请法律援助", .right⟩
theorem rule_b04da6b8ebff_19 (e : Evidence) :
    review check_b04da6b8ebff_19 e = outcome check_b04da6b8ebff_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b04da6b8ebff_19.context = .yes ∧ e.party check_b04da6b8ebff_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b04da6b8ebff_19.action = .yes ∧ qualification check_b04da6b8ebff_19 e = .yes :=
  review_iff check_b04da6b8ebff_19 e
example : tests check_b04da6b8ebff_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十三条（节选）　列入少数民族用品定点生产企业的清真食品生产、经营企业，享受国家和省的优惠政策。
特定人享有权益或待遇的条件
-/
def check_218f4dce1bfa_13 : Rule :=
  ⟨"列入少数民族用品定点生产企业的清真食品生产、经营企业，", "本分句依上下文确定的适用主体", "", "国家和省的优惠政策", .right⟩
theorem rule_218f4dce1bfa_13 (e : Evidence) :
    review check_218f4dce1bfa_13 e = outcome check_218f4dce1bfa_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_218f4dce1bfa_13.context = .yes ∧ e.party check_218f4dce1bfa_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_218f4dce1bfa_13.action = .yes ∧ qualification check_218f4dce1bfa_13 e = .yes :=
  review_iff check_218f4dce1bfa_13 e
example : tests check_218f4dce1bfa_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十三条（节选）　科协基层组织和各级科学技术团体的专职工作人员，享受其所在单位同级工作人员的待遇。
特定人享有权益或待遇的条件
-/
def check_574836463789_13 : Rule :=
  ⟨"科协基层组织和各级科学技术团体的专职工作人员，", "本分句依上下文确定的适用主体", "", "其所在单位同级工作人员的待遇", .right⟩
theorem rule_574836463789_13 (e : Evidence) :
    review check_574836463789_13 e = outcome check_574836463789_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_574836463789_13.context = .yes ∧ e.party check_574836463789_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_574836463789_13.action = .yes ∧ qualification check_574836463789_13 e = .yes :=
  review_iff check_574836463789_13 e
example : tests check_574836463789_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十七条（节选）　合作区内的企业，享受国家和省政府给予珲春市和合作区的相关优惠待遇。
特定人享有权益或待遇的条件
-/
def check_5f28983519d0_17 : Rule :=
  ⟨"合作区内的企业，", "本分句依上下文确定的适用主体", "", "国家和省政府给予珲春市和合作区的相关优惠待遇", .right⟩
theorem rule_5f28983519d0_17 (e : Evidence) :
    review check_5f28983519d0_17 e = outcome check_5f28983519d0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f28983519d0_17.context = .yes ∧ e.party check_5f28983519d0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f28983519d0_17.action = .yes ∧ qualification check_5f28983519d0_17 e = .yes :=
  review_iff check_5f28983519d0_17 e
example : tests check_5f28983519d0_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十五条（节选）　开发区内经管委会批准登记注册的企业，享受国家和省赋予开发区的各项优惠政策。
特定人享有权益或待遇的条件
-/
def check_5cb5a7048bcc_25 : Rule :=
  ⟨"开发区内经管委会批准登记注册的企业，", "本分句依上下文确定的适用主体", "", "国家和省赋予开发区的各项优惠政策", .right⟩
theorem rule_5cb5a7048bcc_25 (e : Evidence) :
    review check_5cb5a7048bcc_25 e = outcome check_5cb5a7048bcc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cb5a7048bcc_25.context = .yes ∧ e.party check_5cb5a7048bcc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cb5a7048bcc_25.action = .yes ∧ qualification check_5cb5a7048bcc_25 e = .yes :=
  review_iff check_5cb5a7048bcc_25 e
example : tests check_5cb5a7048bcc_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
