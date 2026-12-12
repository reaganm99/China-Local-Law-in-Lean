import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十四条（节选）　乡镇人民代表大会应当依法规范选举工作程序，
行动合法性核对
-/
def check_42ec4a660a56_24 : Rule := ⟨"乡镇人民代表大会", .lawful, "依法", "规范选举工作程序"⟩
theorem rule_42ec4a660a56_24 (e : Evidence) :
    review check_42ec4a660a56_24 e = .met ↔ fulfilled check_42ec4a660a56_24 e :=
  met_iff check_42ec4a660a56_24 e
example : tests check_42ec4a660a56_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十八条（节选）　经营者收购、销售商品和提供服务，应当依法实行明码标价。
行动合法性核对
-/
def check_44b241a4025d_18 : Rule := ⟨"经营者收购、销售商品和提供服务，", .lawful, "依法", "实行明码标价"⟩
theorem rule_44b241a4025d_18 (e : Evidence) :
    review check_44b241a4025d_18 e = .met ↔ fulfilled check_44b241a4025d_18 e :=
  met_iff check_44b241a4025d_18 e
example : tests check_44b241a4025d_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第四条（节选）　中小学生应当积极参加学校组织的体育课、大课间体育活动、运动会等体育锻炼。
办理程度核对
-/
def check_62cbda9d1911_4 : Rule := ⟨"中小学生", .quality, "积极", "参加学校组织的体育课、大课间体育活动、运动会等体育锻炼"⟩
theorem rule_62cbda9d1911_4 (e : Evidence) :
    review check_62cbda9d1911_4 e = .met ↔ fulfilled check_62cbda9d1911_4 e :=
  met_iff check_62cbda9d1911_4 e
example : tests check_62cbda9d1911_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第五条（节选）　省人民政府、衡阳市人民政府林业主管部门应当按照管理权限加强对南岳衡山风景名胜区保护的监督管理。
行动与明示依据核对
-/
def check_2190882a59d1_5 : Rule := ⟨"省人民政府、衡阳市人民政府林业主管部门", .reference, "按照管理权限", "加强对南岳衡山风景名胜区保护的监督管理"⟩
theorem rule_2190882a59d1_5 (e : Evidence) :
    review check_2190882a59d1_5 e = .met ↔ fulfilled check_2190882a59d1_5 e :=
  met_iff check_2190882a59d1_5 e
example : tests check_2190882a59d1_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第七条（节选）　常务委员会应当充分运用现代信息技术开展监督工作，
办理程度核对
-/
def check_937e2cef25da_7 : Rule := ⟨"常务委员会", .quality, "充分", "运用现代信息技术开展监督工作"⟩
theorem rule_937e2cef25da_7 (e : Evidence) :
    review check_937e2cef25da_7 e = .met ↔ fulfilled check_937e2cef25da_7 e :=
  met_iff check_937e2cef25da_7 e
example : tests check_937e2cef25da_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十四条（节选）　有关国家机关和单位应当按照常务委员会的工作程序予以协助。
行动与明示依据核对
-/
def check_937e2cef25da_14 : Rule := ⟨"有关国家机关和单位", .reference, "按照常务委员会的工作程序", "予以协助"⟩
theorem rule_937e2cef25da_14 (e : Evidence) :
    review check_937e2cef25da_14 e = .met ↔ fulfilled check_937e2cef25da_14 e :=
  met_iff check_937e2cef25da_14 e
example : tests check_937e2cef25da_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与地方性法规草案的起草调研工作。
行动时效性核对
-/
def check_fc8a9b27dd84_50 : Rule := ⟨"省人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与地方性法规草案的起草调研工作"⟩
theorem rule_fc8a9b27dd84_50 (e : Evidence) :
    review check_fc8a9b27dd84_50 e = .met ↔ fulfilled check_fc8a9b27dd84_50 e :=
  met_iff check_fc8a9b27dd84_50 e
