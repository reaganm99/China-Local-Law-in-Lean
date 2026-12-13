import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十七条（节选）　乡镇人民政府和街道办事处重大行政执法决定的法制审核，主要审核以下内容：（一）行政执法主体是否合法；（二）行政执法人员是否具备行政执法资格；（三）行政执法程序是否合法；（四）案件事实是否清楚，证据是否合法、真实、充分；（五）适用法律、法规、规章是否准确，行政裁量基准运用是否适当；（六）行政执法是否超越法定权限；（七）行政执法文书是否完备、规范；（八）违法行为是否涉嫌犯罪，需要移送司法机关；（九）法律、法规、规章规定应当审核的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_d04c90d55be5_17 : Rule :=
  ⟨"乡镇人民政府和街道办事处重大行政执法决定的法制审核，主要审核以下内容：", .candidate, ["行政执法主体是否合法", "行政执法人员是否具备行政执法资格", "行政执法程序是否合法", "案件事实是否清楚，证据是否合法、真实、充分", "适用法律、法规、规章是否准确，行政裁量基准运用是否适当", "行政执法是否超越法定权限", "行政执法文书是否完备、规范", "违法行为是否涉嫌犯罪，需要移送司法机关", "法律、法规、规章规定应当审核的其他内容"]⟩
theorem rule_d04c90d55be5_17 (e : Evidence) :
    confirmed check_d04c90d55be5_17 e = true ↔ e.sameCase = true ∧ e.common check_d04c90d55be5_17.head = .yes ∧
      (∃ s ∈ check_d04c90d55be5_17.items, matched check_d04c90d55be5_17 e s = true) ∧
      (requiresAll check_d04c90d55be5_17.mode = true → ∀ s ∈ check_d04c90d55be5_17.items, accounted check_d04c90d55be5_17 e s = true) :=
  confirmed_iff check_d04c90d55be5_17 e
set_option maxRecDepth 4096 in
example : tests check_d04c90d55be5_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第十八条（节选）　禁止在下列林地种植林下参：（一）自然保护地核心保护区内的林地；（二）一级国家级公益林；（三）林地保护等级为I级的林地；（四）划定的天然林重点保护区域内的林地；（五）饮用水水源一级、二级保护区范围内的林地；（六）山脊、沟壑等生态脆弱、敏感区域内的林地；（七）珍稀濒危野生动植物重要栖息地（生境）及生物廊道内的林地；（八）其他按照国家规定不得种植的林地。
连续编号分项核对·列举禁令的行为命中
-/
def check_2e4d9cf7473b_18 : Rule :=
  ⟨"禁止在下列林地种植林下参：", .prohibited, ["自然保护地核心保护区内的林地", "一级国家级公益林", "林地保护等级为I级的林地", "划定的天然林重点保护区域内的林地", "饮用水水源一级、二级保护区范围内的林地", "山脊、沟壑等生态脆弱、敏感区域内的林地", "珍稀濒危野生动植物重要栖息地（生境）及生物廊道内的林地", "其他按照国家规定不得种植的林地"]⟩
theorem rule_2e4d9cf7473b_18 (e : Evidence) :
    confirmed check_2e4d9cf7473b_18 e = true ↔ e.sameCase = true ∧ e.common check_2e4d9cf7473b_18.head = .yes ∧
      (∃ s ∈ check_2e4d9cf7473b_18.items, matched check_2e4d9cf7473b_18 e s = true) ∧
      (requiresAll check_2e4d9cf7473b_18.mode = true → ∀ s ∈ check_2e4d9cf7473b_18.items, accounted check_2e4d9cf7473b_18 e s = true) :=
  confirmed_iff check_2e4d9cf7473b_18 e
set_option maxRecDepth 4096 in
example : tests check_2e4d9cf7473b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入省人民代表大会会议议程的各项议案、报告提出意见的；（二）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（三）对正在开展的具体执法活动、正在处理的具体案件提出意见的；（四）属于学术探讨、产品推介的；（五）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_94d34cf9a1e6_10 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入省人民代表大会会议议程的各项议案、报告提出意见的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "对正在开展的具体执法活动、正在处理的具体案件提出意见的", "属于学术探讨、产品推介的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_94d34cf9a1e6_10 (e : Evidence) :
    confirmed check_94d34cf9a1e6_10 e = true ↔ e.sameCase = true ∧ e.common check_94d34cf9a1e6_10.head = .yes ∧
      (∃ s ∈ check_94d34cf9a1e6_10.items, matched check_94d34cf9a1e6_10 e s = true) ∧
      (requiresAll check_94d34cf9a1e6_10.mode = true → ∀ s ∈ check_94d34cf9a1e6_10.items, accounted check_94d34cf9a1e6_10 e s = true) :=
  confirmed_iff check_94d34cf9a1e6_10 e
set_option maxRecDepth 4096 in
example : tests check_94d34cf9a1e6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第四条（节选）　符合以下条件的企业，到所在地市（州）以上人民政府科技行政部门申请，确认为科技企业：（一）在吉林省辖区内注册的企业；（二）以技术创新为主旨，以新产品研制、开发、生产和技术转让、技术咨询、技术服务为主要业务；（三）具有大专以上学历的人员占职工总数的比例不低于30%，直接从事研究开发的科技人员占职工总数的比例不低于10%；（四）资产负债率不超过70%，技术性收入占年总收入的20%以上，每年用于研究开发新技术、新产品的经费不低于销售额的3%（开业不足一年的新办科技企业不受此项限制）。
连续编号分项核对·列举事项的分项归属
-/
def check_8abb7fa66e9d_4 : Rule :=
  ⟨"符合以下条件的企业，到所在地市（州）以上人民政府科技行政部门申请，确认为科技企业：", .candidate, ["在吉林省辖区内注册的企业", "以技术创新为主旨，以新产品研制、开发、生产和技术转让、技术咨询、技术服务为主要业务", "具有大专以上学历的人员占职工总数的比例不低于30%，直接从事研究开发的科技人员占职工总数的比例不低于10%", "资产负债率不超过70%，技术性收入占年总收入的20%以上，每年用于研究开发新技术、新产品的经费不低于销售额的3%（开业不足一年的新办科技企业不受此项限制）"]⟩
theorem rule_8abb7fa66e9d_4 (e : Evidence) :
    confirmed check_8abb7fa66e9d_4 e = true ↔ e.sameCase = true ∧ e.common check_8abb7fa66e9d_4.head = .yes ∧
      (∃ s ∈ check_8abb7fa66e9d_4.items, matched check_8abb7fa66e9d_4 e s = true) ∧
      (requiresAll check_8abb7fa66e9d_4.mode = true → ∀ s ∈ check_8abb7fa66e9d_4.items, accounted check_8abb7fa66e9d_4 e s = true) :=
  confirmed_iff check_8abb7fa66e9d_4 e
set_option maxRecDepth 4096 in
example : tests check_8abb7fa66e9d_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十二条（节选）　科技企业享受下列优惠政策：（一）科技企业自确认之日起，对从事技术开发、技术转让和与之相关的技术咨询、技术服务的收入所得，免征营业税；（二）新创办的独立核算的主要从事技术咨询和技术服务的科技企业，自确认之日起，两年内免征企业所得税；（三）科技企业用于研究开发新产品、新技术、新工艺所发生的各项费用，全部计入管理费用。
连续编号分项核对·列举事项的分项归属
-/
def check_8abb7fa66e9d_12 : Rule :=
  ⟨"科技企业享受下列优惠政策：", .candidate, ["科技企业自确认之日起，对从事技术开发、技术转让和与之相关的技术咨询、技术服务的收入所得，免征营业税", "新创办的独立核算的主要从事技术咨询和技术服务的科技企业，自确认之日起，两年内免征企业所得税", "科技企业用于研究开发新产品、新技术、新工艺所发生的各项费用，全部计入管理费用"]⟩
theorem rule_8abb7fa66e9d_12 (e : Evidence) :
    confirmed check_8abb7fa66e9d_12 e = true ↔ e.sameCase = true ∧ e.common check_8abb7fa66e9d_12.head = .yes ∧
      (∃ s ∈ check_8abb7fa66e9d_12.items, matched check_8abb7fa66e9d_12 e s = true) ∧
      (requiresAll check_8abb7fa66e9d_12.mode = true → ∀ s ∈ check_8abb7fa66e9d_12.items, accounted check_8abb7fa66e9d_12 e s = true) :=
  confirmed_iff check_8abb7fa66e9d_12 e
set_option maxRecDepth 4096 in
example : tests check_8abb7fa66e9d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第三十一条（节选）　县级以上人民政府卫生主管部门查处保健用品生产经营违法行为时，可以行使下列职权：（一）进入违法生产经营场所现场检查；（二）调查违法生产经营情况；（三）查阅、复制有关合同、发票、账簿以及其他有关资料；（四）查封或者暂扣不合格的和其他对人体有严重危害的保健用品，以及用于生产经营该产品的原料、包装物、生产工具。
连续编号分项核对·列举事项的分项归属
-/
def check_ab354f853351_31 : Rule :=
  ⟨"县级以上人民政府卫生主管部门查处保健用品生产经营违法行为时，可以行使下列职权：", .candidate, ["进入违法生产经营场所现场检查", "调查违法生产经营情况", "查阅、复制有关合同、发票、账簿以及其他有关资料", "查封或者暂扣不合格的和其他对人体有严重危害的保健用品，以及用于生产经营该产品的原料、包装物、生产工具"]⟩
theorem rule_ab354f853351_31 (e : Evidence) :
    confirmed check_ab354f853351_31 e = true ↔ e.sameCase = true ∧ e.common check_ab354f853351_31.head = .yes ∧
      (∃ s ∈ check_ab354f853351_31.items, matched check_ab354f853351_31 e s = true) ∧
      (requiresAll check_ab354f853351_31.mode = true → ∀ s ∈ check_ab354f853351_31.items, accounted check_ab354f853351_31 e s = true) :=
  confirmed_iff check_ab354f853351_31 e
set_option maxRecDepth 4096 in
example : tests check_ab354f853351_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十条（节选）　农村审计机构对下列单位进行审计监督：（一）农村集体经济组织，代行农村集体经济组织职能的村民委员会、居民委员会（社区）、村民小组；（二）农村集体经济组织所属企业；（三）两个以上农村集体经济组织共同开办的经济联合体；（四）以农村集体资产全资经营或者控股经营的合作社、协会等经济组织。
连续编号分项核对·列举事项的分项归属
-/
def check_533c0384460f_10 : Rule :=
  ⟨"农村审计机构对下列单位进行审计监督：", .candidate, ["农村集体经济组织，代行农村集体经济组织职能的村民委员会、居民委员会（社区）、村民小组", "农村集体经济组织所属企业", "两个以上农村集体经济组织共同开办的经济联合体", "以农村集体资产全资经营或者控股经营的合作社、协会等经济组织"]⟩
theorem rule_533c0384460f_10 (e : Evidence) :
    confirmed check_533c0384460f_10 e = true ↔ e.sameCase = true ∧ e.common check_533c0384460f_10.head = .yes ∧
      (∃ s ∈ check_533c0384460f_10.items, matched check_533c0384460f_10 e s = true) ∧
      (requiresAll check_533c0384460f_10.mode = true → ∀ s ∈ check_533c0384460f_10.items, accounted check_533c0384460f_10 e s = true) :=
  confirmed_iff check_533c0384460f_10 e
set_option maxRecDepth 4096 in
example : tests check_533c0384460f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十三条（节选）　农村审计机构对有关部门、单位和组织涉及农民负担的事项是否存在下列情形进行审计监督：（一）违法违规向农民、农村集体经济组织以及合作社、家庭农场等新型经营主体收取行政事业性收费、农业生产性费用、集资、罚款的；（二）应由政府承担的农村公共基础设施、公共服务费用和所需劳务，转嫁给农民或者农村集体经济组织的；（三）经营性服务中强行收费、搭车收费以及摊派项目配套资金、人员经费、捐助赞助的；（四）落实补贴、补助、补偿等惠农政策过程中要求缴纳有关费用或者索取好处费的；（五）截留、挪用或者代扣代缴有关费用、配售商品的；（六）增加农民负担的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_533c0384460f_13 : Rule :=
  ⟨"农村审计机构对有关部门、单位和组织涉及农民负担的事项是否存在下列情形进行审计监督：", .candidate, ["违法违规向农民、农村集体经济组织以及合作社、家庭农场等新型经营主体收取行政事业性收费、农业生产性费用、集资、罚款的", "应由政府承担的农村公共基础设施、公共服务费用和所需劳务，转嫁给农民或者农村集体经济组织的", "经营性服务中强行收费、搭车收费以及摊派项目配套资金、人员经费、捐助赞助的", "落实补贴、补助、补偿等惠农政策过程中要求缴纳有关费用或者索取好处费的", "截留、挪用或者代扣代缴有关费用、配售商品的", "增加农民负担的其他情形"]⟩
theorem rule_533c0384460f_13 (e : Evidence) :
    confirmed check_533c0384460f_13 e = true ↔ e.sameCase = true ∧ e.common check_533c0384460f_13.head = .yes ∧
      (∃ s ∈ check_533c0384460f_13.items, matched check_533c0384460f_13 e s = true) ∧
      (requiresAll check_533c0384460f_13.mode = true → ∀ s ∈ check_533c0384460f_13.items, accounted check_533c0384460f_13 e s = true) :=
  confirmed_iff check_533c0384460f_13 e
set_option maxRecDepth 4096 in
example : tests check_533c0384460f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十五条（节选）　承包合同中规定的发包方向承包方收取承包款项的时间，分别按下列三种情况确定：（一）对实行平均承包耕地等生产资料的，必须在一个生产周期结束之后；（二）将平均承包的生产资料转移给第三者承包的，可以在一个生产周期结束之前；（三）承包非平均承包的生产资料的，要在一个生产周期结束之前。
连续编号分项核对·列举事项的分项归属
-/
def check_4d9ebb1a4ac5_15 : Rule :=
  ⟨"承包合同中规定的发包方向承包方收取承包款项的时间，分别按下列三种情况确定：", .candidate, ["对实行平均承包耕地等生产资料的，必须在一个生产周期结束之后", "将平均承包的生产资料转移给第三者承包的，可以在一个生产周期结束之前", "承包非平均承包的生产资料的，要在一个生产周期结束之前"]⟩
