import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十三条（节选）　继续教育的师资队伍应坚持专、兼职相结合以兼职为主的原则。
单字义务词与主语或事项与履行记录
-/
def check_60835743f05b_13 : Rule :=
  ⟨"继续教育的师资队伍", .subject, "应坚持专、兼职相结合以兼职为主的原则"⟩
theorem rule_60835743f05b_13 (e : Evidence) :
    review check_60835743f05b_13 e = .supports ↔ e.scope check_60835743f05b_13.lead = .yes ∧
      e.subject check_60835743f05b_13.lead = .yes ∧ frameMatches check_60835743f05b_13 e = .yes ∧ e.excepted = .no ∧
      found check_60835743f05b_13 e true = true ∧ found check_60835743f05b_13 e false = false :=
  support_iff check_60835743f05b_13 e
example : tests check_60835743f05b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第七条（节选）　经营政府指导价、政府定价商品或服务的经营者，应按制定价格部门的规定，定期报送相关的价格、成本资料。
单字义务词与主语或事项与履行记录
-/
def check_888be99381b8_7 : Rule :=
  ⟨"经营政府指导价、政府定价商品或服务的经营者，", .subject, "应按制定价格部门的规定，定期报送相关的价格、成本资料"⟩
theorem rule_888be99381b8_7 (e : Evidence) :
    review check_888be99381b8_7 e = .supports ↔ e.scope check_888be99381b8_7.lead = .yes ∧
      e.subject check_888be99381b8_7.lead = .yes ∧ frameMatches check_888be99381b8_7 e = .yes ∧ e.excepted = .no ∧
      found check_888be99381b8_7 e true = true ∧ found check_888be99381b8_7 e false = false :=
  support_iff check_888be99381b8_7 e
example : tests check_888be99381b8_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十条（节选）　发现内部治安隐患，应及时组织消除；
单字义务词与主语或事项与履行记录
-/
def check_cb1dedc137d1_10 : Rule :=
  ⟨"发现内部治安隐患，", .subject, "应及时组织消除"⟩
theorem rule_cb1dedc137d1_10 (e : Evidence) :
    review check_cb1dedc137d1_10 e = .supports ↔ e.scope check_cb1dedc137d1_10.lead = .yes ∧
      e.subject check_cb1dedc137d1_10.lead = .yes ∧ frameMatches check_cb1dedc137d1_10 e = .yes ∧ e.excepted = .no ∧
      found check_cb1dedc137d1_10 e true = true ∧ found check_cb1dedc137d1_10 e false = false :=
  support_iff check_cb1dedc137d1_10 e
example : tests check_cb1dedc137d1_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十六条（节选）　发生重大刑事案件和重大治安灾害事故，应保护现场，积极协助公安机关查处。
单字义务词与主语或事项与履行记录
-/
def check_cb1dedc137d1_16 : Rule :=
  ⟨"发生重大刑事案件和重大治安灾害事故，", .subject, "应保护现场，积极协助公安机关查处"⟩
theorem rule_cb1dedc137d1_16 (e : Evidence) :
    review check_cb1dedc137d1_16 e = .supports ↔ e.scope check_cb1dedc137d1_16.lead = .yes ∧
      e.subject check_cb1dedc137d1_16.lead = .yes ∧ frameMatches check_cb1dedc137d1_16 e = .yes ∧ e.excepted = .no ∧
      found check_cb1dedc137d1_16 e true = true ∧ found check_cb1dedc137d1_16 e false = false :=
  support_iff check_cb1dedc137d1_16 e
example : tests check_cb1dedc137d1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十六条（节选）　上述行为，造成财产损失的，应依法承担赔偿责任。
单字义务词与前件与履行记录
-/
def check_cb1dedc137d1_26 : Rule :=
  ⟨"上述行为，造成财产损失的，", .condition, "应依法承担赔偿责任"⟩
theorem rule_cb1dedc137d1_26 (e : Evidence) :
    review check_cb1dedc137d1_26 e = .supports ↔ e.scope check_cb1dedc137d1_26.lead = .yes ∧
      e.subject check_cb1dedc137d1_26.lead = .yes ∧ frameMatches check_cb1dedc137d1_26 e = .yes ∧ e.excepted = .no ∧
      found check_cb1dedc137d1_26 e true = true ∧ found check_cb1dedc137d1_26 e false = false :=
  support_iff check_cb1dedc137d1_26 e