example : tests check_fc8a9b27dd84_50 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十五条（节选）　乡（镇）人民政府和街道办事处应当根据县级年度地质灾害防治方案编制年度地质灾害防治实施方案，
行动与明示依据核对
-/
def check_d18d4c4b1a83_25 : Rule := ⟨"乡（镇）人民政府和街道办事处", .reference, "根据县级年度地质灾害防治方案", "编制年度地质灾害防治实施方案"⟩
theorem rule_d18d4c4b1a83_25 (e : Evidence) :
    review check_d18d4c4b1a83_25 e = .met ↔ fulfilled check_d18d4c4b1a83_25 e :=
  met_iff check_d18d4c4b1a83_25 e
example : tests check_d18d4c4b1a83_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十六条（节选）　城市道路、广场等公共场所应当合理设置公共厕所。
办理程度核对
-/
def check_c80f74b9c063_26 : Rule := ⟨"城市道路、广场等公共场所", .quality, "合理", "设置公共厕所"⟩
theorem rule_c80f74b9c063_26 (e : Evidence) :
    review check_c80f74b9c063_26 e = .met ↔ fulfilled check_c80f74b9c063_26 e :=
  met_iff check_c80f74b9c063_26 e
example : tests check_c80f74b9c063_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十七条（节选）　大中型水库应当按照设计运行方案进行调度，
行动与明示依据核对
-/
def check_154248f7cd84_37 : Rule := ⟨"大中型水库", .reference, "按照设计运行方案", "进行调度"⟩
theorem rule_154248f7cd84_37 (e : Evidence) :
    review check_154248f7cd84_37 e = .met ↔ fulfilled check_154248f7cd84_37 e :=
  met_iff check_154248f7cd84_37 e
example : tests check_154248f7cd84_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第九条（节选）　现有燃煤发电机组（含热电联产）应当限期实行超低排放改造。
行动时效性核对
-/
def check_f247cf0f2efd_9 : Rule := ⟨"现有燃煤发电机组（含热电联产）", .timing, "限期", "实行超低排放改造"⟩
theorem rule_f247cf0f2efd_9 (e : Evidence) :
    review check_f247cf0f2efd_9 e = .met ↔ fulfilled check_f247cf0f2efd_9 e :=
  met_iff check_f247cf0f2efd_9 e
example : tests check_f247cf0f2efd_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第二十五条（节选）　幼儿园应当优先保护幼儿的生命和健康；
行动优先性核对
-/
def check_9d2f422ff47c_25 : Rule := ⟨"幼儿园", .priority, "优先", "保护幼儿的生命和健康"⟩
theorem rule_9d2f422ff47c_25 (e : Evidence) :
    review check_9d2f422ff47c_25 e = .met ↔ fulfilled check_9d2f422ff47c_25 e :=
  met_iff check_9d2f422ff47c_25 e
example : tests check_9d2f422ff47c_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十八条（节选）　尾矿库的建设、运行、回采、闭库和再利用应当严格执行法律法规和国家有关安全技术规范。
办理程度核对
-/
def check_a33ab50857a3_28 : Rule := ⟨"尾矿库的建设、运行、回采、闭库和再利用", .quality, "严格", "执行法律法规和国家有关安全技术规范"⟩
theorem rule_a33ab50857a3_28 (e : Evidence) :
    review check_a33ab50857a3_28 e = .met ↔ fulfilled check_a33ab50857a3_28 e :=
  met_iff check_a33ab50857a3_28 e
example : tests check_a33ab50857a3_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十二条（节选）　农民专业合作社应当依法建立财务制度并经成员（代表）大会审议通过。
行动合法性核对
-/
def check_f303f6afd141_12 : Rule := ⟨"农民专业合作社", .lawful, "依法", "建立财务制度并经成员（代表）大会审议通过"⟩
theorem rule_f303f6afd141_12 (e : Evidence) :
    review check_f303f6afd141_12 e = .met ↔ fulfilled check_f303f6afd141_12 e :=
  met_iff check_f303f6afd141_12 e
example : tests check_f303f6afd141_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十四条（节选）　农民专业合作社进行农产品加工所需的非农建设用地，县级以上人民政府国土资源行政管理部门应当优先安排用地计划，
行动优先性核对
-/
def check_f303f6afd141_24 : Rule := ⟨"农民专业合作社进行农产品加工所需的非农建设用地，县级以上人民政府国土资源行政管理部门", .priority, "优先", "安排用地计划"⟩
theorem rule_f303f6afd141_24 (e : Evidence) :
    review check_f303f6afd141_24 e = .met ↔ fulfilled check_f303f6afd141_24 e :=
  met_iff check_f303f6afd141_24 e
