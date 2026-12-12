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

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六条（节选）　确需分割、合并或者调整边界的，应当符合法律、法规规定和不动产登记规范要求。
分句条件义务
-/
def check_adf5ac18c003_6 : Branch := ⟨.d, "确需分割、合并或者调整边界的", "", "符合法律、法规规定和不动产登记规范要求", ""⟩
theorem rule_adf5ac18c003_6 (e) :
    evaluate check_adf5ac18c003_6 e = .opposed ↔ Violated check_adf5ac18c003_6 e :=
  conflict_iff _ _
example : tests check_adf5ac18c003_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十六条（节选）　申请建筑区划内汽车库（位）转移登记的，登记机构应当在不动产登记簿的汽车库（位）和相对应房屋等建筑物、构筑物的登记页上分别记载，并在相应不动产权属证书上注记。
条件下的两项义务
-/
def check_adf5ac18c003_26 : Branch := ⟨.dd, "申请建筑区划内汽车库（位）转移登记的", "登记机构", "在不动产登记簿的汽车库（位）和相对应房屋等建筑物、构筑物的登记页上分别记载", "在相应不动产权属证书上注记"⟩
theorem rule_adf5ac18c003_26 (e) :
    evaluate check_adf5ac18c003_26 e = .opposed ↔ Violated check_adf5ac18c003_26 e :=
  conflict_iff _ _
example : tests check_adf5ac18c003_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十九条（节选）　不动产登记簿记载确有错误的，登记机构应当予以更正；
分句条件义务
-/
def check_adf5ac18c003_49 : Branch := ⟨.d, "不动产登记簿记载确有错误的", "登记机构", "予以更正", ""⟩
theorem rule_adf5ac18c003_49 (e) :
    evaluate check_adf5ac18c003_49 e = .opposed ↔ Violated check_adf5ac18c003_49 e :=
  conflict_iff _ _
example : tests check_adf5ac18c003_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十二条（节选）　登记机构受理异议登记申请的，应当将异议事项记载于不动产登记簿，并向申请人出具异议登记证明。
条件下的两项义务
-/
def check_adf5ac18c003_52 : Branch := ⟨.dd, "登记机构受理异议登记申请的", "", "将异议事项记载于不动产登记簿", "向申请人出具异议登记证明"⟩
theorem rule_adf5ac18c003_52 (e) :
    evaluate check_adf5ac18c003_52 e = .opposed ↔ Violated check_adf5ac18c003_52 e :=
  conflict_iff _ _
example : tests check_adf5ac18c003_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十条（节选）　学校不得举行或者变相举行与入学相关的选拔性考试，不得将竞赛成绩、获奖情况或者考级证书作为入学条件和编班依据。
两项禁止
-/
def check_823bd5d3c5d8_10 : Branch := ⟨.bb, "", "学校", "举行或者变相举行与入学相关的选拔性考试", "将竞赛成绩、获奖情况或者考级证书作为入学条件和编班依据"⟩
theorem rule_823bd5d3c5d8_10 (e) :
    evaluate check_823bd5d3c5d8_10 e = .opposed ↔ Violated check_823bd5d3c5d8_10 e :=
  conflict_iff _ _
example : tests check_823bd5d3c5d8_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十五条（节选）　学校应当均衡配置校内教育资源，不得分设或者变相分设重点班和非重点班。
义务与禁止
-/
def check_823bd5d3c5d8_25 : Branch := ⟨.db, "", "学校", "均衡配置校内教育资源", "分设或者变相分设重点班和非重点班"⟩
theorem rule_823bd5d3c5d8_25 (e) :
    evaluate check_823bd5d3c5d8_25 e = .opposed ↔ Violated check_823bd5d3c5d8_25 e :=
  conflict_iff _ _
example : tests check_823bd5d3c5d8_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十九条（节选）　印制者在承印、制作产品标识时，应当查验有关证明，并复印留存备查。
条件下的两项义务
-/
def check_c211ec5f449d_29 : Branch := ⟨.dd, "印制者在承印、制作产品标识时", "", "查验有关证明", "复印留存备查"⟩
theorem rule_c211ec5f449d_29 (e) :
    evaluate check_c211ec5f449d_29 e = .opposed ↔ Violated check_c211ec5f449d_29 e :=
  conflict_iff _ _
example : tests check_c211ec5f449d_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十九条（节选）　企业应当为职工方协商代表履行职责创造条件，不得因职工方协商代表履行职责而借故调动其工作岗位、免除职务、降低职级等。
义务与禁止
-/
def check_6678eb062d16_19 : Branch := ⟨.db, "", "企业", "为职工方协商代表履行职责创造条件", "因职工方协商代表履行职责而借故调动其工作岗位、免除职务、降低职级等"⟩
theorem rule_6678eb062d16_19 (e) :
    evaluate check_6678eb062d16_19 e = .opposed ↔ Violated check_6678eb062d16_19 e :=
  conflict_iff _ _
example : tests check_6678eb062d16_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十八条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_6678eb062d16_48 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_6678eb062d16_48 (e) :
    evaluate check_6678eb062d16_48 e = .opposed ↔ Violated check_6678eb062d16_48 e :=
  conflict_iff _ _
example : tests check_6678eb062d16_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十四条（节选）　市场监管、税务、海关、商务等有关部门应当共享市场主体年度报告有关信息，不得要求市场主体重复提交。
义务与禁止
-/
def check_fdb5285a6d90_14 : Branch := ⟨.db, "", "市场监管、税务、海关、商务等有关部门", "共享市场主体年度报告有关信息", "要求市场主体重复提交"⟩
theorem rule_fdb5285a6d90_14 (e) :
    evaluate check_fdb5285a6d90_14 e = .opposed ↔ Violated check_fdb5285a6d90_14 e :=
  conflict_iff _ _
example : tests check_fdb5285a6d90_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十九条（节选）　金融机构应当提高服务收费透明度，不得违规收费。
义务与禁止
-/
def check_fdb5285a6d90_19 : Branch := ⟨.db, "", "金融机构", "提高服务收费透明度", "违规收费"⟩
theorem rule_fdb5285a6d90_19 (e) :
    evaluate check_fdb5285a6d90_19 e = .opposed ↔ Violated check_fdb5285a6d90_19 e :=
  conflict_iff _ _
example : tests check_fdb5285a6d90_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十一条（节选）　市、县级市、区人民政府及其有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约。
义务与禁止
-/
def check_fdb5285a6d90_31 : Branch := ⟨.db, "", "市、县级市、区人民政府及其有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约"⟩
theorem rule_fdb5285a6d90_31 (e) :
    evaluate check_fdb5285a6d90_31 e = .opposed ↔ Violated check_fdb5285a6d90_31 e :=
  conflict_iff _ _
example : tests check_fdb5285a6d90_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十九条（节选）　公安机关、人民检察院和人民法院在办理涉企案件时，应当严格区分经济犯罪与经济纠纷；
分句条件义务
-/
def check_fdb5285a6d90_59 : Branch := ⟨.d, "公安机关、人民检察院和人民法院在办理涉企案件时", "", "严格区分经济犯罪与经济纠纷", ""⟩
theorem rule_fdb5285a6d90_59 (e) :
    evaluate check_fdb5285a6d90_59 e = .opposed ↔ Violated check_fdb5285a6d90_59 e :=
  conflict_iff _ _
example : tests check_fdb5285a6d90_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十九条（节选）　低空飞行活动出现飞行异常情况时，组织低空飞行活动的单位或者个人应当及时处置，并服从空中交通管理机构指令；
条件下的两项义务
-/
def check_87fabaf35add_49 : Branch := ⟨.dd, "低空飞行活动出现飞行异常情况时", "组织低空飞行活动的单位或者个人", "及时处置", "服从空中交通管理机构指令"⟩
theorem rule_87fabaf35add_49 (e) :
    evaluate check_87fabaf35add_49 e = .opposed ↔ Violated check_87fabaf35add_49 e :=
  conflict_iff _ _