example : tests check_cb1dedc137d1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十五条（节选）　提取农民负担的费用和劳务时，应在《农民负担监督管理手册》中填写提取的时间、金额（工日）和提取人。
单字义务词与办理场合与履行记录
-/
def check_0e82387f850e_15 : Rule :=
  ⟨"提取农民负担的费用和劳务时，", .event, "应在《农民负担监督管理手册》中填写提取的时间、金额（工日）和提取人"⟩
theorem rule_0e82387f850e_15 (e : Evidence) :
    review check_0e82387f850e_15 e = .supports ↔ e.scope check_0e82387f850e_15.lead = .yes ∧
      e.subject check_0e82387f850e_15.lead = .yes ∧ frameMatches check_0e82387f850e_15 e = .yes ∧ e.excepted = .no ∧
      found check_0e82387f850e_15 e true = true ∧ found check_0e82387f850e_15 e false = false :=
  support_iff check_0e82387f850e_15 e
example : tests check_0e82387f850e_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第八条（节选）　县、乡两级医疗机构应设立急诊科（室），配备必要的人员和急救设备；
单字义务词与主语或事项与履行记录
-/
def check_476a402fd75c_8 : Rule :=
  ⟨"县、乡两级医疗机构", .subject, "应设立急诊科（室），配备必要的人员和急救设备"⟩
theorem rule_476a402fd75c_8 (e : Evidence) :
    review check_476a402fd75c_8 e = .supports ↔ e.scope check_476a402fd75c_8.lead = .yes ∧
      e.subject check_476a402fd75c_8.lead = .yes ∧ frameMatches check_476a402fd75c_8 e = .yes ∧ e.excepted = .no ∧
      found check_476a402fd75c_8 e true = true ∧ found check_476a402fd75c_8 e false = false :=
  support_iff check_476a402fd75c_8 e
example : tests check_476a402fd75c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十三条（节选）　医疗预防保健机构应落实婚前保健、住院分娩措施，开展孕产妇、儿童系统保健管理，创建爱婴单位，降低孕产妇和婴儿死亡率。
单字义务词与主语或事项与履行记录
-/
def check_476a402fd75c_13 : Rule :=
  ⟨"医疗预防保健机构", .subject, "应落实婚前保健、住院分娩措施，开展孕产妇、儿童系统保健管理，创建爱婴单位，降低孕产妇和婴儿死亡率"⟩
theorem rule_476a402fd75c_13 (e : Evidence) :
    review check_476a402fd75c_13 e = .supports ↔ e.scope check_476a402fd75c_13.lead = .yes ∧
      e.subject check_476a402fd75c_13.lead = .yes ∧ frameMatches check_476a402fd75c_13 e = .yes ∧ e.excepted = .no ∧
      found check_476a402fd75c_13 e true = true ∧ found check_476a402fd75c_13 e false = false :=
  support_iff check_476a402fd75c_13 e
example : tests check_476a402fd75c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十四条（节选）　城乡基础卫生设施建设应纳入当地人民政府城乡建设规划。
单字义务词与主语或事项与履行记录
-/
def check_476a402fd75c_14 : Rule :=
  ⟨"城乡基础卫生设施建设", .subject, "应纳入当地人民政府城乡建设规划"⟩
theorem rule_476a402fd75c_14 (e : Evidence) :
    review check_476a402fd75c_14 e = .supports ↔ e.scope check_476a402fd75c_14.lead = .yes ∧
      e.subject check_476a402fd75c_14.lead = .yes ∧ frameMatches check_476a402fd75c_14 e = .yes ∧ e.excepted = .no ∧
      found check_476a402fd75c_14 e true = true ∧ found check_476a402fd75c_14 e false = false :=
  support_iff check_476a402fd75c_14 e
example : tests check_476a402fd75c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十六条（节选）　医疗预防保健机构、大众传播媒体应开展健康教育，宣传初级卫生保健，普及卫生知识。
单字义务词与主语或事项与履行记录
-/
def check_476a402fd75c_16 : Rule :=
  ⟨"医疗预防保健机构、大众传播媒体", .subject, "应开展健康教育，宣传初级卫生保健，普及卫生知识"⟩