theorem rule_4d9ebb1a4ac5_15 (e : Evidence) :
    confirmed check_4d9ebb1a4ac5_15 e = true ↔ e.sameCase = true ∧ e.common check_4d9ebb1a4ac5_15.head = .yes ∧
      (∃ s ∈ check_4d9ebb1a4ac5_15.items, matched check_4d9ebb1a4ac5_15 e s = true) ∧
      (requiresAll check_4d9ebb1a4ac5_15.mode = true → ∀ s ∈ check_4d9ebb1a4ac5_15.items, accounted check_4d9ebb1a4ac5_15 e s = true) :=
  confirmed_iff check_4d9ebb1a4ac5_15 e
set_option maxRecDepth 4096 in
example : tests check_4d9ebb1a4ac5_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十九条（节选）　县级以上人民政府农业农村主管部门、其他有关部门和组织对本行政区域内的农民专业合作社的建设与发展提供下列指导、服务：（一）指导农民专业合作社制定章程及相关的管理制度，引导农民专业合作社完善运行机制；（二）开展相关法律、法规的宣传教育，指导农民专业合作社依法经营；（三）引导农民专业合作社开展标准化生产和规模化经营；（四）鼓励和支持农民专业合作社运用电子商务、农产品展销会等营销方式，宣传、推介农产品；（五）组织开展农民专业合作社各类人员专业知识和技术培训；（六）协调解决农民专业合作社生产经营过程中的困难和问题。
连续编号分项核对·列举事项的分项归属
-/
def check_9b3e29d2d188_29 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门、其他有关部门和组织对本行政区域内的农民专业合作社的建设与发展提供下列指导、服务：", .candidate, ["指导农民专业合作社制定章程及相关的管理制度，引导农民专业合作社完善运行机制", "开展相关法律、法规的宣传教育，指导农民专业合作社依法经营", "引导农民专业合作社开展标准化生产和规模化经营", "鼓励和支持农民专业合作社运用电子商务、农产品展销会等营销方式，宣传、推介农产品", "组织开展农民专业合作社各类人员专业知识和技术培训", "协调解决农民专业合作社生产经营过程中的困难和问题"]⟩
theorem rule_9b3e29d2d188_29 (e : Evidence) :
    confirmed check_9b3e29d2d188_29 e = true ↔ e.sameCase = true ∧ e.common check_9b3e29d2d188_29.head = .yes ∧
      (∃ s ∈ check_9b3e29d2d188_29.items, matched check_9b3e29d2d188_29 e s = true) ∧
      (requiresAll check_9b3e29d2d188_29.mode = true → ∀ s ∈ check_9b3e29d2d188_29.items, accounted check_9b3e29d2d188_29 e s = true) :=
  confirmed_iff check_9b3e29d2d188_29 e
set_option maxRecDepth 4096 in
example : tests check_9b3e29d2d188_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第三十八条（节选）　县级以上人民政府应当鼓励金融机构采取下列措施，为农民专业合作社提供金融服务：（一）将农民专业合作社法人授信与农民专业合作社成员授信结合，为农民专业合作社融资提供支持；（二）支持金融机构开展涉农金融产品创新，为农民专业合作社及其成员提供金融服务；（三）积极开展权利质押贷款和抵押贷款；（四）其他有关措施。
连续编号分项核对·列举事项的分项归属
-/
def check_9b3e29d2d188_38 : Rule :=
  ⟨"县级以上人民政府应当鼓励金融机构采取下列措施，为农民专业合作社提供金融服务：", .candidate, ["将农民专业合作社法人授信与农民专业合作社成员授信结合，为农民专业合作社融资提供支持", "支持金融机构开展涉农金融产品创新，为农民专业合作社及其成员提供金融服务", "积极开展权利质押贷款和抵押贷款", "其他有关措施"]⟩
theorem rule_9b3e29d2d188_38 (e : Evidence) :
    confirmed check_9b3e29d2d188_38 e = true ↔ e.sameCase = true ∧ e.common check_9b3e29d2d188_38.head = .yes ∧
      (∃ s ∈ check_9b3e29d2d188_38.items, matched check_9b3e29d2d188_38 e s = true) ∧
      (requiresAll check_9b3e29d2d188_38.mode = true → ∀ s ∈ check_9b3e29d2d188_38.items, accounted check_9b3e29d2d188_38 e s = true) :=
  confirmed_iff check_9b3e29d2d188_38 e
set_option maxRecDepth 4096 in
example : tests check_9b3e29d2d188_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第八条（节选）　劳动保障主管部门对下列情况实施监察：（一）用人单位遵守招用人员规定的情况；（二）用人单位遵守工作时间和休息、休假规定的情况；（三）用人单位遵守职业培训规定的情况；（四）用人单位遵守女职工和未成年工特殊保护规定的情况；（五）用人单位遵守禁止使用童工规定的情况；（六）用人单位制定劳动保障内部规章制度的情况；（七）用人单位与劳动者订立、履行、终止或者解除劳动合同的情况；（八）用人单位与工会或者职工代表订立、履行集体合同的情况；（九）用人单位支付劳动者工资和执行最低工资标准的情况；（十）用人单位社会保险登记、申报和缴费的情况；（十一）职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定的规定的情况；（十二）劳动保障法律、法规规定的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_83574a9fca6b_8 : Rule :=
  ⟨"劳动保障主管部门对下列情况实施监察：", .candidate, ["用人单位遵守招用人员规定的情况", "用人单位遵守工作时间和休息、休假规定的情况", "用人单位遵守职业培训规定的情况", "用人单位遵守女职工和未成年工特殊保护规定的情况", "用人单位遵守禁止使用童工规定的情况", "用人单位制定劳动保障内部规章制度的情况", "用人单位与劳动者订立、履行、终止或者解除劳动合同的情况", "用人单位与工会或者职工代表订立、履行集体合同的情况", "用人单位支付劳动者工资和执行最低工资标准的情况", "用人单位社会保险登记、申报和缴费的情况", "职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定的规定的情况", "劳动保障法律、法规规定的其他内容"]⟩
theorem rule_83574a9fca6b_8 (e : Evidence) :
    confirmed check_83574a9fca6b_8 e = true ↔ e.sameCase = true ∧ e.common check_83574a9fca6b_8.head = .yes ∧
      (∃ s ∈ check_83574a9fca6b_8.items, matched check_83574a9fca6b_8 e s = true) ∧
      (requiresAll check_83574a9fca6b_8.mode = true → ∀ s ∈ check_83574a9fca6b_8.items, accounted check_83574a9fca6b_8 e s = true) :=
  confirmed_iff check_83574a9fca6b_8 e
set_option maxRecDepth 4096 in
example : tests check_83574a9fca6b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十条（节选）　劳动保障监察人员在履行监督检查职责时，有下列权力：（一）进入用人单位和就业中介服务机构进行监督检查；（二）要求用人单位、就业中介服务机构和个人提供有关文件资料，询问有关人员，并可以记录、录音、录像、照相和复制有关资料；（三）对事实清楚、证据确凿、情节简单可当场予以处罚的违反劳动保障法律、法规的行为予以制止和纠正。
连续编号分项核对·列举事项的分项归属
-/
def check_83574a9fca6b_10 : Rule :=
  ⟨"劳动保障监察人员在履行监督检查职责时，有下列权力：", .candidate, ["进入用人单位和就业中介服务机构进行监督检查", "要求用人单位、就业中介服务机构和个人提供有关文件资料，询问有关人员，并可以记录、录音、录像、照相和复制有关资料", "对事实清楚、证据确凿、情节简单可当场予以处罚的违反劳动保障法律、法规的行为予以制止和纠正"]⟩
theorem rule_83574a9fca6b_10 (e : Evidence) :
    confirmed check_83574a9fca6b_10 e = true ↔ e.sameCase = true ∧ e.common check_83574a9fca6b_10.head = .yes ∧
      (∃ s ∈ check_83574a9fca6b_10.items, matched check_83574a9fca6b_10 e s = true) ∧
      (requiresAll check_83574a9fca6b_10.mode = true → ∀ s ∈ check_83574a9fca6b_10.items, accounted check_83574a9fca6b_10 e s = true) :=
  confirmed_iff check_83574a9fca6b_10 e
set_option maxRecDepth 4096 in
example : tests check_83574a9fca6b_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十九条（节选）　案件调查终结时，劳动保障主管部门应当依照下列规定分别作出处理：（一）违法情节轻微的，责令限期改正；（二）依法应当给予行政处罚的，按照有关法律、法规的规定作出行政处罚决定；构成犯罪的，移送司法机关处理；（三）违反劳动保障法律、法规的事实不存在的，应当立即销案。
连续编号分项核对·列举事项的分项归属
-/
def check_83574a9fca6b_19 : Rule :=
  ⟨"案件调查终结时，劳动保障主管部门应当依照下列规定分别作出处理：", .candidate, ["违法情节轻微的，责令限期改正", "依法应当给予行政处罚的，按照有关法律、法规的规定作出行政处罚决定；构成犯罪的，移送司法机关处理", "违反劳动保障法律、法规的事实不存在的，应当立即销案"]⟩
theorem rule_83574a9fca6b_19 (e : Evidence) :
    confirmed check_83574a9fca6b_19 e = true ↔ e.sameCase = true ∧ e.common check_83574a9fca6b_19.head = .yes ∧
      (∃ s ∈ check_83574a9fca6b_19.items, matched check_83574a9fca6b_19 e s = true) ∧
      (requiresAll check_83574a9fca6b_19.mode = true → ∀ s ∈ check_83574a9fca6b_19.items, accounted check_83574a9fca6b_19 e s = true) :=
  confirmed_iff check_83574a9fca6b_19 e
set_option maxRecDepth 4096 in
example : tests check_83574a9fca6b_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十六条（节选）　劳动合同除应当具备本条例第十五条规定的条款外，还可以订立以下条款：（一）试用期；（二）培训；（三）保密事项；（四）补充保险和福利待遇；（五）其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3d8c3a79e706_16 : Rule :=
  ⟨"劳动合同除应当具备本条例第十五条规定的条款外，还可以订立以下条款：", .candidate, ["试用期", "培训", "保密事项", "补充保险和福利待遇", "其他事项"]⟩
theorem rule_3d8c3a79e706_16 (e : Evidence) :
    confirmed check_3d8c3a79e706_16 e = true ↔ e.sameCase = true ∧ e.common check_3d8c3a79e706_16.head = .yes ∧
      (∃ s ∈ check_3d8c3a79e706_16.items, matched check_3d8c3a79e706_16 e s = true) ∧
      (requiresAll check_3d8c3a79e706_16.mode = true → ∀ s ∈ check_3d8c3a79e706_16.items, accounted check_3d8c3a79e706_16 e s = true) :=
  confirmed_iff check_3d8c3a79e706_16 e
set_option maxRecDepth 4096 in
example : tests check_3d8c3a79e706_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二十七条（节选）　劳动合同期满，劳动者在本单位患职业病或者因工负伤被确认丧失或者部分丧失劳动能力的，劳动合同按下列规定执行：（一）被鉴定为一级至四级伤残的，用人单位不得与劳动者终止劳动合同，劳动合同应当延续至其法定退休年龄为止；（二）被鉴定为五级、六级伤残的，经劳动者本人提出，可以与用人单位终止劳动合同，由用人单位支付一次性工伤医疗补助金和伤残就业补助金；（三）被鉴定为七级至十级伤残的，劳动合同可以终止，并由用人单位按照有关规定支付一次性工伤医疗补助金和伤残就业补助金。
连续编号分项核对·列举事项的分项归属
-/
def check_3d8c3a79e706_27 : Rule :=
  ⟨"劳动合同期满，劳动者在本单位患职业病或者因工负伤被确认丧失或者部分丧失劳动能力的，劳动合同按下列规定执行：", .candidate, ["被鉴定为一级至四级伤残的，用人单位不得与劳动者终止劳动合同，劳动合同应当延续至其法定退休年龄为止", "被鉴定为五级、六级伤残的，经劳动者本人提出，可以与用人单位终止劳动合同，由用人单位支付一次性工伤医疗补助金和伤残就业补助金", "被鉴定为七级至十级伤残的，劳动合同可以终止，并由用人单位按照有关规定支付一次性工伤医疗补助金和伤残就业补助金"]⟩
theorem rule_3d8c3a79e706_27 (e : Evidence) :
    confirmed check_3d8c3a79e706_27 e = true ↔ e.sameCase = true ∧ e.common check_3d8c3a79e706_27.head = .yes ∧
      (∃ s ∈ check_3d8c3a79e706_27.items, matched check_3d8c3a79e706_27 e s = true) ∧
      (requiresAll check_3d8c3a79e706_27.mode = true → ∀ s ∈ check_3d8c3a79e706_27.items, accounted check_3d8c3a79e706_27 e s = true) :=
  confirmed_iff check_3d8c3a79e706_27 e
set_option maxRecDepth 4096 in
example : tests check_3d8c3a79e706_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二条（节选）　本条例所称窃电是指电力用户采用下列非法方式侵占、使用电能的行为：（一）擅自在供电企业或者其他单位、个人的供、用电设施上接线用电的；（二）绕越供电企业用电计量装置用电的；（三）伪造或者开启用电计量装置封印用电的；（四）故意损坏用电计量装置或者故意使其计量减少、失效的；（五）使用使计量装置失准的装置，造成电量计量减少或者停止的；（六）故意删除、修改供电企业电费计量信息系统中存储、处理或者传输的数据和应用程序用电的；（七）未安装用电计量装置的临时用户，在供、用电双方约定的时间和容量以外用电的；（八）采用其他方式窃电的。
连续编号分项核对·列举事项的分项归属
-/
def check_43d2f3050348_2 : Rule :=
  ⟨"本条例所称窃电是指电力用户采用下列非法方式侵占、使用电能的行为：", .candidate, ["擅自在供电企业或者其他单位、个人的供、用电设施上接线用电的", "绕越供电企业用电计量装置用电的", "伪造或者开启用电计量装置封印用电的", "故意损坏用电计量装置或者故意使其计量减少、失效的", "使用使计量装置失准的装置，造成电量计量减少或者停止的", "故意删除、修改供电企业电费计量信息系统中存储、处理或者传输的数据和应用程序用电的", "未安装用电计量装置的临时用户，在供、用电双方约定的时间和容量以外用电的", "采用其他方式窃电的"]⟩
