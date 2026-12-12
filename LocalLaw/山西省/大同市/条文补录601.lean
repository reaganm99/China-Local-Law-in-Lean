import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二十八条（节选）　在云冈石窟进行影视拍摄的，应当制定相应的文物保护方案，并在云冈石窟保护管理机构的监督下进行。
条件下的两项义务
-/
def check_200a2db448db_28 : Branch := ⟨.dd, "在云冈石窟进行影视拍摄的", "", "制定相应的文物保护方案", "在云冈石窟保护管理机构的监督下进行"⟩
theorem rule_200a2db448db_28 (e) :
    evaluate check_200a2db448db_28 e = .opposed ↔ Violated check_200a2db448db_28 e :=
  conflict_iff _ _
example : tests check_200a2db448db_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十七条（节选）　主席团决定接受辞职的，应当予以公告，并报本级人民代表大会和上一级人民代表大会常务委员会备案。
条件下的两项义务
-/
def check_5b8472ceeae1_47 : Branch := ⟨.dd, "主席团决定接受辞职的", "", "予以公告", "报本级人民代表大会和上一级人民代表大会常务委员会备案"⟩
theorem rule_5b8472ceeae1_47 (e) :
    evaluate check_5b8472ceeae1_47 e = .opposed ↔ Violated check_5b8472ceeae1_47 e :=
  conflict_iff _ _
example : tests check_5b8472ceeae1_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十四条（节选）　市人民代表大会常务委员会听取和审议专项工作报告前，市人民代表大会常务委员会有关工作机构应当将各方面对该项工作的意见汇总，交由市人民政府、市中级人民法院和市人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_d204bd00ac2f_14 : Branch := ⟨.d, "市人民代表大会常务委员会听取和审议专项工作报告前", "市人民代表大会常务委员会有关工作机构", "将各方面对该项工作的意见汇总，交由市人民政府、市中级人民法院和市人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_d204bd00ac2f_14 (e) :
    evaluate check_d204bd00ac2f_14 e = .opposed ↔ Violated check_d204bd00ac2f_14 e :=
  conflict_iff _ _
example : tests check_d204bd00ac2f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十一条（节选）　常务委员会举行会议时，市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人应当列席会议。
分句条件义务
-/
def check_37b178b023ed_11 : Branch := ⟨.d, "常务委员会举行会议时", "市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人", "列席会议", ""⟩
theorem rule_37b178b023ed_11 (e) :
    evaluate check_37b178b023ed_11 e = .opposed ↔ Violated check_37b178b023ed_11 e :=
  conflict_iff _ _
example : tests check_37b178b023ed_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十三条（节选）　代表要求在代表大会全体会议上发言的，应当在会前向大会秘书处报名；
分句条件义务
-/
def check_c1021ec9d121_63 : Branch := ⟨.d, "代表要求在代表大会全体会议上发言的", "", "在会前向大会秘书处报名", ""⟩
theorem rule_c1021ec9d121_63 (e) :
    evaluate check_c1021ec9d121_63 e = .opposed ↔ Violated check_c1021ec9d121_63 e :=
  conflict_iff _ _
example : tests check_c1021ec9d121_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第七十条（节选）　整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的，提出该报告的机关的主要负责人应当辞职。
分句条件义务
-/
def check_c1021ec9d121_70 : Branch := ⟨.d, "整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的", "提出该报告的机关的主要负责人", "辞职", ""⟩
theorem rule_c1021ec9d121_70 (e) :
    evaluate check_c1021ec9d121_70 e = .opposed ↔ Violated check_c1021ec9d121_70 e :=
  conflict_iff _ _
example : tests check_c1021ec9d121_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第二十六条（节选）　造成损失的，应当依法赔偿损失；
分句条件义务
-/
def check_487e52c86d28_26 : Branch := ⟨.d, "造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_487e52c86d28_26 (e) :
    evaluate check_487e52c86d28_26 e = .opposed ↔ Violated check_487e52c86d28_26 e :=
  conflict_iff _ _
example : tests check_487e52c86d28_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十九条（节选）　不能自行利用的，应当及时向回收经营者交售。
分句条件义务
-/
def check_b32ac3500a45_29 : Branch := ⟨.d, "不能自行利用的", "", "及时向回收经营者交售", ""⟩
theorem rule_b32ac3500a45_29 (e) :
    evaluate check_b32ac3500a45_29 e = .opposed ↔ Violated check_b32ac3500a45_29 e :=
  conflict_iff _ _
example : tests check_b32ac3500a45_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十四条（节选）　农村公路养护工程竣工后，应当按照国家有关规定进行验收；
分句条件义务
-/
def check_fdc9dd0261d6_34 : Branch := ⟨.d, "农村公路养护工程竣工后", "", "按照国家有关规定进行验收", ""⟩
theorem rule_fdc9dd0261d6_34 (e) :
    evaluate check_fdc9dd0261d6_34 e = .opposed ↔ Violated check_fdc9dd0261d6_34 e :=
  conflict_iff _ _