example : tests check_87fabaf35add_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十二条（节选）　工程竣工后，供水企业应当参与验收；
分句条件义务
-/
def check_6c0c2b241c1d_12 : Branch := ⟨.d, "工程竣工后", "供水企业", "参与验收", ""⟩
theorem rule_6c0c2b241c1d_12 (e) :
    evaluate check_6c0c2b241c1d_12 e = .opposed ↔ Violated check_6c0c2b241c1d_12 e :=
  conflict_iff _ _
example : tests check_6c0c2b241c1d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十三条（节选）　确需通过市政消火栓用水的，应当征得供水企业同意，并将市政消火栓用水量按照用水的口径、时间报送供水企业。
条件下的两项义务
-/
def check_6c0c2b241c1d_43 : Branch := ⟨.dd, "确需通过市政消火栓用水的", "", "征得供水企业同意", "将市政消火栓用水量按照用水的口径、时间报送供水企业"⟩
theorem rule_6c0c2b241c1d_43 (e) :
    evaluate check_6c0c2b241c1d_43 e = .opposed ↔ Violated check_6c0c2b241c1d_43 e :=
  conflict_iff _ _
example : tests check_6c0c2b241c1d_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五十一条（节选）　建设单位在组织工程竣工验收时，应当有供水行政主管部门参加。
分句条件义务
-/
def check_6c0c2b241c1d_51 : Branch := ⟨.d, "建设单位在组织工程竣工验收时", "", "有供水行政主管部门参加", ""⟩
theorem rule_6c0c2b241c1d_51 (e) :
    evaluate check_6c0c2b241c1d_51 e = .opposed ↔ Violated check_6c0c2b241c1d_51 e :=
  conflict_iff _ _
example : tests check_6c0c2b241c1d_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十一条（节选）　具备条件的，应当设置公共汽车港湾式停靠站。
分句条件义务
-/
def check_2d1b19d5a5cd_11 : Branch := ⟨.d, "具备条件的", "", "设置公共汽车港湾式停靠站", ""⟩
theorem rule_2d1b19d5a5cd_11 (e) :
    evaluate check_2d1b19d5a5cd_11 e = .opposed ↔ Violated check_2d1b19d5a5cd_11 e :=
  conflict_iff _ _
example : tests check_2d1b19d5a5cd_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十一条（节选）　公共汽车经营企业从事线路运营的，应当向道路运输管理机构提出申请，依法取得公共汽车线路经营权。
分句条件义务
-/
def check_2d1b19d5a5cd_21 : Branch := ⟨.d, "公共汽车经营企业从事线路运营的", "", "向道路运输管理机构提出申请，依法取得公共汽车线路经营权", ""⟩
theorem rule_2d1b19d5a5cd_21 (e) :
    evaluate check_2d1b19d5a5cd_21 e = .opposed ↔ Violated check_2d1b19d5a5cd_21 e :=
  conflict_iff _ _
example : tests check_2d1b19d5a5cd_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十二条（节选）　作出准予许可决定的，应当出具行政许可决定书；
分句条件义务
-/
def check_2d1b19d5a5cd_22 : Branch := ⟨.d, "作出准予许可决定的", "", "出具行政许可决定书", ""⟩
theorem rule_2d1b19d5a5cd_22 (e) :
    evaluate check_2d1b19d5a5cd_22 e = .opposed ↔ Violated check_2d1b19d5a5cd_22 e :=
  conflict_iff _ _
example : tests check_2d1b19d5a5cd_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十七条（节选）　因节假日、大型活动等造成客流量上升的，公安交通管理部门、道路运输管理机构等相关部门应当制定道路交通管制、线路临时调整方案，并组织实施；
条件下的两项义务
-/
def check_2d1b19d5a5cd_37 : Branch := ⟨.dd, "因节假日、大型活动等造成客流量上升的", "公安交通管理部门、道路运输管理机构等相关部门", "制定道路交通管制、线路临时调整方案", "组织实施"⟩
theorem rule_2d1b19d5a5cd_37 (e) :
    evaluate check_2d1b19d5a5cd_37 e = .opposed ↔ Violated check_2d1b19d5a5cd_37 e :=
  conflict_iff _ _
example : tests check_2d1b19d5a5cd_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十六条（节选）　原有公路永久性停止使用的，应当按照有关规定作报废处理，并向社会公告。
条件下的两项义务
-/
def check_583625fa1c80_26 : Branch := ⟨.dd, "原有公路永久性停止使用的", "", "按照有关规定作报废处理", "向社会公告"⟩
theorem rule_583625fa1c80_26 (e) :
    evaluate check_583625fa1c80_26 e = .opposed ↔ Violated check_583625fa1c80_26 e :=
  conflict_iff _ _
example : tests check_583625fa1c80_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十五条（节选）　公路交通标志有特别限制的，应当按照特别限制标准行驶。
分句条件义务
-/
def check_583625fa1c80_55 : Branch := ⟨.d, "公路交通标志有特别限制的", "", "按照特别限制标准行驶", ""⟩
theorem rule_583625fa1c80_55 (e) :
    evaluate check_583625fa1c80_55 e = .opposed ↔ Violated check_583625fa1c80_55 e :=
  conflict_iff _ _
example : tests check_583625fa1c80_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十一条（节选）　从事犬只养殖、销售、寄养、训练、美容和诊疗等活动的，应当依法办理工商注册登记，并向公安部门备案。
条件下的两项义务
-/
def check_5109e43796b2_21 : Branch := ⟨.dd, "从事犬只养殖、销售、寄养、训练、美容和诊疗等活动的", "", "依法办理工商注册登记", "向公安部门备案"⟩
theorem rule_5109e43796b2_21 (e) :
    evaluate check_5109e43796b2_21 e = .opposed ↔ Violated check_5109e43796b2_21 e :=
  conflict_iff _ _
example : tests check_5109e43796b2_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十五条（节选）　养犬人在场的，应当立即将受害人送至医疗机构诊治，并先行垫付医疗费用。
条件下的两项义务
-/
def check_5109e43796b2_25 : Branch := ⟨.dd, "养犬人在场的", "", "立即将受害人送至医疗机构诊治", "先行垫付医疗费用"⟩
theorem rule_5109e43796b2_25 (e) :
    evaluate check_5109e43796b2_25 e = .opposed ↔ Violated check_5109e43796b2_25 e :=
  conflict_iff _ _
example : tests check_5109e43796b2_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十三条（节选）　出租汽车驾驶员被投诉后，应当在规定期限内到运输管理机构或者出租汽车经营企业接受查询和处理；
分句条件义务
-/
def check_75b813b18933_33 : Branch := ⟨.d, "出租汽车驾驶员被投诉后", "", "在规定期限内到运输管理机构或者出租汽车经营企业接受查询和处理", ""⟩
theorem rule_75b813b18933_33 (e) :
    evaluate check_75b813b18933_33 e = .opposed ↔ Violated check_75b813b18933_33 e :=
  conflict_iff _ _
example : tests check_75b813b18933_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第七条（节选）　规章立项前，市人民政府应当书面征求常务委员会的意见；
分句条件义务
-/
def check_277a9dd402aa_7 : Branch := ⟨.d, "规章立项前", "市人民政府", "书面征求常务委员会的意见", ""⟩
theorem rule_277a9dd402aa_7 (e) :
    evaluate check_277a9dd402aa_7 e = .opposed ↔ Violated check_277a9dd402aa_7 e :=
  conflict_iff _ _
example : tests check_277a9dd402aa_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十一条（节选）　提出立法计划项目建议的，应当报送项目建议书和立法需要解决主要问题的具体建议。
分句条件义务
-/
def check_277a9dd402aa_11 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和立法需要解决主要问题的具体建议", ""⟩
theorem rule_277a9dd402aa_11 (e) :
    evaluate check_277a9dd402aa_11 e = .opposed ↔ Violated check_277a9dd402aa_11 e :=
  conflict_iff _ _