theorem rule_43d2f3050348_2 (e : Evidence) :
    confirmed check_43d2f3050348_2 e = true ↔ e.sameCase = true ∧ e.common check_43d2f3050348_2.head = .yes ∧
      (∃ s ∈ check_43d2f3050348_2.items, matched check_43d2f3050348_2 e s = true) ∧
      (requiresAll check_43d2f3050348_2.mode = true → ∀ s ∈ check_43d2f3050348_2.items, accounted check_43d2f3050348_2 e s = true) :=
  confirmed_iff check_43d2f3050348_2 e
set_option maxRecDepth 4096 in
example : tests check_43d2f3050348_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十一条（节选）　中断供电应当符合下列条件，并事先通知用户：（一）采取了防范设备损失和人身伤害的措施；（二）不影响社会公共利益或者危害社会公共安全；（三）不影响其他用户正常用电。
连续编号分项核对·逐项要求的履行记录
-/
def check_43d2f3050348_21 : Rule :=
  ⟨"中断供电应当符合下列条件，并事先通知用户：", .duty, ["采取了防范设备损失和人身伤害的措施", "不影响社会公共利益或者危害社会公共安全", "不影响其他用户正常用电"]⟩
theorem rule_43d2f3050348_21 (e : Evidence) :
    confirmed check_43d2f3050348_21 e = true ↔ e.sameCase = true ∧ e.common check_43d2f3050348_21.head = .yes ∧
      (∃ s ∈ check_43d2f3050348_21.items, matched check_43d2f3050348_21 e s = true) ∧
      (requiresAll check_43d2f3050348_21.mode = true → ∀ s ∈ check_43d2f3050348_21.items, accounted check_43d2f3050348_21 e s = true) :=
  confirmed_iff check_43d2f3050348_21 e
set_option maxRecDepth 4096 in
example : tests check_43d2f3050348_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十八条（节选）　县级人民政府古树名木主管部门应当按照以下规定确定古树名木的日常养护责任人：（一）机关、团体、企业事业单位用地范围内的古树名木，由其所在单位负责养护；（二）机场、铁路、公路、江河堤坝和水库湖渠用地范围内的古树名木，由其管理单位负责养护；（三）文物保护单位、宗教活动场所用地范围内的古树名木，由其管理单位负责养护；（四）国家重点林区、自然保护区用地范围内的古树名木，由其管理单位或者管理机构负责养护；（五）城市道路、街巷、公园、广场以及其他公共设施用地范围内的古树名木，由其管理单位负责养护；城市居民庭院、住宅小区用地范围内的古树名木，实行物业管理的，由物业服务人负责养护，未实行物业管理的，由街道办事处、乡镇人民政府负责养护；（六）乡镇公共设施用地范围内的古树名木，由乡镇人民政府负责养护；农村承包的林地上的古树名木，由承包方负责养护；农村宅基地上的古树名木，由宅基地使用权人负责养护；农村其他土地上的古树名木，由村民委员会或者村民小组负责养护；（七）个人所有的古树名木，由个人负责养护。
连续编号分项核对·列举事项的分项归属
-/
def check_0a1b5ce57a17_18 : Rule :=
  ⟨"县级人民政府古树名木主管部门应当按照以下规定确定古树名木的日常养护责任人：", .candidate, ["机关、团体、企业事业单位用地范围内的古树名木，由其所在单位负责养护", "机场、铁路、公路、江河堤坝和水库湖渠用地范围内的古树名木，由其管理单位负责养护", "文物保护单位、宗教活动场所用地范围内的古树名木，由其管理单位负责养护", "国家重点林区、自然保护区用地范围内的古树名木，由其管理单位或者管理机构负责养护", "城市道路、街巷、公园、广场以及其他公共设施用地范围内的古树名木，由其管理单位负责养护；城市居民庭院、住宅小区用地范围内的古树名木，实行物业管理的，由物业服务人负责养护，未实行物业管理的，由街道办事处、乡镇人民政府负责养护", "乡镇公共设施用地范围内的古树名木，由乡镇人民政府负责养护；农村承包的林地上的古树名木，由承包方负责养护；农村宅基地上的古树名木，由宅基地使用权人负责养护；农村其他土地上的古树名木，由村民委员会或者村民小组负责养护", "个人所有的古树名木，由个人负责养护"]⟩
theorem rule_0a1b5ce57a17_18 (e : Evidence) :
    confirmed check_0a1b5ce57a17_18 e = true ↔ e.sameCase = true ∧ e.common check_0a1b5ce57a17_18.head = .yes ∧
      (∃ s ∈ check_0a1b5ce57a17_18.items, matched check_0a1b5ce57a17_18 e s = true) ∧
      (requiresAll check_0a1b5ce57a17_18.mode = true → ∀ s ∈ check_0a1b5ce57a17_18.items, accounted check_0a1b5ce57a17_18 e s = true) :=
  confirmed_iff check_0a1b5ce57a17_18 e
set_option maxRecDepth 4096 in
example : tests check_0a1b5ce57a17_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十六条（节选）　制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请常委会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人大及其常委会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_cb0b626188a9_36 : Rule :=
  ⟨"制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请常委会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人大及其常委会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_cb0b626188a9_36 (e : Evidence) :
    confirmed check_cb0b626188a9_36 e = true ↔ e.sameCase = true ∧ e.common check_cb0b626188a9_36.head = .yes ∧
      (∃ s ∈ check_cb0b626188a9_36.items, matched check_cb0b626188a9_36 e s = true) ∧
      (requiresAll check_cb0b626188a9_36.mode = true → ∀ s ∈ check_cb0b626188a9_36.items, accounted check_cb0b626188a9_36 e s = true) :=
  confirmed_iff check_cb0b626188a9_36 e
set_option maxRecDepth 4096 in
example : tests check_cb0b626188a9_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十四条（节选）　本章有关规定中，有下列情形的，可以保留或者使用繁体字、异体字：（一）文物古迹；（二）姓氏中的异体字；（三）书法、篆刻、绘画等艺术作品；（四）题词和招牌的手书字；（五）研究、整理、出版古代典籍和历史档案；（六）特殊的出版、教学、研究用字；（七）经国务院有关部门批准的特殊情况。
连续编号分项核对·列举事项的分项归属
-/
def check_df63dd0f45c9_14 : Rule :=
  ⟨"本章有关规定中，有下列情形的，可以保留或者使用繁体字、异体字：", .candidate, ["文物古迹", "姓氏中的异体字", "书法、篆刻、绘画等艺术作品", "题词和招牌的手书字", "研究、整理、出版古代典籍和历史档案", "特殊的出版、教学、研究用字", "经国务院有关部门批准的特殊情况"]⟩
theorem rule_df63dd0f45c9_14 (e : Evidence) :
    confirmed check_df63dd0f45c9_14 e = true ↔ e.sameCase = true ∧ e.common check_df63dd0f45c9_14.head = .yes ∧
      (∃ s ∈ check_df63dd0f45c9_14.items, matched check_df63dd0f45c9_14 e s = true) ∧
      (requiresAll check_df63dd0f45c9_14.mode = true → ∀ s ∈ check_df63dd0f45c9_14.items, accounted check_df63dd0f45c9_14 e s = true) :=
  confirmed_iff check_df63dd0f45c9_14 e
set_option maxRecDepth 4096 in
example : tests check_df63dd0f45c9_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十条（节选）　省土地行政主管部门管辖全省行政区域内的下列案件:（一）非法占用土地面积在省级审批权限以上（含本级）的案件；（二）市、州一级超越权限非法批准占用土地的案件；（三）在全省范围内有重大影响的案件；（四）省人民政府和国家土地管理局交办的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_f912aa76fab2_10 : Rule :=
  ⟨"省土地行政主管部门管辖全省行政区域内的下列案件:", .candidate, ["非法占用土地面积在省级审批权限以上（含本级）的案件", "市、州一级超越权限非法批准占用土地的案件", "在全省范围内有重大影响的案件", "省人民政府和国家土地管理局交办的案件"]⟩
theorem rule_f912aa76fab2_10 (e : Evidence) :
    confirmed check_f912aa76fab2_10 e = true ↔ e.sameCase = true ∧ e.common check_f912aa76fab2_10.head = .yes ∧
      (∃ s ∈ check_f912aa76fab2_10.items, matched check_f912aa76fab2_10 e s = true) ∧
      (requiresAll check_f912aa76fab2_10.mode = true → ∀ s ∈ check_f912aa76fab2_10.items, accounted check_f912aa76fab2_10 e s = true) :=
  confirmed_iff check_f912aa76fab2_10 e
set_option maxRecDepth 4096 in
example : tests check_f912aa76fab2_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十一条（节选）　市、州土地行政主管部门管辖本行政区域内的下列案件:（一）非法占用土地面积在市、州一级审批权限内的案件；（二）县（市）一级超越权限非法批准占用土地的案件；（三）在本行政区域内有重大影响的案件；（四）同级人民政府和上级土地行政主管部门交办的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_f912aa76fab2_11 : Rule :=
  ⟨"市、州土地行政主管部门管辖本行政区域内的下列案件:", .candidate, ["非法占用土地面积在市、州一级审批权限内的案件", "县（市）一级超越权限非法批准占用土地的案件", "在本行政区域内有重大影响的案件", "同级人民政府和上级土地行政主管部门交办的案件"]⟩
theorem rule_f912aa76fab2_11 (e : Evidence) :
    confirmed check_f912aa76fab2_11 e = true ↔ e.sameCase = true ∧ e.common check_f912aa76fab2_11.head = .yes ∧
      (∃ s ∈ check_f912aa76fab2_11.items, matched check_f912aa76fab2_11 e s = true) ∧
      (requiresAll check_f912aa76fab2_11.mode = true → ∀ s ∈ check_f912aa76fab2_11.items, accounted check_f912aa76fab2_11 e s = true) :=
  confirmed_iff check_f912aa76fab2_11 e
set_option maxRecDepth 4096 in
example : tests check_f912aa76fab2_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十二条（节选）　县（市）土地行政主管部门管辖本行政区域内的下列案件:（一）县（市）一级审批权限内的非法占用土地案件；（二）同级人民政府和上级土地行政主管部门交办的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_f912aa76fab2_12 : Rule :=
  ⟨"县（市）土地行政主管部门管辖本行政区域内的下列案件:", .candidate, ["县（市）一级审批权限内的非法占用土地案件", "同级人民政府和上级土地行政主管部门交办的案件"]⟩
theorem rule_f912aa76fab2_12 (e : Evidence) :
    confirmed check_f912aa76fab2_12 e = true ↔ e.sameCase = true ∧ e.common check_f912aa76fab2_12.head = .yes ∧
      (∃ s ∈ check_f912aa76fab2_12.items, matched check_f912aa76fab2_12 e s = true) ∧
      (requiresAll check_f912aa76fab2_12.mode = true → ∀ s ∈ check_f912aa76fab2_12.items, accounted check_f912aa76fab2_12 e s = true) :=
  confirmed_iff check_f912aa76fab2_12 e
set_option maxRecDepth 4096 in
example : tests check_f912aa76fab2_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二十八条（节选）　地方金融监督管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反相关监管要求的行为或者存在其他风险隐患的，可以采取下列措施：（一）约谈法定代表人、实际控制人、主要股东、董事、监事、高级管理人员或者有关工作人员，要求对业务活动以及风险状况等事项作出说明；（二）进行窗口指导；（三）责令公开说明或者定期报告；（四）提示经营风险或者相关人员任职风险；（五）通报有关部门或者单位对该地方金融组织予以重点关注，进行风险提示；（六）依法依规可以采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3654ed5b08b4_28 : Rule :=
  ⟨"地方金融监督管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反相关监管要求的行为或者存在其他风险隐患的，可以采取下列措施：", .candidate, ["约谈法定代表人、实际控制人、主要股东、董事、监事、高级管理人员或者有关工作人员，要求对业务活动以及风险状况等事项作出说明", "进行窗口指导", "责令公开说明或者定期报告", "提示经营风险或者相关人员任职风险", "通报有关部门或者单位对该地方金融组织予以重点关注，进行风险提示", "依法依规可以采取的其他措施"]⟩
theorem rule_3654ed5b08b4_28 (e : Evidence) :
    confirmed check_3654ed5b08b4_28 e = true ↔ e.sameCase = true ∧ e.common check_3654ed5b08b4_28.head = .yes ∧
      (∃ s ∈ check_3654ed5b08b4_28.items, matched check_3654ed5b08b4_28 e s = true) ∧
      (requiresAll check_3654ed5b08b4_28.mode = true → ∀ s ∈ check_3654ed5b08b4_28.items, accounted check_3654ed5b08b4_28 e s = true) :=
  confirmed_iff check_3654ed5b08b4_28 e
set_option maxRecDepth 4096 in
example : tests check_3654ed5b08b4_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二十条（节选）　从事地方铁路运营应当具备下列条件:（一）有与经营活动相适应的铁路客、货运输的站场、设施、设备；（二）有与经营活动相适应的管理、组织指挥机构；（三）有与经营活动相适应的技术人员；（四）符合国家和省关于疾病预防、公共卫生、安全运输的有关规定；（五）有健全的运营安全管理制度。
连续编号分项核对·逐项要求的履行记录
-/
def check_3e23d8a78fae_20 : Rule :=
  ⟨"从事地方铁路运营应当具备下列条件:", .duty, ["有与经营活动相适应的铁路客、货运输的站场、设施、设备", "有与经营活动相适应的管理、组织指挥机构", "有与经营活动相适应的技术人员", "符合国家和省关于疾病预防、公共卫生、安全运输的有关规定", "有健全的运营安全管理制度"]⟩