example : tests check_fdc9dd0261d6_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第七条（节选）　确需变更的，应当经发证机关同意，并办理变更手续。
条件下的两项义务
-/
def check_ffef50bce652_7 : Branch := ⟨.dd, "确需变更的", "", "经发证机关同意", "办理变更手续"⟩
theorem rule_ffef50bce652_7 (e) :
    evaluate check_ffef50bce652_7 e = .opposed ↔ Violated check_ffef50bce652_7 e :=
  conflict_iff _ _
example : tests check_ffef50bce652_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第八条（节选）　确需在上述区域建房的，应当符合村庄集镇规划和防灾减灾规定。
分句条件义务
-/
def check_ffef50bce652_8 : Branch := ⟨.d, "确需在上述区域建房的", "", "符合村庄集镇规划和防灾减灾规定", ""⟩
theorem rule_ffef50bce652_8 (e) :
    evaluate check_ffef50bce652_8 e = .opposed ↔ Violated check_ffef50bce652_8 e :=
  conflict_iff _ _
example : tests check_ffef50bce652_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十四条（节选）　对不符合要求的，应当及时制止，并报告市场监管部门和行业主管部门。
条件下的两项义务
-/
def check_ffef50bce652_14 : Branch := ⟨.dd, "对不符合要求的", "", "及时制止", "报告市场监管部门和行业主管部门"⟩
theorem rule_ffef50bce652_14 (e) :
    evaluate check_ffef50bce652_14 e = .opposed ↔ Violated check_ffef50bce652_14 e :=
  conflict_iff _ _
example : tests check_ffef50bce652_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十七条（节选）　建设单位应当按照地下空间建设工程规划许可内容进行地下空间建设，不得擅自变更工程规划许可内容；
义务与禁止
-/
def check_d8950c058a24_17 : Branch := ⟨.db, "", "建设单位", "按照地下空间建设工程规划许可内容进行地下空间建设", "擅自变更工程规划许可内容"⟩
theorem rule_d8950c058a24_17 (e) :
    evaluate check_d8950c058a24_17 e = .opposed ↔ Violated check_d8950c058a24_17 e :=
  conflict_iff _ _
example : tests check_d8950c058a24_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十七条（节选）　城乡规划编制单位或者设计单位应当按照法律法规规定的资质等级和业务范围承担设计任务，并应当依据规划设计条件、城乡规划技术规范和规划管理技术规定进行编制和设计修建性详细规划、建设工程设计方案和施工图。
两项明确义务
-/
def check_f61218c63b89_37 : Branch := ⟨.dd, "", "城乡规划编制单位或者设计单位", "按照法律法规规定的资质等级和业务范围承担设计任务", "依据规划设计条件、城乡规划技术规范和规划管理技术规定进行编制和设计修建性详细规划、建设工程设计方案和施工图"⟩
theorem rule_f61218c63b89_37 (e) :
    evaluate check_f61218c63b89_37 e = .opposed ↔ Violated check_f61218c63b89_37 e :=
  conflict_iff _ _
example : tests check_f61218c63b89_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十九条（节选）　地下空间用于工业、商业、旅游、娱乐、仓储等经营性用途的，应当办理有偿使用手续。
分句条件义务
-/
def check_f61218c63b89_39 : Branch := ⟨.d, "地下空间用于工业、商业、旅游、娱乐、仓储等经营性用途的", "", "办理有偿使用手续", ""⟩
theorem rule_f61218c63b89_39 (e) :
    evaluate check_f61218c63b89_39 e = .opposed ↔ Violated check_f61218c63b89_39 e :=
  conflict_iff _ _
example : tests check_f61218c63b89_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十六条（节选）　占用土地的，应当及时退回；
分句条件义务
-/
def check_f61218c63b89_46 : Branch := ⟨.d, "占用土地的", "", "及时退回", ""⟩
theorem rule_f61218c63b89_46 (e) :
    evaluate check_f61218c63b89_46 e = .opposed ↔ Violated check_f61218c63b89_46 e :=
  conflict_iff _ _
example : tests check_f61218c63b89_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第七十二条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_f61218c63b89_72 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_f61218c63b89_72 (e) :
    evaluate check_f61218c63b89_72 e = .opposed ↔ Violated check_f61218c63b89_72 e :=
  conflict_iff _ _
example : tests check_f61218c63b89_72 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十一条（节选）　逾期不配建的，不得进行竣工验收。
分句条件禁止
-/
def check_f61218c63b89_81 : Branch := ⟨.b, "逾期不配建的", "", "进行竣工验收", ""⟩
theorem rule_f61218c63b89_81 (e) :
    evaluate check_f61218c63b89_81 e = .opposed ↔ Violated check_f61218c63b89_81 e :=
  conflict_iff _ _
