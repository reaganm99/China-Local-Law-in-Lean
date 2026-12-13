import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十一条（节选）　全省国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_d63fdf5fb53d_41 : Rule :=
  ⟨"全省国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_d63fdf5fb53d_41 (e : Evidence) :
    applyRule check_d63fdf5fb53d_41 e = result check_d63fdf5fb53d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d63fdf5fb53d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d63fdf5fb53d_41.response = .yes :=
  triggered_iff check_d63fdf5fb53d_41 e
example : tests check_d63fdf5fb53d_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十四条（节选）　公证协会在查处公证机构和公证员违反职业规范和执业纪律行为的过程中，发现有依据公证法的规定应当给予行政处罚情形的，应当提交有管辖权的司法行政部门处理。
按条内指引核对完整前件与应办分支
-/
def check_250f28f7f8c9_44 : Rule :=
  ⟨"公证协会在查处公证机构和公证员违反职业规范和执业纪律行为的过程中，发现有依据公证法的规定应当给予行政处罚情形的", "应当提交有管辖权的司法行政部门处理", .duty⟩
theorem rule_250f28f7f8c9_44 (e : Evidence) :
    applyRule check_250f28f7f8c9_44 e = result check_250f28f7f8c9_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_250f28f7f8c9_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_250f28f7f8c9_44.response = .yes :=
  triggered_iff check_250f28f7f8c9_44 e
example : tests check_250f28f7f8c9_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十六条（节选）　应当审定的品种未经审定的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_77ac511e913e_26 : Rule :=
  ⟨"应当审定的品种未经审定的", "不得发布广告、推广、销售", .ban⟩
theorem rule_77ac511e913e_26 (e : Evidence) :
    applyRule check_77ac511e913e_26 e = result check_77ac511e913e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77ac511e913e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77ac511e913e_26.response = .yes :=
  triggered_iff check_77ac511e913e_26 e
example : tests check_77ac511e913e_26 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十四条（节选）　种子生产经营企业在种子生产经营许可证载明的有效区域设立分支机构的，专门经营不再分装的包装种子的，或者受具有种子生产经营许可证的企业书面委托代销其种子的，应当有固定的经营场所，有与经营规模相适应的种子贮藏、保管设施和种子专业技术人员。
按条内指引核对完整前件与应办分支
-/
def check_77ac511e913e_34 : Rule :=
  ⟨"种子生产经营企业在种子生产经营许可证载明的有效区域设立分支机构的，专门经营不再分装的包装种子的，或者受具有种子生产经营许可证的企业书面委托代销其种子的", "应当有固定的经营场所，有与经营规模相适应的种子贮藏、保管设施和种子专业技术人员", .duty⟩
theorem rule_77ac511e913e_34 (e : Evidence) :
    applyRule check_77ac511e913e_34 e = result check_77ac511e913e_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77ac511e913e_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77ac511e913e_34.response = .yes :=
  triggered_iff check_77ac511e913e_34 e
example : tests check_77ac511e913e_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十条（节选）　发包方违反本条例规定，有下列行为之一的，由乡级人民政府或者县级以上人民政府农业等行政主管部门责令改正。
按条内指引核对完整前件与指定办理分支
-/
def check_a225ee1f527c_40 : Rule :=
  ⟨"发包方违反本条例规定，有下列行为之一的", "由乡级人民政府或者县级以上人民政府农业等行政主管部门责令改正", .assignment⟩
theorem rule_a225ee1f527c_40 (e : Evidence) :
    applyRule check_a225ee1f527c_40 e = result check_a225ee1f527c_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a225ee1f527c_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a225ee1f527c_40.response = .yes :=
  triggered_iff check_a225ee1f527c_40 e
example : tests check_a225ee1f527c_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十三条（节选）　《中华人民共和国农村土地承包法》实施前，承包方全户农转非、全户户籍迁出的，发包方已收回承包地的，不再退回。
按条内指引核对完整前件与排除分支
-/
def check_a225ee1f527c_43 : Rule :=
  ⟨"《中华人民共和国农村土地承包法》实施前，承包方全户农转非、全户户籍迁出的，发包方已收回承包地的", "不再退回", .exclusion⟩
theorem rule_a225ee1f527c_43 (e : Evidence) :
    applyRule check_a225ee1f527c_43 e = result check_a225ee1f527c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a225ee1f527c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a225ee1f527c_43.response = .yes :=
  triggered_iff check_a225ee1f527c_43 e