theorem rule_3e23d8a78fae_20 (e : Evidence) :
    confirmed check_3e23d8a78fae_20 e = true ↔ e.sameCase = true ∧ e.common check_3e23d8a78fae_20.head = .yes ∧
      (∃ s ∈ check_3e23d8a78fae_20.items, matched check_3e23d8a78fae_20 e s = true) ∧
      (requiresAll check_3e23d8a78fae_20.mode = true → ∀ s ∈ check_3e23d8a78fae_20.items, accounted check_3e23d8a78fae_20 e s = true) :=
  confirmed_iff check_3e23d8a78fae_20 e
set_option maxRecDepth 4096 in
example : tests check_3e23d8a78fae_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十三条（节选）　地质灾害防治规划包括以下内容:（一）地质灾害现状和发展趋势预测；（二）地质灾害的防治原则和目标；（三）地质灾害易发区、重点防治区；（四）地质灾害防治项目和资金筹措；（五）地质灾害防治措施等。
连续编号分项核对·列举事项的分项归属
-/
def check_2d8205710ad5_13 : Rule :=
  ⟨"地质灾害防治规划包括以下内容:", .candidate, ["地质灾害现状和发展趋势预测", "地质灾害的防治原则和目标", "地质灾害易发区、重点防治区", "地质灾害防治项目和资金筹措", "地质灾害防治措施等"]⟩
theorem rule_2d8205710ad5_13 (e : Evidence) :
    confirmed check_2d8205710ad5_13 e = true ↔ e.sameCase = true ∧ e.common check_2d8205710ad5_13.head = .yes ∧
      (∃ s ∈ check_2d8205710ad5_13.items, matched check_2d8205710ad5_13 e s = true) ∧
      (requiresAll check_2d8205710ad5_13.mode = true → ∀ s ∈ check_2d8205710ad5_13.items, accounted check_2d8205710ad5_13 e s = true) :=
  confirmed_iff check_2d8205710ad5_13 e
set_option maxRecDepth 4096 in
example : tests check_2d8205710ad5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十九条（节选）　在地质灾害危险区内禁止下列行为:（一）在崩塌危险区内削坡、炸石和露天采矿；（二）在滑坡危险区内削坡、堆放渣石和弃土；（三）在地面沉降危险区内抽取地下水；（四）在地面塌陷危险区内采矿、取土、挖沙；（五）在泥石流危险区内采伐林木、堆放渣石和弃土；（六）在各类危险区内从事任何工程建设及其他可能引发地质灾害的活动。
连续编号分项核对·列举禁令的行为命中
-/
def check_2d8205710ad5_19 : Rule :=
  ⟨"在地质灾害危险区内禁止下列行为:", .prohibited, ["在崩塌危险区内削坡、炸石和露天采矿", "在滑坡危险区内削坡、堆放渣石和弃土", "在地面沉降危险区内抽取地下水", "在地面塌陷危险区内采矿、取土、挖沙", "在泥石流危险区内采伐林木、堆放渣石和弃土", "在各类危险区内从事任何工程建设及其他可能引发地质灾害的活动"]⟩
theorem rule_2d8205710ad5_19 (e : Evidence) :
    confirmed check_2d8205710ad5_19 e = true ↔ e.sameCase = true ∧ e.common check_2d8205710ad5_19.head = .yes ∧
      (∃ s ∈ check_2d8205710ad5_19.items, matched check_2d8205710ad5_19 e s = true) ∧
      (requiresAll check_2d8205710ad5_19.mode = true → ∀ s ∈ check_2d8205710ad5_19.items, accounted check_2d8205710ad5_19 e s = true) :=
  confirmed_iff check_2d8205710ad5_19 e
set_option maxRecDepth 4096 in
example : tests check_2d8205710ad5_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十三条（节选）　责任区和责任人按照以下规定确定：（一）城市道路、广场、桥梁、地下通道和其他公用设施，由维修养护单位或者清洁作业单位根据职责分工负责；（二）实行物业管理的居住区由物业服务人负责，未实行物业管理的居住区由街道办事处或者社区居民委员会组织的专人负责；（三）文化、体育、娱乐、游览、公园、绿地、机场、车站、码头、停车场、商品交易、展览、宾馆、餐饮等公共场所，由经营管理者负责；（四）机关、社会团体、部队、企业、事业等单位的管理区域，由单位自行负责；（五）施工工地由施工单位负责，待建地由建设单位负责，缓建、停建工地没有施工单位的，由建设单位负责；（六）宗教活动场所由管理者负责；（七）穿越城市的铁路及其管理区域，由经营管理者负责；（八）河道及其沿岸，由管理者负责。
连续编号分项核对·列举事项的分项归属
-/
def check_fc175734a1ee_13 : Rule :=
  ⟨"责任区和责任人按照以下规定确定：", .candidate, ["城市道路、广场、桥梁、地下通道和其他公用设施，由维修养护单位或者清洁作业单位根据职责分工负责", "实行物业管理的居住区由物业服务人负责，未实行物业管理的居住区由街道办事处或者社区居民委员会组织的专人负责", "文化、体育、娱乐、游览、公园、绿地、机场、车站、码头、停车场、商品交易、展览、宾馆、餐饮等公共场所，由经营管理者负责", "机关、社会团体、部队、企业、事业等单位的管理区域，由单位自行负责", "施工工地由施工单位负责，待建地由建设单位负责，缓建、停建工地没有施工单位的，由建设单位负责", "宗教活动场所由管理者负责", "穿越城市的铁路及其管理区域，由经营管理者负责", "河道及其沿岸，由管理者负责"]⟩
theorem rule_fc175734a1ee_13 (e : Evidence) :
    confirmed check_fc175734a1ee_13 e = true ↔ e.sameCase = true ∧ e.common check_fc175734a1ee_13.head = .yes ∧
      (∃ s ∈ check_fc175734a1ee_13.items, matched check_fc175734a1ee_13 e s = true) ∧
      (requiresAll check_fc175734a1ee_13.mode = true → ∀ s ∈ check_fc175734a1ee_13.items, accounted check_fc175734a1ee_13 e s = true) :=
  confirmed_iff check_fc175734a1ee_13 e
set_option maxRecDepth 4096 in
example : tests check_fc175734a1ee_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第四条（节选）　根据产权性质，城市房产分为以下类别:（一）国有房产；（二）集体所有房产；（三）私有房产；（四）联营企业所有房产；（五）股份制企业所有房产；（六）香港特别行政区和澳门、台湾投资房产；（七）涉外房产；（八）其他房产。
连续编号分项核对·列举事项的分项归属
-/
def check_3c433f1e91c9_4 : Rule :=
  ⟨"根据产权性质，城市房产分为以下类别:", .candidate, ["国有房产", "集体所有房产", "私有房产", "联营企业所有房产", "股份制企业所有房产", "香港特别行政区和澳门、台湾投资房产", "涉外房产", "其他房产"]⟩
theorem rule_3c433f1e91c9_4 (e : Evidence) :
    confirmed check_3c433f1e91c9_4 e = true ↔ e.sameCase = true ∧ e.common check_3c433f1e91c9_4.head = .yes ∧
      (∃ s ∈ check_3c433f1e91c9_4.items, matched check_3c433f1e91c9_4 e s = true) ∧
      (requiresAll check_3c433f1e91c9_4.mode = true → ∀ s ∈ check_3c433f1e91c9_4.items, accounted check_3c433f1e91c9_4 e s = true) :=
  confirmed_iff check_3c433f1e91c9_4 e
set_option maxRecDepth 4096 in
example : tests check_3c433f1e91c9_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十二条（节选）　有下列情形之一的房屋不得出租:（一）未依法取得房屋权属证书的；（二）司法机关和行政机关依法查封或以其他法定形式限制房屋权利的；（三）权属有争议尚未解决的；（四）属于违法建筑的；（五）不符合安全标准的；（六）已抵押，未经抵押权人同意的；（七）违反公安、环保、卫生等主管部门有关规定的；（八）法律、法规规定禁止出租的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_3c433f1e91c9_22 : Rule :=
  ⟨"有下列情形之一的房屋不得出租:", .prohibited, ["未依法取得房屋权属证书的", "司法机关和行政机关依法查封或以其他法定形式限制房屋权利的", "权属有争议尚未解决的", "属于违法建筑的", "不符合安全标准的", "已抵押，未经抵押权人同意的", "违反公安、环保、卫生等主管部门有关规定的", "法律、法规规定禁止出租的其他情形"]⟩
theorem rule_3c433f1e91c9_22 (e : Evidence) :
    confirmed check_3c433f1e91c9_22 e = true ↔ e.sameCase = true ∧ e.common check_3c433f1e91c9_22.head = .yes ∧
      (∃ s ∈ check_3c433f1e91c9_22.items, matched check_3c433f1e91c9_22 e s = true) ∧
      (requiresAll check_3c433f1e91c9_22.mode = true → ∀ s ∈ check_3c433f1e91c9_22.items, accounted check_3c433f1e91c9_22 e s = true) :=
  confirmed_iff check_3c433f1e91c9_22 e
set_option maxRecDepth 4096 in
example : tests check_3c433f1e91c9_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十六条（节选）　矿山企业工会在维护职工安全生产合法权益方面，具有下列职责：（一）宣传矿山安全法律、法规，配合本单位教育职工遵纪守法；（二）组织职工监督有关矿山安全的法律、法规、规程和规范的落实情况，发现违反矿山安全法律、法规、规程和规范时，有权要求企业行政方面或者有关部门依法处理；（三）发现企业行政方面违章指挥、强令工人冒险作业或者在生产过程中发现重大事故隐患和职业危害，有权提出解决的建议，在危及职工的生命安全时，有权向企业行政方面建议组织职工撤离危险现场，企业必须作出处理决定，情况严重，企业不及时处理时，工会有权支持职工停止操作，撤离危险现场，职工工资和福利待遇不受影响；（四）在有关安全生产的会议上，提出意见和建议；（五）参加职工伤亡事故的调查和善后处理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_6661b50fcd3a_16 : Rule :=
  ⟨"矿山企业工会在维护职工安全生产合法权益方面，具有下列职责：", .role, ["宣传矿山安全法律、法规，配合本单位教育职工遵纪守法", "组织职工监督有关矿山安全的法律、法规、规程和规范的落实情况，发现违反矿山安全法律、法规、规程和规范时，有权要求企业行政方面或者有关部门依法处理", "发现企业行政方面违章指挥、强令工人冒险作业或者在生产过程中发现重大事故隐患和职业危害，有权提出解决的建议，在危及职工的生命安全时，有权向企业行政方面建议组织职工撤离危险现场，企业必须作出处理决定，情况严重，企业不及时处理时，工会有权支持职工停止操作，撤离危险现场，职工工资和福利待遇不受影响", "在有关安全生产的会议上，提出意见和建议", "参加职工伤亡事故的调查和善后处理"]⟩
theorem rule_6661b50fcd3a_16 (e : Evidence) :
    confirmed check_6661b50fcd3a_16 e = true ↔ e.sameCase = true ∧ e.common check_6661b50fcd3a_16.head = .yes ∧
      (∃ s ∈ check_6661b50fcd3a_16.items, matched check_6661b50fcd3a_16 e s = true) ∧
      (requiresAll check_6661b50fcd3a_16.mode = true → ∀ s ∈ check_6661b50fcd3a_16.items, accounted check_6661b50fcd3a_16 e s = true) :=
  confirmed_iff check_6661b50fcd3a_16 e
set_option maxRecDepth 4096 in
example : tests check_6661b50fcd3a_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十七条（节选）　矿山职工在安全生产方面，享有下列权利：（一）依法享受劳动安全卫生保护、休息休假和接受职业技能教育；（二）参加民主管理，向本单位提出有关安全生产的意见和建议，参与本单位安全生产制度的制订；（三）向有关部门反映本单位安全状况和存在的问题；（四）对违章指挥、强令冒险作业的，职工有权拒绝执行；对危害安全的错误决定和行为，职工有权提出批评、检举和控告；（五）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_6661b50fcd3a_17 : Rule :=
  ⟨"矿山职工在安全生产方面，享有下列权利：", .candidate, ["依法享受劳动安全卫生保护、休息休假和接受职业技能教育", "参加民主管理，向本单位提出有关安全生产的意见和建议，参与本单位安全生产制度的制订", "向有关部门反映本单位安全状况和存在的问题", "对违章指挥、强令冒险作业的，职工有权拒绝执行；对危害安全的错误决定和行为，职工有权提出批评、检举和控告", "法律、法规规定的其他权利"]⟩
theorem rule_6661b50fcd3a_17 (e : Evidence) :
    confirmed check_6661b50fcd3a_17 e = true ↔ e.sameCase = true ∧ e.common check_6661b50fcd3a_17.head = .yes ∧
      (∃ s ∈ check_6661b50fcd3a_17.items, matched check_6661b50fcd3a_17 e s = true) ∧
      (requiresAll check_6661b50fcd3a_17.mode = true → ∀ s ∈ check_6661b50fcd3a_17.items, accounted check_6661b50fcd3a_17 e s = true) :=
  confirmed_iff check_6661b50fcd3a_17 e
set_option maxRecDepth 4096 in
example : tests check_6661b50fcd3a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十条（节选）　机动车通过有交通信号灯控制的交叉路口，有下列行为之一的，处机动车驾驶人100元罚款:（一）在划有导向车道的路口，不按照指示方向驶出的；（二）准备进入环形路口的不让已在路口内的机动车先行的；（三）向左转弯时，不靠路口中心点左侧转弯的；（四）遇放行信号时，不依次通过的；（五）遇停止信号时，不依次停在停止线以外的，或者没有停止线的停在路口以内的；（六）向右转弯遇有同车道前车正在等候放行信号时，不依次停车等候的；（七）在没有方向指示信号灯的交叉路口，转弯的机动车不让直行的车辆或者行人先行；相对方向行驶的右转弯机动车不让左转弯车辆先行的。
连续编号分项核对·择一事由的触发
-/
def check_cf489207f45e_80 : Rule :=
  ⟨"机动车通过有交通信号灯控制的交叉路口，有下列行为之一的，处机动车驾驶人100元罚款:", .reason, ["在划有导向车道的路口，不按照指示方向驶出的", "准备进入环形路口的不让已在路口内的机动车先行的", "向左转弯时，不靠路口中心点左侧转弯的", "遇放行信号时，不依次通过的", "遇停止信号时，不依次停在停止线以外的，或者没有停止线的停在路口以内的", "向右转弯遇有同车道前车正在等候放行信号时，不依次停车等候的", "在没有方向指示信号灯的交叉路口，转弯的机动车不让直行的车辆或者行人先行；相对方向行驶的右转弯机动车不让左转弯车辆先行的"]⟩