example : tests check_f61218c63b89_81 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第二十九条（节选）　用户要求停止用热的，应当在每年9月30日前向供热单位提出申请，并签订停热协议。
条件下的两项义务
-/
def check_972a537b5bc5_29 : Branch := ⟨.dd, "用户要求停止用热的", "", "在每年9月30日前向供热单位提出申请", "签订停热协议"⟩
theorem rule_972a537b5bc5_29 (e) :
    evaluate check_972a537b5bc5_29 e = .opposed ↔ Violated check_972a537b5bc5_29 e :=
  conflict_iff _ _
example : tests check_972a537b5bc5_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十二条（节选）　不属于热源单位、供热单位责任的，供热单位应当向用户说明情况。
分句条件义务
-/
def check_972a537b5bc5_32 : Branch := ⟨.d, "不属于热源单位、供热单位责任的", "供热单位", "向用户说明情况", ""⟩
theorem rule_972a537b5bc5_32 (e) :
    evaluate check_972a537b5bc5_32 e = .opposed ↔ Violated check_972a537b5bc5_32 e :=
  conflict_iff _ _
example : tests check_972a537b5bc5_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十九条（节选）　房屋产权发生变更时，原产权人和新产权人应当共同到供热单位办理供热合同变更手续，并一次性结清所欠热费和违约金。
条件下的两项义务
-/
def check_972a537b5bc5_39 : Branch := ⟨.dd, "房屋产权发生变更时", "原产权人和新产权人", "共同到供热单位办理供热合同变更手续", "一次性结清所欠热费和违约金"⟩
theorem rule_972a537b5bc5_39 (e) :
    evaluate check_972a537b5bc5_39 e = .opposed ↔ Violated check_972a537b5bc5_39 e :=
  conflict_iff _ _
example : tests check_972a537b5bc5_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十七条（节选）　临时禁入区域划定后，应当设置犬只禁入标识，并予以公布。
条件下的两项义务
-/
def check_5432534a8641_27 : Branch := ⟨.dd, "临时禁入区域划定后", "", "设置犬只禁入标识", "予以公布"⟩
theorem rule_5432534a8641_27 (e) :
    evaluate check_5432534a8641_27 e = .opposed ↔ Violated check_5432534a8641_27 e :=
  conflict_iff _ _
example : tests check_5432534a8641_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第八条（节选）　安装防盗窗的，不得超出建筑物的设计外沿。
分句条件禁止
-/
def check_c4f271ab3711_8 : Branch := ⟨.b, "安装防盗窗的", "", "超出建筑物的设计外沿", ""⟩
theorem rule_c4f271ab3711_8 (e) :
    evaluate check_c4f271ab3711_8 e = .opposed ↔ Violated check_c4f271ab3711_8 e :=
  conflict_iff _ _
example : tests check_c4f271ab3711_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十三条（节选）　任何单位和个人不得擅自设置地桩、地锁等障碍物圈占道路和公共场地，不得占压城市道路私接道路斜坡等构筑物。
两项禁止
-/
def check_c4f271ab3711_13 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置地桩、地锁等障碍物圈占道路和公共场地", "占压城市道路私接道路斜坡等构筑物"⟩
theorem rule_c4f271ab3711_13 (e) :
    evaluate check_c4f271ab3711_13 e = .opposed ↔ Violated check_c4f271ab3711_13 e :=
  conflict_iff _ _
example : tests check_c4f271ab3711_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十六条（节选）　大型会议、会展或者重要庆典活动确需在公共场所临时张贴、悬挂、设置标语等宣传品的，应当保持整洁美观；
分句条件义务
-/
def check_c4f271ab3711_16 : Branch := ⟨.d, "大型会议、会展或者重要庆典活动确需在公共场所临时张贴、悬挂、设置标语等宣传品的", "", "保持整洁美观", ""⟩
theorem rule_c4f271ab3711_16 (e) :
    evaluate check_c4f271ab3711_16 e = .opposed ↔ Violated check_c4f271ab3711_16 e :=
  conflict_iff _ _
example : tests check_c4f271ab3711_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二十条（节选）　暂不能入地的，应当采取套管、捆扎等措施进行规范，不得凌乱悬挂。
条件下的义务与禁止
-/
def check_c4f271ab3711_20 : Branch := ⟨.db, "暂不能入地的", "", "采取套管、捆扎等措施进行规范", "凌乱悬挂"⟩
theorem rule_c4f271ab3711_20 (e) :
    evaluate check_c4f271ab3711_20 e = .opposed ↔ Violated check_c4f271ab3711_20 e :=
  conflict_iff _ _
