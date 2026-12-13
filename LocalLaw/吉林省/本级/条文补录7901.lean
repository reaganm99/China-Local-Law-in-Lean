import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十八条（节选）　有下列情形之一的，为假冒人参及其产品：（一）以非人参冒充人参的；（二）人参的种类、品类、产地与标签或者标识不符的；（三）粘接、拼接人参的。
择一事由和适用性核对
-/
def check_2e4d9cf7473b_28 : Rule :=
  ⟨"有下列情形之一的，为假冒人参及其产品：", .trigger, "以非人参冒充人参的", "人参的种类、品类、产地与标签或者标识不符的", ["粘接、拼接人参的"]⟩
theorem rule_2e4d9cf7473b_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2e4d9cf7473b_28 s xs = hit check_2e4d9cf7473b_28.mode ↔
      s = .yes ∧ xs.length = count check_2e4d9cf7473b_28 ∧ witness check_2e4d9cf7473b_28.mode ∈ xs :=
  hit_iff check_2e4d9cf7473b_28 s xs
example : tests check_2e4d9cf7473b_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十一条（节选）　承包方有下列行为之一的，应当向发包方支付违约金和赔偿费：（一）造成所承包的耕地、林地、草原、水面荒芜或者有其他放弃经营的行为的；（二）对于所承包的生产资料进行掠夺式经营的；（三）将所承包的生产资料出卖或者用于抵押的；（四）擅自改变所承包的生产资料的用途的；（五）非法转包生产资料或者转让承包合同的；（六）无法定免责理由、不按承包合同的规定交付产品、款项和提供劳动用工的；（七）所承包的生产资料丢失或者毁坏的；（八）有其他违约行为的。
择一事由和适用性核对
-/
def check_4d9ebb1a4ac5_41 : Rule :=
  ⟨"承包方有下列行为之一的，应当向发包方支付违约金和赔偿费：", .trigger, "造成所承包的耕地、林地、草原、水面荒芜或者有其他放弃经营的行为的", "对于所承包的生产资料进行掠夺式经营的", ["将所承包的生产资料出卖或者用于抵押的",
   "擅自改变所承包的生产资料的用途的",
   "非法转包生产资料或者转让承包合同的",
   "无法定免责理由、不按承包合同的规定交付产品、款项和提供劳动用工的",
   "所承包的生产资料丢失或者毁坏的",
   "有其他违约行为的"]⟩
theorem rule_4d9ebb1a4ac5_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4d9ebb1a4ac5_41 s xs = hit check_4d9ebb1a4ac5_41.mode ↔
      s = .yes ∧ xs.length = count check_4d9ebb1a4ac5_41 ∧ witness check_4d9ebb1a4ac5_41.mode ∈ xs :=
  hit_iff check_4d9ebb1a4ac5_41 s xs
example : tests check_4d9ebb1a4ac5_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十二条（节选）　经营者进行有奖销售不得存在下列情形：（一）所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息不明确或者虚假，影响兑奖；（二）有奖销售活动开始后，无正当理由变更所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息；（三）采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售；（四）抽奖式的有奖销售，最高奖的金额超过五万元。
逐项禁止与行为发生核对
-/
def check_308f8be9c30e_12 : Rule :=
  ⟨"经营者进行有奖销售不得存在下列情形：", .ban, "所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息不明确或者虚假，影响兑奖", "有奖销售活动开始后，无正当理由变更所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息", ["采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售",
   "抽奖式的有奖销售，最高奖的金额超过五万元"]⟩
theorem rule_308f8be9c30e_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_308f8be9c30e_12 s xs = hit check_308f8be9c30e_12.mode ↔
      s = .yes ∧ xs.length = count check_308f8be9c30e_12 ∧ witness check_308f8be9c30e_12.mode ∈ xs :=
  hit_iff check_308f8be9c30e_12 s xs
example : tests check_308f8be9c30e_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十八条（节选）　地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_cd18224d19e5_58 : Rule :=
  ⟨"地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_cd18224d19e5_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cd18224d19e5_58 s xs = hit check_cd18224d19e5_58.mode ↔
      s = .yes ∧ xs.length = count check_cd18224d19e5_58 ∧ witness check_cd18224d19e5_58.mode ∈ xs :=
  hit_iff check_cd18224d19e5_58 s xs