theorem rule_cf489207f45e_80 (e : Evidence) :
    confirmed check_cf489207f45e_80 e = true ↔ e.sameCase = true ∧ e.common check_cf489207f45e_80.head = .yes ∧
      (∃ s ∈ check_cf489207f45e_80.items, matched check_cf489207f45e_80 e s = true) ∧
      (requiresAll check_cf489207f45e_80.mode = true → ∀ s ∈ check_cf489207f45e_80.items, accounted check_cf489207f45e_80 e s = true) :=
  confirmed_iff check_cf489207f45e_80 e
set_option maxRecDepth 4096 in
example : tests check_cf489207f45e_80 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十五条（节选）　在广播电视设施保护范围内，禁止从事下列危及广播电视设施安全和损害其使用效能的行为：（一）在中波天线周围二百五十米范围内建筑施工，或者以天线外二百五十米为计算起点兴建高度超过仰角三度的高大建筑及障碍物；（二）在短波天线前方五百米范围内建筑施工，或者以天线外五百米为计算起点兴建高度超过仰角三度的高大建筑及障碍物；（三）微波天线前方三十米与天线下倾斜角二十度延长线交汇处范围内兴建建筑及障碍物；微波站间空中传输通道第一菲涅尔半径内兴建高大建筑及障碍物；（四）在功率三百千瓦以上的定向天线前方一千米范围内建筑施工，或者以天线外一千米为计算起点兴建高度超过仰角三度的高大建筑及障碍物；（五）在馈线两侧各三米范围内建筑施工；（六）在监测天线周围一千米范围内建筑施工，或者以天线外一千米为计算起点修建高度超过仰角三度的建筑物、构筑物或者堆放超高的物品；（七）以卫星天线为计算起点，在天线前方五十米范围内建筑施工，在天线正前方位左右各八十度角范围内修建高度超过仰角五度的建筑物、构筑物或者堆放高度超过仰角五度的物品。
连续编号分项核对·列举禁令的行为命中
-/
def check_68763c07e918_15 : Rule :=
  ⟨"在广播电视设施保护范围内，禁止从事下列危及广播电视设施安全和损害其使用效能的行为：", .prohibited, ["在中波天线周围二百五十米范围内建筑施工，或者以天线外二百五十米为计算起点兴建高度超过仰角三度的高大建筑及障碍物", "在短波天线前方五百米范围内建筑施工，或者以天线外五百米为计算起点兴建高度超过仰角三度的高大建筑及障碍物", "微波天线前方三十米与天线下倾斜角二十度延长线交汇处范围内兴建建筑及障碍物；微波站间空中传输通道第一菲涅尔半径内兴建高大建筑及障碍物", "在功率三百千瓦以上的定向天线前方一千米范围内建筑施工，或者以天线外一千米为计算起点兴建高度超过仰角三度的高大建筑及障碍物", "在馈线两侧各三米范围内建筑施工", "在监测天线周围一千米范围内建筑施工，或者以天线外一千米为计算起点修建高度超过仰角三度的建筑物、构筑物或者堆放超高的物品", "以卫星天线为计算起点，在天线前方五十米范围内建筑施工，在天线正前方位左右各八十度角范围内修建高度超过仰角五度的建筑物、构筑物或者堆放高度超过仰角五度的物品"]⟩
theorem rule_68763c07e918_15 (e : Evidence) :
    confirmed check_68763c07e918_15 e = true ↔ e.sameCase = true ∧ e.common check_68763c07e918_15.head = .yes ∧
      (∃ s ∈ check_68763c07e918_15.items, matched check_68763c07e918_15 e s = true) ∧
      (requiresAll check_68763c07e918_15.mode = true → ∀ s ∈ check_68763c07e918_15.items, accounted check_68763c07e918_15 e s = true) :=
  confirmed_iff check_68763c07e918_15 e
set_option maxRecDepth 4096 in
example : tests check_68763c07e918_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三条（节选）　下列文物受国家保护：（一）具有历史、艺术、科学价值的古文化遗址、古城址、古墓葬、古窑址、古建筑和石刻、壁画；（二）与重大历史事件、革命运动和著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活、社会文化的代表性实物；具有科学价值的古脊椎动物化石和古人类化石同文物一样受国家保护。
连续编号分项核对·列举事项的分项归属
-/
def check_79b0a8d5c013_3 : Rule :=
  ⟨"下列文物受国家保护：", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古城址、古墓葬、古窑址、古建筑和石刻、壁画", "与重大历史事件、革命运动和著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活、社会文化的代表性实物；具有科学价值的古脊椎动物化石和古人类化石同文物一样受国家保护"]⟩
theorem rule_79b0a8d5c013_3 (e : Evidence) :
    confirmed check_79b0a8d5c013_3 e = true ↔ e.sameCase = true ∧ e.common check_79b0a8d5c013_3.head = .yes ∧
      (∃ s ∈ check_79b0a8d5c013_3.items, matched check_79b0a8d5c013_3 e s = true) ∧
      (requiresAll check_79b0a8d5c013_3.mode = true → ∀ s ∈ check_79b0a8d5c013_3.items, accounted check_79b0a8d5c013_3 e s = true) :=
  confirmed_iff check_79b0a8d5c013_3 e
set_option maxRecDepth 4096 in
example : tests check_79b0a8d5c013_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十三条（节选）　县级以上人民政府可以根据生态建设和林业产业发展需要，结合林木种子市场供需情况，建立种子基地、保障性苗圃，用于保障以下林木种子的供给：（一）国家战略储备林建设所需种子；（二）珍稀、珍贵树种培育所需种子；（三）经审定或认定的良种种子；（四）其他生态建设和产业发展急需的种子。
连续编号分项核对·列举事项的分项归属
-/
def check_5ef15016643f_23 : Rule :=
  ⟨"县级以上人民政府可以根据生态建设和林业产业发展需要，结合林木种子市场供需情况，建立种子基地、保障性苗圃，用于保障以下林木种子的供给：", .candidate, ["国家战略储备林建设所需种子", "珍稀、珍贵树种培育所需种子", "经审定或认定的良种种子", "其他生态建设和产业发展急需的种子"]⟩
theorem rule_5ef15016643f_23 (e : Evidence) :
    confirmed check_5ef15016643f_23 e = true ↔ e.sameCase = true ∧ e.common check_5ef15016643f_23.head = .yes ∧
      (∃ s ∈ check_5ef15016643f_23.items, matched check_5ef15016643f_23 e s = true) ∧
      (requiresAll check_5ef15016643f_23.mode = true → ∀ s ∈ check_5ef15016643f_23.items, accounted check_5ef15016643f_23 e s = true) :=
  confirmed_iff check_5ef15016643f_23 e
set_option maxRecDepth 4096 in
example : tests check_5ef15016643f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十五条（节选）　在机场内禁止从事下列扰乱或者妨碍机场公共秩序的行为:（一）破坏标志、标牌、电子显示屏等引导性标识；（二）损坏水、电、气、道路、通信、消防、公用电话、路灯、邮筒等公共设施；（三）强迫旅客、货主接受服务；（四）非法聚集，影响机场正常生产运营；（五）其他扰乱或者妨碍机场公共秩序的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_91b31d7a41ce_35 : Rule :=
  ⟨"在机场内禁止从事下列扰乱或者妨碍机场公共秩序的行为:", .prohibited, ["破坏标志、标牌、电子显示屏等引导性标识", "损坏水、电、气、道路、通信、消防、公用电话、路灯、邮筒等公共设施", "强迫旅客、货主接受服务", "非法聚集，影响机场正常生产运营", "其他扰乱或者妨碍机场公共秩序的行为"]⟩
theorem rule_91b31d7a41ce_35 (e : Evidence) :
    confirmed check_91b31d7a41ce_35 e = true ↔ e.sameCase = true ∧ e.common check_91b31d7a41ce_35.head = .yes ∧
      (∃ s ∈ check_91b31d7a41ce_35.items, matched check_91b31d7a41ce_35 e s = true) ∧
      (requiresAll check_91b31d7a41ce_35.mode = true → ∀ s ∈ check_91b31d7a41ce_35.items, accounted check_91b31d7a41ce_35 e s = true) :=
  confirmed_iff check_91b31d7a41ce_35 e
set_option maxRecDepth 4096 in
example : tests check_91b31d7a41ce_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十三条（节选）　下列气象设施和气象探测环境应当依法予以保护:（一）国家基准气候站、国家基本气象站、国家一般气象站、区域气象观测站、太阳辐射观测站、农业气象观测站、生态气象观测站的气象设施和气象探测环境；（二）高空气象探测站（包括风廓线仪、声雷达、激光雷达等）、天气雷达站的气象设施和气象探测环境；（三）气象卫星地面接收站（含静止气象卫星地面接收站、极轨气象卫星地面接收站）、卫星测控站、卫星测距站、遥感卫星辐射校正场的气象设施和气象探测环境；（四）大气本底站、酸雨监测站、沙尘暴监测站、大气成分观测站等环境气象监测站的气象设施和气象探测环境；（五）雷电监测站、全球定位系统气象观测站的气象设施和气象探测环境；（六）自动土壤水分观测站、地下水位观测站、土壤墒情监测站、农田小气候观测站、森林防火自动监测站、交通气象观测站的气象设施和气象探测环境；（七）气象专用频道、频率、线路、网络及其设施；（八）其他需要保护的气象设施和气象探测环境。
连续编号分项核对·列举事项的分项归属
-/
def check_0821c50c221d_13 : Rule :=
  ⟨"下列气象设施和气象探测环境应当依法予以保护:", .candidate, ["国家基准气候站、国家基本气象站、国家一般气象站、区域气象观测站、太阳辐射观测站、农业气象观测站、生态气象观测站的气象设施和气象探测环境", "高空气象探测站（包括风廓线仪、声雷达、激光雷达等）、天气雷达站的气象设施和气象探测环境", "气象卫星地面接收站（含静止气象卫星地面接收站、极轨气象卫星地面接收站）、卫星测控站、卫星测距站、遥感卫星辐射校正场的气象设施和气象探测环境", "大气本底站、酸雨监测站、沙尘暴监测站、大气成分观测站等环境气象监测站的气象设施和气象探测环境", "雷电监测站、全球定位系统气象观测站的气象设施和气象探测环境", "自动土壤水分观测站、地下水位观测站、土壤墒情监测站、农田小气候观测站、森林防火自动监测站、交通气象观测站的气象设施和气象探测环境", "气象专用频道、频率、线路、网络及其设施", "其他需要保护的气象设施和气象探测环境"]⟩
theorem rule_0821c50c221d_13 (e : Evidence) :
    confirmed check_0821c50c221d_13 e = true ↔ e.sameCase = true ∧ e.common check_0821c50c221d_13.head = .yes ∧
      (∃ s ∈ check_0821c50c221d_13.items, matched check_0821c50c221d_13 e s = true) ∧
      (requiresAll check_0821c50c221d_13.mode = true → ∀ s ∈ check_0821c50c221d_13.items, accounted check_0821c50c221d_13 e s = true) :=
  confirmed_iff check_0821c50c221d_13 e
set_option maxRecDepth 4096 in
example : tests check_0821c50c221d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第七条（节选）　水能资源开发利用规划的编制，按照下列管理权限负责：（一）国际界河的水能资源开发利用规划，依照国家有关法律、行政法规规定编制；（二）省管河流水能资源开发利用规划，由省人民政府水行政主管部门会同同级有关部门编制；（三）省内跨行政区域河流或者边界河流的水能资源开发利用规划，由共同的上一级人民政府水行政主管部门会同同级有关部门编制；（四）其他河流的水能资源开发利用规划，由所在地的县级人民政府水行政主管部门会同同级有关部门编制。
连续编号分项核对·列举事项的分项归属
-/
def check_a85a2dc4d327_7 : Rule :=
  ⟨"水能资源开发利用规划的编制，按照下列管理权限负责：", .candidate, ["国际界河的水能资源开发利用规划，依照国家有关法律、行政法规规定编制", "省管河流水能资源开发利用规划，由省人民政府水行政主管部门会同同级有关部门编制", "省内跨行政区域河流或者边界河流的水能资源开发利用规划，由共同的上一级人民政府水行政主管部门会同同级有关部门编制", "其他河流的水能资源开发利用规划，由所在地的县级人民政府水行政主管部门会同同级有关部门编制"]⟩
theorem rule_a85a2dc4d327_7 (e : Evidence) :
    confirmed check_a85a2dc4d327_7 e = true ↔ e.sameCase = true ∧ e.common check_a85a2dc4d327_7.head = .yes ∧
      (∃ s ∈ check_a85a2dc4d327_7.items, matched check_a85a2dc4d327_7 e s = true) ∧
      (requiresAll check_a85a2dc4d327_7.mode = true → ∀ s ∈ check_a85a2dc4d327_7.items, accounted check_a85a2dc4d327_7 e s = true) :=
  confirmed_iff check_a85a2dc4d327_7 e
set_option maxRecDepth 4096 in
example : tests check_a85a2dc4d327_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第四十三条（节选）　本条例下列用语的含义是:（一）船舶是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动或者浮动装置；（二）航道是指本省行政区域内的江河、湖泊、城市园林水域内，可供船舶航行的水域（包括国境河流中国管辖的水域）；（三）航道设施是指航道的助航、导航、绞滩、信号台、航道整治建筑物、过船建筑物、航道测量标志、航道段（站）房等设施。
连续编号分项核对·列举事项的分项归属
-/
def check_b768892dad70_43 : Rule :=
  ⟨"本条例下列用语的含义是:", .candidate, ["船舶是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动或者浮动装置", "航道是指本省行政区域内的江河、湖泊、城市园林水域内，可供船舶航行的水域（包括国境河流中国管辖的水域）", "航道设施是指航道的助航、导航、绞滩、信号台、航道整治建筑物、过船建筑物、航道测量标志、航道段（站）房等设施"]⟩