example : tests check_277a9dd402aa_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第九条（节选）　未列入目录清单的，不得编制。
分句条件禁止
-/
def check_f20523b276f8_9 : Branch := ⟨.b, "未列入目录清单的", "", "编制", ""⟩
theorem rule_f20523b276f8_9 (e) :
    evaluate check_f20523b276f8_9 e = .opposed ↔ Violated check_f20523b276f8_9 e :=
  conflict_iff _ _
example : tests check_f20523b276f8_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十六条（节选）　可能对社会稳定、公共安全等造成不利影响的，应当进行风险评估。
分句条件义务
-/
def check_f20523b276f8_16 : Branch := ⟨.d, "可能对社会稳定、公共安全等造成不利影响的", "", "进行风险评估", ""⟩
theorem rule_f20523b276f8_16 (e) :
    evaluate check_f20523b276f8_16 e = .opposed ↔ Violated check_f20523b276f8_16 e :=
  conflict_iff _ _
example : tests check_f20523b276f8_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十八条（节选）　规划草案报送衔接审查时，应当同时报送规划编制说明、专家论证报告、合法性审查意见、公平竞争审查意见、宏观政策取向一致性评估意见以及法律、法规规定的其他材料；
分句条件义务
-/
def check_f20523b276f8_18 : Branch := ⟨.d, "规划草案报送衔接审查时", "", "同时报送规划编制说明、专家论证报告、合法性审查意见、公平竞争审查意见、宏观政策取向一致性评估意见以及法律、法规规定的其他材料", ""⟩
theorem rule_f20523b276f8_18 (e) :
    evaluate check_f20523b276f8_18 e = .opposed ↔ Violated check_f20523b276f8_18 e :=
  conflict_iff _ _
example : tests check_f20523b276f8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第二十一条（节选）　农村地区的单位和个人在公共排水设施覆盖范围内的，应当按照国家有关规定，将生活污水排入公共排水设施；
分句条件义务
-/
def check_11cef00b7965_21 : Branch := ⟨.d, "农村地区的单位和个人在公共排水设施覆盖范围内的", "", "按照国家有关规定，将生活污水排入公共排水设施", ""⟩
theorem rule_11cef00b7965_21 (e) :
    evaluate check_11cef00b7965_21 e = .opposed ↔ Violated check_11cef00b7965_21 e :=
  conflict_iff _ _
example : tests check_11cef00b7965_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十六条（节选）　单位和个人需要临时移动、拆除地名标志的，应当经地名标志管理责任人同意，并承担恢复责任。
条件下的两项义务
-/
def check_38bfce2b8504_46 : Branch := ⟨.dd, "单位和个人需要临时移动、拆除地名标志的", "", "经地名标志管理责任人同意", "承担恢复责任"⟩
theorem rule_38bfce2b8504_46 (e) :
    evaluate check_38bfce2b8504_46 e = .opposed ↔ Violated check_38bfce2b8504_46 e :=
  conflict_iff _ _
example : tests check_38bfce2b8504_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十一条（节选）　确需对历史地名保护名录中涉及的地理实体拆除或者迁移的，住房城乡建设部门应当会同地名主管部门制订地名保护方案。
分句条件义务
-/
def check_38bfce2b8504_51 : Branch := ⟨.d, "确需对历史地名保护名录中涉及的地理实体拆除或者迁移的", "住房城乡建设部门", "会同地名主管部门制订地名保护方案", ""⟩
theorem rule_38bfce2b8504_51 (e) :
    evaluate check_38bfce2b8504_51 e = .opposed ↔ Violated check_38bfce2b8504_51 e :=
  conflict_iff _ _
example : tests check_38bfce2b8504_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十六条（节选）　因拆除、迁移、改动城市照明设施影响城市照明的，应当按照技术规范设置临时照明设施；
分句条件义务
-/
def check_40e31bcb6950_26 : Branch := ⟨.d, "因拆除、迁移、改动城市照明设施影响城市照明的", "", "按照技术规范设置临时照明设施", ""⟩
theorem rule_40e31bcb6950_26 (e) :
    evaluate check_40e31bcb6950_26 e = .opposed ↔ Violated check_40e31bcb6950_26 e :=
  conflict_iff _ _
example : tests check_40e31bcb6950_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十七条（节选）　确需利用城市照明设施设置其他物品的，应当经城市照明行政主管部门同意；
分句条件义务
-/
def check_40e31bcb6950_27 : Branch := ⟨.d, "确需利用城市照明设施设置其他物品的", "", "经城市照明行政主管部门同意", ""⟩
theorem rule_40e31bcb6950_27 (e) :
    evaluate check_40e31bcb6950_27 e = .opposed ↔ Violated check_40e31bcb6950_27 e :=
  conflict_iff _ _
example : tests check_40e31bcb6950_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十六条（节选）　造成损失的，应当负赔偿责任。
分句条件义务
-/
def check_de93a6ce8d7a_36 : Branch := ⟨.d, "造成损失的", "", "负赔偿责任", ""⟩
theorem rule_de93a6ce8d7a_36 (e) :
    evaluate check_de93a6ce8d7a_36 e = .opposed ↔ Violated check_de93a6ce8d7a_36 e :=
  conflict_iff _ _
example : tests check_de93a6ce8d7a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十五条（节选）　占用或者挖掘由市政行政主管部门管理的城市道路的，应当按照省财政、价格主管部门规定的收费标准，向市政行政主管部门交纳城市道路占用费或者城市道路挖掘修复费。
分句条件义务
-/
def check_c208b48f7dc5_25 : Branch := ⟨.d, "占用或者挖掘由市政行政主管部门管理的城市道路的", "", "按照省财政、价格主管部门规定的收费标准，向市政行政主管部门交纳城市道路占用费或者城市道路挖掘修复费", ""⟩
theorem rule_c208b48f7dc5_25 (e) :
    evaluate check_c208b48f7dc5_25 e = .opposed ↔ Violated check_c208b48f7dc5_25 e :=
  conflict_iff _ _
example : tests check_c208b48f7dc5_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十八条（节选）　人行道经批准占用的，不得超过人行道宽度的二分之一，不得挤占盲道；
条件下的两项禁止
-/
def check_c208b48f7dc5_28 : Branch := ⟨.bb, "人行道经批准占用的", "", "超过人行道宽度的二分之一", "挤占盲道"⟩
theorem rule_c208b48f7dc5_28 (e) :
    evaluate check_c208b48f7dc5_28 e = .opposed ↔ Violated check_c208b48f7dc5_28 e :=
  conflict_iff _ _
example : tests check_c208b48f7dc5_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第三十八条（节选）　城市道路桥下空间利用工程完工后，建设单位应当确定管理责任单位；
分句条件义务
-/
def check_c208b48f7dc5_38 : Branch := ⟨.d, "城市道路桥下空间利用工程完工后", "建设单位", "确定管理责任单位", ""⟩
theorem rule_c208b48f7dc5_38 (e) :
    evaluate check_c208b48f7dc5_38 e = .opposed ↔ Violated check_c208b48f7dc5_38 e :=
  conflict_iff _ _
example : tests check_c208b48f7dc5_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十一条（节选）　在滨水公共空间内吸烟的，应当在指定的吸烟点进行。
分句条件义务
-/
def check_411d801f030f_31 : Branch := ⟨.d, "在滨水公共空间内吸烟的", "", "在指定的吸烟点进行", ""⟩
theorem rule_411d801f030f_31 (e) :
    evaluate check_411d801f030f_31 e = .opposed ↔ Violated check_411d801f030f_31 e :=
  conflict_iff _ _
