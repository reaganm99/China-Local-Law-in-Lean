import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第十条（节选）　企业申请新型墙体材料产品认定的，应当向当地设区的市新型墙体材料主管部门提出，并提交下列材料：（一）书面申请报告；（二）有关新型墙体材料产品的原料构成、生产规模等材料；（三）质量标准检验及环境保护合格证明。
逐项履行和适用性核对
-/
def check_5d2f0703a737_10 : Rule :=
  ⟨"企业申请新型墙体材料产品认定的，应当向当地设区的市新型墙体材料主管部门提出，并提交下列材料：", .joint, "书面申请报告", "有关新型墙体材料产品的原料构成、生产规模等材料", ["质量标准检验及环境保护合格证明"]⟩
theorem rule_5d2f0703a737_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5d2f0703a737_10 s xs = hit check_5d2f0703a737_10.mode ↔
      s = .yes ∧ xs.length = count check_5d2f0703a737_10 ∧ witness check_5d2f0703a737_10.mode ∈ xs :=
  hit_iff check_5d2f0703a737_10 s xs
example : tests check_5d2f0703a737_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十条（节选）　载运不可解体物品的车辆确需超限行驶的，应当依法向有管辖权的交通运输主管部门申请办理超限运输许可，并遵守下列规定：（一）车辆及装载物品的有关情况应当与许可证书记载的内容一致；（二）按照许可的时间、路线、速度在公路行驶；（三）按照许可的护送方案采取护送措施。
逐项履行和适用性核对
-/
def check_831da815302e_30 : Rule :=
  ⟨"载运不可解体物品的车辆确需超限行驶的，应当依法向有管辖权的交通运输主管部门申请办理超限运输许可，并遵守下列规定：", .joint, "车辆及装载物品的有关情况应当与许可证书记载的内容一致", "按照许可的时间、路线、速度在公路行驶", ["按照许可的护送方案采取护送措施"]⟩
theorem rule_831da815302e_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_831da815302e_30 s xs = hit check_831da815302e_30.mode ↔
      s = .yes ∧ xs.length = count check_831da815302e_30 ∧ witness check_831da815302e_30.mode ∈ xs :=
  hit_iff check_831da815302e_30 s xs
example : tests check_831da815302e_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第九条（节选）　重大事项议案或者报告应当包括以下内容:（一）重大事项的基本情况、决策方案以及必要性、可行性说明，相关的统计数据等资料；（二）与重大事项有关的法律、法规、规章、政策规定；（三）公众参与、专家论证、风险评估、合法性审查、集体讨论决定的情况；（四）有关方面对重大事项的意见、建议以及协商、协调情况。
逐项履行和适用性核对
-/
def check_fb2e093ab1c9_9 : Rule :=
  ⟨"重大事项议案或者报告应当包括以下内容:", .joint, "重大事项的基本情况、决策方案以及必要性、可行性说明，相关的统计数据等资料", "与重大事项有关的法律、法规、规章、政策规定", ["公众参与、专家论证、风险评估、合法性审查、集体讨论决定的情况",
   "有关方面对重大事项的意见、建议以及协商、协调情况"]⟩
theorem rule_fb2e093ab1c9_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fb2e093ab1c9_9 s xs = hit check_fb2e093ab1c9_9.mode ↔
      s = .yes ∧ xs.length = count check_fb2e093ab1c9_9 ∧ witness check_fb2e093ab1c9_9.mode ∈ xs :=
  hit_iff check_fb2e093ab1c9_9 s xs
example : tests check_fb2e093ab1c9_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十八条（节选）　学生人身伤害事故纠纷发生后，当事人可以选择下列途径解决：（一）自行协商；（二）向学校主管部门申请行政调解；（三）向学校所在地学生人身伤害事故纠纷人民调解委员会申请调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_16bc05201aec_28 : Rule :=
  ⟨"学生人身伤害事故纠纷发生后，当事人可以选择下列途径解决：", .option, "自行协商", "向学校主管部门申请行政调解", ["向学校所在地学生人身伤害事故纠纷人民调解委员会申请调解",
   "向人民法院提起诉讼",
   "法律、法规规定的其他途径"]⟩