theorem rule_b768892dad70_43 (e : Evidence) :
    confirmed check_b768892dad70_43 e = true ↔ e.sameCase = true ∧ e.common check_b768892dad70_43.head = .yes ∧
      (∃ s ∈ check_b768892dad70_43.items, matched check_b768892dad70_43 e s = true) ∧
      (requiresAll check_b768892dad70_43.mode = true → ∀ s ∈ check_b768892dad70_43.items, accounted check_b768892dad70_43 e s = true) :=
  confirmed_iff check_b768892dad70_43 e
set_option maxRecDepth 4096 in
example : tests check_b768892dad70_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十二条（节选）　法律援助机构可以根据不同申请事项，采取下列方式提供法律援助：（一）刑事辩护和刑事诉讼代理；（二）民事、行政诉讼、行政复议代理；（三）仲裁和其他非诉讼法律事务代理；（四）解答法律咨询；（五）代拟法律文书；（六）法律、法规规定的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_b04da6b8ebff_22 : Rule :=
  ⟨"法律援助机构可以根据不同申请事项，采取下列方式提供法律援助：", .candidate, ["刑事辩护和刑事诉讼代理", "民事、行政诉讼、行政复议代理", "仲裁和其他非诉讼法律事务代理", "解答法律咨询", "代拟法律文书", "法律、法规规定的其他形式"]⟩
theorem rule_b04da6b8ebff_22 (e : Evidence) :
    confirmed check_b04da6b8ebff_22 e = true ↔ e.sameCase = true ∧ e.common check_b04da6b8ebff_22.head = .yes ∧
      (∃ s ∈ check_b04da6b8ebff_22.items, matched check_b04da6b8ebff_22 e s = true) ∧
      (requiresAll check_b04da6b8ebff_22.mode = true → ∀ s ∈ check_b04da6b8ebff_22.items, accounted check_b04da6b8ebff_22 e s = true) :=
  confirmed_iff check_b04da6b8ebff_22 e
set_option maxRecDepth 4096 in
example : tests check_b04da6b8ebff_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十四条（节选）　受援人享有下列权利：（一）了解为其提供法律援助的情况；（二）要求法律援助机构、法律服务机构和法律援助人员对其个人信息保密；（三）有证据证明法律援助人员未履行或者不正确履行职责的，可以要求法律援助机构另行指派法律援助人员；（四）对法律援助机构、法律服务机构和法律援助人员在法律援助活动中的违法违规行为，可以向司法行政部门投诉或者举报；（五）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_b04da6b8ebff_44 : Rule :=
  ⟨"受援人享有下列权利：", .candidate, ["了解为其提供法律援助的情况", "要求法律援助机构、法律服务机构和法律援助人员对其个人信息保密", "有证据证明法律援助人员未履行或者不正确履行职责的，可以要求法律援助机构另行指派法律援助人员", "对法律援助机构、法律服务机构和法律援助人员在法律援助活动中的违法违规行为，可以向司法行政部门投诉或者举报", "法律、法规规定的其他权利"]⟩
theorem rule_b04da6b8ebff_44 (e : Evidence) :
    confirmed check_b04da6b8ebff_44 e = true ↔ e.sameCase = true ∧ e.common check_b04da6b8ebff_44.head = .yes ∧
      (∃ s ∈ check_b04da6b8ebff_44.items, matched check_b04da6b8ebff_44 e s = true) ∧
      (requiresAll check_b04da6b8ebff_44.mode = true → ∀ s ∈ check_b04da6b8ebff_44.items, accounted check_b04da6b8ebff_44 e s = true) :=
  confirmed_iff check_b04da6b8ebff_44 e
set_option maxRecDepth 4096 in
example : tests check_b04da6b8ebff_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十一条（节选）　经营者提供商品或者服务时，不得有下列欺诈行为：（一）掺杂、掺假，以假充真，以次充好，以旧充新，以不合格商品冒充合格商品；（二）采取虚构交易、虚标成交量、虚假评论等方式进行欺骗性销售诱导；（三）以虚假的商品说明、商品标准、实物样品等方式销售商品或者提供服务；（四）销售已经使用过的商品或者重新包装未予声明，篡改商品质量期限、时间标注，销售处理品、残次品、等外品等商品未予标明或者谎称是正品；（五）以虚假的店庆价、清仓价、换季价、到期价等欺骗性优惠价格表示销售商品或者提供服务；（六）夸大或者隐瞒所提供的商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者；（七）骗取预付款或者利用电话、广播电视、网络、邮购销售骗取价款而不提供或者不按照约定提供商品或者服务；（八）以虚假的还本销售、有奖销售或者兑奖时附加未事先声明的条件销售商品或者提供服务；（九）利用广播电视、报刊、网络等传播媒介对商品或者服务作虚假或者引人误解的宣传；（十）对商品或者服务作虚假、引人误解的现场演示或者说明；（十一）不以自己的真实名称、标记销售商品或者提供服务；（十二）利用他人或者与他人合谋等方式进行欺骗性销售或者诱导服务；（十三）采取虚假或者其他不正当手段使销售的商品数量不足；（十四）对修理商品更换不需要更换的零部件；（十五）销售国家明令淘汰并停止销售的商品；（十六）其他采取虚假或者不正当手段欺骗、误导消费者的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_e9cd50e8c94a_21 : Rule :=
  ⟨"经营者提供商品或者服务时，不得有下列欺诈行为：", .prohibited, ["掺杂、掺假，以假充真，以次充好，以旧充新，以不合格商品冒充合格商品", "采取虚构交易、虚标成交量、虚假评论等方式进行欺骗性销售诱导", "以虚假的商品说明、商品标准、实物样品等方式销售商品或者提供服务", "销售已经使用过的商品或者重新包装未予声明，篡改商品质量期限、时间标注，销售处理品、残次品、等外品等商品未予标明或者谎称是正品", "以虚假的店庆价、清仓价、换季价、到期价等欺骗性优惠价格表示销售商品或者提供服务", "夸大或者隐瞒所提供的商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者", "骗取预付款或者利用电话、广播电视、网络、邮购销售骗取价款而不提供或者不按照约定提供商品或者服务", "以虚假的还本销售、有奖销售或者兑奖时附加未事先声明的条件销售商品或者提供服务", "利用广播电视、报刊、网络等传播媒介对商品或者服务作虚假或者引人误解的宣传", "对商品或者服务作虚假、引人误解的现场演示或者说明", "不以自己的真实名称、标记销售商品或者提供服务", "利用他人或者与他人合谋等方式进行欺骗性销售或者诱导服务", "采取虚假或者其他不正当手段使销售的商品数量不足", "对修理商品更换不需要更换的零部件", "销售国家明令淘汰并停止销售的商品", "其他采取虚假或者不正当手段欺骗、误导消费者的行为"]⟩
theorem rule_e9cd50e8c94a_21 (e : Evidence) :
    confirmed check_e9cd50e8c94a_21 e = true ↔ e.sameCase = true ∧ e.common check_e9cd50e8c94a_21.head = .yes ∧
      (∃ s ∈ check_e9cd50e8c94a_21.items, matched check_e9cd50e8c94a_21 e s = true) ∧
      (requiresAll check_e9cd50e8c94a_21.mode = true → ∀ s ∈ check_e9cd50e8c94a_21.items, accounted check_e9cd50e8c94a_21 e s = true) :=
  confirmed_iff check_e9cd50e8c94a_21 e
set_option maxRecDepth 4096 in
example : tests check_e9cd50e8c94a_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十六条（节选）　国有水域主要经济鱼类及其他水生动物的最低起捕标准为：（一）青鱼、草鱼、鲢、鳙、翘嘴红鱼白（大白鱼）、大麻哈鱼、乌鳢（黑鱼）、怀头鲶，体长在40厘米以上；（二）鲤、滩头雅罗鱼、雅罗鱼、东北雅罗鱼、鳜（鳌花）、蒙古红鱼白（红尾）、鲶，体长在30厘米以上；（三）红鳍鱼白（麻连）、花鱼骨（吉勾）、唇鱼骨（重唇）、长春鳊、团头鲂（武昌鱼）、黄鱼桑（嘎牙子），体长在17厘米以上；（四）鲫体长在15厘米以上；（五）甲鱼背径在17厘米以上（甲鱼卵不得采集）；（六）河蚌蚌径在13厘米以上。
连续编号分项核对·列举事项的分项归属
-/
def check_cd30c5ab4628_26 : Rule :=
  ⟨"国有水域主要经济鱼类及其他水生动物的最低起捕标准为：", .candidate, ["青鱼、草鱼、鲢、鳙、翘嘴红鱼白（大白鱼）、大麻哈鱼、乌鳢（黑鱼）、怀头鲶，体长在40厘米以上", "鲤、滩头雅罗鱼、雅罗鱼、东北雅罗鱼、鳜（鳌花）、蒙古红鱼白（红尾）、鲶，体长在30厘米以上", "红鳍鱼白（麻连）、花鱼骨（吉勾）、唇鱼骨（重唇）、长春鳊、团头鲂（武昌鱼）、黄鱼桑（嘎牙子），体长在17厘米以上", "鲫体长在15厘米以上", "甲鱼背径在17厘米以上（甲鱼卵不得采集）", "河蚌蚌径在13厘米以上"]⟩
theorem rule_cd30c5ab4628_26 (e : Evidence) :
    confirmed check_cd30c5ab4628_26 e = true ↔ e.sameCase = true ∧ e.common check_cd30c5ab4628_26.head = .yes ∧
      (∃ s ∈ check_cd30c5ab4628_26.items, matched check_cd30c5ab4628_26 e s = true) ∧
      (requiresAll check_cd30c5ab4628_26.mode = true → ∀ s ∈ check_cd30c5ab4628_26.items, accounted check_cd30c5ab4628_26 e s = true) :=
  confirmed_iff check_cd30c5ab4628_26 e
set_option maxRecDepth 4096 in
example : tests check_cd30c5ab4628_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第二十条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但是基于买卖、赠与等旨在转移所有权的行为已合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得建筑物专有部分所有权的单位或者个人；（三）因继承取得建筑物专有部分所有权的个人；（四）因合法建造取得建筑物专有部分所有权的单位或者个人；（五）其他符合法律、法规规定的单位或者个人。
连续编号分项核对·列举事项的分项归属
-/
def check_98bb4f2a7df6_20 : Rule :=
  ⟨"本条例所称业主还包括：", .candidate, ["尚未登记取得所有权，但是基于买卖、赠与等旨在转移所有权的行为已合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得建筑物专有部分所有权的单位或者个人", "因继承取得建筑物专有部分所有权的个人", "因合法建造取得建筑物专有部分所有权的单位或者个人", "其他符合法律、法规规定的单位或者个人"]⟩
theorem rule_98bb4f2a7df6_20 (e : Evidence) :
    confirmed check_98bb4f2a7df6_20 e = true ↔ e.sameCase = true ∧ e.common check_98bb4f2a7df6_20.head = .yes ∧
      (∃ s ∈ check_98bb4f2a7df6_20.items, matched check_98bb4f2a7df6_20 e s = true) ∧
      (requiresAll check_98bb4f2a7df6_20.mode = true → ∀ s ∈ check_98bb4f2a7df6_20.items, accounted check_98bb4f2a7df6_20 e s = true) :=
  confirmed_iff check_98bb4f2a7df6_20 e
set_option maxRecDepth 4096 in
example : tests check_98bb4f2a7df6_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第四十四条（节选）　业主委员会成员候选人通过下列方式产生：（一）社区党组织推荐；（二）居（村）民委员会推荐；（三）业主自荐或者联名推荐。
连续编号分项核对·列举事项的分项归属
-/
def check_98bb4f2a7df6_44 : Rule :=
  ⟨"业主委员会成员候选人通过下列方式产生：", .candidate, ["社区党组织推荐", "居（村）民委员会推荐", "业主自荐或者联名推荐"]⟩
theorem rule_98bb4f2a7df6_44 (e : Evidence) :
    confirmed check_98bb4f2a7df6_44 e = true ↔ e.sameCase = true ∧ e.common check_98bb4f2a7df6_44.head = .yes ∧
      (∃ s ∈ check_98bb4f2a7df6_44.items, matched check_98bb4f2a7df6_44 e s = true) ∧
      (requiresAll check_98bb4f2a7df6_44.mode = true → ∀ s ∈ check_98bb4f2a7df6_44.items, accounted check_98bb4f2a7df6_44 e s = true) :=
  confirmed_iff check_98bb4f2a7df6_44 e
set_option maxRecDepth 4096 in
example : tests check_98bb4f2a7df6_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十条（节选）　开采下列矿产资源，由省人民政府地质矿产主管部门审批并颁发采矿许可证:（一）法律规定由国务院地质矿产主管部门审批并颁发采矿许可证以外的，可供开采的储量规模为中型的矿产资源；（二）国务院地质矿产主管部门授权审批并颁发采矿许可证的矿产资源；（三）矿区分布跨市（州）行政区域的。
连续编号分项核对·列举事项的分项归属
-/
def check_14d6367da2ce_20 : Rule :=
  ⟨"开采下列矿产资源，由省人民政府地质矿产主管部门审批并颁发采矿许可证:", .candidate, ["法律规定由国务院地质矿产主管部门审批并颁发采矿许可证以外的，可供开采的储量规模为中型的矿产资源", "国务院地质矿产主管部门授权审批并颁发采矿许可证的矿产资源", "矿区分布跨市（州）行政区域的"]⟩
theorem rule_14d6367da2ce_20 (e : Evidence) :
    confirmed check_14d6367da2ce_20 e = true ↔ e.sameCase = true ∧ e.common check_14d6367da2ce_20.head = .yes ∧
      (∃ s ∈ check_14d6367da2ce_20.items, matched check_14d6367da2ce_20 e s = true) ∧
      (requiresAll check_14d6367da2ce_20.mode = true → ∀ s ∈ check_14d6367da2ce_20.items, accounted check_14d6367da2ce_20 e s = true) :=
  confirmed_iff check_14d6367da2ce_20 e