theorem rule_476a402fd75c_16 (e : Evidence) :
    review check_476a402fd75c_16 e = .supports ↔ e.scope check_476a402fd75c_16.lead = .yes ∧
      e.subject check_476a402fd75c_16.lead = .yes ∧ frameMatches check_476a402fd75c_16 e = .yes ∧ e.excepted = .no ∧
      found check_476a402fd75c_16 e true = true ∧ found check_476a402fd75c_16 e false = false :=
  support_iff check_476a402fd75c_16 e
example : tests check_476a402fd75c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十一条（节选）　县、乡两级选举委员会应分别设立办公室，负责选举的具体事务。
单字义务词与主语或事项与履行记录
-/
def check_27c48bbf3fdd_11 : Rule :=
  ⟨"县、乡两级选举委员会", .subject, "应分别设立办公室，负责选举的具体事务"⟩
theorem rule_27c48bbf3fdd_11 (e : Evidence) :
    review check_27c48bbf3fdd_11 e = .supports ↔ e.scope check_27c48bbf3fdd_11.lead = .yes ∧
      e.subject check_27c48bbf3fdd_11.lead = .yes ∧ frameMatches check_27c48bbf3fdd_11 e = .yes ∧ e.excepted = .no ∧
      found check_27c48bbf3fdd_11 e true = true ∧ found check_27c48bbf3fdd_11 e false = false :=
  support_iff check_27c48bbf3fdd_11 e
example : tests check_27c48bbf3fdd_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第八条（节选）　户外广告、画廊、牌匾、报栏、公共广告栏、橱窗、路牌、门牌、汽车站牌、交通标志、路灯电杆、消防栓、交通护栏、落水管、电话亭、废物箱、城市雕塑等设施应保持整洁。
单字义务词与主语或事项与履行记录
-/
def check_a67a2579b4a4_8 : Rule :=
  ⟨"户外广告、画廊、牌匾、报栏、公共广告栏、橱窗、路牌、门牌、汽车站牌、交通标志、路灯电杆、消防栓、交通护栏、落水管、电话亭、废物箱、城市雕塑等设施", .subject, "应保持整洁"⟩
theorem rule_a67a2579b4a4_8 (e : Evidence) :
    review check_a67a2579b4a4_8 e = .supports ↔ e.scope check_a67a2579b4a4_8.lead = .yes ∧
      e.subject check_a67a2579b4a4_8.lead = .yes ∧ frameMatches check_a67a2579b4a4_8 e = .yes ∧ e.excepted = .no ∧
      found check_a67a2579b4a4_8 e true = true ∧ found check_a67a2579b4a4_8 e false = false :=
  support_iff check_a67a2579b4a4_8 e
example : tests check_a67a2579b4a4_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十条（节选）　机关、团体、部队、企业事业单位和居民应按照当地爱国卫生组织的统一安排，定期消灭蚊子、苍蝇、老鼠、蟑螂，清除蚊蝇孳生地。
单字义务词与主语或事项与履行记录
-/
def check_a67a2579b4a4_20 : Rule :=
  ⟨"机关、团体、部队、企业事业单位和居民", .subject, "应按照当地爱国卫生组织的统一安排，定期消灭蚊子、苍蝇、老鼠、蟑螂，清除蚊蝇孳生地"⟩
theorem rule_a67a2579b4a4_20 (e : Evidence) :
    review check_a67a2579b4a4_20 e = .supports ↔ e.scope check_a67a2579b4a4_20.lead = .yes ∧
      e.subject check_a67a2579b4a4_20.lead = .yes ∧ frameMatches check_a67a2579b4a4_20 e = .yes ∧ e.excepted = .no ∧
      found check_a67a2579b4a4_20 e true = true ∧ found check_a67a2579b4a4_20 e false = false :=
  support_iff check_a67a2579b4a4_20 e
example : tests check_a67a2579b4a4_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十八条（节选）　机场、车站、码头、停车场、影剧院、体育场（馆）、集贸市场、游乐场、医院、商店、公园、风景区等公共场所，经营、管理单位应按环境卫生的要求设置符合标准的厕所、垃圾容器、废物箱等环境卫生设施，并定期组织清掏、保洁、维修。
单字义务词与主语或事项与履行记录
-/
def check_a67a2579b4a4_28 : Rule :=
  ⟨"机场、车站、码头、停车场、影剧院、体育场（馆）、集贸市场、游乐场、医院、商店、公园、风景区等公共场所，经营、管理单位", .subject, "应按环境卫生的要求设置符合标准的厕所、垃圾容器、废物箱等环境卫生设施，并定期组织清掏、保洁、维修"⟩