example : tests check_cd18224d19e5_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十四条（节选）　代表有下列情形之一的，应当提出辞去代表职务:（一）因个人原因离开本行政区域（境）外出工作或者就业达一年以上，并仍将在本行政区域（境）外工作或就业，不能正常执行代表职务的；（二）本职工作较忙，不能按时参加代表大会或者代表活动的；（三）在一届任期内两次请假缺席本级人民代表大会的；（四）省人民代表大会代表一年内两次请假缺席统一组织的代表活动，设区的市、自治州和县（市、区）人民代表大会代表一年内三次请假缺席统一组织的代表活动，乡、镇人民代表大会代表一年内四次请假缺席统一组织的代表活动的；（五）两次被原选区选民或者原选举单位评为不称职的；（六）长期患病，难以继续履行代表职责的；（七）其他不适合继续担任代表职务的。
择一事由和适用性核对
-/
def check_1ff4c66268bc_54 : Rule :=
  ⟨"代表有下列情形之一的，应当提出辞去代表职务:", .trigger, "因个人原因离开本行政区域（境）外出工作或者就业达一年以上，并仍将在本行政区域（境）外工作或就业，不能正常执行代表职务的", "本职工作较忙，不能按时参加代表大会或者代表活动的", ["在一届任期内两次请假缺席本级人民代表大会的",
   "省人民代表大会代表一年内两次请假缺席统一组织的代表活动，设区的市、自治州和县（市、区）人民代表大会代表一年内三次请假缺席统一组织的代表活动，乡、镇人民代表大会代表一年内四次请假缺席统一组织的代表活动的",
   "两次被原选区选民或者原选举单位评为不称职的",
   "长期患病，难以继续履行代表职责的",
   "其他不适合继续担任代表职务的"]⟩
theorem rule_1ff4c66268bc_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1ff4c66268bc_54 s xs = hit check_1ff4c66268bc_54.mode ↔
      s = .yes ∧ xs.length = count check_1ff4c66268bc_54 ∧ witness check_1ff4c66268bc_54.mode ∈ xs :=
  hit_iff check_1ff4c66268bc_54 s xs
example : tests check_1ff4c66268bc_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十六条（节选）　机动车停放，应当遵守下列规定:（一）在停车场或者交通标志、标线规定的停车泊位内停放，不得在车行道、人行道和其他妨碍交通的地点随意停放；（二）按照交通标志、标线标明准许停放的车辆类型、方向和时间停放，车身不得超出停车泊位。
逐项履行和适用性核对
-/
def check_cf489207f45e_56 : Rule :=
  ⟨"机动车停放，应当遵守下列规定:", .joint, "在停车场或者交通标志、标线规定的停车泊位内停放，不得在车行道、人行道和其他妨碍交通的地点随意停放", "按照交通标志、标线标明准许停放的车辆类型、方向和时间停放，车身不得超出停车泊位", []⟩
theorem rule_cf489207f45e_56 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cf489207f45e_56 s xs = hit check_cf489207f45e_56.mode ↔
      s = .yes ∧ xs.length = count check_cf489207f45e_56 ∧ witness check_cf489207f45e_56.mode ∈ xs :=
  hit_iff check_cf489207f45e_56 s xs
example : tests check_cf489207f45e_56 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十二条（节选）　在道路上驾驶非机动车，应当遵守下列规定:（一）前方道路交通阻塞时，应当在本车道等候；（二）自行车、电动自行车、三轮车车闸失效时，应当靠路边推行。
逐项履行和适用性核对
-/
def check_cf489207f45e_62 : Rule :=
  ⟨"在道路上驾驶非机动车，应当遵守下列规定:", .joint, "前方道路交通阻塞时，应当在本车道等候", "自行车、电动自行车、三轮车车闸失效时，应当靠路边推行", []⟩
theorem rule_cf489207f45e_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cf489207f45e_62 s xs = hit check_cf489207f45e_62.mode ↔
      s = .yes ∧ xs.length = count check_cf489207f45e_62 ∧ witness check_cf489207f45e_62.mode ∈ xs :=
  hit_iff check_cf489207f45e_62 s xs