theorem rule_16bc05201aec_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_16bc05201aec_28 s xs = hit check_16bc05201aec_28.mode ↔
      s = .yes ∧ xs.length = count check_16bc05201aec_28 ∧ witness check_16bc05201aec_28.mode ∈ xs :=
  hit_iff check_16bc05201aec_28 s xs
example : tests check_16bc05201aec_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十六条（节选）　台湾同胞投资者发生与投资有关的纠纷或者认为其合法权益受到侵害的，依照法律、法规规定可以通过下列途径解决：（一）协商或者申请调解；（二）向县级以上人民政府台湾事务办事机构或者其他政府部门投诉；（三）申请行政裁决、行政复议；（四）申请仲裁；（五）向人民法院提起诉讼；（六）向人民检察院提出控告、举报或者申请法律监督；（七）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_287fae14f6aa_26 : Rule :=
  ⟨"台湾同胞投资者发生与投资有关的纠纷或者认为其合法权益受到侵害的，依照法律、法规规定可以通过下列途径解决：", .option, "协商或者申请调解", "向县级以上人民政府台湾事务办事机构或者其他政府部门投诉", ["申请行政裁决、行政复议",
   "申请仲裁",
   "向人民法院提起诉讼",
   "向人民检察院提出控告、举报或者申请法律监督",
   "法律、法规规定的其他途径"]⟩
theorem rule_287fae14f6aa_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_287fae14f6aa_26 s xs = hit check_287fae14f6aa_26.mode ↔
      s = .yes ∧ xs.length = count check_287fae14f6aa_26 ∧ witness check_287fae14f6aa_26.mode ∈ xs :=
  hit_iff check_287fae14f6aa_26 s xs
example : tests check_287fae14f6aa_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十七条（节选）　水行政监督检查人员依法履行监督检查职责时，有权采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进入现场进行调查、取证。
逐项可选行为核对
-/
def check_9635c3aa9001_37 : Rule :=
  ⟨"水行政监督检查人员依法履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进入现场进行调查、取证"]⟩
theorem rule_9635c3aa9001_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9635c3aa9001_37 s xs = hit check_9635c3aa9001_37.mode ↔
      s = .yes ∧ xs.length = count check_9635c3aa9001_37 ∧ witness check_9635c3aa9001_37.mode ∈ xs :=
  hit_iff check_9635c3aa9001_37 s xs
example : tests check_9635c3aa9001_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十九条（节选）　从事营利性非学历教育培训机构的经营者，应当如实告知受教育者关于培训目标、课程设置、师资状况、教学地址、收费项目和标准等情况，不得有下列侵害受教育者合法权益的行为：（一）采用虚假广告、保证升学或者就业等欺诈手段诱导受教育者；（二）随意提高收费标准或者增加收费项目；（三）降低教学标准，安排不合格的教学人员从事教学活动，不提供相应的教学设备和设施；（四）以不正当手段使受教育者提前终止或者延迟学业。
逐项禁止与行为发生核对
-/
def check_35382b1984c0_39 : Rule :=
  ⟨"从事营利性非学历教育培训机构的经营者，应当如实告知受教育者关于培训目标、课程设置、师资状况、教学地址、收费项目和标准等情况，不得有下列侵害受教育者合法权益的行为：", .ban, "采用虚假广告、保证升学或者就业等欺诈手段诱导受教育者", "随意提高收费标准或者增加收费项目", ["降低教学标准，安排不合格的教学人员从事教学活动，不提供相应的教学设备和设施",
   "以不正当手段使受教育者提前终止或者延迟学业"]⟩
theorem rule_35382b1984c0_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_35382b1984c0_39 s xs = hit check_35382b1984c0_39.mode ↔
      s = .yes ∧ xs.length = count check_35382b1984c0_39 ∧ witness check_35382b1984c0_39.mode ∈ xs :=
  hit_iff check_35382b1984c0_39 s xs
