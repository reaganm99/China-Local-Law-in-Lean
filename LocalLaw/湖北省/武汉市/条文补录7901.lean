import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十一条（节选）　学生人身损害事故的赔偿，学校、学生的监护人可以按照下列方式处理：（一）自行协商；（二）向学校所在地的人民调解委员会申请调解；（三）向学校主管部门或者有关部门申请调解；（四）依法向人民法院提起诉讼。
逐项可选行为核对
-/
def check_7833e3d77cd0_41 : Rule :=
  ⟨"学生人身损害事故的赔偿，学校、学生的监护人可以按照下列方式处理：", .option, "自行协商", "向学校所在地的人民调解委员会申请调解", ["向学校主管部门或者有关部门申请调解",
   "依法向人民法院提起诉讼"]⟩
theorem rule_7833e3d77cd0_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7833e3d77cd0_41 s xs = hit check_7833e3d77cd0_41.mode ↔
      s = .yes ∧ xs.length = count check_7833e3d77cd0_41 ∧ witness check_7833e3d77cd0_41.mode ∈ xs :=
  hit_iff check_7833e3d77cd0_41 s xs
example : tests check_7833e3d77cd0_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十一条（节选）　本市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_e5f148387d01_51 : Rule :=
  ⟨"本市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_e5f148387d01_51 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e5f148387d01_51 s xs = hit check_e5f148387d01_51.mode ↔
      s = .yes ∧ xs.length = count check_e5f148387d01_51 ∧ witness check_e5f148387d01_51.mode ∈ xs :=
  hit_iff check_e5f148387d01_51 s xs
example : tests check_e5f148387d01_51 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第三十一条（节选）　巡游车经营企业应当依法完善法人治理结构，建立产权明晰、权责明确的营运管理机制，承担安全营运、规范服务和维护稳定的主体责任，并遵守下列规定：（一）全额出资购买营运车辆，不得以预收承包费、高额保证金等方式变相转嫁投资风险；（二）合理确定营运收入分配标准并向驾驶员公示；（三）制定交接班管理制度，合理安排驾驶员交接班时间；（四）保持计价器设备完好，按照规定申请检定；（五）督促驾驶员在批准的区域内营运，并执行价格主管部门确定的运价标准；（六）保证营运车辆安全技术性能良好、整洁卫生，不得在车辆上安装语音开放式通讯设备，不得违反规定投放或者张贴广告；（七）在车辆规定位置放置与从业资格证、车辆号牌相符的服务监督卡，不得将营运车辆交给未经从业资格注册、无服务监督卡的人员营运；（八）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_4def67cc9945_31 : Rule :=
  ⟨"巡游车经营企业应当依法完善法人治理结构，建立产权明晰、权责明确的营运管理机制，承担安全营运、规范服务和维护稳定的主体责任，并遵守下列规定：", .joint, "全额出资购买营运车辆，不得以预收承包费、高额保证金等方式变相转嫁投资风险", "合理确定营运收入分配标准并向驾驶员公示", ["制定交接班管理制度，合理安排驾驶员交接班时间",
   "保持计价器设备完好，按照规定申请检定",
   "督促驾驶员在批准的区域内营运，并执行价格主管部门确定的运价标准",
   "保证营运车辆安全技术性能良好、整洁卫生，不得在车辆上安装语音开放式通讯设备，不得违反规定投放或者张贴广告",
   "在车辆规定位置放置与从业资格证、车辆号牌相符的服务监督卡，不得将营运车辆交给未经从业资格注册、无服务监督卡的人员营运",
   "法律、法规规定的其他要求"]⟩
theorem rule_4def67cc9945_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4def67cc9945_31 s xs = hit check_4def67cc9945_31.mode ↔
      s = .yes ∧ xs.length = count check_4def67cc9945_31 ∧ witness check_4def67cc9945_31.mode ∈ xs :=
  hit_iff check_4def67cc9945_31 s xs
example : tests check_4def67cc9945_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十条（节选）　新型研发机构享有下列权利：（一）自主确定科学技术研究开发、科技成果转化方向和项目；（二）按照有关规定自主管理和使用其拥有的专项经费等财政性资金；（三）在机构设置、运行管理、人员聘用等方面采取灵活的体制机制；（四）接受社会捐赠、资助；（五）在承担科学技术计划项目、享受相关政策等方面，享有与利用财政性资金设立的科研机构同等权利；（六）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_0a33ebb02b22_20 : Rule :=
  ⟨"新型研发机构享有下列权利：", .right, "自主确定科学技术研究开发、科技成果转化方向和项目", "按照有关规定自主管理和使用其拥有的专项经费等财政性资金", ["在机构设置、运行管理、人员聘用等方面采取灵活的体制机制",
   "接受社会捐赠、资助",
   "在承担科学技术计划项目、享受相关政策等方面，享有与利用财政性资金设立的科研机构同等权利",
   "法律、法规规定的其他权利"]⟩