example : tests check_411d801f030f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十七条（节选）　县级市、区公安机关受理见义勇为人员确认申报后，应当及时组织调查、核实；
分句条件义务
-/
def check_58f8394d5e5b_17 : Branch := ⟨.d, "县级市、区公安机关受理见义勇为人员确认申报后", "", "及时组织调查、核实", ""⟩
theorem rule_58f8394d5e5b_17 (e) :
    evaluate check_58f8394d5e5b_17 e = .opposed ↔ Violated check_58f8394d5e5b_17 e :=
  conflict_iff _ _
example : tests check_58f8394d5e5b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十二条（节选）　见义勇为死亡人员的配偶、子女、父母有重大疾病的，医疗机构应当按照社会救助对象医疗保障的相关规定减免医疗费用，见义勇为基金给予医疗费用补贴。
分句条件义务
-/
def check_58f8394d5e5b_32 : Branch := ⟨.d, "见义勇为死亡人员的配偶、子女、父母有重大疾病的", "医疗机构", "按照社会救助对象医疗保障的相关规定减免医疗费用，见义勇为基金给予医疗费用补贴", ""⟩
theorem rule_58f8394d5e5b_32 (e) :
    evaluate check_58f8394d5e5b_32 e = .opposed ↔ Violated check_58f8394d5e5b_32 e :=
  conflict_iff _ _
example : tests check_58f8394d5e5b_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十八条（节选）　生产经营单位发生生产安全事故造成人员死亡的，其主要负责人和安全生产管理人员应当重新参加安全培训，并经考核合格。
条件下的两项义务
-/
def check_3f1138a69e6d_18 : Branch := ⟨.dd, "生产经营单位发生生产安全事故造成人员死亡的", "其主要负责人和安全生产管理人员", "重新参加安全培训", "经考核合格"⟩
theorem rule_3f1138a69e6d_18 (e) :
    evaluate check_3f1138a69e6d_18 e = .opposed ↔ Violated check_3f1138a69e6d_18 e :=
  conflict_iff _ _
example : tests check_3f1138a69e6d_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第二十六条（节选）　生产经营单位委托其他单位、个人从事危险作业的，应当确认其具备相应的安全生产条件或者资质；
分句条件义务
-/
def check_3f1138a69e6d_26 : Branch := ⟨.d, "生产经营单位委托其他单位、个人从事危险作业的", "", "确认其具备相应的安全生产条件或者资质", ""⟩
theorem rule_3f1138a69e6d_26 (e) :
    evaluate check_3f1138a69e6d_26 e = .opposed ↔ Violated check_3f1138a69e6d_26 e :=
  conflict_iff _ _
example : tests check_3f1138a69e6d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第二十八条（节选）　中介服务机构应当依法开展安全生产评价、认证、检测、检验、监理、培训、安全技术服务等服务，不得出具内容失实或者虚假的材料。
义务与禁止
-/
def check_3f1138a69e6d_28 : Branch := ⟨.db, "", "中介服务机构", "依法开展安全生产评价、认证、检测、检验、监理、培训、安全技术服务等服务", "出具内容失实或者虚假的材料"⟩
theorem rule_3f1138a69e6d_28 (e) :
    evaluate check_3f1138a69e6d_28 e = .opposed ↔ Violated check_3f1138a69e6d_28 e :=
  conflict_iff _ _
example : tests check_3f1138a69e6d_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五十八条（节选）　负有安全生产监督管理职责的部门对生产经营单位作出处罚决定后，应当按照规定在七个工作日内予以公开，并及时将相关处罚信息向市公共信用信息服务平台归集。
条件下的两项义务
-/
def check_3f1138a69e6d_58 : Branch := ⟨.dd, "负有安全生产监督管理职责的部门对生产经营单位作出处罚决定后", "", "按照规定在七个工作日内予以公开", "及时将相关处罚信息向市公共信用信息服务平台归集"⟩
theorem rule_3f1138a69e6d_58 (e) :
    evaluate check_3f1138a69e6d_58 e = .opposed ↔ Violated check_3f1138a69e6d_58 e :=
  conflict_iff _ _
example : tests check_3f1138a69e6d_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十条（节选）　单位负责人接到报告后，应当及时按照规定处置，并于一小时内向事故发生地负有安全生产监督管理职责的部门报告。
条件下的两项义务
-/
def check_3f1138a69e6d_70 : Branch := ⟨.dd, "单位负责人接到报告后", "", "及时按照规定处置", "于一小时内向事故发生地负有安全生产监督管理职责的部门报告"⟩
theorem rule_3f1138a69e6d_70 (e) :
    evaluate check_3f1138a69e6d_70 e = .opposed ↔ Violated check_3f1138a69e6d_70 e :=
  conflict_iff _ _
example : tests check_3f1138a69e6d_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第七条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，必须立即到主管机关报告并填写申请登记表；
分句条件义务
-/
def check_f5dd9a29fb18_7 : Branch := ⟨.d, "确因突然发生的事件临时要求举行集会、游行、示威的", "", "立即到主管机关报告并填写申请登记表", ""⟩
theorem rule_f5dd9a29fb18_7 (e) :
    evaluate check_f5dd9a29fb18_7 e = .opposed ↔ Violated check_f5dd9a29fb18_7 e :=
  conflict_iff _ _
example : tests check_f5dd9a29fb18_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第八条（节选）　有关机关或者单位负责人接到主管机关的通知书后，应当在四十八小时内安排与集会、游行、示威的负责人进行协商，并应当将协商结果及时报告主管机关。
条件下的两项义务
-/
def check_f5dd9a29fb18_8 : Branch := ⟨.dd, "有关机关或者单位负责人接到主管机关的通知书后", "", "在四十八小时内安排与集会、游行、示威的负责人进行协商", "将协商结果及时报告主管机关"⟩
theorem rule_f5dd9a29fb18_8 (e) :
    evaluate check_f5dd9a29fb18_8 e = .opposed ↔ Violated check_f5dd9a29fb18_8 e :=
  conflict_iff _ _
example : tests check_f5dd9a29fb18_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十条（节选）　市、县级市民政部门会同自然资源规划等部门组织编制与居家养老服务相关的设施布局专项规划时，应当按照方便可及、相对集中、医养康养结合的原则，分层分类配置社区居家养老服务设施。
分句条件义务
-/
def check_61d4f2868fa2_10 : Branch := ⟨.d, "市、县级市民政部门会同自然资源规划等部门组织编制与居家养老服务相关的设施布局专项规划时", "", "按照方便可及、相对集中、医养康养结合的原则，分层分类配置社区居家养老服务设施", ""⟩
theorem rule_61d4f2868fa2_10 (e) :
    evaluate check_61d4f2868fa2_10 e = .opposed ↔ Violated check_61d4f2868fa2_10 e :=
  conflict_iff _ _
example : tests check_61d4f2868fa2_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十一条（节选）　未达到配套建设标准的，县级市、区人民政府应当通过购置、置换、租赁、新建、改建等方式调剂解决。
分句条件义务
-/
def check_61d4f2868fa2_11 : Branch := ⟨.d, "未达到配套建设标准的", "县级市、区人民政府", "通过购置、置换、租赁、新建、改建等方式调剂解决", ""⟩
theorem rule_61d4f2868fa2_11 (e) :
    evaluate check_61d4f2868fa2_11 e = .opposed ↔ Violated check_61d4f2868fa2_11 e :=
  conflict_iff _ _
example : tests check_61d4f2868fa2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十八条（节选）　用人单位不得拒绝、妨碍、阻挠，不得隐瞒真相、隐匿和毁灭证据。
两项禁止
-/
def check_1537a836cdbf_18 : Branch := ⟨.bb, "", "用人单位", "拒绝、妨碍、阻挠", "隐瞒真相、隐匿和毁灭证据"⟩
theorem rule_1537a836cdbf_18 (e) :
    evaluate check_1537a836cdbf_18 e = .opposed ↔ Violated check_1537a836cdbf_18 e :=
  conflict_iff _ _