example : tests check_c4f271ab3711_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第十四条（节选）　建设单位应当按照批准的绿化工程设计方案组织施工，不得擅自更改设计方案。
义务与禁止
-/
def check_5b060620975d_14 : Branch := ⟨.db, "", "建设单位", "按照批准的绿化工程设计方案组织施工", "擅自更改设计方案"⟩
theorem rule_5b060620975d_14 (e) :
    evaluate check_5b060620975d_14 e = .opposed ↔ Violated check_5b060620975d_14 e :=
  conflict_iff _ _
example : tests check_5b060620975d_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二十四条（节选）　工业用水的重复利用率低于百分之七十的，必须限期达标。
分句条件义务
-/
def check_f0669015943f_24 : Branch := ⟨.d, "工业用水的重复利用率低于百分之七十的", "", "限期达标", ""⟩
theorem rule_f0669015943f_24 (e) :
    evaluate check_f0669015943f_24 e = .opposed ↔ Violated check_f0669015943f_24 e :=
  conflict_iff _ _
example : tests check_f0669015943f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十九条（节选）　运营单位应当保证出水水质符合国家和地方规定的排放标准，不得排放不达标污水。
义务与禁止
-/
def check_81893798a640_19 : Branch := ⟨.db, "", "运营单位", "保证出水水质符合国家和地方规定的排放标准", "排放不达标污水"⟩
theorem rule_81893798a640_19 (e) :
    evaluate check_81893798a640_19 e = .opposed ↔ Violated check_81893798a640_19 e :=
  conflict_iff _ _
example : tests check_81893798a640_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十四条（节选）　造成生态环境破坏的，应当及时予以修复。
分句条件义务
-/
def check_6937638dab03_24 : Branch := ⟨.d, "造成生态环境破坏的", "", "及时予以修复", ""⟩
theorem rule_6937638dab03_24 (e) :
    evaluate check_6937638dab03_24 e = .opposed ↔ Violated check_6937638dab03_24 e :=
  conflict_iff _ _
example : tests check_6937638dab03_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十三条（节选）　经批准临时占用城市道路的，不得损坏城市道路；
分句条件禁止
-/
def check_945a181b61ed_23 : Branch := ⟨.b, "经批准临时占用城市道路的", "", "损坏城市道路", ""⟩
theorem rule_945a181b61ed_23 (e) :
    evaluate check_945a181b61ed_23 e = .opposed ↔ Violated check_945a181b61ed_23 e :=
  conflict_iff _ _
example : tests check_945a181b61ed_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十八条（节选）　挖掘城市道路涉及到测量标志、地下管道、电缆等设施时，应当采取保护措施，并及时与设施产权单位协商处理。
条件下的两项义务
-/
def check_945a181b61ed_28 : Branch := ⟨.dd, "挖掘城市道路涉及到测量标志、地下管道、电缆等设施时", "", "采取保护措施", "及时与设施产权单位协商处理"⟩
theorem rule_945a181b61ed_28 (e) :
    evaluate check_945a181b61ed_28 e = .opposed ↔ Violated check_945a181b61ed_28 e :=
  conflict_iff _ _
example : tests check_945a181b61ed_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十一条（节选）　经批准挖掘城市道路的单位在施工竣工后，应当按照规定及时清理现场，并通知市政设施主管部门检查验收。
条件下的两项义务
-/
def check_945a181b61ed_31 : Branch := ⟨.dd, "经批准挖掘城市道路的单位在施工竣工后", "", "按照规定及时清理现场", "通知市政设施主管部门检查验收"⟩
theorem rule_945a181b61ed_31 (e) :
    evaluate check_945a181b61ed_31 e = .opposed ↔ Violated check_945a181b61ed_31 e :=
  conflict_iff _ _
example : tests check_945a181b61ed_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第八条（节选）　没有设计方案的，不得施工。
分句条件禁止
-/
def check_163982b22200_8 : Branch := ⟨.b, "没有设计方案的", "", "施工", ""⟩
theorem rule_163982b22200_8 (e) :
    evaluate check_163982b22200_8 e = .opposed ↔ Violated check_163982b22200_8 e :=
  conflict_iff _ _
example : tests check_163982b22200_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第十九条（节选）　施工企业应当将安全措施费用专项用于建筑安全生产，不得挪作他用。
义务与禁止
-/
def check_163982b22200_19 : Branch := ⟨.db, "", "施工企业", "将安全措施费用专项用于建筑安全生产", "挪作他用"⟩
theorem rule_163982b22200_19 (e) :
    evaluate check_163982b22200_19 e = .opposed ↔ Violated check_163982b22200_19 e :=
  conflict_iff _ _