example : tests check_f303f6afd141_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十九条（节选）　移送涉嫌破坏耕地犯罪案件，需要对耕地破坏程度进行鉴定的，县级以上人民政府自然资源、农业农村主管部门应当依法组织鉴定。
行动合法性核对
-/
def check_291b9d3cfd4d_19 : Rule := ⟨"移送涉嫌破坏耕地犯罪案件，需要对耕地破坏程度进行鉴定的，县级以上人民政府自然资源、农业农村主管部门", .lawful, "依法", "组织鉴定"⟩
theorem rule_291b9d3cfd4d_19 (e : Evidence) :
    review check_291b9d3cfd4d_19 e = .met ↔ fulfilled check_291b9d3cfd4d_19 e :=
  met_iff check_291b9d3cfd4d_19 e
example : tests check_291b9d3cfd4d_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第二十二条（节选）　列入土壤污染风险管控和修复名录的建设用地地块，土壤污染责任人应当按照规定采取相应的风险管控措施；
行动与明示依据核对
-/
def check_08778ddacb4f_22 : Rule := ⟨"列入土壤污染风险管控和修复名录的建设用地地块，土壤污染责任人", .reference, "按照规定", "采取相应的风险管控措施"⟩
theorem rule_08778ddacb4f_22 (e : Evidence) :
    review check_08778ddacb4f_22 e = .met ↔ fulfilled check_08778ddacb4f_22 e :=
  met_iff check_08778ddacb4f_22 e
example : tests check_08778ddacb4f_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第十五条（节选）　互联网平台企业在制定平台进入退出、订单分配、抽成报酬、工作时间、奖惩等直接涉及从业人员权益的制度规则和平台算法时，应当充分考虑女性从业人员的生理特点，
办理程度核对
-/
def check_e1ec24e0b964_15 : Rule := ⟨"互联网平台企业在制定平台进入退出、订单分配、抽成报酬、工作时间、奖惩等直接涉及从业人员权益的制度规则和平台算法时，", .quality, "充分", "考虑女性从业人员的生理特点"⟩
theorem rule_e1ec24e0b964_15 (e : Evidence) :
    review check_e1ec24e0b964_15 e = .met ↔ fulfilled check_e1ec24e0b964_15 e :=
  met_iff check_e1ec24e0b964_15 e
example : tests check_e1ec24e0b964_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织应当依法履行保护归侨、侨眷合法权益的义务。
行动合法性核对
-/
def check_b1fc0502039e_4 : Rule := ⟨"国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织", .lawful, "依法", "履行保护归侨、侨眷合法权益的义务"⟩
theorem rule_b1fc0502039e_4 (e : Evidence) :
    review check_b1fc0502039e_4 e = .met ↔ fulfilled check_b1fc0502039e_4 e :=
  met_iff check_b1fc0502039e_4 e
example : tests check_b1fc0502039e_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十二条（节选）　对经济困难的归侨、侨眷，当地法律援助机构应当依法提供法律援助。
行动合法性核对
-/
def check_b1fc0502039e_22 : Rule := ⟨"对经济困难的归侨、侨眷，当地法律援助机构", .lawful, "依法", "提供法律援助"⟩
theorem rule_b1fc0502039e_22 (e : Evidence) :
    review check_b1fc0502039e_22 e = .met ↔ fulfilled check_b1fc0502039e_22 e :=
  met_iff check_b1fc0502039e_22 e
example : tests check_b1fc0502039e_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十四条（节选）　县级人民政府及其有关部门应当优先改造符合条件的农村困难残疾人家庭的危房，
行动优先性核对
-/
def check_8ff6bb81b949_34 : Rule := ⟨"县级人民政府及其有关部门", .priority, "优先", "改造符合条件的农村困难残疾人家庭的危房"⟩
theorem rule_8ff6bb81b949_34 (e : Evidence) :
    review check_8ff6bb81b949_34 e = .met ↔ fulfilled check_8ff6bb81b949_34 e :=
  met_iff check_8ff6bb81b949_34 e