theorem rule_a67a2579b4a4_28 (e : Evidence) :
    review check_a67a2579b4a4_28 e = .supports ↔ e.scope check_a67a2579b4a4_28.lead = .yes ∧
      e.subject check_a67a2579b4a4_28.lead = .yes ∧ frameMatches check_a67a2579b4a4_28 e = .yes ∧ e.excepted = .no ∧
      found check_a67a2579b4a4_28 e true = true ∧ found check_a67a2579b4a4_28 e false = false :=
  support_iff check_a67a2579b4a4_28 e
example : tests check_a67a2579b4a4_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第二十二条（节选）　非新建房屋初始登记，应根据产权来源情况，提交相应的有关证明文件。
单字义务词与主语或事项与履行记录
-/
def check_ce545c71258e_22 : Rule :=
  ⟨"非新建房屋初始登记，", .subject, "应根据产权来源情况，提交相应的有关证明文件"⟩
theorem rule_ce545c71258e_22 (e : Evidence) :
    review check_ce545c71258e_22 e = .supports ↔ e.scope check_ce545c71258e_22.lead = .yes ∧
      e.subject check_ce545c71258e_22.lead = .yes ∧ frameMatches check_ce545c71258e_22 e = .yes ∧ e.excepted = .no ∧
      found check_ce545c71258e_22 e true = true ∧ found check_ce545c71258e_22 e false = false :=
  support_iff check_ce545c71258e_22 e
example : tests check_ce545c71258e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十九条（节选）　在农业技术推广工作中成绩显著的单位和个人，各级人民政府和有关部门应给予表彰、奖励。
单字义务词与主语或事项与履行记录
-/
def check_80597f834cfb_19 : Rule :=
  ⟨"在农业技术推广工作中成绩显著的单位和个人，各级人民政府和有关部门", .subject, "应给予表彰、奖励"⟩
theorem rule_80597f834cfb_19 (e : Evidence) :
    review check_80597f834cfb_19 e = .supports ↔ e.scope check_80597f834cfb_19.lead = .yes ∧
      e.subject check_80597f834cfb_19.lead = .yes ∧ frameMatches check_80597f834cfb_19 e = .yes ∧ e.excepted = .no ∧
      found check_80597f834cfb_19 e true = true ∧ found check_80597f834cfb_19 e false = false :=
  support_iff check_80597f834cfb_19 e
example : tests check_80597f834cfb_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十七条（节选）　发生矿山事故，应按国务院《企业职工伤亡事故报告和处理规定》进行调查和处理。
单字义务词与主语或事项与履行记录
-/
def check_536d3066d874_27 : Rule :=
  ⟨"发生矿山事故，", .subject, "应按国务院《企业职工伤亡事故报告和处理规定》进行调查和处理"⟩
theorem rule_536d3066d874_27 (e : Evidence) :
    review check_536d3066d874_27 e = .supports ↔ e.scope check_536d3066d874_27.lead = .yes ∧
      e.subject check_536d3066d874_27.lead = .yes ∧ frameMatches check_536d3066d874_27 e = .yes ∧ e.excepted = .no ∧
      found check_536d3066d874_27 e true = true ∧ found check_536d3066d874_27 e false = false :=
  support_iff check_536d3066d874_27 e
example : tests check_536d3066d874_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十四条（节选）　强行带离现场需要使用械具的，须经人民警察现场负责人批准。
单字义务词与前件与履行记录
-/
def check_1f0192212018_24 : Rule :=
  ⟨"强行带离现场需要使用械具的，", .condition, "须经人民警察现场负责人批准"⟩
theorem rule_1f0192212018_24 (e : Evidence) :
    review check_1f0192212018_24 e = .supports ↔ e.scope check_1f0192212018_24.lead = .yes ∧
      e.subject check_1f0192212018_24.lead = .yes ∧ frameMatches check_1f0192212018_24 e = .yes ∧ e.excepted = .no ∧
      found check_1f0192212018_24 e true = true ∧ found check_1f0192212018_24 e false = false :=
  support_iff check_1f0192212018_24 e