set_option maxRecDepth 4096 in
example : tests check_14d6367da2ce_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十一条（节选）　开采下列矿产资源，由市（州）人民政府地质矿产主管部门审批并颁发采矿许可证:（一）省人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源；（二）第二十条规定以外的，可供开采的储量规模为小型的矿产资源；（三）矿区分布跨县（市）行政区域的。
连续编号分项核对·列举事项的分项归属
-/
def check_14d6367da2ce_21 : Rule :=
  ⟨"开采下列矿产资源，由市（州）人民政府地质矿产主管部门审批并颁发采矿许可证:", .candidate, ["省人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源", "第二十条规定以外的，可供开采的储量规模为小型的矿产资源", "矿区分布跨县（市）行政区域的"]⟩
theorem rule_14d6367da2ce_21 (e : Evidence) :
    confirmed check_14d6367da2ce_21 e = true ↔ e.sameCase = true ∧ e.common check_14d6367da2ce_21.head = .yes ∧
      (∃ s ∈ check_14d6367da2ce_21.items, matched check_14d6367da2ce_21 e s = true) ∧
      (requiresAll check_14d6367da2ce_21.mode = true → ∀ s ∈ check_14d6367da2ce_21.items, accounted check_14d6367da2ce_21 e s = true) :=
  confirmed_iff check_14d6367da2ce_21 e
set_option maxRecDepth 4096 in
example : tests check_14d6367da2ce_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十二条（节选）　开采下列矿产资源，由县（市）人民政府地质矿产主管部门审批并颁发采矿许可证:（一）由省或市（州）人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源；（二）第二十条、第二十一条规定以外的，可供开采的矿产资源及只能用作普通建筑材料的砂、石、粘土。
连续编号分项核对·列举事项的分项归属
-/
def check_14d6367da2ce_22 : Rule :=
  ⟨"开采下列矿产资源，由县（市）人民政府地质矿产主管部门审批并颁发采矿许可证:", .candidate, ["由省或市（州）人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源", "第二十条、第二十一条规定以外的，可供开采的矿产资源及只能用作普通建筑材料的砂、石、粘土"]⟩
theorem rule_14d6367da2ce_22 (e : Evidence) :
    confirmed check_14d6367da2ce_22 e = true ↔ e.sameCase = true ∧ e.common check_14d6367da2ce_22.head = .yes ∧
      (∃ s ∈ check_14d6367da2ce_22.items, matched check_14d6367da2ce_22 e s = true) ∧
      (requiresAll check_14d6367da2ce_22.mode = true → ∀ s ∈ check_14d6367da2ce_22.items, accounted check_14d6367da2ce_22 e s = true) :=
  confirmed_iff check_14d6367da2ce_22 e
set_option maxRecDepth 4096 in
example : tests check_14d6367da2ce_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十七条（节选）　县级以上人民政府统计机构和有关部门在组织实施统计调查中获得的下列资料，应当予以保密，不得对外提供、泄露，不得用于统计以外的目的：（一）涉及国家秘密的资料；（二）涉及商业秘密的资料；（三）涉及个人信息的资料以及能够识别或者推断单个统计调查对象身份的资料。
连续编号分项核对·列举事项的分项归属
-/
def check_b0296096f321_27 : Rule :=
  ⟨"县级以上人民政府统计机构和有关部门在组织实施统计调查中获得的下列资料，应当予以保密，不得对外提供、泄露，不得用于统计以外的目的：", .candidate, ["涉及国家秘密的资料", "涉及商业秘密的资料", "涉及个人信息的资料以及能够识别或者推断单个统计调查对象身份的资料"]⟩
theorem rule_b0296096f321_27 (e : Evidence) :
    confirmed check_b0296096f321_27 e = true ↔ e.sameCase = true ∧ e.common check_b0296096f321_27.head = .yes ∧
      (∃ s ∈ check_b0296096f321_27.items, matched check_b0296096f321_27 e s = true) ∧
      (requiresAll check_b0296096f321_27.mode = true → ∀ s ∈ check_b0296096f321_27.items, accounted check_b0296096f321_27 e s = true) :=
  confirmed_iff check_b0296096f321_27 e
set_option maxRecDepth 4096 in
example : tests check_b0296096f321_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十二条（节选）　有条件的市（州）、县（市）人民政府，可以在以下领域给予政策支持和资金投入：（一）绿色建筑技术、产品研发与推广；（二）绿色建筑评价标识、二星级以上绿色建筑、可再生能源建筑应用、超低能耗建筑、既有建筑绿色改造、装配式建筑、绿色生态城区等项目示范；（三）绿色建筑专项规划编制以及建筑能耗统计、监测和运营评估；（四）绿色建筑技术宣传培训和公共信息服务。
连续编号分项核对·列举事项的分项归属
-/
def check_f4c0d6af6ef0_42 : Rule :=
  ⟨"有条件的市（州）、县（市）人民政府，可以在以下领域给予政策支持和资金投入：", .candidate, ["绿色建筑技术、产品研发与推广", "绿色建筑评价标识、二星级以上绿色建筑、可再生能源建筑应用、超低能耗建筑、既有建筑绿色改造、装配式建筑、绿色生态城区等项目示范", "绿色建筑专项规划编制以及建筑能耗统计、监测和运营评估", "绿色建筑技术宣传培训和公共信息服务"]⟩
theorem rule_f4c0d6af6ef0_42 (e : Evidence) :
    confirmed check_f4c0d6af6ef0_42 e = true ↔ e.sameCase = true ∧ e.common check_f4c0d6af6ef0_42.head = .yes ∧
      (∃ s ∈ check_f4c0d6af6ef0_42.items, matched check_f4c0d6af6ef0_42 e s = true) ∧
      (requiresAll check_f4c0d6af6ef0_42.mode = true → ∀ s ∈ check_f4c0d6af6ef0_42.items, accounted check_f4c0d6af6ef0_42 e s = true) :=
  confirmed_iff check_f4c0d6af6ef0_42 e
set_option maxRecDepth 4096 in
example : tests check_f4c0d6af6ef0_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十五条（节选）　建设、购买、运营绿色建筑的，按照下列规定予以扶持：（一）符合超低能耗建筑标准建设的民用建筑，因墙体保温技术增加的建筑面积，不计入建筑容积率和不动产登记的建筑面积；（二）使用住房公积金贷款购买二星级以上绿色建筑住房的，贷款额度可适当上浮，具体上浮额度由市（州）住房公积金管理委员会确定；（三）居住建筑利用热泵技术供暖制冷的，执行居民峰谷分时电价；一星级以上公共绿色建筑利用热泵技术供暖制冷的，执行居民电价；（四）应用太阳能、浅层地热能、分布式光伏发电、空气热能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量；（五）对获得二星级以上标识的绿色建筑、近零能耗建筑、低碳建筑、零碳建筑等项目，优先申报国家奖项；在各类建筑工程奖项推荐、评审和工程招标投标中给予加分奖励。
连续编号分项核对·列举事项的分项归属
-/
def check_f4c0d6af6ef0_45 : Rule :=
  ⟨"建设、购买、运营绿色建筑的，按照下列规定予以扶持：", .candidate, ["符合超低能耗建筑标准建设的民用建筑，因墙体保温技术增加的建筑面积，不计入建筑容积率和不动产登记的建筑面积", "使用住房公积金贷款购买二星级以上绿色建筑住房的，贷款额度可适当上浮，具体上浮额度由市（州）住房公积金管理委员会确定", "居住建筑利用热泵技术供暖制冷的，执行居民峰谷分时电价；一星级以上公共绿色建筑利用热泵技术供暖制冷的，执行居民电价", "应用太阳能、浅层地热能、分布式光伏发电、空气热能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量", "对获得二星级以上标识的绿色建筑、近零能耗建筑、低碳建筑、零碳建筑等项目，优先申报国家奖项；在各类建筑工程奖项推荐、评审和工程招标投标中给予加分奖励"]⟩
theorem rule_f4c0d6af6ef0_45 (e : Evidence) :
    confirmed check_f4c0d6af6ef0_45 e = true ↔ e.sameCase = true ∧ e.common check_f4c0d6af6ef0_45.head = .yes ∧
      (∃ s ∈ check_f4c0d6af6ef0_45.items, matched check_f4c0d6af6ef0_45 e s = true) ∧
      (requiresAll check_f4c0d6af6ef0_45.mode = true → ∀ s ∈ check_f4c0d6af6ef0_45.items, accounted check_f4c0d6af6ef0_45 e s = true) :=
  confirmed_iff check_f4c0d6af6ef0_45 e
set_option maxRecDepth 4096 in
example : tests check_f4c0d6af6ef0_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十八条（节选）　鼓励和支持耕地使用者根据当地实际情况，采用下列耕作与养护技术，防止耕地污染、破坏和退化：（一）有机肥料积制和施用；（二）作物秸秆与根茬还田；（三）测土配方施肥；（四）水土流失防治；（五）节水灌溉；（六）深松与深翻；（七）使用生物可降解农用薄膜；（八）生物覆盖免耕播种；（九）其他先进适用的耕作与养护技术。
连续编号分项核对·列举事项的分项归属
-/
def check_aed8d7f8c4bc_18 : Rule :=
  ⟨"鼓励和支持耕地使用者根据当地实际情况，采用下列耕作与养护技术，防止耕地污染、破坏和退化：", .candidate, ["有机肥料积制和施用", "作物秸秆与根茬还田", "测土配方施肥", "水土流失防治", "节水灌溉", "深松与深翻", "使用生物可降解农用薄膜", "生物覆盖免耕播种", "其他先进适用的耕作与养护技术"]⟩
theorem rule_aed8d7f8c4bc_18 (e : Evidence) :
    confirmed check_aed8d7f8c4bc_18 e = true ↔ e.sameCase = true ∧ e.common check_aed8d7f8c4bc_18.head = .yes ∧
      (∃ s ∈ check_aed8d7f8c4bc_18.items, matched check_aed8d7f8c4bc_18 e s = true) ∧
      (requiresAll check_aed8d7f8c4bc_18.mode = true → ∀ s ∈ check_aed8d7f8c4bc_18.items, accounted check_aed8d7f8c4bc_18 e s = true) :=
  confirmed_iff check_aed8d7f8c4bc_18 e
set_option maxRecDepth 4096 in
example : tests check_aed8d7f8c4bc_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第四十六条（节选）　县级以上人民政府确定的节约用水主管部门或者节约用水管理机构监督检查人员在进行监督检查时，应当出示行政执法证件，有权采取下列措施:（一）要求用水户提供有关文件、证照、资料；（二）要求用水户就执行相关法律、法规的有关问题作出说明；（三）进行调查、取证；（四）责令用水户停止违法行为，履行法定义务。
连续编号分项核对·列举事项的分项归属
-/
def check_79cf5b887d7a_46 : Rule :=
  ⟨"县级以上人民政府确定的节约用水主管部门或者节约用水管理机构监督检查人员在进行监督检查时，应当出示行政执法证件，有权采取下列措施:", .candidate, ["要求用水户提供有关文件、证照、资料", "要求用水户就执行相关法律、法规的有关问题作出说明", "进行调查、取证", "责令用水户停止违法行为，履行法定义务"]⟩
theorem rule_79cf5b887d7a_46 (e : Evidence) :
    confirmed check_79cf5b887d7a_46 e = true ↔ e.sameCase = true ∧ e.common check_79cf5b887d7a_46.head = .yes ∧
      (∃ s ∈ check_79cf5b887d7a_46.items, matched check_79cf5b887d7a_46 e s = true) ∧
      (requiresAll check_79cf5b887d7a_46.mode = true → ∀ s ∈ check_79cf5b887d7a_46.items, accounted check_79cf5b887d7a_46 e s = true) :=
  confirmed_iff check_79cf5b887d7a_46 e
set_option maxRecDepth 4096 in
example : tests check_79cf5b887d7a_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十六条（节选）　见义勇为负伤人员在医疗期间，分别不同情况，享有下列待遇：（一）见义勇为负伤人员属于国家机关、社会团体和企业事业单位职工的，医疗期间应当视为出勤，所在工作单位不得扣减其工资、奖金，不得降低其福利待遇；（二）见义勇为负伤人员无工作单位或者没有固定收入的，其生活费由见义勇为行为发生地县级人民政府，从见义勇为基金中给予补助。
连续编号分项核对·列举事项的分项归属
-/
def check_3fee857051a3_16 : Rule :=
  ⟨"见义勇为负伤人员在医疗期间，分别不同情况，享有下列待遇：", .candidate, ["见义勇为负伤人员属于国家机关、社会团体和企业事业单位职工的，医疗期间应当视为出勤，所在工作单位不得扣减其工资、奖金，不得降低其福利待遇", "见义勇为负伤人员无工作单位或者没有固定收入的，其生活费由见义勇为行为发生地县级人民政府，从见义勇为基金中给予补助"]⟩
theorem rule_3fee857051a3_16 (e : Evidence) :
    confirmed check_3fee857051a3_16 e = true ↔ e.sameCase = true ∧ e.common check_3fee857051a3_16.head = .yes ∧
      (∃ s ∈ check_3fee857051a3_16.items, matched check_3fee857051a3_16 e s = true) ∧
      (requiresAll check_3fee857051a3_16.mode = true → ∀ s ∈ check_3fee857051a3_16.items, accounted check_3fee857051a3_16 e s = true) :=
  confirmed_iff check_3fee857051a3_16 e
set_option maxRecDepth 4096 in
example : tests check_3fee857051a3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十七条（节选）　见义勇为人员的伤残等级由有关部门按照下列规定评定：（一）因见义勇为致残的企业事业单位职工及社会团体的工作人员，其伤残等级由市（州）劳动能力鉴定委员会按照规定进行评定；（二）因见义勇为致残的国家机关工作人员、无工作单位人员医疗终结后，由民政部门按照有关规定评定伤残等级。
连续编号分项核对·列举事项的分项归属
-/
def check_3fee857051a3_17 : Rule :=
  ⟨"见义勇为人员的伤残等级由有关部门按照下列规定评定：", .candidate, ["因见义勇为致残的企业事业单位职工及社会团体的工作人员，其伤残等级由市（州）劳动能力鉴定委员会按照规定进行评定", "因见义勇为致残的国家机关工作人员、无工作单位人员医疗终结后，由民政部门按照有关规定评定伤残等级"]⟩