example : tests check_1537a836cdbf_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第十一条（节选）　劝阻、制止无效的，应当向所在地城市管理等有关部门或者镇人民政府、街道办事处报告。
分句条件义务
-/
def check_c19bf90261c5_11 : Branch := ⟨.d, "劝阻、制止无效的", "", "向所在地城市管理等有关部门或者镇人民政府、街道办事处报告", ""⟩
theorem rule_c19bf90261c5_11 (e) :
    evaluate check_c19bf90261c5_11 e = .opposed ↔ Violated check_c19bf90261c5_11 e :=
  conflict_iff _ _
example : tests check_c19bf90261c5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第十四条（节选）　任何单位和个人不得擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点，不得擅自占用道路在货运车辆上兜售物品。
两项禁止
-/
def check_c19bf90261c5_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点", "擅自占用道路在货运车辆上兜售物品"⟩
theorem rule_c19bf90261c5_14 (e) :
    evaluate check_c19bf90261c5_14 e = .opposed ↔ Violated check_c19bf90261c5_14 e :=
  conflict_iff _ _
example : tests check_c19bf90261c5_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第八条（节选）　暂时无法确定设施具体位置的，应当做好规划空间的预留。
分句条件义务
-/
def check_48608b8dc31b_8 : Branch := ⟨.d, "暂时无法确定设施具体位置的", "", "做好规划空间的预留", ""⟩
theorem rule_48608b8dc31b_8 (e) :
    evaluate check_48608b8dc31b_8 e = .opposed ↔ Violated check_48608b8dc31b_8 e :=
  conflict_iff _ _
example : tests check_48608b8dc31b_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十八条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_48608b8dc31b_38 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_48608b8dc31b_38 (e) :
    evaluate check_48608b8dc31b_38 e = .opposed ↔ Violated check_48608b8dc31b_38 e :=
  conflict_iff _ _
example : tests check_48608b8dc31b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第十七条（节选）　情况严重的，应当要求施工单位暂时停止施工，并及时报告建设单位；
条件下的两项义务
-/
def check_ba9e1a2068c9_17 : Branch := ⟨.dd, "情况严重的", "", "要求施工单位暂时停止施工", "及时报告建设单位"⟩
theorem rule_ba9e1a2068c9_17 (e) :
    evaluate check_ba9e1a2068c9_17 e = .opposed ↔ Violated check_ba9e1a2068c9_17 e :=
  conflict_iff _ _
example : tests check_ba9e1a2068c9_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十四条（节选）　总承包单位依法将建设工程分包给其他单位的，应当分包给具有相应资质条件的承包单位，并在分包合同中明确各自安全生产管理范围和相应的安全责任；
条件下的两项义务
-/
def check_ba9e1a2068c9_24 : Branch := ⟨.dd, "总承包单位依法将建设工程分包给其他单位的", "", "分包给具有相应资质条件的承包单位", "在分包合同中明确各自安全生产管理范围和相应的安全责任"⟩
theorem rule_ba9e1a2068c9_24 (e) :
    evaluate check_ba9e1a2068c9_24 e = .opposed ↔ Violated check_ba9e1a2068c9_24 e :=
  conflict_iff _ _
example : tests check_ba9e1a2068c9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十三条（节选）　未经检验或者检验不合格的，不得使用。
分句条件禁止
-/
def check_baea46f1855e_33 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "使用", ""⟩
theorem rule_baea46f1855e_33 (e) :
    evaluate check_baea46f1855e_33 e = .opposed ↔ Violated check_baea46f1855e_33 e :=
  conflict_iff _ _
example : tests check_baea46f1855e_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十六条（节选）　发现检测结果不合格且涉及结构安全的，建设工程质量检测机构应当自出具报告后二十四小时内，报告住房城乡建设或者市政园林、人民防空部门；
分句条件义务
-/
def check_baea46f1855e_36 : Branch := ⟨.d, "发现检测结果不合格且涉及结构安全的", "建设工程质量检测机构", "自出具报告后二十四小时内，报告住房城乡建设或者市政园林、人民防空部门", ""⟩
theorem rule_baea46f1855e_36 (e) :
    evaluate check_baea46f1855e_36 e = .opposed ↔ Violated check_baea46f1855e_36 e :=
  conflict_iff _ _
example : tests check_baea46f1855e_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十一条（节选）　单位工程完工后，施工单位应当按照规定先进行质量自检；
分句条件义务
-/
def check_baea46f1855e_41 : Branch := ⟨.d, "单位工程完工后", "施工单位", "按照规定先进行质量自检", ""⟩
theorem rule_baea46f1855e_41 (e) :
    evaluate check_baea46f1855e_41 e = .opposed ↔ Violated check_baea46f1855e_41 e :=
  conflict_iff _ _
example : tests check_baea46f1855e_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第九条（节选）　房屋使用人应当合理使用房屋，不得从事影响房屋安全的活动；
义务与禁止
-/
def check_f073d67d341c_9 : Branch := ⟨.db, "", "房屋使用人", "合理使用房屋", "从事影响房屋安全的活动"⟩
theorem rule_f073d67d341c_9 (e) :
    evaluate check_f073d67d341c_9 e = .opposed ↔ Violated check_f073d67d341c_9 e :=
  conflict_iff _ _
example : tests check_f073d67d341c_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十二条（节选）　委托物业服务人的，物业服务人应当按照约定承担房屋检查、维护等安全管理责任。
分句条件义务
-/
def check_f073d67d341c_12 : Branch := ⟨.d, "委托物业服务人的", "物业服务人", "按照约定承担房屋检查、维护等安全管理责任", ""⟩
theorem rule_f073d67d341c_12 (e) :
    evaluate check_f073d67d341c_12 e = .opposed ↔ Violated check_f073d67d341c_12 e :=
  conflict_iff _ _
example : tests check_f073d67d341c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十八条（节选）　县级市、区住房城乡建设部门接到危险房屋安全鉴定报告后，应当及时向房屋安全责任人发出危险房屋治理通知书，并会同房屋所在地的镇人民政府、街道办事处、开发区（园区）管理机构督促指导房屋安全责任人及时治理危险房屋。
条件下的两项义务
-/
def check_f073d67d341c_28 : Branch := ⟨.dd, "县级市、区住房城乡建设部门接到危险房屋安全鉴定报告后", "", "及时向房屋安全责任人发出危险房屋治理通知书", "会同房屋所在地的镇人民政府、街道办事处、开发区（园区）管理机构督促指导房屋安全责任人及时治理危险房屋"⟩
theorem rule_f073d67d341c_28 (e) :
    evaluate check_f073d67d341c_28 e = .opposed ↔ Violated check_f073d67d341c_28 e :=
  conflict_iff _ _
example : tests check_f073d67d341c_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第四十条（节选）　住房城乡建设部门以及镇人民政府、街道办事处、开发区（园区）管理机构在房屋安全日常管理中发现违法建设的，应当依法处理；
分句条件义务
-/
def check_f073d67d341c_40 : Branch := ⟨.d, "住房城乡建设部门以及镇人民政府、街道办事处、开发区（园区）管理机构在房屋安全日常管理中发现违法建设的", "", "依法处理", ""⟩
theorem rule_f073d67d341c_40 (e) :
    evaluate check_f073d67d341c_40 e = .opposed ↔ Violated check_f073d67d341c_40 e :=
  conflict_iff _ _
example : tests check_f073d67d341c_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十三条（节选）　建设项目完工后，建设单位应当按照有关规定组织排水设施验收；
分句条件义务
-/
def check_949201351e5f_13 : Branch := ⟨.d, "建设项目完工后", "建设单位", "按照有关规定组织排水设施验收", ""⟩
theorem rule_949201351e5f_13 (e) :
    evaluate check_949201351e5f_13 e = .opposed ↔ Violated check_949201351e5f_13 e :=
  conflict_iff _ _