example : tests check_8ff6bb81b949_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十六条（节选）　托儿所、幼儿园必须严格实施婴幼儿保健管理制度，
办理程度核对
-/
def check_d836c11ece02_26 : Rule := ⟨"托儿所、幼儿园", .quality, "严格", "实施婴幼儿保健管理制度"⟩
theorem rule_d836c11ece02_26 (e : Evidence) :
    review check_d836c11ece02_26 e = .met ↔ fulfilled check_d836c11ece02_26 e :=
  met_iff check_d836c11ece02_26 e
example : tests check_d836c11ece02_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第三十四条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，
办理程度核对
-/
def check_d836c11ece02_34 : Rule := ⟨"从事母婴保健工作的人员", .quality, "严格", "遵守职业道德"⟩
theorem rule_d836c11ece02_34 (e : Evidence) :
    review check_d836c11ece02_34 e = .met ↔ fulfilled check_d836c11ece02_34 e :=
  met_iff check_d836c11ece02_34 e
example : tests check_d836c11ece02_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第十九条（节选）　省财政应当充分考虑民族自治地方的公共服务支出成本差异、经济和社会发展水平等因素，
办理程度核对
-/
def check_643b93908dd5_19 : Rule := ⟨"省财政", .quality, "充分", "考虑民族自治地方的公共服务支出成本差异、经济和社会发展水平等因素"⟩
theorem rule_643b93908dd5_19 (e : Evidence) :
    review check_643b93908dd5_19 e = .met ↔ fulfilled check_643b93908dd5_19 e :=
  met_iff check_643b93908dd5_19 e
example : tests check_643b93908dd5_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十七条（节选）　发生火灾的单位和有关人员应当按照消防救援机构的要求保护现场，
行动与明示依据核对
-/
def check_043552042f00_57 : Rule := ⟨"发生火灾的单位和有关人员", .reference, "按照消防救援机构的要求", "保护现场"⟩
theorem rule_043552042f00_57 (e : Evidence) :
    review check_043552042f00_57 e = .met ↔ fulfilled check_043552042f00_57 e :=
  met_iff check_043552042f00_57 e
example : tests check_043552042f00_57 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十一条（节选）　审计机关实施任期经济责任审计应当依法提出审计结果报告。
行动合法性核对
-/
def check_eea4adf1c38c_21 : Rule := ⟨"审计机关实施任期经济责任审计", .lawful, "依法", "提出审计结果报告"⟩
theorem rule_eea4adf1c38c_21 (e : Evidence) :
    review check_eea4adf1c38c_21 e = .met ↔ fulfilled check_eea4adf1c38c_21 e :=
  met_iff check_eea4adf1c38c_21 e
example : tests check_eea4adf1c38c_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十五条（节选）　对交通、游览设施应当适时进行检查和维护。
行动时效性核对
-/
def check_a7a7aa1d3ac1_25 : Rule := ⟨"对交通、游览设施", .timing, "适时", "进行检查和维护"⟩
theorem rule_a7a7aa1d3ac1_25 (e : Evidence) :
    review check_a7a7aa1d3ac1_25 e = .met ↔ fulfilled check_a7a7aa1d3ac1_25 e :=
  met_iff check_a7a7aa1d3ac1_25 e
example : tests check_a7a7aa1d3ac1_25 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十四条（节选）　使用添加剂的，还应当按照规定标明添加剂的名称。
行动与明示依据核对
-/
def check_476285bee129_14 : Rule := ⟨"使用添加剂的，还", .reference, "按照规定", "标明添加剂的名称"⟩
theorem rule_476285bee129_14 (e : Evidence) :
    review check_476285bee129_14 e = .met ↔ fulfilled check_476285bee129_14 e :=
  met_iff check_476285bee129_14 e
example : tests check_476285bee129_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第六条（节选）　森林公园应当依法设立管理组织，
行动合法性核对
-/
def check_38973eedc423_6 : Rule := ⟨"森林公园", .lawful, "依法", "设立管理组织"⟩
theorem rule_38973eedc423_6 (e : Evidence) :
    review check_38973eedc423_6 e = .met ↔ fulfilled check_38973eedc423_6 e :=
  met_iff check_38973eedc423_6 e