example : tests check_163982b22200_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十六条（节选）　建筑施工现场的指挥人员和作业人员在施工过程中，应当遵守有关建筑安全生产的法律、法规、标准和建筑行业安全规章、规程，不得违章指挥或者违章作业。
条件下的义务与禁止
-/
def check_163982b22200_26 : Branch := ⟨.db, "建筑施工现场的指挥人员和作业人员在施工过程中", "", "遵守有关建筑安全生产的法律、法规、标准和建筑行业安全规章、规程", "违章指挥或者违章作业"⟩
theorem rule_163982b22200_26 (e) :
    evaluate check_163982b22200_26 e = .opposed ↔ Violated check_163982b22200_26 e :=
  conflict_iff _ _
example : tests check_163982b22200_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十八条（节选）　被检查单位应当予以配合，不得拒绝、阻挠。
义务与禁止
-/
def check_163982b22200_28 : Branch := ⟨.db, "", "被检查单位", "予以配合", "拒绝、阻挠"⟩
theorem rule_163982b22200_28 (e) :
    evaluate check_163982b22200_28 e = .opposed ↔ Violated check_163982b22200_28 e :=
  conflict_iff _ _
example : tests check_163982b22200_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十九条（节选）　不符合有关法律、法规和国家标准或者行业标准规定的安全生产条件的，不得批准或者验收通过。
分句条件禁止
-/
def check_163982b22200_29 : Branch := ⟨.b, "不符合有关法律、法规和国家标准或者行业标准规定的安全生产条件的", "", "批准或者验收通过", ""⟩
theorem rule_163982b22200_29 (e) :
    evaluate check_163982b22200_29 e = .opposed ↔ Violated check_163982b22200_29 e :=
  conflict_iff _ _
example : tests check_163982b22200_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十二条（节选）　受理的举报事项经调查核实后，应当形成书面材料；
分句条件义务
-/
def check_163982b22200_32 : Branch := ⟨.d, "受理的举报事项经调查核实后", "", "形成书面材料", ""⟩
theorem rule_163982b22200_32 (e) :
    evaluate check_163982b22200_32 e = .opposed ↔ Violated check_163982b22200_32 e :=
  conflict_iff _ _
example : tests check_163982b22200_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十三条（节选）　市、县(区)住房城乡建设主管部门接到事故报告后，应当立即按照国家有关规定上报事故情况，不得隐瞒不报、谎报或者拖延不报。
条件下的义务与禁止
-/
def check_163982b22200_33 : Branch := ⟨.db, "市、县(区)住房城乡建设主管部门接到事故报告后", "", "立即按照国家有关规定上报事故情况", "隐瞒不报、谎报或者拖延不报"⟩
theorem rule_163982b22200_33 (e) :
    evaluate check_163982b22200_33 e = .opposed ↔ Violated check_163982b22200_33 e :=
  conflict_iff _ _
example : tests check_163982b22200_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十六条（节选）　已经开工建设的，应当责令停止施工、限期改正；
分句条件义务
-/
def check_f8c9cf8043e2_16 : Branch := ⟨.d, "已经开工建设的", "", "责令停止施工、限期改正", ""⟩
theorem rule_f8c9cf8043e2_16 (e) :
    evaluate check_f8c9cf8043e2_16 e = .opposed ↔ Violated check_f8c9cf8043e2_16 e :=
  conflict_iff _ _
example : tests check_f8c9cf8043e2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十四条（节选）　房地产开发企业在销售商品房时，应当向购买人明示所售房屋的能源消耗指标、节能措施及保护要求、保温工程保修期等基本信息，并在房屋买卖合同和住宅质量保证书、住宅使用说明书中予以载明。
条件下的两项义务
-/
def check_f8c9cf8043e2_24 : Branch := ⟨.dd, "房地产开发企业在销售商品房时", "", "向购买人明示所售房屋的能源消耗指标、节能措施及保护要求、保温工程保修期等基本信息", "在房屋买卖合同和住宅质量保证书、住宅使用说明书中予以载明"⟩
theorem rule_f8c9cf8043e2_24 (e) :
    evaluate check_f8c9cf8043e2_24 e = .opposed ↔ Violated check_f8c9cf8043e2_24 e :=
  conflict_iff _ _
example : tests check_f8c9cf8043e2_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十条（节选）　网络旅游企业为旅游者提供旅行、游览、住宿、交通、餐饮等旅游中介服务的，应当选择具有相应经营资质的经营者作为服务提供方，并提供真实、准确的旅游服务信息。
条件下的两项义务
-/
def check_6749ea80942f_30 : Branch := ⟨.dd, "网络旅游企业为旅游者提供旅行、游览、住宿、交通、餐饮等旅游中介服务的", "", "选择具有相应经营资质的经营者作为服务提供方", "提供真实、准确的旅游服务信息"⟩
theorem rule_6749ea80942f_30 (e) :
    evaluate check_6749ea80942f_30 e = .opposed ↔ Violated check_6749ea80942f_30 e :=
  conflict_iff _ _
