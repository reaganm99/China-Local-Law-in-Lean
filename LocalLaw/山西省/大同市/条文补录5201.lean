import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十一条（节选）　市人民代表大会决定授权常务委员会审议的议案，依照法律、法规的有关规定办理，必要时由常务委员会会议作出决定。
两类引用要求核对
-/
def check_37b178b023ed_21 : Rule :=
  ⟨"市人民代表大会决定授权常务委员会审议的议案，", "依照法律、法规的有关规定", .laws, (some .regulations), "办理，必要时由常务委员会会议作出决定"⟩
theorem rule_37b178b023ed_21 (e : Evidence) :
    review check_37b178b023ed_21 e = .conforms ↔ aligned check_37b178b023ed_21 e :=
  aligned_iff check_37b178b023ed_21 e
example : tests check_37b178b023ed_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十六条（节选）　常务委员会会议的表决方式，依照法律、法规的有关规定办理。
两类引用要求核对
-/
def check_37b178b023ed_36 : Rule :=
  ⟨"常务委员会会议的表决方式，", "依照法律、法规的有关规定", .laws, (some .regulations), "办理"⟩
theorem rule_37b178b023ed_36 (e : Evidence) :
    review check_37b178b023ed_36 e = .conforms ↔ aligned check_37b178b023ed_36 e :=
  aligned_iff check_37b178b023ed_36 e
example : tests check_37b178b023ed_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十三条（节选）　议案提出和处理的具体办法，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_c1021ec9d121_23 : Rule :=
  ⟨"议案提出和处理的具体办法，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c1021ec9d121_23 (e : Evidence) :
    review check_c1021ec9d121_23 e = .conforms ↔ aligned check_c1021ec9d121_23 e :=
  aligned_iff check_c1021ec9d121_23 e
example : tests check_c1021ec9d121_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十条（节选）　法规案的提出和审议，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_c1021ec9d121_30 : Rule :=
  ⟨"法规案的提出和审议，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c1021ec9d121_30 (e : Evidence) :
    review check_c1021ec9d121_30 e = .conforms ↔ aligned check_c1021ec9d121_30 e :=
  aligned_iff check_c1021ec9d121_30 e
example : tests check_c1021ec9d121_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十条（节选）　常务委员会组成人员的人选，市长、副市长的人选，市监察委员会主任、市中级人民法院院长和市人民检察院检察长的人选，由主席团或者代表依照有关法律法规的规定提名。
两类引用要求核对
-/
def check_c1021ec9d121_40 : Rule :=
  ⟨"常务委员会组成人员的人选，市长、副市长的人选，市监察委员会主任、市中级人民法院院长和市人民检察院检察长的人选，由主席团或者代表", "依照有关法律法规的规定", .laws, (some .regulations), "提名"⟩
theorem rule_c1021ec9d121_40 (e : Evidence) :
    review check_c1021ec9d121_40 e = .conforms ↔ aligned check_c1021ec9d121_40 e :=
  aligned_iff check_c1021ec9d121_40 e
example : tests check_c1021ec9d121_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十五条（节选）　对闭会期间提出的符合议案基本要求的代表议案，属于法规案的，可以依照有关法律法规的规定，由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程，或者先交市人民代表大会有关专门委员会审议，然后再由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程。
两类引用要求核对
-/
def check_d7a4c312e6e7_15 : Rule :=
  ⟨"对闭会期间提出的符合议案基本要求的代表议案，属于法规案的，可以", "依照有关法律法规的规定", .laws, (some .regulations), "由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程，或者先交市人民代表大会有关专门委员会审议，然后再由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程"⟩
theorem rule_d7a4c312e6e7_15 (e : Evidence) :
    review check_d7a4c312e6e7_15 e = .conforms ↔ aligned check_d7a4c312e6e7_15 e :=
  aligned_iff check_d7a4c312e6e7_15 e
example : tests check_d7a4c312e6e7_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第九条（节选）　设计单位的工程设计应当符合按照国家规定制定的建筑安全规程和技术规范，保证工程的安全性能。
单类引用要求核对
-/
def check_163982b22200_9 : Rule :=
  ⟨"设计单位的工程设计应当符合", "按照国家规定", .national, none, "制定的建筑安全规程和技术规范，保证工程的安全性能"⟩
theorem rule_163982b22200_9 (e : Evidence) :
    review check_163982b22200_9 e = .conforms ↔ aligned check_163982b22200_9 e :=
  aligned_iff check_163982b22200_9 e
example : tests check_163982b22200_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十九条（节选）　国家机关办公建筑、政府投资和以政府投资为主的公共建筑的节能改造，应当制定节能改造方案，经充分论证，并按照国家有关规定办理相关审批手续后，方可进行。
单类引用要求核对
-/
def check_f8c9cf8043e2_29 : Rule :=
  ⟨"国家机关办公建筑、政府投资和以政府投资为主的公共建筑的节能改造，应当制定节能改造方案，经充分论证，并", "按照国家有关规定", .national, none, "办理相关审批手续后，方可进行"⟩
theorem rule_f8c9cf8043e2_29 (e : Evidence) :
    review check_f8c9cf8043e2_29 e = .conforms ↔ aligned check_f8c9cf8043e2_29 e :=
  aligned_iff check_f8c9cf8043e2_29 e