example : tests check_cf489207f45e_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十四条（节选）　志愿者享有以下权利:（一）自愿参加或者退出志愿服务组织；（二）参加与志愿服务有关的培训；（三）对所在志愿服务组织的工作提出建议、批评并进行监督；（四）请求志愿服务组织或者志愿服务活动组织者为其参加志愿服务活动提供相应的安全保障和必要的物质保障；（五）有困难时可以优先获得志愿服务；（六）获得志愿服务活动真实、准确、完整的信息；（七）法律、法规及所在志愿服务组织章程规定的其他权利。
逐项权利行使核对
-/
def check_00447b73b3b8_14 : Rule :=
  ⟨"志愿者享有以下权利:", .right, "自愿参加或者退出志愿服务组织", "参加与志愿服务有关的培训", ["对所在志愿服务组织的工作提出建议、批评并进行监督",
   "请求志愿服务组织或者志愿服务活动组织者为其参加志愿服务活动提供相应的安全保障和必要的物质保障",
   "有困难时可以优先获得志愿服务",
   "获得志愿服务活动真实、准确、完整的信息",
   "法律、法规及所在志愿服务组织章程规定的其他权利"]⟩
theorem rule_00447b73b3b8_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_00447b73b3b8_14 s xs = hit check_00447b73b3b8_14.mode ↔
      s = .yes ∧ xs.length = count check_00447b73b3b8_14 ∧ witness check_00447b73b3b8_14.mode ∈ xs :=
  hit_iff check_00447b73b3b8_14 s xs
example : tests check_00447b73b3b8_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十一条（节选）　志愿服务协议应当包括以下主要内容:（一）志愿服务内容、时间和地点；（二）参加志愿服务的条件；（三）志愿者的培训；（四）志愿服务必要的物质保障；（五）风险防范措施；（六）志愿者责任的免除；（七）协议的变更和解除；（八）争议解决方式；（九）需要明确的其他事项。
逐项履行和适用性核对
-/
def check_00447b73b3b8_21 : Rule :=
  ⟨"志愿服务协议应当包括以下主要内容:", .joint, "志愿服务内容、时间和地点", "参加志愿服务的条件", ["志愿者的培训",
   "志愿服务必要的物质保障",
   "风险防范措施",
   "志愿者责任的免除",
   "协议的变更和解除",
   "争议解决方式",
   "需要明确的其他事项"]⟩
theorem rule_00447b73b3b8_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_00447b73b3b8_21 s xs = hit check_00447b73b3b8_21.mode ↔
      s = .yes ∧ xs.length = count check_00447b73b3b8_21 ∧ witness check_00447b73b3b8_21.mode ∈ xs :=
  hit_iff check_00447b73b3b8_21 s xs
example : tests check_00447b73b3b8_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十七条（节选）　在村镇规划区内新建、扩建、改建乡（镇）村企业、乡（镇）村公共设施和公益事业等建设工程，开工前由建设单位或者个人向县级以上人民政府建设行政主管部门提出开工申请，并须具备下列条件：（一）具有村镇规划选址意见书和经县级以上人民政府批准的建设用地文件；（二）具有符合有关技术、标准和村镇规划要求的设计图纸；（三）已确定持有相应资质等级证书的施工单位；（四）具有建设工程需要的建设资金。
逐项履行和适用性核对
-/
def check_19385eb33238_27 : Rule :=
  ⟨"在村镇规划区内新建、扩建、改建乡（镇）村企业、乡（镇）村公共设施和公益事业等建设工程，开工前由建设单位或者个人向县级以上人民政府建设行政主管部门提出开工申请，并须具备下列条件：", .joint, "具有村镇规划选址意见书和经县级以上人民政府批准的建设用地文件", "具有符合有关技术、标准和村镇规划要求的设计图纸", ["已确定持有相应资质等级证书的施工单位",
   "具有建设工程需要的建设资金"]⟩
theorem rule_19385eb33238_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_19385eb33238_27 s xs = hit check_19385eb33238_27.mode ↔
      s = .yes ∧ xs.length = count check_19385eb33238_27 ∧ witness check_19385eb33238_27.mode ∈ xs :=
  hit_iff check_19385eb33238_27 s xs
example : tests check_19385eb33238_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十九条（节选）　水行政监督检查人员依法履行监督检查职责时，有权采取下列措施:（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进入现场进行调查、取证。
逐项可选行为核对
-/
def check_090c60e210c8_49 : Rule :=
  ⟨"水行政监督检查人员依法履行监督检查职责时，有权采取下列措施:", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进入现场进行调查、取证"]⟩