theorem rule_0a33ebb02b22_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0a33ebb02b22_20 s xs = hit check_0a33ebb02b22_20.mode ↔
      s = .yes ∧ xs.length = count check_0a33ebb02b22_20 ∧ witness check_0a33ebb02b22_20.mode ∈ xs :=
  hit_iff check_0a33ebb02b22_20 s xs
example : tests check_0a33ebb02b22_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十六条（节选）　审计机关对政府投资项目实施审计，可以依法行使下列职权：（一）检查被审计单位财务会计、业务和管理等资料以及相关的电子数据、计算机信息系统等；（二）向有关单位和个人调查与政府投资项目审计有关的事项；（三）向金融机构查询被审计单位的账户和被审计单位以个人名义在金融机构的各项存款，并取得有关证明材料；（四）在有关证据可能灭失或者以后难以取得的情况下，采取先行登记保存或者暂时封存的措施；（五）发现被审计单位正在进行违反国家规定的财务收支行为且制止无效时，通知财政部门或者有关主管部门暂停拨付直接相关的款项，责令被审计单位暂停使用已拨付的款项；（六）法律、法规赋予的其他职权。
逐项可选行为核对
-/
def check_d6ecd238b10b_16 : Rule :=
  ⟨"审计机关对政府投资项目实施审计，可以依法行使下列职权：", .option, "检查被审计单位财务会计、业务和管理等资料以及相关的电子数据、计算机信息系统等", "向有关单位和个人调查与政府投资项目审计有关的事项", ["向金融机构查询被审计单位的账户和被审计单位以个人名义在金融机构的各项存款，并取得有关证明材料",
   "在有关证据可能灭失或者以后难以取得的情况下，采取先行登记保存或者暂时封存的措施",
   "发现被审计单位正在进行违反国家规定的财务收支行为且制止无效时，通知财政部门或者有关主管部门暂停拨付直接相关的款项，责令被审计单位暂停使用已拨付的款项",
   "法律、法规赋予的其他职权"]⟩
theorem rule_d6ecd238b10b_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d6ecd238b10b_16 s xs = hit check_d6ecd238b10b_16.mode ↔
      s = .yes ∧ xs.length = count check_d6ecd238b10b_16 ∧ witness check_d6ecd238b10b_16.mode ∈ xs :=
  hit_iff check_d6ecd238b10b_16 s xs
example : tests check_d6ecd238b10b_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十二条（节选）　市财政部门应当在市人大常委会举行会议的三十日前，向财政经济委员会、预算工作委员会提交上一年市本级决算草案，并提供下列材料：（一）市本级决算草案的说明；（二）市级各部门决算草案；（三）重点支出和重大项目绩效目标、绩效评价结果；（四）其他与决算相关的重要资料。
逐项履行和适用性核对
-/
def check_335eeeeaddca_32 : Rule :=
  ⟨"市财政部门应当在市人大常委会举行会议的三十日前，向财政经济委员会、预算工作委员会提交上一年市本级决算草案，并提供下列材料：", .joint, "市本级决算草案的说明", "市级各部门决算草案", ["重点支出和重大项目绩效目标、绩效评价结果",
   "其他与决算相关的重要资料"]⟩
theorem rule_335eeeeaddca_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_335eeeeaddca_32 s xs = hit check_335eeeeaddca_32.mode ↔
      s = .yes ∧ xs.length = count check_335eeeeaddca_32 ∧ witness check_335eeeeaddca_32.mode ∈ xs :=
  hit_iff check_335eeeeaddca_32 s xs
example : tests check_335eeeeaddca_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十三条（节选）　台湾同胞投资者和台湾同胞投资企业的合法权益受到侵害或者发生纠纷时，可以通过下列途径解决：（一）协商或者调解；（二）向台湾事务办事机构或者有关部门投诉；（三）申请行政复议；（四）提交仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_22888001b60e_33 : Rule :=
  ⟨"台湾同胞投资者和台湾同胞投资企业的合法权益受到侵害或者发生纠纷时，可以通过下列途径解决：", .option, "协商或者调解", "向台湾事务办事机构或者有关部门投诉", ["申请行政复议",
   "提交仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_22888001b60e_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_22888001b60e_33 s xs = hit check_22888001b60e_33.mode ↔
      s = .yes ∧ xs.length = count check_22888001b60e_33 ∧ witness check_22888001b60e_33.mode ∈ xs :=
  hit_iff check_22888001b60e_33 s xs
example : tests check_22888001b60e_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