theorem rule_3fee857051a3_17 (e : Evidence) :
    confirmed check_3fee857051a3_17 e = true ↔ e.sameCase = true ∧ e.common check_3fee857051a3_17.head = .yes ∧
      (∃ s ∈ check_3fee857051a3_17.items, matched check_3fee857051a3_17 e s = true) ∧
      (requiresAll check_3fee857051a3_17.mode = true → ∀ s ∈ check_3fee857051a3_17.items, accounted check_3fee857051a3_17 e s = true) :=
  confirmed_iff check_3fee857051a3_17 e
set_option maxRecDepth 4096 in
example : tests check_3fee857051a3_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十条（节选）　财政部门、有关部门实施财会监督，应当保障党中央、国务院重大决策部署及省委、省政府中心工作的贯彻落实，重点对落实下列政策中涉及的财政、财务、会计活动开展监督：（一）全国统一大市场建设等优化营商环境政策；（二）国家重大战略实施、重点领域安全能力建设，大规模设备更新、消费品以旧换新等稳增长政策；（三）教育、医疗卫生与健康、社会保障、住房保障、就业创业等民生政策；（四）粮食安全与耕地保护、常态化精准帮扶、乡村产业发展、乡村建设和治理等乡村振兴方面政策；（五）科技创新、产业升级、绿色低碳等发展新质生产力政策；（六）地方政府债务管控、金融风险防范化解等维护财经领域安全稳定政策。
连续编号分项核对·逐项要求的履行记录
-/
def check_1dc403572e10_10 : Rule :=
  ⟨"财政部门、有关部门实施财会监督，应当保障党中央、国务院重大决策部署及省委、省政府中心工作的贯彻落实，重点对落实下列政策中涉及的财政、财务、会计活动开展监督：", .duty, ["全国统一大市场建设等优化营商环境政策", "国家重大战略实施、重点领域安全能力建设，大规模设备更新、消费品以旧换新等稳增长政策", "教育、医疗卫生与健康、社会保障、住房保障、就业创业等民生政策", "粮食安全与耕地保护、常态化精准帮扶、乡村产业发展、乡村建设和治理等乡村振兴方面政策", "科技创新、产业升级、绿色低碳等发展新质生产力政策", "地方政府债务管控、金融风险防范化解等维护财经领域安全稳定政策"]⟩
theorem rule_1dc403572e10_10 (e : Evidence) :
    confirmed check_1dc403572e10_10 e = true ↔ e.sameCase = true ∧ e.common check_1dc403572e10_10.head = .yes ∧
      (∃ s ∈ check_1dc403572e10_10.items, matched check_1dc403572e10_10 e s = true) ∧
      (requiresAll check_1dc403572e10_10.mode = true → ∀ s ∈ check_1dc403572e10_10.items, accounted check_1dc403572e10_10 e s = true) :=
  confirmed_iff check_1dc403572e10_10 e
set_option maxRecDepth 4096 in
example : tests check_1dc403572e10_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十五条（节选）　有下列行为之一者，视情节和危害后果，尚不构成犯罪的，由其所在单位、上级主管机关或者行政监察部门给予行政处分：（一）不服从防汛指挥机构统一调度或者拒不执行防汛指挥机构指令的；（二）拒不执行经批准的防御洪水方案，或者拒不执行有管辖权的防汛指挥机构的防汛调度方案的；（三）有防洪任务的城市在现行防洪标准内出现问题，给国家、集体、个人造成经济损失的；（四）遇到紧急情况时，未依照实际情况制定临时防御洪水方案或者未及时向上级人民政府防汛指挥机构报告，延误、虚报、隐瞒汛情，指挥失误的；（五）在防汛期内有关单位未按照规定对水利工程进行检查或者发现险情未立即采取保护措施，并未及时向防汛指挥机构和上级主管部门报告的；（六）挪用、截贸防汛经费、水利建设基金或者防汛物资的；（七）玩忽职守或者在防汛抢险时脱逃的；（八）汛期有关责任人员未坚守岗位及时掌握污情，延误防汛抗洪工作的；（九）妨碍防汛指挥机构工作人员依法执行职务的；（十）非法扒口决堤或者开闸的；（十一）盗窃、毁损或者破坏堤防、护岸、闸坝等水工程建筑物和防汛工程设施以及水文监测、测量设施、气象测报设施，河岸地质监测设施、通信照明设施的；（十二）未按照规定发布汛情、灾情公告的；（十三）其他危害防汛抢险工作的。
连续编号分项核对·择一事由的触发
-/
def check_b7f3355d82a7_45 : Rule :=
  ⟨"有下列行为之一者，视情节和危害后果，尚不构成犯罪的，由其所在单位、上级主管机关或者行政监察部门给予行政处分：", .reason, ["不服从防汛指挥机构统一调度或者拒不执行防汛指挥机构指令的", "拒不执行经批准的防御洪水方案，或者拒不执行有管辖权的防汛指挥机构的防汛调度方案的", "有防洪任务的城市在现行防洪标准内出现问题，给国家、集体、个人造成经济损失的", "遇到紧急情况时，未依照实际情况制定临时防御洪水方案或者未及时向上级人民政府防汛指挥机构报告，延误、虚报、隐瞒汛情，指挥失误的", "在防汛期内有关单位未按照规定对水利工程进行检查或者发现险情未立即采取保护措施，并未及时向防汛指挥机构和上级主管部门报告的", "挪用、截贸防汛经费、水利建设基金或者防汛物资的", "玩忽职守或者在防汛抢险时脱逃的", "汛期有关责任人员未坚守岗位及时掌握污情，延误防汛抗洪工作的", "妨碍防汛指挥机构工作人员依法执行职务的", "非法扒口决堤或者开闸的", "盗窃、毁损或者破坏堤防、护岸、闸坝等水工程建筑物和防汛工程设施以及水文监测、测量设施、气象测报设施，河岸地质监测设施、通信照明设施的", "未按照规定发布汛情、灾情公告的", "其他危害防汛抢险工作的"]⟩
theorem rule_b7f3355d82a7_45 (e : Evidence) :
    confirmed check_b7f3355d82a7_45 e = true ↔ e.sameCase = true ∧ e.common check_b7f3355d82a7_45.head = .yes ∧
      (∃ s ∈ check_b7f3355d82a7_45.items, matched check_b7f3355d82a7_45 e s = true) ∧
      (requiresAll check_b7f3355d82a7_45.mode = true → ∀ s ∈ check_b7f3355d82a7_45.items, accounted check_b7f3355d82a7_45 e s = true) :=
  confirmed_iff check_b7f3355d82a7_45 e
set_option maxRecDepth 4096 in
example : tests check_b7f3355d82a7_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十三条（节选）　上一年预算执行情况重点说明以下内容：（一）总预算和本级预算及主要收支项目执行情况；（二）专项支出、重点支出、重大投资项目资金的使用情况；（三）结转资金使用情况、资金结转结余情况；（四）本级预算调整及执行情况；（五）财政转移支付安排执行情况；（六）政府债务限额、余额、结构、使用、偿还等情况；（七）本级预算周转金规模和使用情况；（八）本级预备费使用情况；（九）预算稳定调节基金的规模和使用情况；（十）本级人民代表大会批准预算的决议落实情况；（十一）财政政策落实情况；（十二）预算执行中存在的主要问题；（十三）本级人民代表大会要求说明的其他重点内容。
连续编号分项核对·列举事项的分项归属
-/
def check_18f635aab24a_13 : Rule :=
  ⟨"上一年预算执行情况重点说明以下内容：", .candidate, ["总预算和本级预算及主要收支项目执行情况", "专项支出、重点支出、重大投资项目资金的使用情况", "结转资金使用情况、资金结转结余情况", "本级预算调整及执行情况", "财政转移支付安排执行情况", "政府债务限额、余额、结构、使用、偿还等情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "预算稳定调节基金的规模和使用情况", "本级人民代表大会批准预算的决议落实情况", "财政政策落实情况", "预算执行中存在的主要问题", "本级人民代表大会要求说明的其他重点内容"]⟩
theorem rule_18f635aab24a_13 (e : Evidence) :
    confirmed check_18f635aab24a_13 e = true ↔ e.sameCase = true ∧ e.common check_18f635aab24a_13.head = .yes ∧
      (∃ s ∈ check_18f635aab24a_13.items, matched check_18f635aab24a_13 e s = true) ∧
      (requiresAll check_18f635aab24a_13.mode = true → ∀ s ∈ check_18f635aab24a_13.items, accounted check_18f635aab24a_13 e s = true) :=
  confirmed_iff check_18f635aab24a_13 e
set_option maxRecDepth 4096 in
example : tests check_18f635aab24a_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十二条（节选）　审计机关应当依法履行下列职责:（一）对国家机关预算执行情况和决算以及其他财政收支情况进行审计；对政府投资和以政府投资为主的建设项目预算执行情况和决算进行审计；对国有控股公司、金融机构等企业资产负债损益情况和对国家的事业单位、人民团体的财务收支等情况进行审计；（二）对国家机关和属于审计监督对象的其他单位的主要负责人进行经济责任审计；（三）收集、分析、处理违反财经、行政纪律的信息，提出完善财经制度的措施，并开展法制宣传和教育；（四）指导、监督内部审计工作；（五）针对职务犯罪隐患提出预防对策和审计建议；（六）预防职务犯罪的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8459f33416d3_12 : Rule :=
  ⟨"审计机关应当依法履行下列职责:", .role, ["对国家机关预算执行情况和决算以及其他财政收支情况进行审计；对政府投资和以政府投资为主的建设项目预算执行情况和决算进行审计；对国有控股公司、金融机构等企业资产负债损益情况和对国家的事业单位、人民团体的财务收支等情况进行审计", "对国家机关和属于审计监督对象的其他单位的主要负责人进行经济责任审计", "收集、分析、处理违反财经、行政纪律的信息，提出完善财经制度的措施，并开展法制宣传和教育", "指导、监督内部审计工作", "针对职务犯罪隐患提出预防对策和审计建议", "预防职务犯罪的其他职责"]⟩
theorem rule_8459f33416d3_12 (e : Evidence) :
    confirmed check_8459f33416d3_12 e = true ↔ e.sameCase = true ∧ e.common check_8459f33416d3_12.head = .yes ∧
      (∃ s ∈ check_8459f33416d3_12.items, matched check_8459f33416d3_12 e s = true) ∧
      (requiresAll check_8459f33416d3_12.mode = true → ∀ s ∈ check_8459f33416d3_12.items, accounted check_8459f33416d3_12 e s = true) :=
  confirmed_iff check_8459f33416d3_12 e
set_option maxRecDepth 4096 in
example : tests check_8459f33416d3_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十一条（节选）　检察机关、监察机关、审计机关在开展预防职务犯罪工作中，按照各自的职权，可以采取下列措施:（一）要求有关单位和人员如实、及时提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者予以复制；（二）要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明；（三）责令有关单位和人员停止违反法律、法规和行政纪律的行为；（四）建议有关单位对有违反法律、法规和严重违反行政纪律的人员暂停其执行职务。
连续编号分项核对·列举事项的分项归属
-/
def check_8459f33416d3_21 : Rule :=
  ⟨"检察机关、监察机关、审计机关在开展预防职务犯罪工作中，按照各自的职权，可以采取下列措施:", .candidate, ["要求有关单位和人员如实、及时提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者予以复制", "要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明", "责令有关单位和人员停止违反法律、法规和行政纪律的行为", "建议有关单位对有违反法律、法规和严重违反行政纪律的人员暂停其执行职务"]⟩
theorem rule_8459f33416d3_21 (e : Evidence) :
    confirmed check_8459f33416d3_21 e = true ↔ e.sameCase = true ∧ e.common check_8459f33416d3_21.head = .yes ∧
      (∃ s ∈ check_8459f33416d3_21.items, matched check_8459f33416d3_21 e s = true) ∧
      (requiresAll check_8459f33416d3_21.mode = true → ∀ s ∈ check_8459f33416d3_21.items, accounted check_8459f33416d3_21 e s = true) :=
  confirmed_iff check_8459f33416d3_21 e
set_option maxRecDepth 4096 in
example : tests check_8459f33416d3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第二十条（节选）　县级以上人民政府应当加大财政投入力度，结合本地实际，对下列黑土地保护措施进行财政补贴：（一）秸秆还田；（二）测土配方施肥；（三）有机肥施用；（四）轮作、免（少）耕、深松、深翻；（五）休耕；（六）农田防护林建设；（七）耕作层土壤剥离利用；（八）农田水利工程建设；（九）其他有效的黑土地保护、利用、治理、修恢复措施。
连续编号分项核对·列举事项的分项归属
-/
def check_39b7b0810824_20 : Rule :=
  ⟨"县级以上人民政府应当加大财政投入力度，结合本地实际，对下列黑土地保护措施进行财政补贴：", .candidate, ["秸秆还田", "测土配方施肥", "有机肥施用", "轮作、免（少）耕、深松、深翻", "休耕", "农田防护林建设", "耕作层土壤剥离利用", "农田水利工程建设", "其他有效的黑土地保护、利用、治理、修恢复措施"]⟩
theorem rule_39b7b0810824_20 (e : Evidence) :
    confirmed check_39b7b0810824_20 e = true ↔ e.sameCase = true ∧ e.common check_39b7b0810824_20.head = .yes ∧
      (∃ s ∈ check_39b7b0810824_20.items, matched check_39b7b0810824_20 e s = true) ∧
      (requiresAll check_39b7b0810824_20.mode = true → ∀ s ∈ check_39b7b0810824_20.items, accounted check_39b7b0810824_20 e s = true) :=
  confirmed_iff check_39b7b0810824_20 e
set_option maxRecDepth 4096 in
example : tests check_39b7b0810824_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