example : tests check_1f0192212018_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第四条（节选）　捐赠人和受赠单位应遵循国家法律、法规，符合国家和社会公共利益。
单字义务词与主语或事项与履行记录
-/
def check_7cdcbcab7822_4 : Rule :=
  ⟨"捐赠人和受赠单位", .subject, "应遵循国家法律、法规，符合国家和社会公共利益"⟩
theorem rule_7cdcbcab7822_4 (e : Evidence) :
    review check_7cdcbcab7822_4 e = .supports ↔ e.scope check_7cdcbcab7822_4.lead = .yes ∧
      e.subject check_7cdcbcab7822_4.lead = .yes ∧ frameMatches check_7cdcbcab7822_4 e = .yes ∧ e.excepted = .no ∧
      found check_7cdcbcab7822_4 e true = true ∧ found check_7cdcbcab7822_4 e false = false :=
  support_iff check_7cdcbcab7822_4 e
example : tests check_7cdcbcab7822_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第九条（节选）　受赠单位对受赠款、物，应建立账目，年终汇总报送主管部门和同级人民政府台湾事务办公室备案。
单字义务词与主语或事项与履行记录
-/
def check_7cdcbcab7822_9 : Rule :=
  ⟨"受赠单位对受赠款、物，", .subject, "应建立账目，年终汇总报送主管部门和同级人民政府台湾事务办公室备案"⟩
theorem rule_7cdcbcab7822_9 (e : Evidence) :
    review check_7cdcbcab7822_9 e = .supports ↔ e.scope check_7cdcbcab7822_9.lead = .yes ∧
      e.subject check_7cdcbcab7822_9.lead = .yes ∧ frameMatches check_7cdcbcab7822_9 e = .yes ∧ e.excepted = .no ∧
      found check_7cdcbcab7822_9 e true = true ∧ found check_7cdcbcab7822_9 e false = false :=
  support_iff check_7cdcbcab7822_9 e
example : tests check_7cdcbcab7822_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十六条（节选）　因经济建设、社会发展必需拆迁台湾同胞捐赠兴建的公益性建筑物和公共设施，应根据拆迁有关规定和城乡规划要求按原规模、用途就近予以复建，或依法给予合理补偿。
单字义务词与主语或事项与履行记录
-/
def check_7cdcbcab7822_16 : Rule :=
  ⟨"因经济建设、社会发展必需拆迁台湾同胞捐赠兴建的公益性建筑物和公共设施，", .subject, "应根据拆迁有关规定和城乡规划要求按原规模、用途就近予以复建，或依法给予合理补偿"⟩
theorem rule_7cdcbcab7822_16 (e : Evidence) :
    review check_7cdcbcab7822_16 e = .supports ↔ e.scope check_7cdcbcab7822_16.lead = .yes ∧
      e.subject check_7cdcbcab7822_16.lead = .yes ∧ frameMatches check_7cdcbcab7822_16 e = .yes ∧ e.excepted = .no ∧
      found check_7cdcbcab7822_16 e true = true ∧ found check_7cdcbcab7822_16 e false = false :=
  support_iff check_7cdcbcab7822_16 e
example : tests check_7cdcbcab7822_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第三条（节选）　公安机关、国家安全机关和工商行政管理、海关、质量技术监督、城乡规划以及其他有关部门，应按各自职责协助和配合无线电管理机构做好无线电管理工作。
单字义务词与主语或事项与履行记录
-/
def check_e46d7b36361b_3 : Rule :=
  ⟨"公安机关、国家安全机关和工商行政管理、海关、质量技术监督、城乡规划以及其他有关部门，", .subject, "应按各自职责协助和配合无线电管理机构做好无线电管理工作"⟩
theorem rule_e46d7b36361b_3 (e : Evidence) :
    review check_e46d7b36361b_3 e = .supports ↔ e.scope check_e46d7b36361b_3.lead = .yes ∧
      e.subject check_e46d7b36361b_3.lead = .yes ∧ frameMatches check_e46d7b36361b_3 e = .yes ∧ e.excepted = .no ∧
      found check_e46d7b36361b_3 e true = true ∧ found check_e46d7b36361b_3 e false = false :=
  support_iff check_e46d7b36361b_3 e