example : tests check_949201351e5f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十四条（节选）　排水许可内容变更的，应当重新办理排水许可证。
分句条件义务
-/
def check_949201351e5f_24 : Branch := ⟨.d, "排水许可内容变更的", "", "重新办理排水许可证", ""⟩
theorem rule_949201351e5f_24 (e) :
    evaluate check_949201351e5f_24 e = .opposed ↔ Violated check_949201351e5f_24 e :=
  conflict_iff _ _
example : tests check_949201351e5f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十七条（节选）　因施工不当损坏排水设施的，建设、施工单位应当协助排水设施运行维护单位进行抢修，并承担相应费用。
条件下的两项义务
-/
def check_949201351e5f_37 : Branch := ⟨.dd, "因施工不当损坏排水设施的", "建设、施工单位", "协助排水设施运行维护单位进行抢修", "承担相应费用"⟩
theorem rule_949201351e5f_37 (e) :
    evaluate check_949201351e5f_37 e = .opposed ↔ Violated check_949201351e5f_37 e :=
  conflict_iff _ _
example : tests check_949201351e5f_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第二十七条（节选）　被督导单位及其工作人员在教育督导工作中拒绝或者阻挠督导、弄虚作假、整改不力、打击报复的，教育督导主管部门应当通报批评并责令其改正；
分句条件义务
-/
def check_a851c0dc8868_27 : Branch := ⟨.d, "被督导单位及其工作人员在教育督导工作中拒绝或者阻挠督导、弄虚作假、整改不力、打击报复的", "教育督导主管部门", "通报批评并责令其改正", ""⟩
theorem rule_a851c0dc8868_27 (e) :
    evaluate check_a851c0dc8868_27 e = .opposed ↔ Violated check_a851c0dc8868_27 e :=
  conflict_iff _ _
example : tests check_a851c0dc8868_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第十五条（节选）　需要超出授权范围处理的，应当重新取得授权方的同意。
分句条件义务
-/
def check_e2b87a45285a_15 : Branch := ⟨.d, "需要超出授权范围处理的", "", "重新取得授权方的同意", ""⟩
theorem rule_e2b87a45285a_15 (e) :
    evaluate check_e2b87a45285a_15 e = .opposed ↔ Violated check_e2b87a45285a_15 e :=
  conflict_iff _ _
example : tests check_e2b87a45285a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十一条（节选）　属于其他部门处理的，旅游主管部门应当及时移交有关部门并告知投诉者。
分句条件义务
-/
def check_f83dc4fde213_41 : Branch := ⟨.d, "属于其他部门处理的", "旅游主管部门", "及时移交有关部门并告知投诉者", ""⟩
theorem rule_f83dc4fde213_41 (e) :
    evaluate check_f83dc4fde213_41 e = .opposed ↔ Violated check_f83dc4fde213_41 e :=
  conflict_iff _ _
example : tests check_f83dc4fde213_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十一条（节选）　旅行社设立分社的，应当依法办理设立登记，并按照规定投保旅行社责任险。
条件下的两项义务
-/
def check_59f5b49100cd_11 : Branch := ⟨.dd, "旅行社设立分社的", "", "依法办理设立登记", "按照规定投保旅行社责任险"⟩
theorem rule_59f5b49100cd_11 (e) :
    evaluate check_59f5b49100cd_11 e = .opposed ↔ Violated check_59f5b49100cd_11 e :=
  conflict_iff _ _
example : tests check_59f5b49100cd_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十二条（节选）　订立电子合同的，应当优先使用全国旅游监管服务平台系统提供的电子合同。
分句条件义务
-/
def check_59f5b49100cd_12 : Branch := ⟨.d, "订立电子合同的", "", "优先使用全国旅游监管服务平台系统提供的电子合同", ""⟩
theorem rule_59f5b49100cd_12 (e) :
    evaluate check_59f5b49100cd_12 e = .opposed ↔ Violated check_59f5b49100cd_12 e :=
  conflict_iff _ _
example : tests check_59f5b49100cd_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十四条（节选）　旅行社临时聘用导游为旅游者提供服务的，应当全额向导游支付包价旅游合同中载明的导游服务费用；
分句条件义务
-/
def check_59f5b49100cd_14 : Branch := ⟨.d, "旅行社临时聘用导游为旅游者提供服务的", "", "全额向导游支付包价旅游合同中载明的导游服务费用", ""⟩
theorem rule_59f5b49100cd_14 (e) :
    evaluate check_59f5b49100cd_14 e = .opposed ↔ Violated check_59f5b49100cd_14 e :=
  conflict_iff _ _
example : tests check_59f5b49100cd_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十九条（节选）　乡村旅游经营者应当尊重当地居民的风俗习惯，不得破坏生态环境、自然风貌、古建筑和历史文化遗迹。
义务与禁止
-/
def check_59f5b49100cd_19 : Branch := ⟨.db, "", "乡村旅游经营者", "尊重当地居民的风俗习惯", "破坏生态环境、自然风貌、古建筑和历史文化遗迹"⟩
theorem rule_59f5b49100cd_19 (e) :
    evaluate check_59f5b49100cd_19 e = .opposed ↔ Violated check_59f5b49100cd_19 e :=
  conflict_iff _ _
example : tests check_59f5b49100cd_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十五条（节选）　未获得质量等级的，不得使用等级标志进行宣传和经营。
分句条件禁止
-/
def check_59f5b49100cd_35 : Branch := ⟨.b, "未获得质量等级的", "", "使用等级标志进行宣传和经营", ""⟩
theorem rule_59f5b49100cd_35 (e) :
    evaluate check_59f5b49100cd_35 e = .opposed ↔ Violated check_59f5b49100cd_35 e :=
  conflict_iff _ _
example : tests check_59f5b49100cd_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十三条（节选）　中介机构从事档案业务的，应当自成立之日起两个月内向当地档案行政管理部门备案，并接受档案行政管理部门的监督和指导。
条件下的两项义务
-/
def check_494774c1e335_13 : Branch := ⟨.dd, "中介机构从事档案业务的", "", "自成立之日起两个月内向当地档案行政管理部门备案", "接受档案行政管理部门的监督和指导"⟩
theorem rule_494774c1e335_13 (e) :
    evaluate check_494774c1e335_13 e = .opposed ↔ Violated check_494774c1e335_13 e :=
  conflict_iff _ _
example : tests check_494774c1e335_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十条（节选）　利用未开放档案的，应当按照规定办理相关手续。
分句条件义务
-/
def check_494774c1e335_30 : Branch := ⟨.d, "利用未开放档案的", "", "按照规定办理相关手续", ""⟩
theorem rule_494774c1e335_30 (e) :
    evaluate check_494774c1e335_30 e = .opposed ↔ Violated check_494774c1e335_30 e :=
  conflict_iff _ _
example : tests check_494774c1e335_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第三十一条（节选）　安置残疾人就业未达到规定比例的，应当缴纳残疾人就业保障金；
分句条件义务
-/
def check_cd04728146cd_31 : Branch := ⟨.d, "安置残疾人就业未达到规定比例的", "", "缴纳残疾人就业保障金", ""⟩
theorem rule_cd04728146cd_31 (e) :
    evaluate check_cd04728146cd_31 e = .opposed ↔ Violated check_cd04728146cd_31 e :=
  conflict_iff _ _
example : tests check_cd04728146cd_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十条（节选）　属于危险废物的，应当委托有资质的单位处置。
分句条件义务
-/
def check_163d6b0a7b41_30 : Branch := ⟨.d, "属于危险废物的", "", "委托有资质的单位处置", ""⟩
theorem rule_163d6b0a7b41_30 (e) :
    evaluate check_163d6b0a7b41_30 e = .opposed ↔ Violated check_163d6b0a7b41_30 e :=
  conflict_iff _ _