example : tests check_38973eedc423_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第七条（节选）　县级以上气象主管机构应当依法组织对国土空间规划、国家和省重点建设工程、重大区域性经济开发项目，
行动合法性核对
-/
def check_079f02ecaa64_7 : Rule := ⟨"县级以上气象主管机构", .lawful, "依法", "组织对国土空间规划、国家和省重点建设工程、重大区域性经济开发项目"⟩
theorem rule_079f02ecaa64_7 (e : Evidence) :
    review check_079f02ecaa64_7 e = .met ↔ fulfilled check_079f02ecaa64_7 e :=
  met_iff check_079f02ecaa64_7 e
example : tests check_079f02ecaa64_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十二条（节选）　水利工程供水应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_d4af416641b6_22 : Rule := ⟨"水利工程供水", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_d4af416641b6_22 (e : Evidence) :
    review check_d4af416641b6_22 e = .met ↔ fulfilled check_d4af416641b6_22 e :=
  met_iff check_d4af416641b6_22 e
example : tests check_d4af416641b6_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十二条（节选）　水能资源开发利用项目应当按照基本建设程序办理审批手续。
行动与明示依据核对
-/
def check_f565fc4ebdf5_12 : Rule := ⟨"水能资源开发利用项目", .reference, "按照基本建设程序", "办理审批手续"⟩
theorem rule_f565fc4ebdf5_12 (e : Evidence) :
    review check_f565fc4ebdf5_12 e = .met ↔ fulfilled check_f565fc4ebdf5_12 e :=
  met_iff check_f565fc4ebdf5_12 e
example : tests check_f565fc4ebdf5_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十四条（节选）　水能资源开发利用项目应当依法实行项目法人制、招投标制、工程监理制，
行动合法性核对
-/
def check_f565fc4ebdf5_14 : Rule := ⟨"水能资源开发利用项目", .lawful, "依法", "实行项目法人制、招投标制、工程监理制"⟩
theorem rule_f565fc4ebdf5_14 (e : Evidence) :
    review check_f565fc4ebdf5_14 e = .met ↔ fulfilled check_f565fc4ebdf5_14 e :=
  met_iff check_f565fc4ebdf5_14 e
example : tests check_f565fc4ebdf5_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十七条（节选）　县级以上人民政府水行政主管部门应当切实履行水能资源开发利用的监督管理职责，
办理程度核对
-/
def check_f565fc4ebdf5_17 : Rule := ⟨"县级以上人民政府水行政主管部门", .quality, "切实", "履行水能资源开发利用的监督管理职责"⟩
theorem rule_f565fc4ebdf5_17 (e : Evidence) :
    review check_f565fc4ebdf5_17 e = .met ↔ fulfilled check_f565fc4ebdf5_17 e :=
  met_iff check_f565fc4ebdf5_17 e
example : tests check_f565fc4ebdf5_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十条（节选）　住宅专项维修资金的管理和使用，应当依法接受审计部门的审计监督。
行动合法性核对
-/
def check_f6cb45b649f8_60 : Rule := ⟨"住宅专项维修资金的管理和使用，", .lawful, "依法", "接受审计部门的审计监督"⟩
theorem rule_f6cb45b649f8_60 (e : Evidence) :
    review check_f6cb45b649f8_60 e = .met ↔ fulfilled check_f6cb45b649f8_60 e :=
  met_iff check_f6cb45b649f8_60 e
example : tests check_f6cb45b649f8_60 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第四条（节选）　红十字会应当依法开展现场救护培训，
行动合法性核对
-/
def check_8d908d3a1c8b_4 : Rule := ⟨"红十字会", .lawful, "依法", "开展现场救护培训"⟩
theorem rule_8d908d3a1c8b_4 (e : Evidence) :
    review check_8d908d3a1c8b_4 e = .met ↔ fulfilled check_8d908d3a1c8b_4 e :=
  met_iff check_8d908d3a1c8b_4 e
example : tests check_8d908d3a1c8b_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第七条（节选）　电力设施所有人、管理人（包括电力企业和用户）应当依法履行电力设施保护和供用电秩序维护的义务，
行动合法性核对
-/
def check_bde946273f03_7 : Rule := ⟨"电力设施所有人、管理人（包括电力企业和用户）", .lawful, "依法", "履行电力设施保护和供用电秩序维护的义务"⟩
theorem rule_bde946273f03_7 (e : Evidence) :
    review check_bde946273f03_7 e = .met ↔ fulfilled check_bde946273f03_7 e :=
  met_iff check_bde946273f03_7 e