example : tests check_6749ea80942f_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十六条（节选）　政府投资的智慧城市建设项目竣工验收合格后，应当依法推行投资绩效评估和投资绩效审计，促进投资绩效的提升。
分句条件义务
-/
def check_e5835f755be7_16 : Branch := ⟨.d, "政府投资的智慧城市建设项目竣工验收合格后", "", "依法推行投资绩效评估和投资绩效审计，促进投资绩效的提升", ""⟩
theorem rule_e5835f755be7_16 (e) :
    evaluate check_e5835f755be7_16 e = .opposed ↔ Violated check_e5835f755be7_16 e :=
  conflict_iff _ _
example : tests check_e5835f755be7_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十一条（节选）　村务公开涉及决定重大事项的，应当在决策前向村民公开；
分句条件义务
-/
def check_6b9f14cb7402_11 : Branch := ⟨.d, "村务公开涉及决定重大事项的", "", "在决策前向村民公开", ""⟩
theorem rule_6b9f14cb7402_11 (e) :
    evaluate check_6b9f14cb7402_11 e = .opposed ↔ Violated check_6b9f14cb7402_11 e :=
  conflict_iff _ _
example : tests check_6b9f14cb7402_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第二十一条（节选）　发现生产建设单位或者个人对水土流失未采取有效预防和治理措施的，应当限期整改，并将检查结果和整改情况报告同级人民政府。
条件下的两项义务
-/
def check_361576ddd06d_21 : Branch := ⟨.dd, "发现生产建设单位或者个人对水土流失未采取有效预防和治理措施的", "", "限期整改", "将检查结果和整改情况报告同级人民政府"⟩
theorem rule_361576ddd06d_21 (e) :
    evaluate check_361576ddd06d_21 e = .opposed ↔ Violated check_361576ddd06d_21 e :=
  conflict_iff _ _
example : tests check_361576ddd06d_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第七条（节选）　未达到水环境质量改善目标要求的，应当制定限期达标方案，并向社会公开。
条件下的两项义务
-/
def check_e3b261dde8e6_7 : Branch := ⟨.dd, "未达到水环境质量改善目标要求的", "", "制定限期达标方案", "向社会公开"⟩
theorem rule_e3b261dde8e6_7 (e) :
    evaluate check_e3b261dde8e6_7 e = .opposed ↔ Violated check_e3b261dde8e6_7 e :=
  conflict_iff _ _
example : tests check_e3b261dde8e6_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十九条（节选）　未经审查的或者审查不符合要求的，行政审批主管部门应当暂停审批或者核准该工业园区增加水污染物排放的建设项目。
分句条件义务
-/
def check_e3b261dde8e6_19 : Branch := ⟨.d, "未经审查的或者审查不符合要求的", "行政审批主管部门", "暂停审批或者核准该工业园区增加水污染物排放的建设项目", ""⟩
theorem rule_e3b261dde8e6_19 (e) :
    evaluate check_e3b261dde8e6_19 e = .opposed ↔ Violated check_e3b261dde8e6_19 e :=
  conflict_iff _ _
example : tests check_e3b261dde8e6_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十五条（节选）　回灌地下水的，不得恶化地下水水质；
分句条件禁止
-/
def check_e3b261dde8e6_25 : Branch := ⟨.b, "回灌地下水的", "", "恶化地下水水质", ""⟩
theorem rule_e3b261dde8e6_25 (e) :
    evaluate check_e3b261dde8e6_25 e = .opposed ↔ Violated check_e3b261dde8e6_25 e :=
  conflict_iff _ _
example : tests check_e3b261dde8e6_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十四条（节选）　宾馆、餐饮、洗浴、洗衣、洗车等行业经营者不得向河流、沟渠、坑塘等外环境直接排放污水，不得向雨水收集口、雨水管道排放、倾倒污水或者污物、垃圾等废弃物。
两项禁止
-/
def check_e3b261dde8e6_34 : Branch := ⟨.bb, "", "宾馆、餐饮、洗浴、洗衣、洗车等行业经营者", "向河流、沟渠、坑塘等外环境直接排放污水", "向雨水收集口、雨水管道排放、倾倒污水或者污物、垃圾等废弃物"⟩
theorem rule_e3b261dde8e6_34 (e) :
    evaluate check_e3b261dde8e6_34 e = .opposed ↔ Violated check_e3b261dde8e6_34 e :=
  conflict_iff _ _
example : tests check_e3b261dde8e6_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十八条（节选）　工业用水日均用水量在1000立方米以上的，应当定期开展水平衡测试，并向节约用水行政主管部门报送测试资料。
条件下的两项义务
-/
def check_479b0ee48358_18 : Branch := ⟨.dd, "工业用水日均用水量在1000立方米以上的", "", "定期开展水平衡测试", "向节约用水行政主管部门报送测试资料"⟩
theorem rule_479b0ee48358_18 (e) :
    evaluate check_479b0ee48358_18 e = .opposed ↔ Violated check_479b0ee48358_18 e :=
  conflict_iff _ _