example : tests check_163d6b0a7b41_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十三条（节选）　市、县级市、区人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_163d6b0a7b41_53 : Branch := ⟨.dd, "市、县级市、区人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时", "", "报告限期达标规划执行情况", "向社会公开"⟩
theorem rule_163d6b0a7b41_53 (e) :
    evaluate check_163d6b0a7b41_53 e = .opposed ↔ Violated check_163d6b0a7b41_53 e :=
  conflict_iff _ _
example : tests check_163d6b0a7b41_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第十一条（节选）　有关部门编制或者修改各类规划涉及河道的，应当按照规划审批权限，事先征求同级水行政主管部门的意见。
分句条件义务
-/
def check_5aba2b9d4b26_11 : Branch := ⟨.d, "有关部门编制或者修改各类规划涉及河道的", "", "按照规划审批权限，事先征求同级水行政主管部门的意见", ""⟩
theorem rule_5aba2b9d4b26_11 (e) :
    evaluate check_5aba2b9d4b26_11 e = .opposed ↔ Violated check_5aba2b9d4b26_11 e :=
  conflict_iff _ _
example : tests check_5aba2b9d4b26_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第十六条（节选）　河道治理涉及渔业水域的，应当兼顾渔业发展的需要，并事先征求农业农村部门的意见。
条件下的两项义务
-/
def check_5aba2b9d4b26_16 : Branch := ⟨.dd, "河道治理涉及渔业水域的", "", "兼顾渔业发展的需要", "事先征求农业农村部门的意见"⟩
theorem rule_5aba2b9d4b26_16 (e) :
    evaluate check_5aba2b9d4b26_16 e = .opposed ↔ Violated check_5aba2b9d4b26_16 e :=
  conflict_iff _ _
example : tests check_5aba2b9d4b26_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十八条（节选）　河道管理范围内的工程设施施工时，建设单位或者个人应当在开工前将施工方案报水行政主管部门备案，并严格按照施工方案进行施工。
条件下的两项义务
-/
def check_5aba2b9d4b26_38 : Branch := ⟨.dd, "河道管理范围内的工程设施施工时", "建设单位或者个人", "在开工前将施工方案报水行政主管部门备案", "严格按照施工方案进行施工"⟩
theorem rule_5aba2b9d4b26_38 (e) :
    evaluate check_5aba2b9d4b26_38 e = .opposed ↔ Violated check_5aba2b9d4b26_38 e :=
  conflict_iff _ _
example : tests check_5aba2b9d4b26_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十条（节选）　市、县级市自然资源规划部门组织编制控制性详细规划时，应当根据海绵城市专项规划，落实年径流总量控制率等海绵城市建设管控指标。
分句条件义务
-/
def check_7af869af640b_10 : Branch := ⟨.d, "市、县级市自然资源规划部门组织编制控制性详细规划时", "", "根据海绵城市专项规划，落实年径流总量控制率等海绵城市建设管控指标", ""⟩
theorem rule_7af869af640b_10 (e) :
    evaluate check_7af869af640b_10 e = .opposed ↔ Violated check_7af869af640b_10 e :=
  conflict_iff _ _
example : tests check_7af869af640b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十七条（节选）　自然资源规划部门审查建设项目规划设计方案时，应当征求有关部门的意见，并在审查意见中载明建设项目需在下一步设计中落实海绵城市建设的要求。
条件下的两项义务
-/
def check_7af869af640b_17 : Branch := ⟨.dd, "自然资源规划部门审查建设项目规划设计方案时", "", "征求有关部门的意见", "在审查意见中载明建设项目需在下一步设计中落实海绵城市建设的要求"⟩
theorem rule_7af869af640b_17 (e) :
    evaluate check_7af869af640b_17 e = .opposed ↔ Violated check_7af869af640b_17 e :=
  conflict_iff _ _
example : tests check_7af869af640b_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十一条（节选）　建设单位不得在海绵城市建设过程中违反相关强制性标准降低工程质量，不得擅自变更经施工图审查机构或者专家评审委员会审查通过的海绵城市设施设计内容进行施工。
两项禁止
-/
def check_7af869af640b_21 : Branch := ⟨.bb, "", "建设单位", "在海绵城市建设过程中违反相关强制性标准降低工程质量", "擅自变更经施工图审查机构或者专家评审委员会审查通过的海绵城市设施设计内容进行施工"⟩
theorem rule_7af869af640b_21 (e) :
    evaluate check_7af869af640b_21 e = .opposed ↔ Violated check_7af869af640b_21 e :=
  conflict_iff _ _
example : tests check_7af869af640b_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十一条（节选）　高层建筑所有人或者使用人对建筑物依法进行局部改造或者内部装修前，应当事先告知物业服务人；
分句条件义务
-/
def check_93335003cc38_21 : Branch := ⟨.d, "高层建筑所有人或者使用人对建筑物依法进行局部改造或者内部装修前", "", "事先告知物业服务人", ""⟩
theorem rule_93335003cc38_21 (e) :
    evaluate check_93335003cc38_21 e = .opposed ↔ Violated check_93335003cc38_21 e :=
  conflict_iff _ _
example : tests check_93335003cc38_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十五条（节选）　任何单位和个人不得损坏、挪用或者擅自拆除、停用消防设施，不得埋压、圈占、遮挡消火栓。
两项禁止
-/
def check_93335003cc38_25 : Branch := ⟨.bb, "", "任何单位和个人", "损坏、挪用或者擅自拆除、停用消防设施", "埋压、圈占、遮挡消火栓"⟩
theorem rule_93335003cc38_25 (e) :
    evaluate check_93335003cc38_25 e = .opposed ↔ Violated check_93335003cc38_25 e :=
  conflict_iff _ _
example : tests check_93335003cc38_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十八条（节选）　发现安全隐患的，应当及时整改和消除。
分句条件义务
-/
def check_4034f05c8b82_38 : Branch := ⟨.d, "发现安全隐患的", "", "及时整改和消除", ""⟩
theorem rule_4034f05c8b82_38 (e) :
    evaluate check_4034f05c8b82_38 e = .opposed ↔ Violated check_4034f05c8b82_38 e :=
  conflict_iff _ _
example : tests check_4034f05c8b82_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第九条（节选）　涉及事项需要业主书面投票表决的，应当征得业主本人对表决意见的签字确认。
分句条件义务
-/
def check_0ff0fc08b1af_9 : Branch := ⟨.d, "涉及事项需要业主书面投票表决的", "", "征得业主本人对表决意见的签字确认", ""⟩
theorem rule_0ff0fc08b1af_9 (e) :
    evaluate check_0ff0fc08b1af_9 e = .opposed ↔ Violated check_0ff0fc08b1af_9 e :=
  conflict_iff _ _
example : tests check_0ff0fc08b1af_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第二十九条（节选）　新建用于销售的物业管理区域内物业均为非住宅的，建设单位应当按照地上总建筑面积千分之三的比例配置，最高不超过五百平方米。
分句条件义务
-/
def check_0ff0fc08b1af_29 : Branch := ⟨.d, "新建用于销售的物业管理区域内物业均为非住宅的", "建设单位", "按照地上总建筑面积千分之三的比例配置，最高不超过五百平方米", ""⟩
theorem rule_0ff0fc08b1af_29 (e) :
    evaluate check_0ff0fc08b1af_29 e = .opposed ↔ Violated check_0ff0fc08b1af_29 e :=
  conflict_iff _ _
example : tests check_0ff0fc08b1af_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十八条（节选）　前期物业服务结束时，物业服务企业应当对公共收益收支情况进行审计，并将审计结果在物业管理区域内显著位置公示。
条件下的两项义务
-/
def check_0ff0fc08b1af_38 : Branch := ⟨.dd, "前期物业服务结束时", "物业服务企业", "对公共收益收支情况进行审计", "将审计结果在物业管理区域内显著位置公示"⟩
theorem rule_0ff0fc08b1af_38 (e) :
    evaluate check_0ff0fc08b1af_38 e = .opposed ↔ Violated check_0ff0fc08b1af_38 e :=
  conflict_iff _ _