example : tests check_f8c9cf8043e2_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十三条（节选）　经能效评定获得证书和标识的建筑工程项目、经有关部门认定的建筑节能技术和产品，按照国家有关规定享受相应的优惠政策。
单类引用要求核对
-/
def check_f8c9cf8043e2_33 : Rule :=
  ⟨"经能效评定获得证书和标识的建筑工程项目、经有关部门认定的建筑节能技术和产品，", "按照国家有关规定", .national, none, "享受相应的优惠政策"⟩
theorem rule_f8c9cf8043e2_33 (e : Evidence) :
    review check_f8c9cf8043e2_33 e = .conforms ↔ aligned check_f8c9cf8043e2_33 e :=
  aligned_iff check_f8c9cf8043e2_33 e
example : tests check_f8c9cf8043e2_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十三条（节选）　其他区域应当按照国家和省的规定逐步限制现场搅拌，提高预拌混凝土的使用比例。
两类引用要求核对
-/
def check_7eb7bb3d4109_13 : Rule :=
  ⟨"其他区域应当", "按照国家和省的规定", .national, (some .provincial), "逐步限制现场搅拌，提高预拌混凝土的使用比例"⟩
theorem rule_7eb7bb3d4109_13 (e : Evidence) :
    review check_7eb7bb3d4109_13 e = .conforms ↔ aligned check_7eb7bb3d4109_13 e :=
  aligned_iff check_7eb7bb3d4109_13 e
example : tests check_7eb7bb3d4109_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第三条（节选）　文瀛湖保护范围内的古堡、古墓等文物，文瀛湖堤坝，依照有关法律法规的规定保护管理。
两类引用要求核对
-/
def check_49f911ba85e6_3 : Rule :=
  ⟨"文瀛湖保护范围内的古堡、古墓等文物，文瀛湖堤坝，", "依照有关法律法规的规定", .laws, (some .regulations), "保护管理"⟩
theorem rule_49f911ba85e6_3 (e : Evidence) :
    review check_49f911ba85e6_3 e = .conforms ↔ aligned check_49f911ba85e6_3 e :=
  aligned_iff check_49f911ba85e6_3 e
example : tests check_49f911ba85e6_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第八条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，明确档案管理、档案基础设施建设、档案信息化等工作要求。
单类引用要求核对
-/
def check_ce4ce292a7cb_8 : Rule :=
  ⟨"", "按照国家规定", .national, none, "应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，明确档案管理、档案基础设施建设、档案信息化等工作要求"⟩
theorem rule_ce4ce292a7cb_8 (e : Evidence) :
    review check_ce4ce292a7cb_8 e = .conforms ↔ aligned check_ce4ce292a7cb_8 e :=
  aligned_iff check_ce4ce292a7cb_8 e
example : tests check_ce4ce292a7cb_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十八条（节选）　档案馆应当建立健全档案开放工作制度，并按照国家规定，通过其网站或者其他方式定期公布开放档案的目录。
单类引用要求核对
-/
def check_ce4ce292a7cb_18 : Rule :=
  ⟨"档案馆应当建立健全档案开放工作制度，并", "按照国家规定", .national, none, "通过其网站或者其他方式定期公布开放档案的目录"⟩
theorem rule_ce4ce292a7cb_18 (e : Evidence) :
    review check_ce4ce292a7cb_18 e = .conforms ↔ aligned check_ce4ce292a7cb_18 e :=
  aligned_iff check_ce4ce292a7cb_18 e
example : tests check_ce4ce292a7cb_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第十六条（节选）　电动车所有权转移、登记内容变更、注销及盗抢备案登记，按照法律法规的有关规定办理。
两类引用要求核对
-/
def check_e5991f501558_16 : Rule :=
  ⟨"电动车所有权转移、登记内容变更、注销及盗抢备案登记，", "按照法律法规的有关规定", .laws, (some .regulations), "办理"⟩
theorem rule_e5991f501558_16 (e : Evidence) :
    review check_e5991f501558_16 e = .conforms ↔ aligned check_e5991f501558_16 e :=
  aligned_iff check_e5991f501558_16 e
example : tests check_e5991f501558_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第三十三条（节选）　电动轮椅车、电动独轮车、电动摇摆车、电瓶旅游观光车、电动平衡车、两轮并排式电动滑行车等车种，按照法律法规的有关规定监管。
两类引用要求核对
-/
def check_e5991f501558_33 : Rule :=
  ⟨"电动轮椅车、电动独轮车、电动摇摆车、电瓶旅游观光车、电动平衡车、两轮并排式电动滑行车等车种，", "按照法律法规的有关规定", .laws, (some .regulations), "监管"⟩
theorem rule_e5991f501558_33 (e : Evidence) :
    review check_e5991f501558_33 e = .conforms ↔ aligned check_e5991f501558_33 e :=
  aligned_iff check_e5991f501558_33 e
example : tests check_e5991f501558_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第五条（节选）　本市各级人民代表大会常务委员会根据有关法律、法规的规定，对同级人民政府实行执法责任制的情况进行监督。
两类引用要求核对
-/
def check_5fe93e8bc769_5 : Rule :=
  ⟨"本市各级人民代表大会常务委员会", "根据有关法律、法规的规定", .laws, (some .regulations), "对同级人民政府实行执法责任制的情况进行监督"⟩
theorem rule_5fe93e8bc769_5 (e : Evidence) :
    review check_5fe93e8bc769_5 e = .conforms ↔ aligned check_5fe93e8bc769_5 e :=
  aligned_iff check_5fe93e8bc769_5 e
example : tests check_5fe93e8bc769_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