example : tests check_e46d7b36361b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十四条（节选）　确需变更的，应报原批准机关核准。
单字义务词与前件与履行记录
-/
def check_75a7ddc08d4e_14 : Rule :=
  ⟨"确需变更的，", .condition, "应报原批准机关核准"⟩
theorem rule_75a7ddc08d4e_14 (e : Evidence) :
    review check_75a7ddc08d4e_14 e = .supports ↔ e.scope check_75a7ddc08d4e_14.lead = .yes ∧
      e.subject check_75a7ddc08d4e_14.lead = .yes ∧ frameMatches check_75a7ddc08d4e_14 e = .yes ∧ e.excepted = .no ∧
      found check_75a7ddc08d4e_14 e true = true ∧ found check_75a7ddc08d4e_14 e false = false :=
  support_iff check_75a7ddc08d4e_14 e
example : tests check_75a7ddc08d4e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十二条（节选）　建设工程竣工时，施工单位或个人应及时拆除各种临时工棚，清理平整施工现场。
单字义务词与办理场合与履行记录
-/
def check_75a7ddc08d4e_22 : Rule :=
  ⟨"建设工程竣工时，施工单位或个人", .event, "应及时拆除各种临时工棚，清理平整施工现场"⟩
theorem rule_75a7ddc08d4e_22 (e : Evidence) :
    review check_75a7ddc08d4e_22 e = .supports ↔ e.scope check_75a7ddc08d4e_22.lead = .yes ∧
      e.subject check_75a7ddc08d4e_22.lead = .yes ∧ frameMatches check_75a7ddc08d4e_22 e = .yes ∧ e.excepted = .no ∧
      found check_75a7ddc08d4e_22 e true = true ∧ found check_75a7ddc08d4e_22 e false = false :=
  support_iff check_75a7ddc08d4e_22 e
example : tests check_75a7ddc08d4e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十九条（节选）　保护区内的村民，因生产需要雇佣外来劳动力的，应事先征得保护区管理机构同意。
单字义务词与前件与履行记录
-/
def check_8c2a5e439b99_29 : Rule :=
  ⟨"保护区内的村民，因生产需要雇佣外来劳动力的，", .condition, "应事先征得保护区管理机构同意"⟩
theorem rule_8c2a5e439b99_29 (e : Evidence) :
    review check_8c2a5e439b99_29 e = .supports ↔ e.scope check_8c2a5e439b99_29.lead = .yes ∧
      e.subject check_8c2a5e439b99_29.lead = .yes ∧ frameMatches check_8c2a5e439b99_29 e = .yes ∧ e.excepted = .no ∧
      found check_8c2a5e439b99_29 e true = true ∧ found check_8c2a5e439b99_29 e false = false :=
  support_iff check_8c2a5e439b99_29 e
example : tests check_8c2a5e439b99_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第六条（节选）　本省行政区域内一切单位和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_25d68d00f837_6 : Rule :=
  ⟨"本省行政区域内一切单位和个人均", .subject, "应遵守本条例"⟩
theorem rule_25d68d00f837_6 (e : Evidence) :
    review check_25d68d00f837_6 e = .supports ↔ e.scope check_25d68d00f837_6.lead = .yes ∧
      e.subject check_25d68d00f837_6.lead = .yes ∧ frameMatches check_25d68d00f837_6 e = .yes ∧ e.excepted = .no ∧
      found check_25d68d00f837_6 e true = true ∧ found check_25d68d00f837_6 e false = false :=
  support_iff check_25d68d00f837_6 e
example : tests check_25d68d00f837_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第五条（节选）　各级人民政府应依法维护本行政区域内的矿业秩序，保护探矿权和采矿权不受侵犯，保障勘查作业区和矿区的生产、工作秩序。
单字义务词与主语或事项与履行记录
-/
def check_db10386e0afb_5 : Rule :=
  ⟨"各级人民政府", .subject, "应依法维护本行政区域内的矿业秩序，保护探矿权和采矿权不受侵犯，保障勘查作业区和矿区的生产、工作秩序"⟩