example : tests check_0ff0fc08b1af_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十八条（节选）　存在安全隐患的，应当及时维修、改造和更新。
分句条件义务
-/
def check_0ff0fc08b1af_58 : Branch := ⟨.d, "存在安全隐患的", "", "及时维修、改造和更新", ""⟩
theorem rule_0ff0fc08b1af_58 (e) :
    evaluate check_0ff0fc08b1af_58 e = .opposed ↔ Violated check_0ff0fc08b1af_58 e :=
  conflict_iff _ _
example : tests check_0ff0fc08b1af_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第十八条（节选）　获得生态补偿的组织应当按照规定使用生态补偿资金，不得长期闲置。
义务与禁止
-/
def check_1699a8a9a1bc_18 : Branch := ⟨.db, "", "获得生态补偿的组织", "按照规定使用生态补偿资金", "长期闲置"⟩
theorem rule_1699a8a9a1bc_18 (e) :
    evaluate check_1699a8a9a1bc_18 e = .opposed ↔ Violated check_1699a8a9a1bc_18 e :=
  conflict_iff _ _
example : tests check_1699a8a9a1bc_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十三条（节选）　获得生态补偿的组织未依法或者按照约定履行生态保护责任的，市、县级市、区自然资源、农业农村、生态环境等部门应当责令其限期改正；
分句条件义务
-/
def check_1699a8a9a1bc_23 : Branch := ⟨.d, "获得生态补偿的组织未依法或者按照约定履行生态保护责任的", "市、县级市、区自然资源、农业农村、生态环境等部门", "责令其限期改正", ""⟩
theorem rule_1699a8a9a1bc_23 (e) :
    evaluate check_1699a8a9a1bc_23 e = .opposed ↔ Violated check_1699a8a9a1bc_23 e :=
  conflict_iff _ _
example : tests check_1699a8a9a1bc_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十四条（节选）　生态环境影响评价文件报批前，建设单位应当征求社会公众意见，并公示生态环境影响评价结论。
条件下的两项义务
-/
def check_9e42d22ba14c_14 : Branch := ⟨.dd, "生态环境影响评价文件报批前", "建设单位", "征求社会公众意见", "公示生态环境影响评价结论"⟩
theorem rule_9e42d22ba14c_14 (e) :
    evaluate check_9e42d22ba14c_14 e = .opposed ↔ Violated check_9e42d22ba14c_14 e :=
  conflict_iff _ _
example : tests check_9e42d22ba14c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十五条（节选）　任何单位和个人不得擅自占用生活垃圾分类专项规划确定的转运、处理设施、场所的建设用地，也不得改变其用途。
两项禁止
-/
def check_9e42d22ba14c_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用生活垃圾分类专项规划确定的转运、处理设施、场所的建设用地", "改变其用途"⟩
theorem rule_9e42d22ba14c_15 (e) :
    evaluate check_9e42d22ba14c_15 e = .opposed ↔ Violated check_9e42d22ba14c_15 e :=
  conflict_iff _ _
example : tests check_9e42d22ba14c_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十四条（节选）　未建设的，应当委托集中处理。
分句条件义务
-/
def check_9e42d22ba14c_34 : Branch := ⟨.d, "未建设的", "", "委托集中处理", ""⟩
theorem rule_9e42d22ba14c_34 (e) :
    evaluate check_9e42d22ba14c_34 e = .opposed ↔ Violated check_9e42d22ba14c_34 e :=
  conflict_iff _ _
example : tests check_9e42d22ba14c_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十三条（节选）　事故隐患消除前，应当停用电梯。
分句条件义务
-/
def check_899c1a097606_23 : Branch := ⟨.d, "事故隐患消除前", "", "停用电梯", ""⟩
theorem rule_899c1a097606_23 (e) :
    evaluate check_899c1a097606_23 e = .opposed ↔ Violated check_899c1a097606_23 e :=
  conflict_iff _ _
example : tests check_899c1a097606_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十八条（节选）　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当书面告知电梯使用单位；
分句条件义务
-/
def check_899c1a097606_38 : Branch := ⟨.d, "电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的", "", "书面告知电梯使用单位", ""⟩
theorem rule_899c1a097606_38 (e) :
    evaluate check_899c1a097606_38 e = .opposed ↔ Violated check_899c1a097606_38 e :=
  conflict_iff _ _
example : tests check_899c1a097606_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十九条（节选）　发生突发公共卫生事件时，应当按照突发公共卫生事件应急预案处置，并落实党委政府属地责任、主管部门监管责任、企业事业单位主体责任、公民个人自我管理责任。
条件下的两项义务
-/
def check_db966d46a0bc_19 : Branch := ⟨.dd, "发生突发公共卫生事件时", "", "按照突发公共卫生事件应急预案处置", "落实党委政府属地责任、主管部门监管责任、企业事业单位主体责任、公民个人自我管理责任"⟩
theorem rule_db966d46a0bc_19 (e) :
    evaluate check_db966d46a0bc_19 e = .opposed ↔ Violated check_db966d46a0bc_19 e :=
  conflict_iff _ _
example : tests check_db966d46a0bc_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第二十三条（节选）　任何组织和个人不得利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益的活动，不得发布、传播违法有害信息或者谣言。
两项禁止
-/
def check_db966d46a0bc_23 : Branch := ⟨.bb, "", "任何组织和个人", "利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益的活动", "发布、传播违法有害信息或者谣言"⟩
theorem rule_db966d46a0bc_23 (e) :
    evaluate check_db966d46a0bc_23 e = .opposed ↔ Violated check_db966d46a0bc_23 e :=
  conflict_iff _ _
example : tests check_db966d46a0bc_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十二条（节选）　调解不成的，人民法院应当依法受理。
分句条件义务
-/
def check_db966d46a0bc_42 : Branch := ⟨.d, "调解不成的", "人民法院", "依法受理", ""⟩
theorem rule_db966d46a0bc_42 (e) :
    evaluate check_db966d46a0bc_42 e = .opposed ↔ Violated check_db966d46a0bc_42 e :=
  conflict_iff _ _
example : tests check_db966d46a0bc_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十六条（节选）　公安机关在作出责令社区戒毒康复决定前，应当查明社区戒毒康复人员的现居住地，并在决定书中明确执行地。
条件下的两项义务
-/
def check_53e35a4c877b_16 : Branch := ⟨.dd, "公安机关在作出责令社区戒毒康复决定前", "", "查明社区戒毒康复人员的现居住地", "在决定书中明确执行地"⟩
theorem rule_53e35a4c877b_16 (e) :
    evaluate check_53e35a4c877b_16 e = .opposed ↔ Violated check_53e35a4c877b_16 e :=
  conflict_iff _ _
example : tests check_53e35a4c877b_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第十条（节选）　对不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_9ef4363a3ad0_10 : Branch := ⟨.d, "对不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_9ef4363a3ad0_10 (e) :
    evaluate check_9ef4363a3ad0_10 e = .opposed ↔ Violated check_9ef4363a3ad0_10 e :=
  conflict_iff _ _
example : tests check_9ef4363a3ad0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十三条（节选）　蠡湖景区范围内搭建的临时建（构）筑物及其设施在批准期限届满后，建设单位或者施工单位应当及时拆除，并恢复原貌。
条件下的两项义务
-/
def check_1c39d13e45bf_13 : Branch := ⟨.dd, "蠡湖景区范围内搭建的临时建（构）筑物及其设施在批准期限届满后", "建设单位或者施工单位", "及时拆除", "恢复原貌"⟩
theorem rule_1c39d13e45bf_13 (e) :
    evaluate check_1c39d13e45bf_13 e = .opposed ↔ Violated check_1c39d13e45bf_13 e :=
  conflict_iff _ _
example : tests check_1c39d13e45bf_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