example : tests check_bde946273f03_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第二十条（节选）　涉及耕地质量建设的项目施工单位应当按照国家和省有关耕地质量建设的技术标准进行施工。
行动与明示依据核对
-/
def check_76716ab7445e_20 : Rule := ⟨"涉及耕地质量建设的项目施工单位", .reference, "按照国家和省有关耕地质量建设的技术标准", "进行施工"⟩
theorem rule_76716ab7445e_20 (e : Evidence) :
    review check_76716ab7445e_20 e = .met ↔ fulfilled check_76716ab7445e_20 e :=
  met_iff check_76716ab7445e_20 e
example : tests check_76716ab7445e_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十六条（节选）　见义勇为人员负伤、致残、死亡，有加害人的，加害人应当依法承担法律责任；
行动合法性核对
-/
def check_8e02ce192b2c_16 : Rule := ⟨"见义勇为人员负伤、致残、死亡，有加害人的，加害人", .lawful, "依法", "承担法律责任"⟩
theorem rule_8e02ce192b2c_16 (e : Evidence) :
    review check_8e02ce192b2c_16 e = .met ↔ fulfilled check_8e02ce192b2c_16 e :=
  met_iff check_8e02ce192b2c_16 e
example : tests check_8e02ce192b2c_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十九条（节选）　在就业、入伍、入学、转业（退伍）安置、住房等方面，同等条件下应当优先安排见义勇为人员。
行动优先性核对
-/
def check_8e02ce192b2c_19 : Rule := ⟨"在就业、入伍、入学、转业（退伍）安置、住房等方面，同等条件下", .priority, "优先", "安排见义勇为人员"⟩
theorem rule_8e02ce192b2c_19 (e : Evidence) :
    review check_8e02ce192b2c_19 e = .met ↔ fulfilled check_8e02ce192b2c_19 e :=
  met_iff check_8e02ce192b2c_19 e
example : tests check_8e02ce192b2c_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十七条（节选）　县级以上人大常委会、人民政府、监察委员会、人民法院、人民检察院以及其他规范性文件制定机关应当按照各自职责参与数据库建设和维护，
行动与明示依据核对
-/
def check_2c926628545b_27 : Rule := ⟨"县级以上人大常委会、人民政府、监察委员会、人民法院、人民检察院以及其他规范性文件制定机关", .reference, "按照各自职责", "参与数据库建设和维护"⟩
theorem rule_2c926628545b_27 (e : Evidence) :
    review check_2c926628545b_27 e = .met ↔ fulfilled check_2c926628545b_27 e :=
  met_iff check_2c926628545b_27 e
example : tests check_2c926628545b_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第三十五条（节选）　通信业务经营者应当依法加强对通信用户发布、传输信息的管理，
行动合法性核对
-/
def check_7fc5fe70fe96_35 : Rule := ⟨"通信业务经营者", .lawful, "依法", "加强对通信用户发布、传输信息的管理"⟩
theorem rule_7fc5fe70fe96_35 (e : Evidence) :
    review check_7fc5fe70fe96_35 e = .met ↔ fulfilled check_7fc5fe70fe96_35 e :=
  met_iff check_7fc5fe70fe96_35 e
example : tests check_7fc5fe70fe96_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第十六条（节选）　邮筒(箱)应当按照规定标明开取频次和时间。
行动与明示依据核对
-/
def check_02f218506635_16 : Rule := ⟨"邮筒(箱)", .reference, "按照规定", "标明开取频次和时间"⟩
theorem rule_02f218506635_16 (e : Evidence) :
    review check_02f218506635_16 e = .met ↔ fulfilled check_02f218506635_16 e :=
  met_iff check_02f218506635_16 e
