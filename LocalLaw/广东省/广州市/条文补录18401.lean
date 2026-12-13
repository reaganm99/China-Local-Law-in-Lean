import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十七条（节选）　本市仲裁机构可以与高等院校、行业协会、商会和国际组织等合作，
首项明确行为的选择办理
-/
def check_30f6a0731878_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本市仲裁机构", "", "与高等院校、行业协会、商会和国际组织等合作", .choice⟩
theorem rule_30f6a0731878_17 (e : Evidence) :
    review check_30f6a0731878_17 e = outcome check_30f6a0731878_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_30f6a0731878_17.context = .yes ∧ e.party check_30f6a0731878_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30f6a0731878_17.action = .yes ∧ qualification check_30f6a0731878_17 e = .yes :=
  review_iff check_30f6a0731878_17 e
example : tests check_30f6a0731878_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十八条（节选）　公共图书馆应当做好文献信息资源的保存和保护工作，
首项明确行为的履行义务
-/
def check_c0555304d246_28 : Rule :=
  ⟨"公共图书馆", "本分句依上下文确定的适用主体", "", "做好文献信息资源的保存和保护工作", .duty⟩
theorem rule_c0555304d246_28 (e : Evidence) :
    review check_c0555304d246_28 e = outcome check_c0555304d246_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0555304d246_28.context = .yes ∧ e.party check_c0555304d246_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0555304d246_28.action = .yes ∧ qualification check_c0555304d246_28 e = .yes :=
  review_iff check_c0555304d246_28 e
example : tests check_c0555304d246_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十六条（节选）　公共图书馆应当依法保护和使用用户信息，
首项明确行为的履行义务
-/
def check_c0555304d246_46 : Rule :=
  ⟨"公共图书馆", "本分句依上下文确定的适用主体", "依法", "保护和使用用户信息", .duty⟩
theorem rule_c0555304d246_46 (e : Evidence) :
    review check_c0555304d246_46 e = outcome check_c0555304d246_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0555304d246_46.context = .yes ∧ e.party check_c0555304d246_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0555304d246_46.action = .yes ∧ qualification check_c0555304d246_46 e = .yes :=
  review_iff check_c0555304d246_46 e
example : tests check_c0555304d246_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十条（节选）　动物卫生监督机构应当将犬只伤人情况和检验情况报送公安机关，
首项明确行为的履行义务
-/
def check_c559b71113f0_30 : Rule :=
  ⟨"本条适用范围与共同条件", "动物卫生监督机构", "", "将犬只伤人情况和检验情况报送公安机关", .duty⟩
theorem rule_c559b71113f0_30 (e : Evidence) :
    review check_c559b71113f0_30 e = outcome check_c559b71113f0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c559b71113f0_30.context = .yes ∧ e.party check_c559b71113f0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c559b71113f0_30.action = .yes ∧ qualification check_c559b71113f0_30 e = .yes :=
  review_iff check_c559b71113f0_30 e
example : tests check_c559b71113f0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十条（节选）　建设单位或者个人应当在施工现场明显位置设置建设工程规划许可公告牌或者张贴公示《乡村建设规划许可证》及其所有附图、附件复印件，
首项明确行为的履行义务
-/
def check_394abda6a156_50 : Rule :=
  ⟨"本条适用范围与共同条件", "建设单位或者个人", "", "在施工现场明显位置设置建设工程规划许可公告牌或者张贴公示《乡村建设规划许可证》及其所有附图、附件复印件", .duty⟩
theorem rule_394abda6a156_50 (e : Evidence) :
    review check_394abda6a156_50 e = outcome check_394abda6a156_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_394abda6a156_50.context = .yes ∧ e.party check_394abda6a156_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_394abda6a156_50.action = .yes ∧ qualification check_394abda6a156_50 e = .yes :=
  review_iff check_394abda6a156_50 e
example : tests check_394abda6a156_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第七条（节选）　房地产权证书与房地产登记簿的记载应当保持一致，
首项明确行为的履行义务
-/
def check_05334fdfe300_7 : Rule :=
  ⟨"房地产权证书与房地产登记簿的记载", "本分句依上下文确定的适用主体", "", "保持一致", .duty⟩
theorem rule_05334fdfe300_7 (e : Evidence) :
    review check_05334fdfe300_7 e = outcome check_05334fdfe300_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_05334fdfe300_7.context = .yes ∧ e.party check_05334fdfe300_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05334fdfe300_7.action = .yes ∧ qualification check_05334fdfe300_7 e = .yes :=
  review_iff check_05334fdfe300_7 e
example : tests check_05334fdfe300_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十一条（节选）　奖励见义勇为人员应当公开进行，
首项明确行为的履行义务
-/
def check_c3c0c3cf606d_11 : Rule :=
  ⟨"本条适用范围与共同条件", "奖励见义勇为人员", "", "公开进行", .duty⟩
theorem rule_c3c0c3cf606d_11 (e : Evidence) :
    review check_c3c0c3cf606d_11 e = outcome check_c3c0c3cf606d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_11.context = .yes ∧ e.party check_c3c0c3cf606d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_11.action = .yes ∧ qualification check_c3c0c3cf606d_11 e = .yes :=
  review_iff check_c3c0c3cf606d_11 e