example : tests check_a225ee1f527c_43 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十条（节选）　发包方有下列行为之一的，应当向承包方支付违约金和赔偿费；
按条内指引核对完整前件与应办分支
-/
def check_4d9ebb1a4ac5_40 : Rule :=
  ⟨"发包方有下列行为之一的", "应当向承包方支付违约金和赔偿费", .duty⟩
theorem rule_4d9ebb1a4ac5_40 (e : Evidence) :
    applyRule check_4d9ebb1a4ac5_40 e = result check_4d9ebb1a4ac5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d9ebb1a4ac5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d9ebb1a4ac5_40.response = .yes :=
  triggered_iff check_4d9ebb1a4ac5_40 e
example : tests check_4d9ebb1a4ac5_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二十九条（节选）　终止或者解除劳动合同，法律规定应当对劳动者予以经济补偿的，用人单位应当依法给予补偿。
按条内指引核对完整前件与应办分支
-/
def check_3d8c3a79e706_29 : Rule :=
  ⟨"终止或者解除劳动合同，法律规定应当对劳动者予以经济补偿的", "用人单位应当依法给予补偿", .duty⟩
theorem rule_3d8c3a79e706_29 (e : Evidence) :
    applyRule check_3d8c3a79e706_29 e = result check_3d8c3a79e706_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d8c3a79e706_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d8c3a79e706_29.response = .yes :=
  triggered_iff check_3d8c3a79e706_29 e
example : tests check_3d8c3a79e706_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十四条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_b609e7393bec_54 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_b609e7393bec_54 (e : Evidence) :
    applyRule check_b609e7393bec_54 e = result check_b609e7393bec_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b609e7393bec_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b609e7393bec_54.response = .yes :=
  triggered_iff check_b609e7393bec_54 e
example : tests check_b609e7393bec_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十三条（节选）　用户改正了本条例第二十条所列的供电企业可以中断供电的行为时，供电企业应当立即采取恢复供电的措施。
按条内指引核对完整前件与应办分支
-/
def check_43d2f3050348_23 : Rule :=
  ⟨"用户改正了本条例第二十条所列的供电企业可以中断供电的行为时", "供电企业应当立即采取恢复供电的措施", .duty⟩
theorem rule_43d2f3050348_23 (e : Evidence) :
    applyRule check_43d2f3050348_23 e = result check_43d2f3050348_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43d2f3050348_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43d2f3050348_23.response = .yes :=
  triggered_iff check_43d2f3050348_23 e
example : tests check_43d2f3050348_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十七条（节选）　热生产企业、热经营企业应当按照供用热合同保证供热，供热设施发生故障时，应当积极进行抢修，及时通知用户，并依据供用热合同对热经营企业或者用户予以赔偿。
按条内指引核对完整前件与应办分支
-/
def check_1e8b5130c80e_17 : Rule :=
  ⟨"热生产企业、热经营企业应当按照供用热合同保证供热，供热设施发生故障时", "应当积极进行抢修，及时通知用户，并依据供用热合同对热经营企业或者用户予以赔偿", .duty⟩
theorem rule_1e8b5130c80e_17 (e : Evidence) :
    applyRule check_1e8b5130c80e_17 e = result check_1e8b5130c80e_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e8b5130c80e_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e8b5130c80e_17.response = .yes :=
  triggered_iff check_1e8b5130c80e_17 e
example : tests check_1e8b5130c80e_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十二条（节选）　机动车在可以掉头的路口、路段掉头时，应当距掉头地点50米外驶入最左侧或者准予左转弯、掉头的车道。
按条内指引核对完整前件与应办分支
-/
def check_cf489207f45e_52 : Rule :=
  ⟨"机动车在可以掉头的路口、路段掉头时", "应当距掉头地点50米外驶入最左侧或者准予左转弯、掉头的车道", .duty⟩
theorem rule_cf489207f45e_52 (e : Evidence) :
    applyRule check_cf489207f45e_52 e = result check_cf489207f45e_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf489207f45e_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf489207f45e_52.response = .yes :=
  triggered_iff check_cf489207f45e_52 e
example : tests check_cf489207f45e_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第九条（节选）　任何单位和个人不得擅自改动广播电视设施,确需改动的，应当事先征得该设施产权人的同意。
按条内指引核对完整前件与应办分支
-/
def check_68763c07e918_9 : Rule :=
  ⟨"任何单位和个人不得擅自改动广播电视设施,确需改动的", "应当事先征得该设施产权人的同意", .duty⟩