example : tests check_479b0ee48358_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十条（节选）　取水单位或者个人应当依照取水许可证的规定取水，不得擅自变更取水许可事项；
义务与禁止
-/
def check_479b0ee48358_20 : Branch := ⟨.db, "", "取水单位或者个人", "依照取水许可证的规定取水", "擅自变更取水许可事项"⟩
theorem rule_479b0ee48358_20 (e) :
    evaluate check_479b0ee48358_20 e = .opposed ↔ Violated check_479b0ee48358_20 e :=
  conflict_iff _ _
example : tests check_479b0ee48358_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十三条（节选）　取用水单位或者个人不得擅自改装或者故意损坏取用水计量设施，不得阻挠抄表计量。
两项禁止
-/
def check_479b0ee48358_23 : Branch := ⟨.bb, "", "取用水单位或者个人", "擅自改装或者故意损坏取用水计量设施", "阻挠抄表计量"⟩
theorem rule_479b0ee48358_23 (e) :
    evaluate check_479b0ee48358_23 e = .opposed ↔ Violated check_479b0ee48358_23 e :=
  conflict_iff _ _
example : tests check_479b0ee48358_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十八条（节选）　建设项目竣工验收合格后，建设单位应当向城建档案管理机构报送工程档案、竣工资料和竣工图；
分句条件义务
-/
def check_f1fbfd5b9a98_18 : Branch := ⟨.d, "建设项目竣工验收合格后", "建设单位", "向城建档案管理机构报送工程档案、竣工资料和竣工图", ""⟩
theorem rule_f1fbfd5b9a98_18 (e) :
    evaluate check_f1fbfd5b9a98_18 e = .opposed ↔ Violated check_f1fbfd5b9a98_18 e :=
  conflict_iff _ _
example : tests check_f1fbfd5b9a98_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十四条（节选）　未经消防救援机构同意，任何单位和个人不得擅自进入火灾现场，不得清理、移动现场物品。
条件下的两项禁止
-/
def check_117594f21418_24 : Branch := ⟨.bb, "未经消防救援机构同意", "任何单位和个人", "擅自进入火灾现场", "清理、移动现场物品"⟩
theorem rule_117594f21418_24 (e) :
    evaluate check_117594f21418_24 e = .opposed ↔ Violated check_117594f21418_24 e :=
  conflict_iff _ _
example : tests check_117594f21418_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十六条（节选）　专职消防队队员因公受伤、致残、患重大疾病或者死亡的，应当按照国家和省有关规定享受抚恤和社会保障待遇。
分句条件义务
-/
def check_117594f21418_26 : Branch := ⟨.d, "专职消防队队员因公受伤、致残、患重大疾病或者死亡的", "", "按照国家和省有关规定享受抚恤和社会保障待遇", ""⟩
theorem rule_117594f21418_26 (e) :
    evaluate check_117594f21418_26 e = .opposed ↔ Violated check_117594f21418_26 e :=
  conflict_iff _ _
example : tests check_117594f21418_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十二条（节选）　煤炭资源专项规划和煤炭生产开发规划经依法批准后，应当严格执行，不得擅自修改；
条件下的义务与禁止
-/
def check_a58592d3c24a_12 : Branch := ⟨.db, "煤炭资源专项规划和煤炭生产开发规划经依法批准后", "", "严格执行", "擅自修改"⟩
theorem rule_a58592d3c24a_12 (e) :
    evaluate check_a58592d3c24a_12 e = .opposed ↔ Violated check_a58592d3c24a_12 e :=
  conflict_iff _ _
example : tests check_a58592d3c24a_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十五条（节选）　市、县（区）能源主管部门发现越层越界开采的，应当责令其改正，并将其破坏资源的相关证据移交同级规划和自然资源主管部门依法予以处罚。
条件下的两项义务
-/
def check_a58592d3c24a_35 : Branch := ⟨.dd, "市、县（区）能源主管部门发现越层越界开采的", "", "责令其改正", "将其破坏资源的相关证据移交同级规划和自然资源主管部门依法予以处罚"⟩
theorem rule_a58592d3c24a_35 (e) :
    evaluate check_a58592d3c24a_35 e = .opposed ↔ Violated check_a58592d3c24a_35 e :=
  conflict_iff _ _
example : tests check_a58592d3c24a_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十四条（节选）　在业主大会选聘物业服务企业之前，建设单位应当按照房地产开发与物业管理相分离的原则，通过招投标的方式选聘具有相应资质的物业服务企业进行物业的前期管理；
分句条件义务
-/
def check_e3545483c009_24 : Branch := ⟨.d, "在业主大会选聘物业服务企业之前", "建设单位", "按照房地产开发与物业管理相分离的原则，通过招投标的方式选聘具有相应资质的物业服务企业进行物业的前期管理", ""⟩
theorem rule_e3545483c009_24 (e) :
    evaluate check_e3545483c009_24 e = .opposed ↔ Violated check_e3545483c009_24 e :=
  conflict_iff _ _