example : tests check_c3c0c3cf606d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十条（节选）　工会依法维护从业人员在安全生产方面的合法权益，有权提出改善劳动条件、保障安全生产的意见和建议，
首项明确行为的行使权利
-/
def check_bf01e52da037_10 : Rule :=
  ⟨"工会依法维护从业人员在安全生产方面的合法权益，", "本分句依上下文确定的适用主体", "", "提出改善劳动条件、保障安全生产的意见和建议", .right⟩
theorem rule_bf01e52da037_10 (e : Evidence) :
    review check_bf01e52da037_10 e = outcome check_bf01e52da037_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_10.context = .yes ∧ e.party check_bf01e52da037_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_10.action = .yes ∧ qualification check_bf01e52da037_10 e = .yes :=
  review_iff check_bf01e52da037_10 e
example : tests check_bf01e52da037_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十七条（节选）　幼儿园应当制定合理的幼儿一日生活作息制度，
首项明确行为的履行义务
-/
def check_9d783a2744d0_27 : Rule :=
  ⟨"幼儿园", "本分句依上下文确定的适用主体", "", "制定合理的幼儿一日生活作息制度", .duty⟩
theorem rule_9d783a2744d0_27 (e : Evidence) :
    review check_9d783a2744d0_27 e = outcome check_9d783a2744d0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d783a2744d0_27.context = .yes ∧ e.party check_9d783a2744d0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d783a2744d0_27.action = .yes ∧ qualification check_9d783a2744d0_27 e = .yes :=
  review_iff check_9d783a2744d0_27 e
example : tests check_9d783a2744d0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十一条（节选）　幼儿园及其工作人员应当履行工作职责，
首项明确行为的履行义务
-/
def check_9d783a2744d0_31 : Rule :=
  ⟨"本条适用范围与共同条件", "幼儿园及其工作人员", "", "履行工作职责", .duty⟩
theorem rule_9d783a2744d0_31 (e : Evidence) :
    review check_9d783a2744d0_31 e = outcome check_9d783a2744d0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d783a2744d0_31.context = .yes ∧ e.party check_9d783a2744d0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d783a2744d0_31.action = .yes ∧ qualification check_9d783a2744d0_31 e = .yes :=
  review_iff check_9d783a2744d0_31 e
example : tests check_9d783a2744d0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十一条（节选）　市、区人民政府应当支持快递企业科技创新，
首项明确行为的履行义务
-/
def check_66dcc5a3f5d9_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府", "", "支持快递企业科技创新", .duty⟩
theorem rule_66dcc5a3f5d9_31 (e : Evidence) :
    review check_66dcc5a3f5d9_31 e = outcome check_66dcc5a3f5d9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_66dcc5a3f5d9_31.context = .yes ∧ e.party check_66dcc5a3f5d9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66dcc5a3f5d9_31.action = .yes ∧ qualification check_66dcc5a3f5d9_31 e = .yes :=
  review_iff check_66dcc5a3f5d9_31 e
example : tests check_66dcc5a3f5d9_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十三条（节选）　学校应当加强对未成年学生的教育和管理，
首项明确行为的履行义务
-/
def check_d166b0c88325_33 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "加强对未成年学生的教育和管理", .duty⟩
theorem rule_d166b0c88325_33 (e : Evidence) :
    review check_d166b0c88325_33 e = outcome check_d166b0c88325_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d166b0c88325_33.context = .yes ∧ e.party check_d166b0c88325_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d166b0c88325_33.action = .yes ∧ qualification check_d166b0c88325_33 e = .yes :=
  review_iff check_d166b0c88325_33 e
example : tests check_d166b0c88325_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十四条（节选）　市、区林业行政主管部门应当制定生态公益林造林、抚育和改造的年度计划，
首项明确行为的履行义务
-/
def check_94541b94951b_14 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区林业行政主管部门", "", "制定生态公益林造林、抚育和改造的年度计划", .duty⟩
theorem rule_94541b94951b_14 (e : Evidence) :
    review check_94541b94951b_14 e = outcome check_94541b94951b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_94541b94951b_14.context = .yes ∧ e.party check_94541b94951b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94541b94951b_14.action = .yes ∧ qualification check_94541b94951b_14 e = .yes :=
  review_iff check_94541b94951b_14 e
example : tests check_94541b94951b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第二十条（节选）　屠宰厂（场）应当建立台账，
首项明确行为的履行义务
-/
def check_03f283a6cda7_20 : Rule :=
  ⟨"屠宰厂（场）", "本分句依上下文确定的适用主体", "", "建立台账", .duty⟩
theorem rule_03f283a6cda7_20 (e : Evidence) :
    review check_03f283a6cda7_20 e = outcome check_03f283a6cda7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f283a6cda7_20.context = .yes ∧ e.party check_03f283a6cda7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f283a6cda7_20.action = .yes ∧ qualification check_03f283a6cda7_20 e = .yes :=
  review_iff check_03f283a6cda7_20 e
example : tests check_03f283a6cda7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十二条（节选）　参保人员发生的医药费用中应当由社会医疗保险基金支付的部分，
首项明确行为的履行义务
-/
def check_c44b958f285e_42 : Rule :=
  ⟨"参保人员发生的医药费用中", "本分句依上下文确定的适用主体", "", "由社会医疗保险基金支付的部分", .duty⟩
theorem rule_c44b958f285e_42 (e : Evidence) :
    review check_c44b958f285e_42 e = outcome check_c44b958f285e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_42.context = .yes ∧ e.party check_c44b958f285e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_42.action = .yes ∧ qualification check_c44b958f285e_42 e = .yes :=
  review_iff check_c44b958f285e_42 e
example : tests check_c44b958f285e_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