theorem rule_68763c07e918_9 (e : Evidence) :
    applyRule check_68763c07e918_9 e = result check_68763c07e918_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68763c07e918_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68763c07e918_9.response = .yes :=
  triggered_iff check_68763c07e918_9 e
example : tests check_68763c07e918_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十八条（节选）　兴建乡（镇）村企业，必须持县级以上人民政府批准的设计任务书或者其他批准文件，向县级人民政府建设行政主管部门申请选址定点，县级人民政府建设行政主管部门审查同意并出具村镇规划选址意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地，经县级以上人民政府批准后，由土地管理部门拨土地。
按条内指引核对完整前件与指定办理分支
-/
def check_19385eb33238_18 : Rule :=
  ⟨"兴建乡（镇）村企业，必须持县级以上人民政府批准的设计任务书或者其他批准文件，向县级人民政府建设行政主管部门申请选址定点，县级人民政府建设行政主管部门审查同意并出具村镇规划选址意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地，经县级以上人民政府批准后", "由土地管理部门拨土地", .assignment⟩
theorem rule_19385eb33238_18 (e : Evidence) :
    applyRule check_19385eb33238_18 e = result check_19385eb33238_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19385eb33238_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19385eb33238_18.response = .yes :=
  triggered_iff check_19385eb33238_18 e
example : tests check_19385eb33238_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十四条（节选）　有下列行为之一的，由保护局出具《限期纠正通知书》责令其纠正违法行为，采取补救措施；
按条内指引核对完整前件与指定办理分支
-/
def check_bed2be018281_34 : Rule :=
  ⟨"有下列行为之一的", "由保护局出具《限期纠正通知书》责令其纠正违法行为，采取补救措施", .assignment⟩
theorem rule_bed2be018281_34 (e : Evidence) :
    applyRule check_bed2be018281_34 e = result check_bed2be018281_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed2be018281_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed2be018281_34.response = .yes :=
  triggered_iff check_bed2be018281_34 e
example : tests check_bed2be018281_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十四条（节选）　占用或者征收非重点林区的林地面积低于前款规定数量的，由省人民政府林业和草原主管部门审核。
按条内指引核对完整前件与指定办理分支
-/
def check_ab302f4a14e9_24 : Rule :=
  ⟨"占用或者征收非重点林区的林地面积低于前款规定数量的", "由省人民政府林业和草原主管部门审核", .assignment⟩
theorem rule_ab302f4a14e9_24 (e : Evidence) :
    applyRule check_ab302f4a14e9_24 e = result check_ab302f4a14e9_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab302f4a14e9_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab302f4a14e9_24.response = .yes :=
  triggered_iff check_ab302f4a14e9_24 e
example : tests check_ab302f4a14e9_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第四十一条（节选）　当事人逾期不申请行政复议，不起诉，又不履行行政处罚决定的，作出行政处罚决定的机关可以依法申请人民法院强制执行。
按条内指引核对完整前件与可选分支
-/
def check_ef929c25537b_41 : Rule :=
  ⟨"当事人逾期不申请行政复议，不起诉，又不履行行政处罚决定的", "作出行政处罚决定的机关可以依法申请人民法院强制执行", .option⟩
theorem rule_ef929c25537b_41 (e : Evidence) :
    applyRule check_ef929c25537b_41 e = result check_ef929c25537b_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef929c25537b_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef929c25537b_41.response = .yes :=
  triggered_iff check_ef929c25537b_41 e
example : tests check_ef929c25537b_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第三十条（节选）　在气象探测环境保护范围内，违法批准占用土地的，或者非法占用土地新建建筑物或者其他设施的，依照城乡规划、土地管理等相关法律法规的规定予以处罚。
按条内指引核对完整前件与适用依据分支
-/
def check_0821c50c221d_30 : Rule :=
  ⟨"在气象探测环境保护范围内，违法批准占用土地的，或者非法占用土地新建建筑物或者其他设施的", "依照城乡规划、土地管理等相关法律法规的规定予以处罚", .referral⟩
theorem rule_0821c50c221d_30 (e : Evidence) :
    applyRule check_0821c50c221d_30 e = result check_0821c50c221d_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0821c50c221d_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0821c50c221d_30.response = .yes :=
  triggered_iff check_0821c50c221d_30 e