example : tests check_e3545483c009_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十四条（节选）　物业管理区域内停放机动车辆的，不得占用消防通道，不得妨碍行人和其他机动车辆的正常通行。
条件下的两项禁止
-/
def check_e3545483c009_44 : Branch := ⟨.bb, "物业管理区域内停放机动车辆的", "", "占用消防通道", "妨碍行人和其他机动车辆的正常通行"⟩
theorem rule_e3545483c009_44 (e) :
    evaluate check_e3545483c009_44 e = .opposed ↔ Violated check_e3545483c009_44 e :=
  conflict_iff _ _
example : tests check_e3545483c009_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十六条（节选）　拒不改正的，收集、运输单位应当向市、县（区）人民政府市容环境卫生主管部门报告。
分句条件义务
-/
def check_08e395906c66_26 : Branch := ⟨.d, "拒不改正的", "收集、运输单位", "向市、县（区）人民政府市容环境卫生主管部门报告", ""⟩
theorem rule_08e395906c66_26 (e) :
    evaluate check_08e395906c66_26 e = .opposed ↔ Violated check_08e395906c66_26 e :=
  conflict_iff _ _
example : tests check_08e395906c66_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十三条（节选）　在未设定停车地点停车的，不得妨碍其他车辆和行人安全通行。
分句条件禁止
-/
def check_e5991f501558_23 : Branch := ⟨.b, "在未设定停车地点停车的", "", "妨碍其他车辆和行人安全通行", ""⟩
theorem rule_e5991f501558_23 (e) :
    evaluate check_e5991f501558_23 e = .opposed ↔ Violated check_e5991f501558_23 e :=
  conflict_iff _ _
example : tests check_e5991f501558_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第二十五条（节选）　行政执法机关及其负责人不得对执法人员下达规费、罚没款收入指标，不得截留、私分或者变相私分行政规费或者罚没款收入。
两项禁止
-/
def check_5fe93e8bc769_25 : Branch := ⟨.bb, "", "行政执法机关及其负责人", "对执法人员下达规费、罚没款收入指标", "截留、私分或者变相私分行政规费或者罚没款收入"⟩
theorem rule_5fe93e8bc769_25 (e) :
    evaluate check_5fe93e8bc769_25 e = .opposed ↔ Violated check_5fe93e8bc769_25 e :=
  conflict_iff _ _
example : tests check_5fe93e8bc769_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十三条（节选）　因劝阻无效、事态严重的，应当帮助受害人向公安机关报警。
分句条件义务
-/
def check_2efcf87bd8c9_13 : Branch := ⟨.d, "因劝阻无效、事态严重的", "", "帮助受害人向公安机关报警", ""⟩
theorem rule_2efcf87bd8c9_13 (e) :
    evaluate check_2efcf87bd8c9_13 e = .opposed ↔ Violated check_2efcf87bd8c9_13 e :=
  conflict_iff _ _
example : tests check_2efcf87bd8c9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第二十二条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_c27d2bfe9133_22 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送有关部门"⟩
theorem rule_c27d2bfe9133_22 (e) :
    evaluate check_c27d2bfe9133_22 e = .opposed ↔ Violated check_c27d2bfe9133_22 e :=
  conflict_iff _ _
example : tests check_c27d2bfe9133_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第二十三条（节选）　饮用水水源污染事故发生后，市、县（区）人民政府应当启动并组织实施相应的饮用水水源污染事故应急预案，并及时向受影响地区居民发布饮用水水源污染事故警报。
条件下的两项义务
-/
def check_c27d2bfe9133_23 : Branch := ⟨.dd, "饮用水水源污染事故发生后", "市、县（区）人民政府", "启动并组织实施相应的饮用水水源污染事故应急预案", "及时向受影响地区居民发布饮用水水源污染事故警报"⟩
theorem rule_c27d2bfe9133_23 (e) :
    evaluate check_c27d2bfe9133_23 e = .opposed ↔ Violated check_c27d2bfe9133_23 e :=
  conflict_iff _ _
example : tests check_c27d2bfe9133_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十一条（节选）　因景区规划造成景区内居民房屋等财产损失的，应当依法补偿；
分句条件义务
-/
def check_3c85cd6c83a1_31 : Branch := ⟨.d, "因景区规划造成景区内居民房屋等财产损失的", "", "依法补偿", ""⟩
theorem rule_3c85cd6c83a1_31 (e) :
    evaluate check_3c85cd6c83a1_31 e = .opposed ↔ Violated check_3c85cd6c83a1_31 e :=
  conflict_iff _ _
example : tests check_3c85cd6c83a1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