theorem rule_090c60e210c8_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_090c60e210c8_49 s xs = hit check_090c60e210c8_49.mode ↔
      s = .yes ∧ xs.length = count check_090c60e210c8_49 ∧ witness check_090c60e210c8_49.mode ∈ xs :=
  hit_iff check_090c60e210c8_49 s xs
example : tests check_090c60e210c8_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十四条（节选）　发生消费争议，消费者可以通过下列途径解决：（一）与经营者协商和解；（二）通过消费者协会或者其他消费者组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_e9cd50e8c94a_54 : Rule :=
  ⟨"发生消费争议，消费者可以通过下列途径解决：", .option, "与经营者协商和解", "通过消费者协会或者其他消费者组织调解", ["向有关行政部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_e9cd50e8c94a_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e9cd50e8c94a_54 s xs = hit check_e9cd50e8c94a_54.mode ↔
      s = .yes ∧ xs.length = count check_e9cd50e8c94a_54 ∧ witness check_e9cd50e8c94a_54.mode ∈ xs :=
  hit_iff check_e9cd50e8c94a_54 s xs
example : tests check_e9cd50e8c94a_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第二十一条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；（五）擅自引进、释放或者丢弃外来物种；（六）其他破坏湿地及其生态功能的行为。
逐项禁止与行为发生核对
-/
def check_09d8848d4898_21 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .ban, "开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", ["排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物",
   "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为",
   "擅自引进、释放或者丢弃外来物种",
   "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_09d8848d4898_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_09d8848d4898_21 s xs = hit check_09d8848d4898_21.mode ↔
      s = .yes ∧ xs.length = count check_09d8848d4898_21 ∧ witness check_09d8848d4898_21.mode ∈ xs :=
  hit_iff check_09d8848d4898_21 s xs
example : tests check_09d8848d4898_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第四十三条（节选）　业主委员会成员候选人应当是物业管理区域内的自然人业主，或者单位业主授权的自然人代表，并符合下列条件：（一）具有完全民事行为能力；（二）热心公益事业，责任心强，公正廉洁，具有一定的组织能力；（三）未有本条例第八十八条规定的禁止行为；（四）本人、配偶及其近亲属与物业服务人无直接的利益关系；（五）未有法律、法规规定的其他不宜担任业主委员会成员的情形。
逐项履行和适用性核对
-/
def check_98bb4f2a7df6_43 : Rule :=
  ⟨"业主委员会成员候选人应当是物业管理区域内的自然人业主，或者单位业主授权的自然人代表，并符合下列条件：", .joint, "具有完全民事行为能力", "热心公益事业，责任心强，公正廉洁，具有一定的组织能力", ["未有本条例第八十八条规定的禁止行为",
   "本人、配偶及其近亲属与物业服务人无直接的利益关系",
   "未有法律、法规规定的其他不宜担任业主委员会成员的情形"]⟩
theorem rule_98bb4f2a7df6_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_98bb4f2a7df6_43 s xs = hit check_98bb4f2a7df6_43.mode ↔
      s = .yes ∧ xs.length = count check_98bb4f2a7df6_43 ∧ witness check_98bb4f2a7df6_43.mode ∈ xs :=
  hit_iff check_98bb4f2a7df6_43 s xs
example : tests check_98bb4f2a7df6_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十七条（节选）　申请涉水产品卫生许可，应当经省级卫生监督机构现场审核具备生产能力，并具备下列条件:（一）具有产品检测报告；（二）具有产品材料以及配方；（三）生产饮水机以及供水设备类产品的，应当提供与饮用水接触的主要材料的卫生许可；（四）具有生产工艺流程及其简述；（五）配备必要的生产设备。
逐项履行和适用性核对
-/
def check_b95ea75c776f_27 : Rule :=
  ⟨"申请涉水产品卫生许可，应当经省级卫生监督机构现场审核具备生产能力，并具备下列条件:", .joint, "具有产品检测报告", "具有产品材料以及配方", ["生产饮水机以及供水设备类产品的，应当提供与饮用水接触的主要材料的卫生许可",
   "具有生产工艺流程及其简述",
   "配备必要的生产设备"]⟩
theorem rule_b95ea75c776f_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b95ea75c776f_27 s xs = hit check_b95ea75c776f_27.mode ↔
      s = .yes ∧ xs.length = count check_b95ea75c776f_27 ∧ witness check_b95ea75c776f_27.mode ∈ xs :=
  hit_iff check_b95ea75c776f_27 s xs
example : tests check_b95ea75c776f_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十六条（节选）　检查可以采取下列方式：（一）进入畜禽屠宰的有关场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关记录、票据以及其他资料；（四）对畜禽、畜禽产品按照规定进行抽样检测；（五）对与违法畜禽屠宰活动有关的场所、设施进行查封，对与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备进行扣押。
逐项可选行为核对
-/
def check_4345d502c9a6_36 : Rule :=
  ⟨"检查可以采取下列方式：", .option, "进入畜禽屠宰的有关场所实施现场检查", "向有关单位和个人了解情况", ["查阅、复制有关记录、票据以及其他资料",
   "对畜禽、畜禽产品按照规定进行抽样检测",
   "对与违法畜禽屠宰活动有关的场所、设施进行查封，对与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备进行扣押"]⟩
theorem rule_4345d502c9a6_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4345d502c9a6_36 s xs = hit check_4345d502c9a6_36.mode ↔
      s = .yes ∧ xs.length = count check_4345d502c9a6_36 ∧ witness check_4345d502c9a6_36.mode ∈ xs :=
  hit_iff check_4345d502c9a6_36 s xs
example : tests check_4345d502c9a6_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十五条（节选）　申请采矿登记，应具备下列条件:（一）有合法取得的矿产资源勘查报告和与开采规模相适应的矿产储量；（二）有与所建矿山建设规模相适应的资金、技术和设备条件；（三）有所建矿山的开发利用方案；（四）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_14d6367da2ce_25 : Rule :=
  ⟨"申请采矿登记，应具备下列条件:", .joint, "有合法取得的矿产资源勘查报告和与开采规模相适应的矿产储量", "有与所建矿山建设规模相适应的资金、技术和设备条件", ["有所建矿山的开发利用方案",
   "法律、法规规定的其他条件"]⟩
theorem rule_14d6367da2ce_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_14d6367da2ce_25 s xs = hit check_14d6367da2ce_25.mode ↔
      s = .yes ∧ xs.length = count check_14d6367da2ce_25 ∧ witness check_14d6367da2ce_25.mode ∈ xs :=
  hit_iff check_14d6367da2ce_25 s xs
example : tests check_14d6367da2ce_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第三十六条（节选）　县级以上人民政府市场监督管理部门对食品小作坊、小餐饮店、小食杂店和食品摊贩履行食品安全监督管理职责，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况；（四）查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品；（五）查封违法从事食品生产经营活动的场所；（六）法律、法规规定的其他措施。
逐项可选行为核对
-/
def check_3ca79ad0afe8_36 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门对食品小作坊、小餐饮店、小食杂店和食品摊贩履行食品安全监督管理职责，有权采取下列措施：", .option, "进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", ["查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况",
   "查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品",
   "查封违法从事食品生产经营活动的场所",
   "法律、法规规定的其他措施"]⟩
theorem rule_3ca79ad0afe8_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3ca79ad0afe8_36 s xs = hit check_3ca79ad0afe8_36.mode ↔
      s = .yes ∧ xs.length = count check_3ca79ad0afe8_36 ∧ witness check_3ca79ad0afe8_36.mode ∈ xs :=
  hit_iff check_3ca79ad0afe8_36 s xs
example : tests check_3ca79ad0afe8_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十四条（节选）　申请矿泉水鉴定应当提交以下资料:（一）矿泉水勘查许可证；（二）矿泉水勘查评价报告；（三）水质检验原始报告；（四）抽水试验原始资料；（五）动态监测原始资料。
逐项履行和适用性核对
-/
def check_c29aecaf7aab_14 : Rule :=
  ⟨"申请矿泉水鉴定应当提交以下资料:", .joint, "矿泉水勘查许可证", "矿泉水勘查评价报告", ["水质检验原始报告",
   "抽水试验原始资料",
   "动态监测原始资料"]⟩
theorem rule_c29aecaf7aab_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c29aecaf7aab_14 s xs = hit check_c29aecaf7aab_14.mode ↔
      s = .yes ∧ xs.length = count check_c29aecaf7aab_14 ∧ witness check_c29aecaf7aab_14.mode ∈ xs :=
  hit_iff check_c29aecaf7aab_14 s xs
example : tests check_c29aecaf7aab_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