example : tests check_0821c50c221d_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第四十二条（节选）　违反本条例第三十条规定，有下列情形之一的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，并按照下列规定对其进行处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_c24229e3dc52_42 : Rule :=
  ⟨"违反本条例第三十条规定，有下列情形之一的", "由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，并按照下列规定对其进行处罚", .assignment⟩
theorem rule_c24229e3dc52_42 (e : Evidence) :
    applyRule check_c24229e3dc52_42 e = result check_c24229e3dc52_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c24229e3dc52_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c24229e3dc52_42.response = .yes :=
  triggered_iff check_c24229e3dc52_42 e
example : tests check_c24229e3dc52_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十三条（节选）　使用港口规划区内非深水岸线的，建设单位应当在项目审批、核准或者备案前，向港口所在地市（州）人民政府交通运输主管部门提出书面申请，并提交国家和省规定的材料。
按条内指引核对完整前件与应办分支
-/
def check_b768892dad70_13 : Rule :=
  ⟨"使用港口规划区内非深水岸线的", "建设单位应当在项目审批、核准或者备案前，向港口所在地市（州）人民政府交通运输主管部门提出书面申请，并提交国家和省规定的材料", .duty⟩
theorem rule_b768892dad70_13 (e : Evidence) :
    applyRule check_b768892dad70_13 e = result check_b768892dad70_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b768892dad70_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b768892dad70_13.response = .yes :=
  triggered_iff check_b768892dad70_13 e
example : tests check_b768892dad70_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三十条（节选）　前款规定的内容属于国家重要地理信息数据的，按照国家有关规定进行审核、公布。
按条内指引核对完整前件与适用依据分支
-/
def check_6d08c8f9923f_30 : Rule :=
  ⟨"前款规定的内容属于国家重要地理信息数据的", "按照国家有关规定进行审核、公布", .referral⟩
theorem rule_6d08c8f9923f_30 (e : Evidence) :
    applyRule check_6d08c8f9923f_30 e = result check_6d08c8f9923f_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d08c8f9923f_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d08c8f9923f_30.response = .yes :=
  triggered_iff check_6d08c8f9923f_30 e
example : tests check_6d08c8f9923f_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十八条（节选）　经营者违反本条例规定，应当承担民事赔偿责任和缴纳罚款，其财产不足以同时支付时，应当先行承担民事赔偿责任。
按条内指引核对完整前件与应办分支
-/
def check_e9cd50e8c94a_68 : Rule :=
  ⟨"经营者违反本条例规定，应当承担民事赔偿责任和缴纳罚款，其财产不足以同时支付时", "应当先行承担民事赔偿责任", .duty⟩
theorem rule_e9cd50e8c94a_68 (e : Evidence) :
    applyRule check_e9cd50e8c94a_68 e = result check_e9cd50e8c94a_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9cd50e8c94a_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9cd50e8c94a_68.response = .yes :=
  triggered_iff check_e9cd50e8c94a_68 e
example : tests check_e9cd50e8c94a_68 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十五条（节选）　林木、林地和绿地的所有权、使用权发生争议时，由当地人民政府按国家有关法律、法规处理。
按条内指引核对完整前件与指定办理分支
-/
def check_7d0bac280339_25 : Rule :=
  ⟨"林木、林地和绿地的所有权、使用权发生争议时", "由当地人民政府按国家有关法律、法规处理", .assignment⟩
theorem rule_7d0bac280339_25 (e : Evidence) :
    applyRule check_7d0bac280339_25 e = result check_7d0bac280339_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d0bac280339_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d0bac280339_25.response = .yes :=
  triggered_iff check_7d0bac280339_25 e
example : tests check_7d0bac280339_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十五条（节选）　铁路沿线水利工程的所有权人、管理人或者使用权人应当加强水利、防洪设施的日常管理，及时排除危及铁路安全的事故隐患，不能立即排除的，应当及时与铁路运输企业协商解决。
按条内指引核对完整前件与应办分支
-/
def check_72b5d14dd88c_25 : Rule :=
  ⟨"铁路沿线水利工程的所有权人、管理人或者使用权人应当加强水利、防洪设施的日常管理，及时排除危及铁路安全的事故隐患，不能立即排除的", "应当及时与铁路运输企业协商解决", .duty⟩
theorem rule_72b5d14dd88c_25 (e : Evidence) :
    applyRule check_72b5d14dd88c_25 e = result check_72b5d14dd88c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_72b5d14dd88c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_72b5d14dd88c_25.response = .yes :=
  triggered_iff check_72b5d14dd88c_25 e
example : tests check_72b5d14dd88c_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