example : tests check_35382b1984c0_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十一条（节选）　消费者和经营者发生消费者权益争议的，可以通过下列途径解决：（一）与经营者协商和解；（二）请求消费者权益保护委员会或者依法成立的其他消费者组织调解；（三）向有关行政主管部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_35382b1984c0_61 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议的，可以通过下列途径解决：", .option, "与经营者协商和解", "请求消费者权益保护委员会或者依法成立的其他消费者组织调解", ["向有关行政主管部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_35382b1984c0_61 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_35382b1984c0_61 s xs = hit check_35382b1984c0_61.mode ↔
      s = .yes ∧ xs.length = count check_35382b1984c0_61 ∧ witness check_35382b1984c0_61.mode ∈ xs :=
  hit_iff check_35382b1984c0_61 s xs
example : tests check_35382b1984c0_61 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十一条（节选）　旅游者与旅游经营者发生纠纷或者认为其合法权益受到侵害时，可以通过下列途径解决：（一）双方协商；（二）申请旅游行业组织、消费者权益保护组织调解；（三）向文化和旅游、市场监督管理等部门投诉；（四）旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，申请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_d2e73a7c2a80_11 : Rule :=
  ⟨"旅游者与旅游经营者发生纠纷或者认为其合法权益受到侵害时，可以通过下列途径解决：", .option, "双方协商", "申请旅游行业组织、消费者权益保护组织调解", ["向文化和旅游、市场监督管理等部门投诉",
   "旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，申请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_d2e73a7c2a80_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d2e73a7c2a80_11 s xs = hit check_d2e73a7c2a80_11.mode ↔
      s = .yes ∧ xs.length = count check_d2e73a7c2a80_11 ∧ witness check_d2e73a7c2a80_11.mode ∈ xs :=
  hit_iff check_d2e73a7c2a80_11 s xs
example : tests check_d2e73a7c2a80_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四十二条（节选）　旅游者与旅游经营者及其从业人员发生旅游者权益争议的，可以通过下列途径解决：（一）双方协商和解；（二）向旅游投诉受理机构、相关消费者保护机构或者有关调解组织请求调解；（三）根据双方的仲裁协议提请仲裁机构仲裁；（四）向人民法院申请诉前调解或者提起诉讼。
逐项可选行为核对
-/
def check_eaf6eb99cbef_42 : Rule :=
  ⟨"旅游者与旅游经营者及其从业人员发生旅游者权益争议的，可以通过下列途径解决：", .option, "双方协商和解", "向旅游投诉受理机构、相关消费者保护机构或者有关调解组织请求调解", ["根据双方的仲裁协议提请仲裁机构仲裁",
   "向人民法院申请诉前调解或者提起诉讼"]⟩
theorem rule_eaf6eb99cbef_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eaf6eb99cbef_42 s xs = hit check_eaf6eb99cbef_42.mode ↔
      s = .yes ∧ xs.length = count check_eaf6eb99cbef_42 ∧ witness check_eaf6eb99cbef_42.mode ∈ xs :=
  hit_iff check_eaf6eb99cbef_42 s xs
example : tests check_eaf6eb99cbef_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十七条（节选）　林区的村（居）民委员会和森林、林木、林地的经营单位、个人，应当根据实际需要配备专职或者兼职护林员，承担下列森林防火职责：（一）宣传森林防火法律、法规、规章和政策，讲解防火知识；（二）巡山护林，管理野外用火，制止违反规定的野外用火行为，消除火灾隐患；（三）及时报告火情，参加森林火灾扑救，协助调查森林火灾案件。
逐项履行和适用性核对
-/
def check_06fceebdb4c2_17 : Rule :=
  ⟨"林区的村（居）民委员会和森林、林木、林地的经营单位、个人，应当根据实际需要配备专职或者兼职护林员，承担下列森林防火职责：", .joint, "宣传森林防火法律、法规、规章和政策，讲解防火知识", "巡山护林，管理野外用火，制止违反规定的野外用火行为，消除火灾隐患", ["及时报告火情，参加森林火灾扑救，协助调查森林火灾案件"]⟩
theorem rule_06fceebdb4c2_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_06fceebdb4c2_17 s xs = hit check_06fceebdb4c2_17.mode ↔
      s = .yes ∧ xs.length = count check_06fceebdb4c2_17 ∧ witness check_06fceebdb4c2_17.mode ∈ xs :=
  hit_iff check_06fceebdb4c2_17 s xs
example : tests check_06fceebdb4c2_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第二十一条（节选）　业主委员会成员应当是物业管理区域内的业主，并符合下列条件：（一）具有完全民事行为能力；（二）遵守有关法律、法规；（三）遵守业主大会议事规则、管理规约，履行业主义务；（四）热心公益事业，责任心强，公道正派，廉洁自律；（五）具有一定的组织能力和文化水平。
逐项履行和适用性核对
-/
def check_6f620ce6e5e2_21 : Rule :=
  ⟨"业主委员会成员应当是物业管理区域内的业主，并符合下列条件：", .joint, "具有完全民事行为能力", "遵守有关法律、法规", ["遵守业主大会议事规则、管理规约，履行业主义务",
   "热心公益事业，责任心强，公道正派，廉洁自律",
   "具有一定的组织能力和文化水平"]⟩
theorem rule_6f620ce6e5e2_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6f620ce6e5e2_21 s xs = hit check_6f620ce6e5e2_21.mode ↔
      s = .yes ∧ xs.length = count check_6f620ce6e5e2_21 ∧ witness check_6f620ce6e5e2_21.mode ∈ xs :=
  hit_iff check_6f620ce6e5e2_21 s xs
example : tests check_6f620ce6e5e2_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十五条（节选）　财政监督检查人员在财政监督检查工作中，可以行使下列职权：（一）要求被监督对象提供与财政监督事项有关的文件资料，并保证其真实、完整；（二）查阅、复制被监督对象的会计凭证、账簿、报表、财务会计报告、审计报告、资产评估报告、电子数据等与财政、财务收支有关的资料；（三）核查被监督对象的现金、有价证券、实物等资产；（四）核实被监督对象的会计信息和会计核算等情况；（五）核查被监督对象的财政性资金项目实施情况；（六）向与被监督对象有经济业务往来的单位查询；（七）依法向金融机构查询被调查、检查单位的存款；（八）在有关证据可能灭失或者以后难以取得的情况下，先行登记保存。
逐项可选行为核对
-/
def check_423aa4a7cf33_15 : Rule :=
  ⟨"财政监督检查人员在财政监督检查工作中，可以行使下列职权：", .option, "要求被监督对象提供与财政监督事项有关的文件资料，并保证其真实、完整", "查阅、复制被监督对象的会计凭证、账簿、报表、财务会计报告、审计报告、资产评估报告、电子数据等与财政、财务收支有关的资料", ["核查被监督对象的现金、有价证券、实物等资产",
   "核实被监督对象的会计信息和会计核算等情况",
   "核查被监督对象的财政性资金项目实施情况",
   "向与被监督对象有经济业务往来的单位查询",
   "依法向金融机构查询被调查、检查单位的存款",
   "在有关证据可能灭失或者以后难以取得的情况下，先行登记保存"]⟩
theorem rule_423aa4a7cf33_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_423aa4a7cf33_15 s xs = hit check_423aa4a7cf33_15.mode ↔
      s = .yes ∧ xs.length = count check_423aa4a7cf33_15 ∧ witness check_423aa4a7cf33_15.mode ∈ xs :=
  hit_iff check_423aa4a7cf33_15 s xs
example : tests check_423aa4a7cf33_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十八条（节选）　出租汽车客运经营者应当遵守下列规定：（一）在核定的经营范围和经营区域内从事经营活动，超出核定的经营区域的，起讫点一端应当在核定的经营区域内；（二）按照规定投保承运人责任险和国家规定的其他强制性保险，保障乘客、驾驶员合法权益;（三）保证车辆技术状况和客运服务设施完好，随车携带车辆营运证;（四）按照规定提供服务车辆、驾驶员的信息，配合市、县道路运输管理机构依法调取查阅相关数据信息;（五）依法应当遵守的其他规定。
逐项履行和适用性核对
-/
def check_27675f8628bd_28 : Rule :=
  ⟨"出租汽车客运经营者应当遵守下列规定：", .joint, "在核定的经营范围和经营区域内从事经营活动，超出核定的经营区域的，起讫点一端应当在核定的经营区域内", "按照规定投保承运人责任险和国家规定的其他强制性保险，保障乘客、驾驶员合法权益", ["保证车辆技术状况和客运服务设施完好，随车携带车辆营运证",
   "按照规定提供服务车辆、驾驶员的信息，配合市、县道路运输管理机构依法调取查阅相关数据信息",
   "依法应当遵守的其他规定"]⟩
theorem rule_27675f8628bd_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_27675f8628bd_28 s xs = hit check_27675f8628bd_28.mode ↔
      s = .yes ∧ xs.length = count check_27675f8628bd_28 ∧ witness check_27675f8628bd_28.mode ∈ xs :=
  hit_iff check_27675f8628bd_28 s xs
example : tests check_27675f8628bd_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十条（节选）　出租汽车驾驶员从事客运服务时应当遵守下列规定：（一）衣着整洁、文明礼貌、服务规范、安全行车;（二）遵守交通法律、法规，随身携带从业资格证；（三）不得在禁止停车路段停车待租、上下乘客;（四）不得中途甩客，未经乘客同意不得搭载他人或者绕道行驶；（五）保持车身内外整洁、设施设备完好，不得在车内吸烟;（六）遵守电召或者网约服务规定，按照乘客约定的时间、地点提供服务；（七）依法应当遵守的其他规定。
逐项履行和适用性核对
-/
def check_27675f8628bd_30 : Rule :=
  ⟨"出租汽车驾驶员从事客运服务时应当遵守下列规定：", .joint, "衣着整洁、文明礼貌、服务规范、安全行车", "遵守交通法律、法规，随身携带从业资格证", ["不得在禁止停车路段停车待租、上下乘客",
   "不得中途甩客，未经乘客同意不得搭载他人或者绕道行驶",
   "保持车身内外整洁、设施设备完好，不得在车内吸烟",
   "遵守电召或者网约服务规定，按照乘客约定的时间、地点提供服务",
   "依法应当遵守的其他规定"]⟩
theorem rule_27675f8628bd_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_27675f8628bd_30 s xs = hit check_27675f8628bd_30.mode ↔
      s = .yes ∧ xs.length = count check_27675f8628bd_30 ∧ witness check_27675f8628bd_30.mode ∈ xs :=
  hit_iff check_27675f8628bd_30 s xs
example : tests check_27675f8628bd_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十九条（节选）　市场监督管理部门及其派出机构对食品小作坊、小餐饮、小食杂店和食品小摊贩履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况；（四）查封、扣押有证据证明不符合食品安全标准的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营的工具、设备；（五）查封违法从事食品生产经营活动的场所。
逐项可选行为核对
-/
def check_b335a1bc4d0c_39 : Rule :=
  ⟨"市场监督管理部门及其派出机构对食品小作坊、小餐饮、小食杂店和食品小摊贩履行食品安全监督管理职责时，有权采取下列措施：", .option, "进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", ["查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况",
   "查封、扣押有证据证明不符合食品安全标准的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营的工具、设备",
   "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_b335a1bc4d0c_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b335a1bc4d0c_39 s xs = hit check_b335a1bc4d0c_39.mode ↔
      s = .yes ∧ xs.length = count check_b335a1bc4d0c_39 ∧ witness check_b335a1bc4d0c_39.mode ∈ xs :=
  hit_iff check_b335a1bc4d0c_39 s xs
example : tests check_b335a1bc4d0c_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