theorem rule_db10386e0afb_5 (e : Evidence) :
    review check_db10386e0afb_5 e = .supports ↔ e.scope check_db10386e0afb_5.lead = .yes ∧
      e.subject check_db10386e0afb_5.lead = .yes ∧ frameMatches check_db10386e0afb_5 e = .yes ∧ e.excepted = .no ∧
      found check_db10386e0afb_5 e true = true ∧ found check_db10386e0afb_5 e false = false :=
  support_iff check_db10386e0afb_5 e
example : tests check_db10386e0afb_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十四条（节选）　探矿权人应按国家有关规定，向国家和省地质资料管理机构汇交矿产资源勘查成果档案资料。
单字义务词与主语或事项与履行记录
-/
def check_db10386e0afb_14 : Rule :=
  ⟨"探矿权人", .subject, "应按国家有关规定，向国家和省地质资料管理机构汇交矿产资源勘查成果档案资料"⟩
theorem rule_db10386e0afb_14 (e : Evidence) :
    review check_db10386e0afb_14 e = .supports ↔ e.scope check_db10386e0afb_14.lead = .yes ∧
      e.subject check_db10386e0afb_14.lead = .yes ∧ frameMatches check_db10386e0afb_14 e = .yes ∧ e.excepted = .no ∧
      found check_db10386e0afb_14 e true = true ∧ found check_db10386e0afb_14 e false = false :=
  support_iff check_db10386e0afb_14 e
example : tests check_db10386e0afb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第七条（节选）　非特殊原因，应参加常务委员会及常务委员会办事机构和工作机构组织的视察活动和执法检查。
单字义务词与主语或事项与履行记录
-/
def check_8230a356aaac_7 : Rule :=
  ⟨"非特殊原因，", .subject, "应参加常务委员会及常务委员会办事机构和工作机构组织的视察活动和执法检查"⟩
theorem rule_8230a356aaac_7 (e : Evidence) :
    review check_8230a356aaac_7 e = .supports ↔ e.scope check_8230a356aaac_7.lead = .yes ∧
      e.subject check_8230a356aaac_7.lead = .yes ∧ frameMatches check_8230a356aaac_7 e = .yes ∧ e.excepted = .no ∧
      found check_8230a356aaac_7 e true = true ∧ found check_8230a356aaac_7 e false = false :=
  support_iff check_8230a356aaac_7 e
example : tests check_8230a356aaac_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第二条（节选）　行政监察机关、检察机关、审判机关、公安机关及其他行政执法机关均应依法履行职责，做好各类案件的受理和处理工作，并依照法律、法规规定的管辖权限和范围做好涉及行政监察对象案件的移送工作。
单字义务词与主语或事项与履行记录
-/
def check_8651ef4bffe6_2 : Rule :=
  ⟨"行政监察机关、检察机关、审判机关、公安机关及其他行政执法机关均", .subject, "应依法履行职责，做好各类案件的受理和处理工作，并依照法律、法规规定的管辖权限和范围做好涉及行政监察对象案件的移送工作"⟩
theorem rule_8651ef4bffe6_2 (e : Evidence) :
    review check_8651ef4bffe6_2 e = .supports ↔ e.scope check_8651ef4bffe6_2.lead = .yes ∧
      e.subject check_8651ef4bffe6_2.lead = .yes ∧ frameMatches check_8651ef4bffe6_2 e = .yes ∧ e.excepted = .no ∧
      found check_8651ef4bffe6_2 e true = true ∧ found check_8651ef4bffe6_2 e false = false :=
  support_iff check_8651ef4bffe6_2 e
example : tests check_8651ef4bffe6_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十三条（节选）　接受移送机关在案件办结后，应将办理结果书面通知移送机关。
单字义务词与办理场合与履行记录
-/
def check_8651ef4bffe6_13 : Rule :=
  ⟨"接受移送机关在案件办结后，", .event, "应将办理结果书面通知移送机关"⟩
theorem rule_8651ef4bffe6_13 (e : Evidence) :
    review check_8651ef4bffe6_13 e = .supports ↔ e.scope check_8651ef4bffe6_13.lead = .yes ∧
      e.subject check_8651ef4bffe6_13.lead = .yes ∧ frameMatches check_8651ef4bffe6_13 e = .yes ∧ e.excepted = .no ∧
      found check_8651ef4bffe6_13 e true = true ∧ found check_8651ef4bffe6_13 e false = false :=
  support_iff check_8651ef4bffe6_13 e
example : tests check_8651ef4bffe6_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