example : tests check_02f218506635_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文节选
第七条（节选）　省生态环境主管部门应当按照国家和省要求建立省非道路移动机械信息管理平台，
行动与明示依据核对
-/
def check_e31c24a35baf_7 : Rule := ⟨"省生态环境主管部门", .reference, "按照国家和省要求", "建立省非道路移动机械信息管理平台"⟩
theorem rule_e31c24a35baf_7 (e : Evidence) :
    review check_e31c24a35baf_7 e = .met ↔ fulfilled check_e31c24a35baf_7 e :=
  met_iff check_e31c24a35baf_7 e
example : tests check_e31c24a35baf_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第六条（节选）　各级人民政府和人民团体、社会组织、学校、新闻媒体等社会各方面，应当积极开展生态环境保护和公共卫生安全的宣传教育和引导，
办理程度核对
-/
def check_34c58cabc6c3_6 : Rule := ⟨"各级人民政府和人民团体、社会组织、学校、新闻媒体等社会各方面，", .quality, "积极", "开展生态环境保护和公共卫生安全的宣传教育和引导"⟩
theorem rule_34c58cabc6c3_6 (e : Evidence) :
    review check_34c58cabc6c3_6 e = .met ↔ fulfilled check_34c58cabc6c3_6 e :=
  met_iff check_34c58cabc6c3_6 e
example : tests check_34c58cabc6c3_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第八条（节选）　行政事业性收费应当按照国家和省有关规定设立和征收。
行动与明示依据核对
-/
def check_a3755dbfc8d0_8 : Rule := ⟨"行政事业性收费", .reference, "按照国家和省有关规定", "设立和征收"⟩
theorem rule_a3755dbfc8d0_8 (e : Evidence) :
    review check_a3755dbfc8d0_8 e = .met ↔ fulfilled check_a3755dbfc8d0_8 e :=
  met_iff check_a3755dbfc8d0_8 e
example : tests check_a3755dbfc8d0_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第七条（节选）　韶山风景名胜区的保护、建设和管理应当严格遵循韶山风景名胜区总体规划和详细规划。
办理程度核对
-/
def check_0810c7e216df_7 : Rule := ⟨"韶山风景名胜区的保护、建设和管理", .quality, "严格", "遵循韶山风景名胜区总体规划和详细规划"⟩
theorem rule_0810c7e216df_7 (e : Evidence) :
    review check_0810c7e216df_7 e = .met ↔ fulfilled check_0810c7e216df_7 e :=
  met_iff check_0810c7e216df_7 e
example : tests check_0810c7e216df_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十九条（节选）　在韶山风景名胜区内从事旅游、餐饮、住宿、销售、客运、广告、娱乐、摄影、出售花篮及服务等经营活动，应当依法办理有关手续，
行动合法性核对
-/
def check_0810c7e216df_29 : Rule := ⟨"在韶山风景名胜区内从事旅游、餐饮、住宿、销售、客运、广告、娱乐、摄影、出售花篮及服务等经营活动，", .lawful, "依法", "办理有关手续"⟩
theorem rule_0810c7e216df_29 (e : Evidence) :
    review check_0810c7e216df_29 e = .met ↔ fulfilled check_0810c7e216df_29 e :=
  met_iff check_0810c7e216df_29 e
example : tests check_0810c7e216df_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十一条（节选）　在风景名胜区内进行建设活动，建设单位应当依法开展环境影响评价和地质灾害危险性评估，
行动合法性核对
-/
def check_5c502569772d_21 : Rule := ⟨"在风景名胜区内进行建设活动，建设单位", .lawful, "依法", "开展环境影响评价和地质灾害危险性评估"⟩
theorem rule_5c502569772d_21 (e : Evidence) :
    review check_5c502569772d_21 e = .met ↔ fulfilled check_5c502569772d_21 e :=
  met_iff check_5c502569772d_21 e
example : tests check_5c502569772d_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十一条（节选）　县级以上人民政府设立的中小企业发展专项资金，应当优先支持中小高新技术企业。
行动优先性核对
-/
def check_416b856e0530_21 : Rule := ⟨"县级以上人民政府设立的中小企业发展专项资金，", .priority, "优先", "支持中小高新技术企业"⟩
theorem rule_416b856e0530_21 (e : Evidence) :
    review check_416b856e0530_21 e = .met ↔ fulfilled check_416b856e0530_21 e :=
  met_iff check_416b856e0530_21 e
example : tests check_416b856e0530_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
