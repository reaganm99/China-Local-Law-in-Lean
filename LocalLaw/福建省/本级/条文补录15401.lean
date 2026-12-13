import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十一条（节选）　有条件的单位还可组织专业技术人员通过以下形式接受继续教育：（一）参加高等院校、科研单位、学术团体和继续教育管理部门举办的各种进修班、研修班和培训班；（二）到教学、科研、生产单位学习；（三）参加国内外学术会议和学术讲座；（四）出国（境）进修；（五）参加函授、刊授、夜大、电大学习等。
连续编号分项核对·列举事项的分项归属
-/
def check_60835743f05b_11 : Rule :=
  ⟨"有条件的单位还可组织专业技术人员通过以下形式接受继续教育：", .candidate, ["参加高等院校、科研单位、学术团体和继续教育管理部门举办的各种进修班、研修班和培训班", "到教学、科研、生产单位学习", "参加国内外学术会议和学术讲座", "出国（境）进修", "参加函授、刊授、夜大、电大学习等"]⟩
theorem rule_60835743f05b_11 (e : Evidence) :
    confirmed check_60835743f05b_11 e = true ↔ e.sameCase = true ∧ e.common check_60835743f05b_11.head = .yes ∧
      (∃ s ∈ check_60835743f05b_11.items, matched check_60835743f05b_11 e s = true) ∧
      (requiresAll check_60835743f05b_11.mode = true → ∀ s ∈ check_60835743f05b_11.items, accounted check_60835743f05b_11 e s = true) :=
  confirmed_iff check_60835743f05b_11 e
set_option maxRecDepth 4096 in
example : tests check_60835743f05b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十五条（节选）　继续教育经费按下列途径筹措：（一）省、市（地）、县（市、区）人民政府财政部门应根据财力将继续教育主管部门的继续教育工作经费列入年度财政预算；（二）企业、事业单位继续教育经费应在规定的职工教育经费中安排，其中企业开发新技术、研究新产品的继续教育费用，可在管理费用中安排；（三）省人事行政部门可依法建立继续教育基金；（四）接受社会各界捐资赞助。
连续编号分项核对·列举事项的分项归属
-/
def check_60835743f05b_15 : Rule :=
  ⟨"继续教育经费按下列途径筹措：", .candidate, ["省、市（地）、县（市、区）人民政府财政部门应根据财力将继续教育主管部门的继续教育工作经费列入年度财政预算", "企业、事业单位继续教育经费应在规定的职工教育经费中安排，其中企业开发新技术、研究新产品的继续教育费用，可在管理费用中安排", "省人事行政部门可依法建立继续教育基金", "接受社会各界捐资赞助"]⟩
theorem rule_60835743f05b_15 (e : Evidence) :
    confirmed check_60835743f05b_15 e = true ↔ e.sameCase = true ∧ e.common check_60835743f05b_15.head = .yes ∧
      (∃ s ∈ check_60835743f05b_15.items, matched check_60835743f05b_15 e s = true) ∧
      (requiresAll check_60835743f05b_15.mode = true → ∀ s ∈ check_60835743f05b_15.items, accounted check_60835743f05b_15 e s = true) :=
  confirmed_iff check_60835743f05b_15 e
set_option maxRecDepth 4096 in
example : tests check_60835743f05b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第九条（节选）　人事争议仲裁委员会由下列人员组成：（一）同级人民政府人事行政部门的代表；（二）同级地方总工会的代表；（三）同级人民政府指定的事业单位主管部门的代表；（四）法律专家。
连续编号分项核对·列举事项的分项归属
-/
def check_5182caef76ce_9 : Rule :=
  ⟨"人事争议仲裁委员会由下列人员组成：", .candidate, ["同级人民政府人事行政部门的代表", "同级地方总工会的代表", "同级人民政府指定的事业单位主管部门的代表", "法律专家"]⟩
theorem rule_5182caef76ce_9 (e : Evidence) :
    confirmed check_5182caef76ce_9 e = true ↔ e.sameCase = true ∧ e.common check_5182caef76ce_9.head = .yes ∧
      (∃ s ∈ check_5182caef76ce_9.items, matched check_5182caef76ce_9 e s = true) ∧
      (requiresAll check_5182caef76ce_9.mode = true → ∀ s ∈ check_5182caef76ce_9.items, accounted check_5182caef76ce_9 e s = true) :=
  confirmed_iff check_5182caef76ce_9 e
set_option maxRecDepth 4096 in
example : tests check_5182caef76ce_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十三条（节选）　经常务委员会决定，不是省人民代表大会代表的下列人员可以列席省人民代表大会会议：（一）省级有关机关、团体负责人；（二）本省选出的全国人民代表大会代表和港澳地区闽籍全国人民代表大会代表；（三）设区的市人民代表大会常务委员会主任、人民政府市长，平潭综合实验区人大工委主任、管委会主任；（四）县（市、区）人民代表大会常务委员会主任；（五）常务委员会副秘书长、各工作机构负责人；（六）常务委员会决定邀请列席的其他有关人员。
连续编号分项核对·列举事项的分项归属
-/
def check_5c39907991c8_23 : Rule :=
  ⟨"经常务委员会决定，不是省人民代表大会代表的下列人员可以列席省人民代表大会会议：", .candidate, ["省级有关机关、团体负责人", "本省选出的全国人民代表大会代表和港澳地区闽籍全国人民代表大会代表", "设区的市人民代表大会常务委员会主任、人民政府市长，平潭综合实验区人大工委主任、管委会主任", "县（市、区）人民代表大会常务委员会主任", "常务委员会副秘书长、各工作机构负责人", "常务委员会决定邀请列席的其他有关人员"]⟩
theorem rule_5c39907991c8_23 (e : Evidence) :
    confirmed check_5c39907991c8_23 e = true ↔ e.sameCase = true ∧ e.common check_5c39907991c8_23.head = .yes ∧
      (∃ s ∈ check_5c39907991c8_23.items, matched check_5c39907991c8_23 e s = true) ∧
      (requiresAll check_5c39907991c8_23.mode = true → ∀ s ∈ check_5c39907991c8_23.items, accounted check_5c39907991c8_23 e s = true) :=
  confirmed_iff check_5c39907991c8_23 e
set_option maxRecDepth 4096 in
example : tests check_5c39907991c8_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十条（节选）　工商业联合会、企业与企业家联合会以及行业协会、商会等应当支持和引导企业和企业经营管理者依法生产经营和履行社会责任，加强行业自律，维护企业与企业经营管理者合法权益，充分发挥政府与企业、企业经营管理者之间的桥梁纽带作用，可以通过下列方式为企业和企业经营管理者提供服务：（一）开展调查研究，汇集企业与企业经营管理者的诉求，及时向有关国家机关提出意见和建议；（二）鼓励企业加强合规管理，支持企业和企业经营管理者就合法权益受侵害的情况向有关国家机关投诉、举报，协助其依法申请行政复议、仲裁或者提起诉讼，参与建立涉企纠纷多元化解合作机制，协助化解纠纷；（三）依照国家和本省规定，作为企业代表组织参加协调劳动关系三方机制，协助企业参与劳动争议的协商、调解、仲裁和诉讼；（四）支持企业公平参与市场竞争，促进对各类所有制企业一视同仁、平等对待；（五）依法接受政府及其有关部门的委托，协调、配合做好其他维护企业和企业经营管理者合法权益的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_88be323fca16_10 : Rule :=
  ⟨"工商业联合会、企业与企业家联合会以及行业协会、商会等应当支持和引导企业和企业经营管理者依法生产经营和履行社会责任，加强行业自律，维护企业与企业经营管理者合法权益，充分发挥政府与企业、企业经营管理者之间的桥梁纽带作用，可以通过下列方式为企业和企业经营管理者提供服务：", .candidate, ["开展调查研究，汇集企业与企业经营管理者的诉求，及时向有关国家机关提出意见和建议", "鼓励企业加强合规管理，支持企业和企业经营管理者就合法权益受侵害的情况向有关国家机关投诉、举报，协助其依法申请行政复议、仲裁或者提起诉讼，参与建立涉企纠纷多元化解合作机制，协助化解纠纷", "依照国家和本省规定，作为企业代表组织参加协调劳动关系三方机制，协助企业参与劳动争议的协商、调解、仲裁和诉讼", "支持企业公平参与市场竞争，促进对各类所有制企业一视同仁、平等对待", "依法接受政府及其有关部门的委托，协调、配合做好其他维护企业和企业经营管理者合法权益的工作"]⟩
theorem rule_88be323fca16_10 (e : Evidence) :
    confirmed check_88be323fca16_10 e = true ↔ e.sameCase = true ∧ e.common check_88be323fca16_10.head = .yes ∧
      (∃ s ∈ check_88be323fca16_10.items, matched check_88be323fca16_10 e s = true) ∧
      (requiresAll check_88be323fca16_10.mode = true → ∀ s ∈ check_88be323fca16_10.items, accounted check_88be323fca16_10 e s = true) :=
  confirmed_iff check_88be323fca16_10 e
set_option maxRecDepth 4096 in
example : tests check_88be323fca16_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十五条（节选）　优先保障高新技术成果转化项目的用地和生产经营用房，采取以下方式提供土地使用权：（一）对属于划拨用地目录范围内的高新技术成果转化项目用地，可以以划拨方式提供土地使用权；（二）划拨用地目录范围外的高新技术成果转化项目用地，可以按照规定，以出让、作价入股或者租赁等有偿方式提供土地使用权。
连续编号分项核对·列举事项的分项归属
-/
def check_36b1793e431f_35 : Rule :=
  ⟨"优先保障高新技术成果转化项目的用地和生产经营用房，采取以下方式提供土地使用权：", .candidate, ["对属于划拨用地目录范围内的高新技术成果转化项目用地，可以以划拨方式提供土地使用权", "划拨用地目录范围外的高新技术成果转化项目用地，可以按照规定，以出让、作价入股或者租赁等有偿方式提供土地使用权"]⟩
theorem rule_36b1793e431f_35 (e : Evidence) :
    confirmed check_36b1793e431f_35 e = true ↔ e.sameCase = true ∧ e.common check_36b1793e431f_35.head = .yes ∧
      (∃ s ∈ check_36b1793e431f_35.items, matched check_36b1793e431f_35 e s = true) ∧
      (requiresAll check_36b1793e431f_35.mode = true → ∀ s ∈ check_36b1793e431f_35.items, accounted check_36b1793e431f_35 e s = true) :=
  confirmed_iff check_36b1793e431f_35 e
set_option maxRecDepth 4096 in
example : tests check_36b1793e431f_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第七条（节选）　省级财政预算内资金按下列比例确定农业投资：（一）农业基本建设投资占基本建设投资总额的百分之二十三以上；（二）支援农村生产支出和各项农业事业费的增长幅度应高于财政经常性收入的增长幅度。
连续编号分项核对·列举事项的分项归属
-/
def check_f9c95c2d7e41_7 : Rule :=
  ⟨"省级财政预算内资金按下列比例确定农业投资：", .candidate, ["农业基本建设投资占基本建设投资总额的百分之二十三以上", "支援农村生产支出和各项农业事业费的增长幅度应高于财政经常性收入的增长幅度"]⟩
theorem rule_f9c95c2d7e41_7 (e : Evidence) :
    confirmed check_f9c95c2d7e41_7 e = true ↔ e.sameCase = true ∧ e.common check_f9c95c2d7e41_7.head = .yes ∧
      (∃ s ∈ check_f9c95c2d7e41_7.items, matched check_f9c95c2d7e41_7 e s = true) ∧
      (requiresAll check_f9c95c2d7e41_7.mode = true → ∀ s ∈ check_f9c95c2d7e41_7.items, accounted check_f9c95c2d7e41_7 e s = true) :=
  confirmed_iff check_f9c95c2d7e41_7 e
set_option maxRecDepth 4096 in
example : tests check_f9c95c2d7e41_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二条（节选）　农民或者农业生产经营组织，在按照法律、法规、国务院授权的部门的决定或者省人民政府制定的规章（简称规章，下同）的规定承担费用和劳务的同时，享有下列权益：（一）有权拒绝摊派、强制性集资、非法收费和罚款等其他负担；（二）有权自行决定参加或不参加保险，但法律、法规有规定的，从其规定；（三）有权自行决定购买或不购买有价证券，订阅或不订阅报纸杂志和书籍；（四）有权自行决定接受或不接受组织或公民提供的技术、劳务、信息等经济活动中各类有偿服务；（五）有权向农民负担监督管理部门和有关部门控告、检举、揭发非法增加农民负担的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_0e82387f850e_2 : Rule :=
  ⟨"农民或者农业生产经营组织，在按照法律、法规、国务院授权的部门的决定或者省人民政府制定的规章（简称规章，下同）的规定承担费用和劳务的同时，享有下列权益：", .candidate, ["有权拒绝摊派、强制性集资、非法收费和罚款等其他负担", "有权自行决定参加或不参加保险，但法律、法规有规定的，从其规定", "有权自行决定购买或不购买有价证券，订阅或不订阅报纸杂志和书籍", "有权自行决定接受或不接受组织或公民提供的技术、劳务、信息等经济活动中各类有偿服务", "有权向农民负担监督管理部门和有关部门控告、检举、揭发非法增加农民负担的行为"]⟩
theorem rule_0e82387f850e_2 (e : Evidence) :
    confirmed check_0e82387f850e_2 e = true ↔ e.sameCase = true ∧ e.common check_0e82387f850e_2.head = .yes ∧
      (∃ s ∈ check_0e82387f850e_2.items, matched check_0e82387f850e_2 e s = true) ∧
      (requiresAll check_0e82387f850e_2.mode = true → ∀ s ∈ check_0e82387f850e_2.items, accounted check_0e82387f850e_2 e s = true) :=
  confirmed_iff check_0e82387f850e_2 e
set_option maxRecDepth 4096 in
example : tests check_0e82387f850e_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三条（节选）　本条例所称华侨历史文化遗存，是指各历史时期特别是近现代，华侨在生产生活以及参与国内革命、建设等社会活动中形成的，具有重要纪念意义、教育意义和文化、历史、艺术价值，并在一定区域内具有典型代表性的下列遗址、遗迹、场所和其他实物：（一）不可移动的华侨历史文化遗存，包括华侨的故（旧）居、祖厝、宗祠、纪念堂（馆）、碑、亭，侨批信局遗（旧）址，侨捐侨建工程，烈士纪念设施等；（二）可移动的华侨历史文化遗存，包括侨批、文书、手稿、书刊、声像、票据、证件、族谱以及反映华侨习俗、礼仪、纪念活动等的资料。
连续编号分项核对·列举事项的分项归属
-/
def check_b7c73e090ffa_3 : Rule :=
  ⟨"本条例所称华侨历史文化遗存，是指各历史时期特别是近现代，华侨在生产生活以及参与国内革命、建设等社会活动中形成的，具有重要纪念意义、教育意义和文化、历史、艺术价值，并在一定区域内具有典型代表性的下列遗址、遗迹、场所和其他实物：", .candidate, ["不可移动的华侨历史文化遗存，包括华侨的故（旧）居、祖厝、宗祠、纪念堂（馆）、碑、亭，侨批信局遗（旧）址，侨捐侨建工程，烈士纪念设施等", "可移动的华侨历史文化遗存，包括侨批、文书、手稿、书刊、声像、票据、证件、族谱以及反映华侨习俗、礼仪、纪念活动等的资料"]⟩
theorem rule_b7c73e090ffa_3 (e : Evidence) :
    confirmed check_b7c73e090ffa_3 e = true ↔ e.sameCase = true ∧ e.common check_b7c73e090ffa_3.head = .yes ∧
      (∃ s ∈ check_b7c73e090ffa_3.items, matched check_b7c73e090ffa_3 e s = true) ∧
      (requiresAll check_b7c73e090ffa_3.mode = true → ∀ s ∈ check_b7c73e090ffa_3.items, accounted check_b7c73e090ffa_3 e s = true) :=
  confirmed_iff check_b7c73e090ffa_3 e
set_option maxRecDepth 4096 in
example : tests check_b7c73e090ffa_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二条（节选）　本条例所称华侨捐赠兴办公益事业，是指华侨个人、华侨社团、华侨投资企业无偿捐赠财产在本省行政区域内用于下列事项：（一）救助灾害、救济贫困、扶助残疾人等活动；（二）教育、科学、文化、卫生、体育事业；（三）环境保护、公共设施建设；（四）其他社会公共事业和福利事业。
连续编号分项核对·列举事项的分项归属
-/
def check_6549541c9c36_2 : Rule :=
  ⟨"本条例所称华侨捐赠兴办公益事业，是指华侨个人、华侨社团、华侨投资企业无偿捐赠财产在本省行政区域内用于下列事项：", .candidate, ["救助灾害、救济贫困、扶助残疾人等活动", "教育、科学、文化、卫生、体育事业", "环境保护、公共设施建设", "其他社会公共事业和福利事业"]⟩
theorem rule_6549541c9c36_2 (e : Evidence) :
    confirmed check_6549541c9c36_2 e = true ↔ e.sameCase = true ∧ e.common check_6549541c9c36_2.head = .yes ∧
      (∃ s ∈ check_6549541c9c36_2.items, matched check_6549541c9c36_2 e s = true) ∧
      (requiresAll check_6549541c9c36_2.mode = true → ∀ s ∈ check_6549541c9c36_2.items, accounted check_6549541c9c36_2 e s = true) :=
  confirmed_iff check_6549541c9c36_2 e
set_option maxRecDepth 4096 in
example : tests check_6549541c9c36_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十一条（节选）　具备下列条件的街区，可以申报历史文化街区：（一）保留着较完整的历史风貌和历史建筑；（二）构成的历史风貌、历史建筑和环境要素应当具有真实性；（三）历史文化街区用地面积不小于一公顷；（四）历史文化街区内文物古迹、历史建筑以及能够展现当地历史风貌特色的建筑物、构筑物的用地面积达到保护范围内建筑总用地的百分之五十以上。
连续编号分项核对·列举事项的分项归属
-/
def check_87beb5c038b7_11 : Rule :=
  ⟨"具备下列条件的街区，可以申报历史文化街区：", .candidate, ["保留着较完整的历史风貌和历史建筑", "构成的历史风貌、历史建筑和环境要素应当具有真实性", "历史文化街区用地面积不小于一公顷", "历史文化街区内文物古迹、历史建筑以及能够展现当地历史风貌特色的建筑物、构筑物的用地面积达到保护范围内建筑总用地的百分之五十以上"]⟩
theorem rule_87beb5c038b7_11 (e : Evidence) :
    confirmed check_87beb5c038b7_11 e = true ↔ e.sameCase = true ∧ e.common check_87beb5c038b7_11.head = .yes ∧
      (∃ s ∈ check_87beb5c038b7_11.items, matched check_87beb5c038b7_11 e s = true) ∧
      (requiresAll check_87beb5c038b7_11.mode = true → ∀ s ∈ check_87beb5c038b7_11.items, accounted check_87beb5c038b7_11 e s = true) :=
  confirmed_iff check_87beb5c038b7_11 e
set_option maxRecDepth 4096 in
example : tests check_87beb5c038b7_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十二条（节选）　相关部门查处涉嫌无合法来源证明进口货物、物品经营行为，可以依法采取下列措施，有关单位和个人应当配合：（一）询问当事人或者有关人员；（二）查阅、复制或者登记保存与涉嫌违法行为有关的电子数据、合同、票据、账簿以及其他相关资料；（三）对涉嫌违法行为的有关场所、运输工具、设备实施现场检查；（四）查封、扣押涉嫌无合法来源证明的进口货物、物品以及涉案运输工具、设备；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3f50f37c1f6e_22 : Rule :=
  ⟨"相关部门查处涉嫌无合法来源证明进口货物、物品经营行为，可以依法采取下列措施，有关单位和个人应当配合：", .candidate, ["询问当事人或者有关人员", "查阅、复制或者登记保存与涉嫌违法行为有关的电子数据、合同、票据、账簿以及其他相关资料", "对涉嫌违法行为的有关场所、运输工具、设备实施现场检查", "查封、扣押涉嫌无合法来源证明的进口货物、物品以及涉案运输工具、设备", "法律、法规规定的其他措施"]⟩
theorem rule_3f50f37c1f6e_22 (e : Evidence) :
    confirmed check_3f50f37c1f6e_22 e = true ↔ e.sameCase = true ∧ e.common check_3f50f37c1f6e_22.head = .yes ∧
      (∃ s ∈ check_3f50f37c1f6e_22.items, matched check_3f50f37c1f6e_22 e s = true) ∧
      (requiresAll check_3f50f37c1f6e_22.mode = true → ∀ s ∈ check_3f50f37c1f6e_22.items, accounted check_3f50f37c1f6e_22 e s = true) :=
  confirmed_iff check_3f50f37c1f6e_22 e
set_option maxRecDepth 4096 in
example : tests check_3f50f37c1f6e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第三十二条（节选）　本条例下列用语的含义：（一）成品油，是指汽油、煤油、柴油以及其他具有相同用途的乙醇汽油和生物柴油等替代燃料（包括添加染色剂的“红油”“白油”“蓝油”等）；（二）电子烟，是指用于产生气溶胶供人抽吸等的电子传送系统，包括烟弹、烟具以及烟弹与烟具组合销售的产品等。
连续编号分项核对·列举事项的分项归属
-/
def check_3f50f37c1f6e_32 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["成品油，是指汽油、煤油、柴油以及其他具有相同用途的乙醇汽油和生物柴油等替代燃料（包括添加染色剂的“红油”“白油”“蓝油”等）", "电子烟，是指用于产生气溶胶供人抽吸等的电子传送系统，包括烟弹、烟具以及烟弹与烟具组合销售的产品等"]⟩
theorem rule_3f50f37c1f6e_32 (e : Evidence) :
    confirmed check_3f50f37c1f6e_32 e = true ↔ e.sameCase = true ∧ e.common check_3f50f37c1f6e_32.head = .yes ∧
      (∃ s ∈ check_3f50f37c1f6e_32.items, matched check_3f50f37c1f6e_32 e s = true) ∧
      (requiresAll check_3f50f37c1f6e_32.mode = true → ∀ s ∈ check_3f50f37c1f6e_32.items, accounted check_3f50f37c1f6e_32 e s = true) :=
  confirmed_iff check_3f50f37c1f6e_32 e
set_option maxRecDepth 4096 in
example : tests check_3f50f37c1f6e_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十二条（节选）　规范性文件存在下列情形之一的，人大专门委员会、人大常委会工作机构可以组织开展专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整的；（二）涉及重要法律、法规实施的；（三）涉及教育、医疗、就业等人民群众切身利益和社会普遍关注的重大问题的；（四）上级人大及其常委会要求开展专项审查的；（五）发现特定领域或者相关类别的规范性文件存在共性问题的；（六）其他需要进行专项审查的情形。
连续编号分项核对·择一事由的触发
-/
def check_74d45ed4ac3e_22 : Rule :=
  ⟨"规范性文件存在下列情形之一的，人大专门委员会、人大常委会工作机构可以组织开展专项审查：", .reason, ["涉及党中央决策部署、国家重大改革和政策调整的", "涉及重要法律、法规实施的", "涉及教育、医疗、就业等人民群众切身利益和社会普遍关注的重大问题的", "上级人大及其常委会要求开展专项审查的", "发现特定领域或者相关类别的规范性文件存在共性问题的", "其他需要进行专项审查的情形"]⟩
theorem rule_74d45ed4ac3e_22 (e : Evidence) :
    confirmed check_74d45ed4ac3e_22 e = true ↔ e.sameCase = true ∧ e.common check_74d45ed4ac3e_22.head = .yes ∧
      (∃ s ∈ check_74d45ed4ac3e_22.items, matched check_74d45ed4ac3e_22 e s = true) ∧
      (requiresAll check_74d45ed4ac3e_22.mode = true → ∀ s ∈ check_74d45ed4ac3e_22.items, accounted check_74d45ed4ac3e_22 e s = true) :=
  confirmed_iff check_74d45ed4ac3e_22 e
set_option maxRecDepth 4096 in
example : tests check_74d45ed4ac3e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第十五条（节选）　登记部门自受理申请之日起，核准登记或决定暂缓登记的期限分别为：（一）初始登记为三个月内；（二）变更登记为一个月内；（三）租赁、抵押登记为三日内；（四）注销登记为三日内。
连续编号分项核对·列举事项的分项归属
-/
def check_2e6325da2d62_15 : Rule :=
  ⟨"登记部门自受理申请之日起，核准登记或决定暂缓登记的期限分别为：", .candidate, ["初始登记为三个月内", "变更登记为一个月内", "租赁、抵押登记为三日内", "注销登记为三日内"]⟩
theorem rule_2e6325da2d62_15 (e : Evidence) :
    confirmed check_2e6325da2d62_15 e = true ↔ e.sameCase = true ∧ e.common check_2e6325da2d62_15.head = .yes ∧
      (∃ s ∈ check_2e6325da2d62_15.items, matched check_2e6325da2d62_15 e s = true) ∧
      (requiresAll check_2e6325da2d62_15.mode = true → ∀ s ∈ check_2e6325da2d62_15.items, accounted check_2e6325da2d62_15 e s = true) :=
  confirmed_iff check_2e6325da2d62_15 e
set_option maxRecDepth 4096 in
example : tests check_2e6325da2d62_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十条（节选）　初始登记的申请期限分别为：（一）县级以上地方人民政府总登记公告规定的期限内，或者在知道总登记公告或接到登记部门通知之日起十日内；（二）以划拨方式取得建设用地的在建项目，应当在建设项目竣工之日起三十日内；（三）以出让方式取得国有土地使用权的，应当在缴清土地使用权出让金之日起三十日内。
连续编号分项核对·列举事项的分项归属
-/
def check_2e6325da2d62_20 : Rule :=
  ⟨"初始登记的申请期限分别为：", .candidate, ["县级以上地方人民政府总登记公告规定的期限内，或者在知道总登记公告或接到登记部门通知之日起十日内", "以划拨方式取得建设用地的在建项目，应当在建设项目竣工之日起三十日内", "以出让方式取得国有土地使用权的，应当在缴清土地使用权出让金之日起三十日内"]⟩
theorem rule_2e6325da2d62_20 (e : Evidence) :
    confirmed check_2e6325da2d62_20 e = true ↔ e.sameCase = true ∧ e.common check_2e6325da2d62_20.head = .yes ∧
      (∃ s ∈ check_2e6325da2d62_20.items, matched check_2e6325da2d62_20 e s = true) ∧
      (requiresAll check_2e6325da2d62_20.mode = true → ∀ s ∈ check_2e6325da2d62_20.items, accounted check_2e6325da2d62_20 e s = true) :=
  confirmed_iff check_2e6325da2d62_20 e
set_option maxRecDepth 4096 in
example : tests check_2e6325da2d62_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十条（节选）　土地管理部门依法行使下列监察权：（一）对本行政区域内的单位和个人贯彻执行土地法律、法规的情况和土地使用、土地权属变更的情况进行监督检查，并可查阅、复制与土地监察事项有关的文件、凭证等资料；（二）对正在进行的土地违法行为，有权依法采取必要的强制措施予以制止；（三）在查处土地违法案件中，可对有关当事人和知情人采取笔录、录音等方式进行调查取证；（四）对违反土地法规的单位和个人依法给予行政处罚和其他处理；（五）建议有关单位对违反土地法规的国家工作人员给予行政处分。
连续编号分项核对·列举事项的分项归属
-/
def check_358088361cfc_10 : Rule :=
  ⟨"土地管理部门依法行使下列监察权：", .candidate, ["对本行政区域内的单位和个人贯彻执行土地法律、法规的情况和土地使用、土地权属变更的情况进行监督检查，并可查阅、复制与土地监察事项有关的文件、凭证等资料", "对正在进行的土地违法行为，有权依法采取必要的强制措施予以制止", "在查处土地违法案件中，可对有关当事人和知情人采取笔录、录音等方式进行调查取证", "对违反土地法规的单位和个人依法给予行政处罚和其他处理", "建议有关单位对违反土地法规的国家工作人员给予行政处分"]⟩
theorem rule_358088361cfc_10 (e : Evidence) :
    confirmed check_358088361cfc_10 e = true ↔ e.sameCase = true ∧ e.common check_358088361cfc_10.head = .yes ∧
      (∃ s ∈ check_358088361cfc_10.items, matched check_358088361cfc_10 e s = true) ∧
      (requiresAll check_358088361cfc_10.mode = true → ∀ s ∈ check_358088361cfc_10.items, accounted check_358088361cfc_10 e s = true) :=
  confirmed_iff check_358088361cfc_10 e
set_option maxRecDepth 4096 in
example : tests check_358088361cfc_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十二条（节选）　省土地管理部门管辖全省行政区域内的下列案件：（一）发生在市（地）一级的超越批准权限非法批准占用土地的案件；（二）在全省范围内有重大影响的土地违法案件；（三）省人民政府和国家土地管理局交办的土地案件；（四）认为应当直接处理的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_358088361cfc_12 : Rule :=
  ⟨"省土地管理部门管辖全省行政区域内的下列案件：", .candidate, ["发生在市（地）一级的超越批准权限非法批准占用土地的案件", "在全省范围内有重大影响的土地违法案件", "省人民政府和国家土地管理局交办的土地案件", "认为应当直接处理的案件"]⟩
theorem rule_358088361cfc_12 (e : Evidence) :
    confirmed check_358088361cfc_12 e = true ↔ e.sameCase = true ∧ e.common check_358088361cfc_12.head = .yes ∧
      (∃ s ∈ check_358088361cfc_12.items, matched check_358088361cfc_12 e s = true) ∧
      (requiresAll check_358088361cfc_12.mode = true → ∀ s ∈ check_358088361cfc_12.items, accounted check_358088361cfc_12 e s = true) :=
  confirmed_iff check_358088361cfc_12 e
set_option maxRecDepth 4096 in
example : tests check_358088361cfc_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十三条（节选）　市（地）土地管理部门管辖本行政区域内的下列案件：（一）发生在县（市、区）一级的超越批准权限非法批准占用土地的案件；（二）在本行政区域内有重大影响的土地违法案件；（三）同级人民政府和上级土地管理部门交办的土地案件；（四）认为应当直接处理的土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_358088361cfc_13 : Rule :=
  ⟨"市（地）土地管理部门管辖本行政区域内的下列案件：", .candidate, ["发生在县（市、区）一级的超越批准权限非法批准占用土地的案件", "在本行政区域内有重大影响的土地违法案件", "同级人民政府和上级土地管理部门交办的土地案件", "认为应当直接处理的土地违法案件"]⟩
theorem rule_358088361cfc_13 (e : Evidence) :
    confirmed check_358088361cfc_13 e = true ↔ e.sameCase = true ∧ e.common check_358088361cfc_13.head = .yes ∧
      (∃ s ∈ check_358088361cfc_13.items, matched check_358088361cfc_13 e s = true) ∧
      (requiresAll check_358088361cfc_13.mode = true → ∀ s ∈ check_358088361cfc_13.items, accounted check_358088361cfc_13 e s = true) :=
  confirmed_iff check_358088361cfc_13 e
set_option maxRecDepth 4096 in
example : tests check_358088361cfc_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十二条（节选）　土地违法案件调查结束后，应当根据事实和法律，分别下列情形予以处理：（一）违法事实不清，证据不足的，予以销案；（二）认定违法事实清楚，证据确凿的，作出《土地违法案件行政处罚决定书》，送达当事人；（三）认定侵犯土地所有权或者使用权的，作出《土地侵权行为处理决定书》，送达当事人；（四）认定国家工作人员违法违纪须给予纪律处分的，提出书面建议并附调查报告和有关证据，移送当事人所在单位或其上级主管机关或纪检监察机关处理；（五）认为当事人行为构成犯罪的，将案件及时移送司法机关依法追究刑事责任。
连续编号分项核对·列举事项的分项归属
-/
def check_358088361cfc_22 : Rule :=
  ⟨"土地违法案件调查结束后，应当根据事实和法律，分别下列情形予以处理：", .candidate, ["违法事实不清，证据不足的，予以销案", "认定违法事实清楚，证据确凿的，作出《土地违法案件行政处罚决定书》，送达当事人", "认定侵犯土地所有权或者使用权的，作出《土地侵权行为处理决定书》，送达当事人", "认定国家工作人员违法违纪须给予纪律处分的，提出书面建议并附调查报告和有关证据，移送当事人所在单位或其上级主管机关或纪检监察机关处理", "认为当事人行为构成犯罪的，将案件及时移送司法机关依法追究刑事责任"]⟩
theorem rule_358088361cfc_22 (e : Evidence) :
    confirmed check_358088361cfc_22 e = true ↔ e.sameCase = true ∧ e.common check_358088361cfc_22.head = .yes ∧
      (∃ s ∈ check_358088361cfc_22.items, matched check_358088361cfc_22 e s = true) ∧
      (requiresAll check_358088361cfc_22.mode = true → ∀ s ∈ check_358088361cfc_22.items, accounted check_358088361cfc_22 e s = true) :=
  confirmed_iff check_358088361cfc_22 e
set_option maxRecDepth 4096 in
example : tests check_358088361cfc_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十五条（节选）　有关部门按照各自职责做好下列工作：（一）中央金融管理部门在本省的分支或者派出机构、地方金融监管部门开展风险识别、预警、防范、化解和处置工作；（二）公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施；（三）市场监督管理部门应当依法加强对企业名称、经营范围和股东登记的管理；（四）网信、通信管理等部门对违法违规开展金融业务的互联网信息提供者依法进行处置；（五）人民法院、人民检察院和其他相关行业主管部门依法做好风险防范、化解与处置工作。
连续编号分项核对·列举事项的分项归属
-/
def check_1559be5bd051_35 : Rule :=
  ⟨"有关部门按照各自职责做好下列工作：", .candidate, ["中央金融管理部门在本省的分支或者派出机构、地方金融监管部门开展风险识别、预警、防范、化解和处置工作", "公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施", "市场监督管理部门应当依法加强对企业名称、经营范围和股东登记的管理", "网信、通信管理等部门对违法违规开展金融业务的互联网信息提供者依法进行处置", "人民法院、人民检察院和其他相关行业主管部门依法做好风险防范、化解与处置工作"]⟩
theorem rule_1559be5bd051_35 (e : Evidence) :
    confirmed check_1559be5bd051_35 e = true ↔ e.sameCase = true ∧ e.common check_1559be5bd051_35.head = .yes ∧
      (∃ s ∈ check_1559be5bd051_35.items, matched check_1559be5bd051_35 e s = true) ∧
      (requiresAll check_1559be5bd051_35.mode = true → ∀ s ∈ check_1559be5bd051_35.items, accounted check_1559be5bd051_35 e s = true) :=
  confirmed_iff check_1559be5bd051_35 e
set_option maxRecDepth 4096 in
example : tests check_1559be5bd051_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第十三条（节选）　有下列情形之一的，不予批准取用地下水:（一）可以利用地表水供水的；（二）在地下水超采区域内的；（三）在建筑物或者构筑物安全保护范围内的；（四）容易造成地下水污染的。
连续编号分项核对·择一事由的触发
-/
def check_0188c5294eeb_13 : Rule :=
  ⟨"有下列情形之一的，不予批准取用地下水:", .reason, ["可以利用地表水供水的", "在地下水超采区域内的", "在建筑物或者构筑物安全保护范围内的", "容易造成地下水污染的"]⟩
theorem rule_0188c5294eeb_13 (e : Evidence) :
    confirmed check_0188c5294eeb_13 e = true ↔ e.sameCase = true ∧ e.common check_0188c5294eeb_13.head = .yes ∧
      (∃ s ∈ check_0188c5294eeb_13.items, matched check_0188c5294eeb_13 e s = true) ∧
      (requiresAll check_0188c5294eeb_13.mode = true → ∀ s ∈ check_0188c5294eeb_13.items, accounted check_0188c5294eeb_13 e s = true) :=
  confirmed_iff check_0188c5294eeb_13 e
set_option maxRecDepth 4096 in
example : tests check_0188c5294eeb_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十三条（节选）　城镇供水单位应当具备下列条件，方可从事供水经营：（一）依法取得供水特许经营权、卫生许可、企业法人资格；（二）有符合标准要求的取水、制水、输配水设施；（三）供水水质符合国家和地方生活饮用水卫生标准；（四）具备国家和地方规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测；（五）从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格，持证上岗；（六）有健全的管理制度；（七）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_0188c5294eeb_33 : Rule :=
  ⟨"城镇供水单位应当具备下列条件，方可从事供水经营：", .duty, ["依法取得供水特许经营权、卫生许可、企业法人资格", "有符合标准要求的取水、制水、输配水设施", "供水水质符合国家和地方生活饮用水卫生标准", "具备国家和地方规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测", "从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格，持证上岗", "有健全的管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_0188c5294eeb_33 (e : Evidence) :
    confirmed check_0188c5294eeb_33 e = true ↔ e.sameCase = true ∧ e.common check_0188c5294eeb_33.head = .yes ∧
      (∃ s ∈ check_0188c5294eeb_33.items, matched check_0188c5294eeb_33 e s = true) ∧
      (requiresAll check_0188c5294eeb_33.mode = true → ∀ s ∈ check_0188c5294eeb_33.items, accounted check_0188c5294eeb_33 e s = true) :=
  confirmed_iff check_0188c5294eeb_33 e
set_option maxRecDepth 4096 in
example : tests check_0188c5294eeb_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第九条（节选）　各项建设项目应当留足园林绿化用地，其园林绿化用地面积占建设项目用地总面积的比例分别为：（一）新建区不低于30％，旧城改造区不低于25％，其中居住小区还应按居住人口人均1平方米以上标准建设公共绿地；（二）新建区的主干道不低于20％，次干道不低于15％；旧城改造区扩建的主干道不低于15％，次干道不低于10％；（三）城市园林绿化苗圃、草圃、花圃、盆景基地等生产绿地的建设，应当适应城市园林绿化建设的需要，其用地面积不低于建成区面积的2％；（四）新建医院、疗养院、学校不低于35％；（五）新建有大气污染的建设项目不低于30％，并应按有关规定营造卫生防护林带；（六）公园不低于陆地面积的70％。
连续编号分项核对·列举事项的分项归属
-/
def check_437065f75dd8_9 : Rule :=
  ⟨"各项建设项目应当留足园林绿化用地，其园林绿化用地面积占建设项目用地总面积的比例分别为：", .candidate, ["新建区不低于30％，旧城改造区不低于25％，其中居住小区还应按居住人口人均1平方米以上标准建设公共绿地", "新建区的主干道不低于20％，次干道不低于15％；旧城改造区扩建的主干道不低于15％，次干道不低于10％", "城市园林绿化苗圃、草圃、花圃、盆景基地等生产绿地的建设，应当适应城市园林绿化建设的需要，其用地面积不低于建成区面积的2％", "新建医院、疗养院、学校不低于35％", "新建有大气污染的建设项目不低于30％，并应按有关规定营造卫生防护林带", "公园不低于陆地面积的70％"]⟩
theorem rule_437065f75dd8_9 (e : Evidence) :
    confirmed check_437065f75dd8_9 e = true ↔ e.sameCase = true ∧ e.common check_437065f75dd8_9.head = .yes ∧
      (∃ s ∈ check_437065f75dd8_9.items, matched check_437065f75dd8_9 e s = true) ∧
      (requiresAll check_437065f75dd8_9.mode = true → ∀ s ∈ check_437065f75dd8_9.items, accounted check_437065f75dd8_9 e s = true) :=
  confirmed_iff check_437065f75dd8_9 e
set_option maxRecDepth 4096 in
example : tests check_437065f75dd8_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十三条（节选）　清扫、保洁按下列规定实行划片包干、分工负责：（一）城市主次干道和公共广场，由市容环境卫生行政主管部门负责；（二）住宅小区、小街巷及居民生活区，由街道办事处或居民委员会负责；（三）机场、车站、码头、停车场、影剧院、体育场（馆）、游乐场、商场、医院、公园风景区及小绿地等公共场所和专用道路，由经营管理单位负责；（四）机关、团体、部队、企业、事业单位的院落、宿舍区和市容环境卫生行政主管部门划定的卫生责任区，由责任单位或个人负责；（五）农贸市场、小商品市场，由市场经营管理单位负责；商业摊点由从业者负责；（六）建设工地由施工单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_a67a2579b4a4_13 : Rule :=
  ⟨"清扫、保洁按下列规定实行划片包干、分工负责：", .candidate, ["城市主次干道和公共广场，由市容环境卫生行政主管部门负责", "住宅小区、小街巷及居民生活区，由街道办事处或居民委员会负责", "机场、车站、码头、停车场、影剧院、体育场（馆）、游乐场、商场、医院、公园风景区及小绿地等公共场所和专用道路，由经营管理单位负责", "机关、团体、部队、企业、事业单位的院落、宿舍区和市容环境卫生行政主管部门划定的卫生责任区，由责任单位或个人负责", "农贸市场、小商品市场，由市场经营管理单位负责；商业摊点由从业者负责", "建设工地由施工单位负责"]⟩
theorem rule_a67a2579b4a4_13 (e : Evidence) :
    confirmed check_a67a2579b4a4_13 e = true ↔ e.sameCase = true ∧ e.common check_a67a2579b4a4_13.head = .yes ∧
      (∃ s ∈ check_a67a2579b4a4_13.items, matched check_a67a2579b4a4_13 e s = true) ∧
      (requiresAll check_a67a2579b4a4_13.mode = true → ∀ s ∈ check_a67a2579b4a4_13.items, accounted check_a67a2579b4a4_13 e s = true) :=
  confirmed_iff check_a67a2579b4a4_13 e
set_option maxRecDepth 4096 in
example : tests check_a67a2579b4a4_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第七条（节选）　城建监察人员具备下列条件方可持证上岗：（一）熟悉城建业务，遵纪守法，文明礼貌，作风正派，具有一定政策水平；（二）热爱城建监察工作，认真履行职责；（三）具有相当于中专（高中）毕业以上文化程度，经过法律基础知识和业务知识培训并考核合格。
连续编号分项核对·列举事项的分项归属
-/
def check_f3cf5c86687a_7 : Rule :=
  ⟨"城建监察人员具备下列条件方可持证上岗：", .candidate, ["熟悉城建业务，遵纪守法，文明礼貌，作风正派，具有一定政策水平", "热爱城建监察工作，认真履行职责", "具有相当于中专（高中）毕业以上文化程度，经过法律基础知识和业务知识培训并考核合格"]⟩
theorem rule_f3cf5c86687a_7 (e : Evidence) :
    confirmed check_f3cf5c86687a_7 e = true ↔ e.sameCase = true ∧ e.common check_f3cf5c86687a_7.head = .yes ∧
      (∃ s ∈ check_f3cf5c86687a_7.items, matched check_f3cf5c86687a_7 e s = true) ∧
      (requiresAll check_f3cf5c86687a_7.mode = true → ∀ s ∈ check_f3cf5c86687a_7.items, accounted check_f3cf5c86687a_7 e s = true) :=
  confirmed_iff check_f3cf5c86687a_7 e
set_option maxRecDepth 4096 in
example : tests check_f3cf5c86687a_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十条（节选）　社会统筹基金由以下部分组成：（一）企业和城镇个体劳动者缴纳的职工基本养老保险费划转个人账户金后的剩余部分；（二）社会统筹基金增值部分；（三）财政补贴；（四）其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_ba140424a521_10 : Rule :=
  ⟨"社会统筹基金由以下部分组成：", .candidate, ["企业和城镇个体劳动者缴纳的职工基本养老保险费划转个人账户金后的剩余部分", "社会统筹基金增值部分", "财政补贴", "其他资金"]⟩
theorem rule_ba140424a521_10 (e : Evidence) :
    confirmed check_ba140424a521_10 e = true ↔ e.sameCase = true ∧ e.common check_ba140424a521_10.head = .yes ∧
      (∃ s ∈ check_ba140424a521_10.items, matched check_ba140424a521_10 e s = true) ∧
      (requiresAll check_ba140424a521_10.mode = true → ∀ s ∈ check_ba140424a521_10.items, accounted check_ba140424a521_10 e s = true) :=
  confirmed_iff check_ba140424a521_10 e
set_option maxRecDepth 4096 in
example : tests check_ba140424a521_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十一条（节选）　基本养老保险个人账户金由以下部分组成：（一）本条例实施后职工个人缴纳的全部基本养老保险费；（二）从企业缴纳的基本养老保险费中划转记入的部分；（三）城镇个体劳动者个人缴纳的基本养老保险费中划转记入的部分；（四）基本养老保险个人账户储存额的利息。
连续编号分项核对·列举事项的分项归属
-/
def check_ba140424a521_11 : Rule :=
  ⟨"基本养老保险个人账户金由以下部分组成：", .candidate, ["本条例实施后职工个人缴纳的全部基本养老保险费", "从企业缴纳的基本养老保险费中划转记入的部分", "城镇个体劳动者个人缴纳的基本养老保险费中划转记入的部分", "基本养老保险个人账户储存额的利息"]⟩
theorem rule_ba140424a521_11 (e : Evidence) :
    confirmed check_ba140424a521_11 e = true ↔ e.sameCase = true ∧ e.common check_ba140424a521_11.head = .yes ∧
      (∃ s ∈ check_ba140424a521_11.items, matched check_ba140424a521_11 e s = true) ∧
      (requiresAll check_ba140424a521_11.mode = true → ∀ s ∈ check_ba140424a521_11.items, accounted check_ba140424a521_11 e s = true) :=
  confirmed_iff check_ba140424a521_11 e
set_option maxRecDepth 4096 in
example : tests check_ba140424a521_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三条（节选）　具备下列条件的失业人员，可以领取失业保险金:（一）按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满一年的；（二）非因本人意愿中断就业的；（三）已办理失业登记，并有求职要求的。
连续编号分项核对·列举事项的分项归属
-/
def check_0bf2f3cfdc27_3 : Rule :=
  ⟨"具备下列条件的失业人员，可以领取失业保险金:", .candidate, ["按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满一年的", "非因本人意愿中断就业的", "已办理失业登记，并有求职要求的"]⟩
theorem rule_0bf2f3cfdc27_3 (e : Evidence) :
    confirmed check_0bf2f3cfdc27_3 e = true ↔ e.sameCase = true ∧ e.common check_0bf2f3cfdc27_3.head = .yes ∧
      (∃ s ∈ check_0bf2f3cfdc27_3.items, matched check_0bf2f3cfdc27_3 e s = true) ∧
      (requiresAll check_0bf2f3cfdc27_3.mode = true → ∀ s ∈ check_0bf2f3cfdc27_3.items, accounted check_0bf2f3cfdc27_3 e s = true) :=
  confirmed_iff check_0bf2f3cfdc27_3 e
set_option maxRecDepth 4096 in
example : tests check_0bf2f3cfdc27_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第七条（节选）　失业保险基金由下列各项构成:（一）单位和职工缴纳的失业保险费；（二）失业保险基金的利息；（三）财政补贴；（四）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_0bf2f3cfdc27_7 : Rule :=
  ⟨"失业保险基金由下列各项构成:", .candidate, ["单位和职工缴纳的失业保险费", "失业保险基金的利息", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_0bf2f3cfdc27_7 (e : Evidence) :
    confirmed check_0bf2f3cfdc27_7 e = true ↔ e.sameCase = true ∧ e.common check_0bf2f3cfdc27_7.head = .yes ∧
      (∃ s ∈ check_0bf2f3cfdc27_7.items, matched check_0bf2f3cfdc27_7 e s = true) ∧
      (requiresAll check_0bf2f3cfdc27_7.mode = true → ∀ s ∈ check_0bf2f3cfdc27_7.items, accounted check_0bf2f3cfdc27_7 e s = true) :=
  confirmed_iff check_0bf2f3cfdc27_7 e
set_option maxRecDepth 4096 in
example : tests check_0bf2f3cfdc27_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第十四条（节选）　失业保险基金用于下列支出:（一）失业保险金和生活补助费；（二）领取失业保险金期间的医疗补助金、生育补助金；（三）领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金；（四）领取失业保险金期间接受职业培训、职业介绍的补贴；（五）国务院规定或者批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_0bf2f3cfdc27_14 : Rule :=
  ⟨"失业保险基金用于下列支出:", .candidate, ["失业保险金和生活补助费", "领取失业保险金期间的医疗补助金、生育补助金", "领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金", "领取失业保险金期间接受职业培训、职业介绍的补贴", "国务院规定或者批准的与失业保险有关的其他费用"]⟩
theorem rule_0bf2f3cfdc27_14 (e : Evidence) :
    confirmed check_0bf2f3cfdc27_14 e = true ↔ e.sameCase = true ∧ e.common check_0bf2f3cfdc27_14.head = .yes ∧
      (∃ s ∈ check_0bf2f3cfdc27_14.items, matched check_0bf2f3cfdc27_14 e s = true) ∧
      (requiresAll check_0bf2f3cfdc27_14.mode = true → ∀ s ∈ check_0bf2f3cfdc27_14.items, accounted check_0bf2f3cfdc27_14 e s = true) :=
  confirmed_iff check_0bf2f3cfdc27_14 e
set_option maxRecDepth 4096 in
example : tests check_0bf2f3cfdc27_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十四条（节选）　失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇:（一）重新就业的；（二）应征服兵役的；（三）移居境外的；（四）享受基本养老保险待遇的；（五）无正当理由，拒不接受当地人民政府指定的部门或者机构介绍的工作的；（六）被判刑收监执行的；（七）法律、法规规定的其他情形的。
连续编号分项核对·择一事由的触发
-/
def check_0bf2f3cfdc27_24 : Rule :=
  ⟨"失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇:", .reason, ["重新就业的", "应征服兵役的", "移居境外的", "享受基本养老保险待遇的", "无正当理由，拒不接受当地人民政府指定的部门或者机构介绍的工作的", "被判刑收监执行的", "法律、法规规定的其他情形的"]⟩
theorem rule_0bf2f3cfdc27_24 (e : Evidence) :
    confirmed check_0bf2f3cfdc27_24 e = true ↔ e.sameCase = true ∧ e.common check_0bf2f3cfdc27_24.head = .yes ∧
      (∃ s ∈ check_0bf2f3cfdc27_24.items, matched check_0bf2f3cfdc27_24 e s = true) ∧
      (requiresAll check_0bf2f3cfdc27_24.mode = true → ∀ s ∈ check_0bf2f3cfdc27_24.items, accounted check_0bf2f3cfdc27_24 e s = true) :=
  confirmed_iff check_0bf2f3cfdc27_24 e
set_option maxRecDepth 4096 in
example : tests check_0bf2f3cfdc27_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十九条（节选）　生产经营单位从业人员享有下列权利：（一）获得劳动安全保障、职业危害防护；（二）依法享受工伤保险待遇；（三）参加安全生产教育和培训；（四）了解作业场所、工作岗位的安全生产状况和职业危害及防范和应急措施，获得符合国家规定和标准的劳动防护用品；（五）对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告；（六）拒绝违章指挥和强令冒险作业，发现直接危及人身安全紧急情况时，可以停止作业或者采取可能的应急措施后撤离作业场所；（七）因生产安全事故受到损害后依法提出赔偿要求；（八）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_9fd29a9da5cc_39 : Rule :=
  ⟨"生产经营单位从业人员享有下列权利：", .candidate, ["获得劳动安全保障、职业危害防护", "依法享受工伤保险待遇", "参加安全生产教育和培训", "了解作业场所、工作岗位的安全生产状况和职业危害及防范和应急措施，获得符合国家规定和标准的劳动防护用品", "对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告", "拒绝违章指挥和强令冒险作业，发现直接危及人身安全紧急情况时，可以停止作业或者采取可能的应急措施后撤离作业场所", "因生产安全事故受到损害后依法提出赔偿要求", "法律、法规规定的其他权利"]⟩
theorem rule_9fd29a9da5cc_39 (e : Evidence) :
    confirmed check_9fd29a9da5cc_39 e = true ↔ e.sameCase = true ∧ e.common check_9fd29a9da5cc_39.head = .yes ∧
      (∃ s ∈ check_9fd29a9da5cc_39.items, matched check_9fd29a9da5cc_39 e s = true) ∧
      (requiresAll check_9fd29a9da5cc_39.mode = true → ∀ s ∈ check_9fd29a9da5cc_39.items, accounted check_9fd29a9da5cc_39 e s = true) :=
  confirmed_iff check_9fd29a9da5cc_39 e
set_option maxRecDepth 4096 in
example : tests check_9fd29a9da5cc_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第四十七条（节选）　县级以上地方人民政府负有安全生产监督管理职责的部门应当根据各自职责，对下列生产经营单位进行重点监督检查：（一）重点行业、领域和人员密集的生产经营场所；（二）安全生产风险等级较高的；（三）存在重大生产安全事故隐患的；（四）近三年发生死亡事故等有安全生产不良记录的；（五）存在重大危险源的。
连续编号分项核对·列举事项的分项归属
-/
def check_9fd29a9da5cc_47 : Rule :=
  ⟨"县级以上地方人民政府负有安全生产监督管理职责的部门应当根据各自职责，对下列生产经营单位进行重点监督检查：", .candidate, ["重点行业、领域和人员密集的生产经营场所", "安全生产风险等级较高的", "存在重大生产安全事故隐患的", "近三年发生死亡事故等有安全生产不良记录的", "存在重大危险源的"]⟩
theorem rule_9fd29a9da5cc_47 (e : Evidence) :
    confirmed check_9fd29a9da5cc_47 e = true ↔ e.sameCase = true ∧ e.common check_9fd29a9da5cc_47.head = .yes ∧
      (∃ s ∈ check_9fd29a9da5cc_47.items, matched check_9fd29a9da5cc_47 e s = true) ∧
      (requiresAll check_9fd29a9da5cc_47.mode = true → ∀ s ∈ check_9fd29a9da5cc_47.items, accounted check_9fd29a9da5cc_47 e s = true) :=
  confirmed_iff check_9fd29a9da5cc_47 e
set_option maxRecDepth 4096 in
example : tests check_9fd29a9da5cc_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第二条（节选）　村集体经济组织、村民委员会或者村民小组按照规定统一组织发包农村土地时，下列人员有权依法以家庭承包方式承包农村土地：（一）本村出生且户口在本村的人员；（二）与本村村民结婚且户口迁入本村的人员；（三）本村村民依法收养且户口迁入本村的子女；（四）原户口在本村的在校大中专学生、服兵役的义务兵和士官；（五）原户口在本村的服刑人员；（六）其他依法将户口迁入本村且履行与本集体经济组织成员同等义务的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_7391ba17d580_2 : Rule :=
  ⟨"村集体经济组织、村民委员会或者村民小组按照规定统一组织发包农村土地时，下列人员有权依法以家庭承包方式承包农村土地：", .candidate, ["本村出生且户口在本村的人员", "与本村村民结婚且户口迁入本村的人员", "本村村民依法收养且户口迁入本村的子女", "原户口在本村的在校大中专学生、服兵役的义务兵和士官", "原户口在本村的服刑人员", "其他依法将户口迁入本村且履行与本集体经济组织成员同等义务的人员"]⟩
theorem rule_7391ba17d580_2 (e : Evidence) :
    confirmed check_7391ba17d580_2 e = true ↔ e.sameCase = true ∧ e.common check_7391ba17d580_2.head = .yes ∧
      (∃ s ∈ check_7391ba17d580_2.items, matched check_7391ba17d580_2 e s = true) ∧
      (requiresAll check_7391ba17d580_2.mode = true → ∀ s ∈ check_7391ba17d580_2.items, accounted check_7391ba17d580_2 e s = true) :=
  confirmed_iff check_7391ba17d580_2 e
set_option maxRecDepth 4096 in
example : tests check_7391ba17d580_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十条（节选）　台湾同胞投资下列行业的，依照国家和本省有关规定，在税收、用地和综合补偿等方面给予优惠：（一）农、林、牧、渔及其深加工业；（二）信息、机械、石化、船舶、冶金产业；（三）新材料、新能源、环境保护、生物与医药产业；（四）旅游、现代物流业；（五）教育、卫生、文化事业；（六）本省鼓励兴办的其他行业。
连续编号分项核对·列举事项的分项归属
-/
def check_c72ec35c080a_10 : Rule :=
  ⟨"台湾同胞投资下列行业的，依照国家和本省有关规定，在税收、用地和综合补偿等方面给予优惠：", .candidate, ["农、林、牧、渔及其深加工业", "信息、机械、石化、船舶、冶金产业", "新材料、新能源、环境保护、生物与医药产业", "旅游、现代物流业", "教育、卫生、文化事业", "本省鼓励兴办的其他行业"]⟩
theorem rule_c72ec35c080a_10 (e : Evidence) :
    confirmed check_c72ec35c080a_10 e = true ↔ e.sameCase = true ∧ e.common check_c72ec35c080a_10.head = .yes ∧
      (∃ s ∈ check_c72ec35c080a_10.items, matched check_c72ec35c080a_10 e s = true) ∧
      (requiresAll check_c72ec35c080a_10.mode = true → ∀ s ∈ check_c72ec35c080a_10.items, accounted check_c72ec35c080a_10 e s = true) :=
  confirmed_iff check_c72ec35c080a_10 e
set_option maxRecDepth 4096 in
example : tests check_c72ec35c080a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二条（节选）　本办法规定保护的野生动物，包括:（一）国家重点保护野生动物；（二）省重点保护野生动物；（三）有重要生态、科学、社会价值的陆生野生动物（以下简称三有保护野生动物）；（四）法律、行政法规规定需要保护的其他陆生野生动物。
连续编号分项核对·列举事项的分项归属
-/
def check_428e7be28098_2 : Rule :=
  ⟨"本办法规定保护的野生动物，包括:", .candidate, ["国家重点保护野生动物", "省重点保护野生动物", "有重要生态、科学、社会价值的陆生野生动物（以下简称三有保护野生动物）", "法律、行政法规规定需要保护的其他陆生野生动物"]⟩
theorem rule_428e7be28098_2 (e : Evidence) :
    confirmed check_428e7be28098_2 e = true ↔ e.sameCase = true ∧ e.common check_428e7be28098_2.head = .yes ∧
      (∃ s ∈ check_428e7be28098_2.items, matched check_428e7be28098_2 e s = true) ∧
      (requiresAll check_428e7be28098_2.mode = true → ∀ s ∈ check_428e7be28098_2.items, accounted check_428e7be28098_2 e s = true) :=
  confirmed_iff check_428e7be28098_2 e
set_option maxRecDepth 4096 in
example : tests check_428e7be28098_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十八条（节选）　游行、示威队伍在下列路段不得停留：（一）长途汽车站、码头、医院、消防队等门口两侧各三十米路段；（二）铁路道口、道路交叉路口、桥梁、隧道等路段；（三）商业繁华路段。
连续编号分项核对·列举禁令的行为命中
-/
def check_1f0192212018_18 : Rule :=
  ⟨"游行、示威队伍在下列路段不得停留：", .prohibited, ["长途汽车站、码头、医院、消防队等门口两侧各三十米路段", "铁路道口、道路交叉路口、桥梁、隧道等路段", "商业繁华路段"]⟩
theorem rule_1f0192212018_18 (e : Evidence) :
    confirmed check_1f0192212018_18 e = true ↔ e.sameCase = true ∧ e.common check_1f0192212018_18.head = .yes ∧
      (∃ s ∈ check_1f0192212018_18.items, matched check_1f0192212018_18 e s = true) ∧
      (requiresAll check_1f0192212018_18.mode = true → ∀ s ∈ check_1f0192212018_18.items, accounted check_1f0192212018_18 e s = true) :=
  confirmed_iff check_1f0192212018_18 e
set_option maxRecDepth 4096 in
example : tests check_1f0192212018_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十三条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依法申请或申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、音响设备、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_1f0192212018_23 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依法申请或申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、音响设备、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_1f0192212018_23 (e : Evidence) :
    confirmed check_1f0192212018_23 e = true ↔ e.sameCase = true ∧ e.common check_1f0192212018_23.head = .yes ∧
      (∃ s ∈ check_1f0192212018_23.items, matched check_1f0192212018_23 e s = true) ∧
      (requiresAll check_1f0192212018_23.mode = true → ∀ s ∈ check_1f0192212018_23.items, accounted check_1f0192212018_23 e s = true) :=
  confirmed_iff check_1f0192212018_23 e
set_option maxRecDepth 4096 in
example : tests check_1f0192212018_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十八条（节选）　工会劳动法律监督的主要事项有：（一）用人单位涉及职工利益的劳动规章制度的制定、修改、执行情况；（二）工资集体协商和集体合同制度的建立和执行情况；（三）劳动合同的订立、履行、变更、解除和终止情况；（四）劳动报酬分配、调整、支付和社会保险、福利待遇的落实情况；（五）工作时间、休息和休假制度的执行情况；（六）安全生产、职业病防治等劳动安全卫生的执行情况；（七）女职工、未成年工和残疾职工特殊权益保护的情况；（八）职工教育培训及其经费提取、使用的情况；（九）劳务派遣单位和用工单位遵守劳动法律法规、保障被派遣人员合法权益的情况；（十）职工代表大会制度的建立和落实情况；（十一）法律法规规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_65c6174df4a3_18 : Rule :=
  ⟨"工会劳动法律监督的主要事项有：", .candidate, ["用人单位涉及职工利益的劳动规章制度的制定、修改、执行情况", "工资集体协商和集体合同制度的建立和执行情况", "劳动合同的订立、履行、变更、解除和终止情况", "劳动报酬分配、调整、支付和社会保险、福利待遇的落实情况", "工作时间、休息和休假制度的执行情况", "安全生产、职业病防治等劳动安全卫生的执行情况", "女职工、未成年工和残疾职工特殊权益保护的情况", "职工教育培训及其经费提取、使用的情况", "劳务派遣单位和用工单位遵守劳动法律法规、保障被派遣人员合法权益的情况", "职工代表大会制度的建立和落实情况", "法律法规规定的其他情况"]⟩
theorem rule_65c6174df4a3_18 (e : Evidence) :
    confirmed check_65c6174df4a3_18 e = true ↔ e.sameCase = true ∧ e.common check_65c6174df4a3_18.head = .yes ∧
      (∃ s ∈ check_65c6174df4a3_18.items, matched check_65c6174df4a3_18 e s = true) ∧
      (requiresAll check_65c6174df4a3_18.mode = true → ∀ s ∈ check_65c6174df4a3_18.items, accounted check_65c6174df4a3_18 e s = true) :=
  confirmed_iff check_65c6174df4a3_18 e
set_option maxRecDepth 4096 in
example : tests check_65c6174df4a3_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第二十一条（节选）　损坏广播电视设施的，按照下列规定赔偿：（一）修复广播电视设施所需的费用；（二）广播电视设施管理单位根据相关服务协议应当支付的赔偿金。
连续编号分项核对·列举事项的分项归属
-/
def check_568a48b678f6_21 : Rule :=
  ⟨"损坏广播电视设施的，按照下列规定赔偿：", .candidate, ["修复广播电视设施所需的费用", "广播电视设施管理单位根据相关服务协议应当支付的赔偿金"]⟩
theorem rule_568a48b678f6_21 (e : Evidence) :
    confirmed check_568a48b678f6_21 e = true ↔ e.sameCase = true ∧ e.common check_568a48b678f6_21.head = .yes ∧
      (∃ s ∈ check_568a48b678f6_21.items, matched check_568a48b678f6_21 e s = true) ∧
      (requiresAll check_568a48b678f6_21.mode = true → ∀ s ∈ check_568a48b678f6_21.items, accounted check_568a48b678f6_21 e s = true) :=
  confirmed_iff check_568a48b678f6_21 e
set_option maxRecDepth 4096 in
example : tests check_568a48b678f6_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十七条（节选）　建设工程保修费用按照下列规定承担：（一）因勘察或者设计单位的责任造成质量问题的，由勘察或者设计单位承担相应的保修费用；（二）施工单位未按照有关法律、法规、规章、技术规范、质量标准和设计文件的要求施工造成质量问题的，由施工单位负责无偿返修，并承担相应的赔偿责任；（三）因建设单位的原因造成质量问题的，其保修费用由建设单位自行承担，工程监理单位有责任的，承担连带责任；（四）因用户使用不当造成质量问题的，其保修费用由用户自行承担。
连续编号分项核对·列举事项的分项归属
-/
def check_e9cdd2da3691_37 : Rule :=
  ⟨"建设工程保修费用按照下列规定承担：", .candidate, ["因勘察或者设计单位的责任造成质量问题的，由勘察或者设计单位承担相应的保修费用", "施工单位未按照有关法律、法规、规章、技术规范、质量标准和设计文件的要求施工造成质量问题的，由施工单位负责无偿返修，并承担相应的赔偿责任", "因建设单位的原因造成质量问题的，其保修费用由建设单位自行承担，工程监理单位有责任的，承担连带责任", "因用户使用不当造成质量问题的，其保修费用由用户自行承担"]⟩
theorem rule_e9cdd2da3691_37 (e : Evidence) :
    confirmed check_e9cdd2da3691_37 e = true ↔ e.sameCase = true ∧ e.common check_e9cdd2da3691_37.head = .yes ∧
      (∃ s ∈ check_e9cdd2da3691_37.items, matched check_e9cdd2da3691_37 e s = true) ∧
      (requiresAll check_e9cdd2da3691_37.mode = true → ∀ s ∈ check_e9cdd2da3691_37.items, accounted check_e9cdd2da3691_37 e s = true) :=
  confirmed_iff check_e9cdd2da3691_37 e
set_option maxRecDepth 4096 in
example : tests check_e9cdd2da3691_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第十一条（节选）　依法必须进行招标的项目，招标人符合下列条件的，可以自行办理招标事宜：（一）具有独立承担民事责任能力；（二）具有与招标项目规模和复杂程度相适应的专业技术力量；（三）设有专门的招标机构或者有三名以上专职招标业务人员；（四）熟悉和掌握有关招标投标的法律、法规和规章。
连续编号分项核对·列举事项的分项归属
-/
def check_e6718b0a6d5c_11 : Rule :=
  ⟨"依法必须进行招标的项目，招标人符合下列条件的，可以自行办理招标事宜：", .candidate, ["具有独立承担民事责任能力", "具有与招标项目规模和复杂程度相适应的专业技术力量", "设有专门的招标机构或者有三名以上专职招标业务人员", "熟悉和掌握有关招标投标的法律、法规和规章"]⟩
theorem rule_e6718b0a6d5c_11 (e : Evidence) :
    confirmed check_e6718b0a6d5c_11 e = true ↔ e.sameCase = true ∧ e.common check_e6718b0a6d5c_11.head = .yes ∧
      (∃ s ∈ check_e6718b0a6d5c_11.items, matched check_e6718b0a6d5c_11 e s = true) ∧
      (requiresAll check_e6718b0a6d5c_11.mode = true → ∀ s ∈ check_e6718b0a6d5c_11.items, accounted check_e6718b0a6d5c_11 e s = true) :=
  confirmed_iff check_e6718b0a6d5c_11 e
set_option maxRecDepth 4096 in
example : tests check_e6718b0a6d5c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十五条（节选）　评标委员会评审时发现投标文件存在下列重大偏差，不能响应招标文件实质性要求的，应当确定其为废标：（一）不能满足完成投标项目的期限要求；（二）附有招标人无法接受的条件；（三）明显不符合技术规格、质量要求、报价要求、货物包装方式、检验标准和方法；（四）不符合招标文件规定的其他实质性要求。
连续编号分项核对·列举事项的分项归属
-/
def check_e6718b0a6d5c_45 : Rule :=
  ⟨"评标委员会评审时发现投标文件存在下列重大偏差，不能响应招标文件实质性要求的，应当确定其为废标：", .candidate, ["不能满足完成投标项目的期限要求", "附有招标人无法接受的条件", "明显不符合技术规格、质量要求、报价要求、货物包装方式、检验标准和方法", "不符合招标文件规定的其他实质性要求"]⟩
theorem rule_e6718b0a6d5c_45 (e : Evidence) :
    confirmed check_e6718b0a6d5c_45 e = true ↔ e.sameCase = true ∧ e.common check_e6718b0a6d5c_45.head = .yes ∧
      (∃ s ∈ check_e6718b0a6d5c_45.items, matched check_e6718b0a6d5c_45 e s = true) ∧
      (requiresAll check_e6718b0a6d5c_45.mode = true → ∀ s ∈ check_e6718b0a6d5c_45.items, accounted check_e6718b0a6d5c_45 e s = true) :=
  confirmed_iff check_e6718b0a6d5c_45 e
set_option maxRecDepth 4096 in
example : tests check_e6718b0a6d5c_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十六条（节选）　对下列事项，军人军属因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）侵害军人名誉纠纷的；（二）请求给予优抚待遇的；（三）涉及军人婚姻家庭纠纷的；（四）人身伤害案件造成人身损害或者财产损失请求赔偿的；（五）涉及房屋买卖纠纷、房屋租赁纠纷、拆迁安置补偿纠纷的；（六）涉及农资产品质量纠纷、土地承包纠纷、宅基地纠纷以及保险赔付的；（七）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_e28281b09d7b_16 : Rule :=
  ⟨"对下列事项，军人军属因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["侵害军人名誉纠纷的", "请求给予优抚待遇的", "涉及军人婚姻家庭纠纷的", "人身伤害案件造成人身损害或者财产损失请求赔偿的", "涉及房屋买卖纠纷、房屋租赁纠纷、拆迁安置补偿纠纷的", "涉及农资产品质量纠纷、土地承包纠纷、宅基地纠纷以及保险赔付的", "法律、法规、规章规定的其他情形"]⟩
theorem rule_e28281b09d7b_16 (e : Evidence) :
    confirmed check_e28281b09d7b_16 e = true ↔ e.sameCase = true ∧ e.common check_e28281b09d7b_16.head = .yes ∧
      (∃ s ∈ check_e28281b09d7b_16.items, matched check_e28281b09d7b_16 e s = true) ∧
      (requiresAll check_e28281b09d7b_16.mode = true → ∀ s ∈ check_e28281b09d7b_16.items, accounted check_e28281b09d7b_16 e s = true) :=
  confirmed_iff check_e28281b09d7b_16 e
set_option maxRecDepth 4096 in
example : tests check_e28281b09d7b_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十二条（节选）　督学有下列情形的，应当向教育督导机构申请回避：（一）与被督导单位主要负责人存在近亲属关系的；（二）配偶、父母或者子女在被督导单位就业或者就读的；（三）系被督导单位工作人员或从被督导单位离职不满三年的；（四）其他可能影响客观公正实施教育督导情形的。
连续编号分项核对·列举事项的分项归属
-/
def check_96bc2f7f8a28_12 : Rule :=
  ⟨"督学有下列情形的，应当向教育督导机构申请回避：", .candidate, ["与被督导单位主要负责人存在近亲属关系的", "配偶、父母或者子女在被督导单位就业或者就读的", "系被督导单位工作人员或从被督导单位离职不满三年的", "其他可能影响客观公正实施教育督导情形的"]⟩
theorem rule_96bc2f7f8a28_12 (e : Evidence) :
    confirmed check_96bc2f7f8a28_12 e = true ↔ e.sameCase = true ∧ e.common check_96bc2f7f8a28_12.head = .yes ∧
      (∃ s ∈ check_96bc2f7f8a28_12.items, matched check_96bc2f7f8a28_12 e s = true) ∧
      (requiresAll check_96bc2f7f8a28_12.mode = true → ∀ s ∈ check_96bc2f7f8a28_12.items, accounted check_96bc2f7f8a28_12 e s = true) :=
  confirmed_iff check_96bc2f7f8a28_12 e
set_option maxRecDepth 4096 in
example : tests check_96bc2f7f8a28_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十条（节选）　林木林地权属争议处理申请符合下列条件的，应当予以受理：（一）申请人与争议的林木林地有利害关系的；（二）调处对象、调处请求明确的；（三）有权属凭证和事实依据的。
连续编号分项核对·列举事项的分项归属
-/
def check_4d05489d519a_20 : Rule :=
  ⟨"林木林地权属争议处理申请符合下列条件的，应当予以受理：", .candidate, ["申请人与争议的林木林地有利害关系的", "调处对象、调处请求明确的", "有权属凭证和事实依据的"]⟩
theorem rule_4d05489d519a_20 (e : Evidence) :
    confirmed check_4d05489d519a_20 e = true ↔ e.sameCase = true ∧ e.common check_4d05489d519a_20.head = .yes ∧
      (∃ s ∈ check_4d05489d519a_20.items, matched check_4d05489d519a_20 e s = true) ∧
      (requiresAll check_4d05489d519a_20.mode = true → ∀ s ∈ check_4d05489d519a_20.items, accounted check_4d05489d519a_20 e s = true) :=
  confirmed_iff check_4d05489d519a_20 e
set_option maxRecDepth 4096 in
example : tests check_4d05489d519a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十一条（节选）　经审查符合下列条件的林权登记申请，由县级以上地方人民政府予以登记，核发《中华人民共和国林权证》：(一)申请登记的森林、林木、林地的坐落、四至界线、林种、面积等事项准确；(二)申请登记的森林、林木、林地的权属证明材料合法有效；(三)无权属争议；(四)宗地附图界线清楚，与实地相符合。
连续编号分项核对·列举事项的分项归属
-/
def check_b1c0ba6a5e92_11 : Rule :=
  ⟨"经审查符合下列条件的林权登记申请，由县级以上地方人民政府予以登记，核发《中华人民共和国林权证》：", .candidate, ["申请登记的森林、林木、林地的坐落、四至界线、林种、面积等事项准确", "申请登记的森林、林木、林地的权属证明材料合法有效", "无权属争议", "宗地附图界线清楚，与实地相符合"]⟩
theorem rule_b1c0ba6a5e92_11 (e : Evidence) :
    confirmed check_b1c0ba6a5e92_11 e = true ↔ e.sameCase = true ∧ e.common check_b1c0ba6a5e92_11.head = .yes ∧
      (∃ s ∈ check_b1c0ba6a5e92_11.items, matched check_b1c0ba6a5e92_11 e s = true) ∧
      (requiresAll check_b1c0ba6a5e92_11.mode = true → ∀ s ∈ check_b1c0ba6a5e92_11.items, accounted check_b1c0ba6a5e92_11 e s = true) :=
  confirmed_iff check_b1c0ba6a5e92_11 e
set_option maxRecDepth 4096 in
example : tests check_b1c0ba6a5e92_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十七条（节选）　任何单位和个人，不得在保护区内建立机构或修筑设施，确需在保护区内建立机构或修筑设施的，应当按照下列规定的审批权限报批：（一）在国家级保护区内的，由国务院林业行政主管部门或省林业行政主管部门批准；（二）在省级、市（地）级或县级保护区内的，由其同级的林业行政主管部门批准。
连续编号分项核对·列举事项的分项归属
-/
def check_8c2a5e439b99_17 : Rule :=
  ⟨"任何单位和个人，不得在保护区内建立机构或修筑设施，确需在保护区内建立机构或修筑设施的，应当按照下列规定的审批权限报批：", .candidate, ["在国家级保护区内的，由国务院林业行政主管部门或省林业行政主管部门批准", "在省级、市（地）级或县级保护区内的，由其同级的林业行政主管部门批准"]⟩
theorem rule_8c2a5e439b99_17 (e : Evidence) :
    confirmed check_8c2a5e439b99_17 e = true ↔ e.sameCase = true ∧ e.common check_8c2a5e439b99_17.head = .yes ∧
      (∃ s ∈ check_8c2a5e439b99_17.items, matched check_8c2a5e439b99_17 e s = true) ∧
      (requiresAll check_8c2a5e439b99_17.mode = true → ∀ s ∈ check_8c2a5e439b99_17.items, accounted check_8c2a5e439b99_17 e s = true) :=
  confirmed_iff check_8c2a5e439b99_17 e
set_option maxRecDepth 4096 in
example : tests check_8c2a5e439b99_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十四条（节选）　护林员应当统一配戴标志，履行以下森林防火职责：（一）开展森林防火宣传；（二）巡护森林，制止野外违章用火；（三）发现火情及时报告，及时扑救；（四）协助有关部门调查森林火灾案件；（五）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_7241dc953955_14 : Rule :=
  ⟨"护林员应当统一配戴标志，履行以下森林防火职责：", .role, ["开展森林防火宣传", "巡护森林，制止野外违章用火", "发现火情及时报告，及时扑救", "协助有关部门调查森林火灾案件", "法律、法规规定的其他职责"]⟩
theorem rule_7241dc953955_14 (e : Evidence) :
    confirmed check_7241dc953955_14 e = true ↔ e.sameCase = true ∧ e.common check_7241dc953955_14.head = .yes ∧
      (∃ s ∈ check_7241dc953955_14.items, matched check_7241dc953955_14 e s = true) ∧
      (requiresAll check_7241dc953955_14.mode = true → ∀ s ∈ check_7241dc953955_14.items, accounted check_7241dc953955_14 e s = true) :=
  confirmed_iff check_7241dc953955_14 e
set_option maxRecDepth 4096 in
example : tests check_7241dc953955_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十条（节选）　一般控制区开展下列不破坏生态功能的活动应当征求武夷山国家公园管理机构意见，并依照法律、法规和国家有关规定办理审批手续：（一）考古调查发掘、古生物化石调查发掘活动；（二）适度生态旅游、科普宣传、教育体育等活动，符合相关规划的配套性服务设施和必要公共设施的建设、维护；（三）原住居民和其他合法权益主体在规划确定的生产生活区域内，修筑茶厂、住宅以及其他建筑物、构筑物，或者设置餐饮场所、户外广告；（四）必须且无法避让、符合县级以上国土空间规划的电力、通信、防洪、供水设施建设和航道疏浚清淤等活动，已有的合法电力、通信、水利、交通运输等设施运行维护改造；（五）修建必要的茶园道路、竹林道路或者旅游道路等生产生活设施；（六）法律、法规允许的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3111ea86d4ef_20 : Rule :=
  ⟨"一般控制区开展下列不破坏生态功能的活动应当征求武夷山国家公园管理机构意见，并依照法律、法规和国家有关规定办理审批手续：", .candidate, ["考古调查发掘、古生物化石调查发掘活动", "适度生态旅游、科普宣传、教育体育等活动，符合相关规划的配套性服务设施和必要公共设施的建设、维护", "原住居民和其他合法权益主体在规划确定的生产生活区域内，修筑茶厂、住宅以及其他建筑物、构筑物，或者设置餐饮场所、户外广告", "必须且无法避让、符合县级以上国土空间规划的电力、通信、防洪、供水设施建设和航道疏浚清淤等活动，已有的合法电力、通信、水利、交通运输等设施运行维护改造", "修建必要的茶园道路、竹林道路或者旅游道路等生产生活设施", "法律、法规允许的其他情形"]⟩
theorem rule_3111ea86d4ef_20 (e : Evidence) :
    confirmed check_3111ea86d4ef_20 e = true ↔ e.sameCase = true ∧ e.common check_3111ea86d4ef_20.head = .yes ∧
      (∃ s ∈ check_3111ea86d4ef_20.items, matched check_3111ea86d4ef_20 e s = true) ∧
      (requiresAll check_3111ea86d4ef_20.mode = true → ∀ s ∈ check_3111ea86d4ef_20.items, accounted check_3111ea86d4ef_20 e s = true) :=
  confirmed_iff check_3111ea86d4ef_20 e
set_option maxRecDepth 4096 in
example : tests check_3111ea86d4ef_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十二条（节选）　在容易发生水土流失的区域，采取下列有利于水土保持的措施，县级以上地方人民政府应当制定鼓励政策:（一）免耕、等高耕作、轮耕轮作、间作套种、种植绿肥、果园种草、田坎种草、田埂种草等；（二）封禁抚育、轮封轮牧、舍饲圈养；（三）发展沼气、节柴灶、薪炭林，利用太阳能、风能和水能，以煤、电、气代替薪柴等；（四）其他有利于水土保持的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_2b2492101078_32 : Rule :=
  ⟨"在容易发生水土流失的区域，采取下列有利于水土保持的措施，县级以上地方人民政府应当制定鼓励政策:", .candidate, ["免耕、等高耕作、轮耕轮作、间作套种、种植绿肥、果园种草、田坎种草、田埂种草等", "封禁抚育、轮封轮牧、舍饲圈养", "发展沼气、节柴灶、薪炭林，利用太阳能、风能和水能，以煤、电、气代替薪柴等", "其他有利于水土保持的措施"]⟩
theorem rule_2b2492101078_32 (e : Evidence) :
    confirmed check_2b2492101078_32 e = true ↔ e.sameCase = true ∧ e.common check_2b2492101078_32.head = .yes ∧
      (∃ s ∈ check_2b2492101078_32.items, matched check_2b2492101078_32 e s = true) ∧
      (requiresAll check_2b2492101078_32.mode = true → ∀ s ∈ check_2b2492101078_32.items, accounted check_2b2492101078_32 e s = true) :=
  confirmed_iff check_2b2492101078_32 e
set_option maxRecDepth 4096 in
example : tests check_2b2492101078_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第六条（节选）　水政监察的主要任务是：（一）宣传贯彻水法律、法规，监督检查水法律、法规的实施情况；（二）受理对水事违法行为的检举、控告，制止水事违法行为，查处水事违法案件；（三）配合公安机关查处水事治安案件；（四）保护水资源、水域、水工程、水土保持生态环境，调解水事纠纷，维护正常的水事秩序；（五）履行有关法律、法规规定的其他水政监察职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_5bae0adced72_6 : Rule :=
  ⟨"水政监察的主要任务是：", .role, ["宣传贯彻水法律、法规，监督检查水法律、法规的实施情况", "受理对水事违法行为的检举、控告，制止水事违法行为，查处水事违法案件", "配合公安机关查处水事治安案件", "保护水资源、水域、水工程、水土保持生态环境，调解水事纠纷，维护正常的水事秩序", "履行有关法律、法规规定的其他水政监察职责"]⟩
theorem rule_5bae0adced72_6 (e : Evidence) :
    confirmed check_5bae0adced72_6 e = true ↔ e.sameCase = true ∧ e.common check_5bae0adced72_6.head = .yes ∧
      (∃ s ∈ check_5bae0adced72_6.items, matched check_5bae0adced72_6 e s = true) ∧
      (requiresAll check_5bae0adced72_6.mode = true → ∀ s ∈ check_5bae0adced72_6.items, accounted check_5bae0adced72_6 e s = true) :=
  confirmed_iff check_5bae0adced72_6 e
set_option maxRecDepth 4096 in
example : tests check_5bae0adced72_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十五条（节选）　对上一年度有以下情形之一的货物装载源头单位，县级以上地方人民政府应当建立清单目录，实行重点监管，并每年度更新：（一）放行违法超限超载车辆出站（场），受到行政处罚三次以上的；（二）放行违法超限超载车辆出站（场），直接或者间接导致发生一人死亡或者三人重伤以上事故的。
连续编号分项核对·择一事由的触发
-/
def check_a068e8f87dec_15 : Rule :=
  ⟨"对上一年度有以下情形之一的货物装载源头单位，县级以上地方人民政府应当建立清单目录，实行重点监管，并每年度更新：", .reason, ["放行违法超限超载车辆出站（场），受到行政处罚三次以上的", "放行违法超限超载车辆出站（场），直接或者间接导致发生一人死亡或者三人重伤以上事故的"]⟩
theorem rule_a068e8f87dec_15 (e : Evidence) :
    confirmed check_a068e8f87dec_15 e = true ↔ e.sameCase = true ∧ e.common check_a068e8f87dec_15.head = .yes ∧
      (∃ s ∈ check_a068e8f87dec_15.items, matched check_a068e8f87dec_15 e s = true) ∧
      (requiresAll check_a068e8f87dec_15.mode = true → ∀ s ∈ check_a068e8f87dec_15.items, accounted check_a068e8f87dec_15 e s = true) :=
  confirmed_iff check_a068e8f87dec_15 e
set_option maxRecDepth 4096 in
example : tests check_a068e8f87dec_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十二条（节选）　下列沿海基干林带按照国家有关特殊保护林带的规定保护和管理：（一）在沙岸地段，从海水涨潮的最高限起，向岸上延伸二百米；（二）在泥岸地段，从适宜种植红树林或者能植树的滩涂起，或者从海水涨潮的最高限起向陆地延伸一百米；（三）在岩岸地段，为临海第一座山山脊的临海坡面。
连续编号分项核对·列举事项的分项归属
-/
def check_dadd7591e1dd_12 : Rule :=
  ⟨"下列沿海基干林带按照国家有关特殊保护林带的规定保护和管理：", .candidate, ["在沙岸地段，从海水涨潮的最高限起，向岸上延伸二百米", "在泥岸地段，从适宜种植红树林或者能植树的滩涂起，或者从海水涨潮的最高限起向陆地延伸一百米", "在岩岸地段，为临海第一座山山脊的临海坡面"]⟩
theorem rule_dadd7591e1dd_12 (e : Evidence) :
    confirmed check_dadd7591e1dd_12 e = true ↔ e.sameCase = true ∧ e.common check_dadd7591e1dd_12.head = .yes ∧
      (∃ s ∈ check_dadd7591e1dd_12.items, matched check_dadd7591e1dd_12 e s = true) ∧
      (requiresAll check_dadd7591e1dd_12.mode = true → ∀ s ∈ check_dadd7591e1dd_12.items, accounted check_dadd7591e1dd_12 e s = true) :=
  confirmed_iff check_dadd7591e1dd_12 e
set_option maxRecDepth 4096 in
example : tests check_dadd7591e1dd_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二十条（节选）　采伐农田防护林应当遵守下列规定：（一）林带宽度五米以下的，应当先在林带一侧营造不小于原林带宽度的新林带，待林木树高达五米以上时，方可采伐原林带；（二）主林带宽度在五米以上的，采伐宽度不得大于主林带宽度的一半；（三）林带侧面不能造林的，实行隔行采伐更新。
连续编号分项核对·逐项要求的履行记录
-/
def check_dadd7591e1dd_20 : Rule :=
  ⟨"采伐农田防护林应当遵守下列规定：", .duty, ["林带宽度五米以下的，应当先在林带一侧营造不小于原林带宽度的新林带，待林木树高达五米以上时，方可采伐原林带", "主林带宽度在五米以上的，采伐宽度不得大于主林带宽度的一半", "林带侧面不能造林的，实行隔行采伐更新"]⟩
theorem rule_dadd7591e1dd_20 (e : Evidence) :
    confirmed check_dadd7591e1dd_20 e = true ↔ e.sameCase = true ∧ e.common check_dadd7591e1dd_20.head = .yes ∧
      (∃ s ∈ check_dadd7591e1dd_20.items, matched check_dadd7591e1dd_20 e s = true) ∧
      (requiresAll check_dadd7591e1dd_20.mode = true → ∀ s ∈ check_dadd7591e1dd_20.items, accounted check_dadd7591e1dd_20 e s = true) :=
  confirmed_iff check_dadd7591e1dd_20 e
set_option maxRecDepth 4096 in
example : tests check_dadd7591e1dd_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第十三条（节选）　省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：（一）建立、维护和更新全省统一的平面控制网、高程控制网和空间定位网；（二）进行基础航空摄影，获取全省基础地理信息遥感资料；（三）测制和更新本省1∶5000、1∶10000的国家基本比例尺地图、影像图、数字化产品，建立、更新地形级实景三维；（四）建立、维护和更新省级基础地理信息系统和地理信息公共服务平台；（五）编制和更新全省综合地图集、普通地图集、公益性地图；（六）国家和省规定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_5ca802163610_13 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：", .candidate, ["建立、维护和更新全省统一的平面控制网、高程控制网和空间定位网", "进行基础航空摄影，获取全省基础地理信息遥感资料", "测制和更新本省1∶5000、1∶10000的国家基本比例尺地图、影像图、数字化产品，建立、更新地形级实景三维", "建立、维护和更新省级基础地理信息系统和地理信息公共服务平台", "编制和更新全省综合地图集、普通地图集、公益性地图", "国家和省规定的其他基础测绘项目"]⟩
theorem rule_5ca802163610_13 (e : Evidence) :
    confirmed check_5ca802163610_13 e = true ↔ e.sameCase = true ∧ e.common check_5ca802163610_13.head = .yes ∧
      (∃ s ∈ check_5ca802163610_13.items, matched check_5ca802163610_13 e s = true) ∧
      (requiresAll check_5ca802163610_13.mode = true → ∀ s ∈ check_5ca802163610_13.items, accounted check_5ca802163610_13 e s = true) :=
  confirmed_iff check_5ca802163610_13 e
set_option maxRecDepth 4096 in
example : tests check_5ca802163610_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十条（节选）　单位和个人申请下列项目用海，应当提交海域使用论证报告书：（一）填海、围海的；（二）建造港口码头及防波堤的；（三）建设跨海桥梁、海上平台、人工渔礁、铺设海底电缆管道、海底隧道等海洋人工构造物的；（四）开采海砂、贝壳及其他矿产资源的；（五）其他改变海域自然属性的项目用海。
连续编号分项核对·列举事项的分项归属
-/
def check_5d90097a694d_10 : Rule :=
  ⟨"单位和个人申请下列项目用海，应当提交海域使用论证报告书：", .candidate, ["填海、围海的", "建造港口码头及防波堤的", "建设跨海桥梁、海上平台、人工渔礁、铺设海底电缆管道、海底隧道等海洋人工构造物的", "开采海砂、贝壳及其他矿产资源的", "其他改变海域自然属性的项目用海"]⟩
theorem rule_5d90097a694d_10 (e : Evidence) :
    confirmed check_5d90097a694d_10 e = true ↔ e.sameCase = true ∧ e.common check_5d90097a694d_10.head = .yes ∧
      (∃ s ∈ check_5d90097a694d_10.items, matched check_5d90097a694d_10 e s = true) ∧
      (requiresAll check_5d90097a694d_10.mode = true → ∀ s ∈ check_5d90097a694d_10.items, accounted check_5d90097a694d_10 e s = true) :=
  confirmed_iff check_5d90097a694d_10 e
set_option maxRecDepth 4096 in
example : tests check_5d90097a694d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十四条（节选）　沿海县级人民政府应当将以下区域划定为危险区域：（一）滨海暗流、离岸流等涉水隐患重点区域；（二）涉潜水、冲浪、摩托艇等高风险海上娱乐项目区域；（三）其他事故易发多发的海岸相关区域。
连续编号分项核对·列举事项的分项归属
-/
def check_2a297d8fe7c6_14 : Rule :=
  ⟨"沿海县级人民政府应当将以下区域划定为危险区域：", .candidate, ["滨海暗流、离岸流等涉水隐患重点区域", "涉潜水、冲浪、摩托艇等高风险海上娱乐项目区域", "其他事故易发多发的海岸相关区域"]⟩
theorem rule_2a297d8fe7c6_14 (e : Evidence) :
    confirmed check_2a297d8fe7c6_14 e = true ↔ e.sameCase = true ∧ e.common check_2a297d8fe7c6_14.head = .yes ∧
      (∃ s ∈ check_2a297d8fe7c6_14.items, matched check_2a297d8fe7c6_14 e s = true) ∧
      (requiresAll check_2a297d8fe7c6_14.mode = true → ∀ s ∈ check_2a297d8fe7c6_14.items, accounted check_2a297d8fe7c6_14 e s = true) :=
  confirmed_iff check_2a297d8fe7c6_14 e
set_option maxRecDepth 4096 in
example : tests check_2a297d8fe7c6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第六条（节选）　县级以上地方人民政府有关部门在各自职责范围内负责燃气管理的相关工作：（一）交通运输主管部门和各级海事管理机构按照职责负责对从事燃气运输的危险货物运输企业及其车辆、船舶的监督管理，依法打击载货汽车、船舶非法运输燃气的行为；（二）商务部门负责指导督促餐饮企业加强安全管理，按照职责分工配合有关部门做好餐饮行业燃气安全生产管理工作；（三）市场监督管理部门负责燃气压力容器、压力管道及安全附件的质量监督管理，燃气气瓶充装许可及监督检验，生产和流通环节的燃气燃烧器具及配件、燃气泄漏报警和切断装置的产品质量，以及流通环节的燃气质量的监督检查；（四）消防救援机构负责指导有关部门做好燃气消防安全工作，依法查处火灾隐患和消防安全违法行为；（五）应急管理、发展改革、工业和信息化、教育、科技、公安、民政、财政、自然资源、文化和旅游、卫生健康等其他相关部门依据本条例和其他相关法律、法规规定，在各自职责范围内负责有关燃气管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_1289ae3a3fe4_6 : Rule :=
  ⟨"县级以上地方人民政府有关部门在各自职责范围内负责燃气管理的相关工作：", .candidate, ["交通运输主管部门和各级海事管理机构按照职责负责对从事燃气运输的危险货物运输企业及其车辆、船舶的监督管理，依法打击载货汽车、船舶非法运输燃气的行为", "商务部门负责指导督促餐饮企业加强安全管理，按照职责分工配合有关部门做好餐饮行业燃气安全生产管理工作", "市场监督管理部门负责燃气压力容器、压力管道及安全附件的质量监督管理，燃气气瓶充装许可及监督检验，生产和流通环节的燃气燃烧器具及配件、燃气泄漏报警和切断装置的产品质量，以及流通环节的燃气质量的监督检查", "消防救援机构负责指导有关部门做好燃气消防安全工作，依法查处火灾隐患和消防安全违法行为", "应急管理、发展改革、工业和信息化、教育、科技、公安、民政、财政、自然资源、文化和旅游、卫生健康等其他相关部门依据本条例和其他相关法律、法规规定，在各自职责范围内负责有关燃气管理工作"]⟩
theorem rule_1289ae3a3fe4_6 (e : Evidence) :
    confirmed check_1289ae3a3fe4_6 e = true ↔ e.sameCase = true ∧ e.common check_1289ae3a3fe4_6.head = .yes ∧
      (∃ s ∈ check_1289ae3a3fe4_6.items, matched check_1289ae3a3fe4_6 e s = true) ∧
      (requiresAll check_1289ae3a3fe4_6.mode = true → ∀ s ∈ check_1289ae3a3fe4_6.items, accounted check_1289ae3a3fe4_6 e s = true) :=
  confirmed_iff check_1289ae3a3fe4_6 e
set_option maxRecDepth 4096 in
example : tests check_1289ae3a3fe4_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第七条（节选）　县级以上爱国卫生运动委员会（以下简称爱卫会）由同级人民政府的有关部门组成，有关部门应当按照职责分工，做好爱国卫生工作：（一）卫生行政部门负责食品卫生、公共场所卫生等方面的监督管理，除害防病和农村改水改厕的技术指导与监测工作，卫生科学知识的宣传、普及和研究工作等；（二）城市建设、城市市容管理行政部门负责城市基础设施建设，城市市容和环境卫生管理，解决好城市垃圾、粪便、污水的及时清运和无害化处理，严格管理城市工程施工现场的卫生和建筑垃圾等；（三）环境保护行政部门负责对环境保护工作实施统一监督管理；（四）交通、旅游等行政部门负责所属的车站、机场、码头、宾馆、旅游景点的环境卫生管理；（五）新闻出版、广播电视、文化、教育等行政部门应采取多种形式，搞好卫生宣传、健康教育和舆论监督；（六）其他行政部门及工会、共青团、妇联等团体和组织应按照各自的职责，共同做好爱国卫生工作。
连续编号分项核对·列举事项的分项归属
-/
def check_25d68d00f837_7 : Rule :=
  ⟨"县级以上爱国卫生运动委员会（以下简称爱卫会）由同级人民政府的有关部门组成，有关部门应当按照职责分工，做好爱国卫生工作：", .candidate, ["卫生行政部门负责食品卫生、公共场所卫生等方面的监督管理，除害防病和农村改水改厕的技术指导与监测工作，卫生科学知识的宣传、普及和研究工作等", "城市建设、城市市容管理行政部门负责城市基础设施建设，城市市容和环境卫生管理，解决好城市垃圾、粪便、污水的及时清运和无害化处理，严格管理城市工程施工现场的卫生和建筑垃圾等", "环境保护行政部门负责对环境保护工作实施统一监督管理", "交通、旅游等行政部门负责所属的车站、机场、码头、宾馆、旅游景点的环境卫生管理", "新闻出版、广播电视、文化、教育等行政部门应采取多种形式，搞好卫生宣传、健康教育和舆论监督", "其他行政部门及工会、共青团、妇联等团体和组织应按照各自的职责，共同做好爱国卫生工作"]⟩
theorem rule_25d68d00f837_7 (e : Evidence) :
    confirmed check_25d68d00f837_7 e = true ↔ e.sameCase = true ∧ e.common check_25d68d00f837_7.head = .yes ∧
      (∃ s ∈ check_25d68d00f837_7.items, matched check_25d68d00f837_7 e s = true) ∧
      (requiresAll check_25d68d00f837_7.mode = true → ∀ s ∈ check_25d68d00f837_7.items, accounted check_25d68d00f837_7 e s = true) :=
  confirmed_iff check_25d68d00f837_7 e
set_option maxRecDepth 4096 in
example : tests check_25d68d00f837_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十七条（节选）　县级以上地方人民政府应当加强生态文化基础设施建设，鼓励、引导、支持下列单位成为生态文明教育的载体：（一）图书馆、博物馆、文化馆、科技馆、生态司法教育实践基地；（二）世界文化（自然）遗产、国家公园、森林公园、湿地公园、地质公园、海洋公园、自然保护区、风景名胜区、水利风景区；（三）其他适于开展生态文明教育的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a6d04900bfbf_47 : Rule :=
  ⟨"县级以上地方人民政府应当加强生态文化基础设施建设，鼓励、引导、支持下列单位成为生态文明教育的载体：", .candidate, ["图书馆、博物馆、文化馆、科技馆、生态司法教育实践基地", "世界文化（自然）遗产、国家公园、森林公园、湿地公园、地质公园、海洋公园、自然保护区、风景名胜区、水利风景区", "其他适于开展生态文明教育的场所"]⟩
theorem rule_a6d04900bfbf_47 (e : Evidence) :
    confirmed check_a6d04900bfbf_47 e = true ↔ e.sameCase = true ∧ e.common check_a6d04900bfbf_47.head = .yes ∧
      (∃ s ∈ check_a6d04900bfbf_47.items, matched check_a6d04900bfbf_47 e s = true) ∧
      (requiresAll check_a6d04900bfbf_47.mode = true → ∀ s ∈ check_a6d04900bfbf_47.items, accounted check_a6d04900bfbf_47 e s = true) :=
  confirmed_iff check_a6d04900bfbf_47 e
set_option maxRecDepth 4096 in
example : tests check_a6d04900bfbf_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第二十三条（节选）　禁止在距架空电力线路杆塔、拉线基础外缘的下列范围内进行取土、打桩、钻探、挖掘或者倾倒有害化学物品：(一)35千伏以下架空电力线路杆塔、拉线周围5米的区域；(二)110千伏以上架空电力线路杆塔、拉线周围10米的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_e3195043a382_23 : Rule :=
  ⟨"禁止在距架空电力线路杆塔、拉线基础外缘的下列范围内进行取土、打桩、钻探、挖掘或者倾倒有害化学物品：", .candidate, ["35千伏以下架空电力线路杆塔、拉线周围5米的区域", "110千伏以上架空电力线路杆塔、拉线周围10米的区域"]⟩
theorem rule_e3195043a382_23 (e : Evidence) :
    confirmed check_e3195043a382_23 e = true ↔ e.sameCase = true ∧ e.common check_e3195043a382_23.head = .yes ∧
      (∃ s ∈ check_e3195043a382_23.items, matched check_e3195043a382_23 e s = true) ∧
      (requiresAll check_e3195043a382_23.mode = true → ∀ s ∈ check_e3195043a382_23.items, accounted check_e3195043a382_23 e s = true) :=
  confirmed_iff check_e3195043a382_23 e
set_option maxRecDepth 4096 in
example : tests check_e3195043a382_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二十二条（节选）　住宅小区电梯更新、改造、修理等所需资金可以按照下列规定筹集和支付：（一）已建立住宅专项维修资金的，按照规定程序在住宅专项维修资金中列支；（二）未建立住宅专项维修资金或者住宅专项维修资金余额不足的，由电梯所有权人承担；电梯属于所有权人共有的，由共有人依照法律、法规以及国家和省的有关规定分摊相关费用，电梯共有人另有约定的从其约定；（三）对电梯费用筹集方案达不成一致意见的，由所在地乡（镇）人民政府、街道办事处组织电梯使用管理单位、所有权人代表协调解决。
连续编号分项核对·列举事项的分项归属
-/
def check_28cf3d04b0e9_22 : Rule :=
  ⟨"住宅小区电梯更新、改造、修理等所需资金可以按照下列规定筹集和支付：", .candidate, ["已建立住宅专项维修资金的，按照规定程序在住宅专项维修资金中列支", "未建立住宅专项维修资金或者住宅专项维修资金余额不足的，由电梯所有权人承担；电梯属于所有权人共有的，由共有人依照法律、法规以及国家和省的有关规定分摊相关费用，电梯共有人另有约定的从其约定", "对电梯费用筹集方案达不成一致意见的，由所在地乡（镇）人民政府、街道办事处组织电梯使用管理单位、所有权人代表协调解决"]⟩
theorem rule_28cf3d04b0e9_22 (e : Evidence) :
    confirmed check_28cf3d04b0e9_22 e = true ↔ e.sameCase = true ∧ e.common check_28cf3d04b0e9_22.head = .yes ∧
      (∃ s ∈ check_28cf3d04b0e9_22.items, matched check_28cf3d04b0e9_22 e s = true) ∧
      (requiresAll check_28cf3d04b0e9_22.mode = true → ∀ s ∈ check_28cf3d04b0e9_22.items, accounted check_28cf3d04b0e9_22 e s = true) :=
  confirmed_iff check_28cf3d04b0e9_22 e
set_option maxRecDepth 4096 in
example : tests check_28cf3d04b0e9_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第五十四条（节选）　本条例所称下列用语的含义：（一）电梯使用管理单位，是指具有电梯管理权利和义务的单位或者个人；（二）公众聚集场所，是指学校、幼儿园以及医院、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、景区、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构、行人过街天桥等场所。
连续编号分项核对·列举事项的分项归属
-/
def check_28cf3d04b0e9_54 : Rule :=
  ⟨"本条例所称下列用语的含义：", .candidate, ["电梯使用管理单位，是指具有电梯管理权利和义务的单位或者个人", "公众聚集场所，是指学校、幼儿园以及医院、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、景区、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构、行人过街天桥等场所"]⟩
theorem rule_28cf3d04b0e9_54 (e : Evidence) :
    confirmed check_28cf3d04b0e9_54 e = true ↔ e.sameCase = true ∧ e.common check_28cf3d04b0e9_54.head = .yes ∧
      (∃ s ∈ check_28cf3d04b0e9_54.items, matched check_28cf3d04b0e9_54 e s = true) ∧
      (requiresAll check_28cf3d04b0e9_54.mode = true → ∀ s ∈ check_28cf3d04b0e9_54.items, accounted check_28cf3d04b0e9_54 e s = true) :=
  confirmed_iff check_28cf3d04b0e9_54 e
set_option maxRecDepth 4096 in
example : tests check_28cf3d04b0e9_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十八条（节选）　认定失信行为应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书、仲裁文书；（二）生效的行政处罚文书、行政裁决文书等；（三）法律、法规或者党中央、国务院规范性文件规定可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_57dff31da651_28 : Rule :=
  ⟨"认定失信行为应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书、仲裁文书", "生效的行政处罚文书、行政裁决文书等", "法律、法规或者党中央、国务院规范性文件规定可以作为失信行为认定依据的其他文书"]⟩
theorem rule_57dff31da651_28 (e : Evidence) :
    confirmed check_57dff31da651_28 e = true ↔ e.sameCase = true ∧ e.common check_57dff31da651_28.head = .yes ∧
      (∃ s ∈ check_57dff31da651_28.items, matched check_57dff31da651_28 e s = true) ∧
      (requiresAll check_57dff31da651_28.mode = true → ∀ s ∈ check_57dff31da651_28.items, accounted check_57dff31da651_28 e s = true) :=
  confirmed_iff check_57dff31da651_28 e
set_option maxRecDepth 4096 in
example : tests check_57dff31da651_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第六条（节选）　县级以上地方人民政府文物、民政、退役军人事务、档案等部门（以下统称红色文化遗存管理部门）按照各自职责，负责本行政区域内红色文化遗存保护的具体管理工作：（一）文物部门负责列入革命文物的红色文化遗存保护管理工作；（二）民政部门负责除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存保护管理工作；（三）退役军人事务部门负责烈士纪念设施的保护管理工作；（四）档案主管部门负责红色档案的保护管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_3e274fecfd86_6 : Rule :=
  ⟨"县级以上地方人民政府文物、民政、退役军人事务、档案等部门（以下统称红色文化遗存管理部门）按照各自职责，负责本行政区域内红色文化遗存保护的具体管理工作：", .candidate, ["文物部门负责列入革命文物的红色文化遗存保护管理工作", "民政部门负责除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存保护管理工作", "退役军人事务部门负责烈士纪念设施的保护管理工作", "档案主管部门负责红色档案的保护管理工作"]⟩
theorem rule_3e274fecfd86_6 (e : Evidence) :
    confirmed check_3e274fecfd86_6 e = true ↔ e.sameCase = true ∧ e.common check_3e274fecfd86_6.head = .yes ∧
      (∃ s ∈ check_3e274fecfd86_6.items, matched check_3e274fecfd86_6 e s = true) ∧
      (requiresAll check_3e274fecfd86_6.mode = true → ∀ s ∈ check_3e274fecfd86_6.items, accounted check_3e274fecfd86_6 e s = true) :=
  confirmed_iff check_3e274fecfd86_6 e
set_option maxRecDepth 4096 in
example : tests check_3e274fecfd86_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第九条（节选）　县级以上地方人民政府统计机构应当依法管理统计工作，履行以下职责：（一）组织对统计法律法规实施情况和统计制度贯彻执行情况的监督检查；（二）组织实施有关统计调查，搜集、保存、管理、提供和公布统计资料；（三）对本行政区域内国民经济、社会发展、科技进步和资源环境等情况进行统计分析、统计监测和统计监督，提供统计信息和咨询建议；（四）会同有关部门组织实施人口、经济、农业等重大国情国力普查，组织实施普查资料的开发利用；（五）建立并管理本行政区域内统计数据库系统和统计信息化系统，完善统计资料存储备份机制，采取安全保障措施，加强统计数据安全管理和保密工作；（六）组织实施本行政区域内统计基础工作建设；（七）依照法律法规规定应当履行的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_94ec5413429e_9 : Rule :=
  ⟨"县级以上地方人民政府统计机构应当依法管理统计工作，履行以下职责：", .role, ["组织对统计法律法规实施情况和统计制度贯彻执行情况的监督检查", "组织实施有关统计调查，搜集、保存、管理、提供和公布统计资料", "对本行政区域内国民经济、社会发展、科技进步和资源环境等情况进行统计分析、统计监测和统计监督，提供统计信息和咨询建议", "会同有关部门组织实施人口、经济、农业等重大国情国力普查，组织实施普查资料的开发利用", "建立并管理本行政区域内统计数据库系统和统计信息化系统，完善统计资料存储备份机制，采取安全保障措施，加强统计数据安全管理和保密工作", "组织实施本行政区域内统计基础工作建设", "依照法律法规规定应当履行的其他职责"]⟩
theorem rule_94ec5413429e_9 (e : Evidence) :
    confirmed check_94ec5413429e_9 e = true ↔ e.sameCase = true ∧ e.common check_94ec5413429e_9.head = .yes ∧
      (∃ s ∈ check_94ec5413429e_9.items, matched check_94ec5413429e_9 e s = true) ∧
      (requiresAll check_94ec5413429e_9.mode = true → ∀ s ∈ check_94ec5413429e_9.items, accounted check_94ec5413429e_9 e s = true) :=
  confirmed_iff check_94ec5413429e_9 e
set_option maxRecDepth 4096 in
example : tests check_94ec5413429e_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十五条（节选）　县级以上地方人民政府应当加大对绿色建筑的政策支持和资金投入，重点用于下列领域：（一）绿色建筑技术、产品的研发与推广；（二）二星级以上绿色建筑、可再生能源建筑应用、既有建筑绿色改造、装配式建筑、绿色生态城区等项目示范；（三）绿色建筑专项规划编制以及建筑能耗统计、监测和运营评估；（四）绿色建筑宣传培训和公共信息服务。
连续编号分项核对·列举事项的分项归属
-/
def check_86fe564a3c5e_35 : Rule :=
  ⟨"县级以上地方人民政府应当加大对绿色建筑的政策支持和资金投入，重点用于下列领域：", .candidate, ["绿色建筑技术、产品的研发与推广", "二星级以上绿色建筑、可再生能源建筑应用、既有建筑绿色改造、装配式建筑、绿色生态城区等项目示范", "绿色建筑专项规划编制以及建筑能耗统计、监测和运营评估", "绿色建筑宣传培训和公共信息服务"]⟩
theorem rule_86fe564a3c5e_35 (e : Evidence) :
    confirmed check_86fe564a3c5e_35 e = true ↔ e.sameCase = true ∧ e.common check_86fe564a3c5e_35.head = .yes ∧
      (∃ s ∈ check_86fe564a3c5e_35.items, matched check_86fe564a3c5e_35 e s = true) ∧
      (requiresAll check_86fe564a3c5e_35.mode = true → ∀ s ∈ check_86fe564a3c5e_35.items, accounted check_86fe564a3c5e_35 e s = true) :=
  confirmed_iff check_86fe564a3c5e_35 e
set_option maxRecDepth 4096 in
example : tests check_86fe564a3c5e_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十八条（节选）　建设、购买、运营绿色建筑享受下列扶持政策：（一）核算建筑能耗时，建筑利用可再生能源量可以抵扣建筑能耗量；（二）使用住房公积金贷款购买二星级以上绿色建筑住房或者购买新建全装修成品住房的，贷款额度最高可以上浮百分之二十，具体比例由设区的市、县级住房公积金管理部门确定；（三）经符合法定面积及人数规定的业主表决同意，既有建筑的房屋专项维修资金可以用于建筑的绿色改造；（四）主动提升绿色建筑等级标准的，获得绿色建筑标识的，以及主动采用装配式建筑或者全装修成品住房建设方式的，可以在各类工程奖项评选中优先推荐；（五）鼓励金融机构按照国家有关规定，为绿色建筑发展提供金融服务；（六）国家和本省规定的其他扶持政策。
连续编号分项核对·列举事项的分项归属
-/
def check_86fe564a3c5e_38 : Rule :=
  ⟨"建设、购买、运营绿色建筑享受下列扶持政策：", .candidate, ["核算建筑能耗时，建筑利用可再生能源量可以抵扣建筑能耗量", "使用住房公积金贷款购买二星级以上绿色建筑住房或者购买新建全装修成品住房的，贷款额度最高可以上浮百分之二十，具体比例由设区的市、县级住房公积金管理部门确定", "经符合法定面积及人数规定的业主表决同意，既有建筑的房屋专项维修资金可以用于建筑的绿色改造", "主动提升绿色建筑等级标准的，获得绿色建筑标识的，以及主动采用装配式建筑或者全装修成品住房建设方式的，可以在各类工程奖项评选中优先推荐", "鼓励金融机构按照国家有关规定，为绿色建筑发展提供金融服务", "国家和本省规定的其他扶持政策"]⟩
theorem rule_86fe564a3c5e_38 (e : Evidence) :
    confirmed check_86fe564a3c5e_38 e = true ↔ e.sameCase = true ∧ e.common check_86fe564a3c5e_38.head = .yes ∧
      (∃ s ∈ check_86fe564a3c5e_38.items, matched check_86fe564a3c5e_38 e s = true) ∧
      (requiresAll check_86fe564a3c5e_38.mode = true → ∀ s ∈ check_86fe564a3c5e_38.items, accounted check_86fe564a3c5e_38 e s = true) :=
  confirmed_iff check_86fe564a3c5e_38 e
set_option maxRecDepth 4096 in
example : tests check_86fe564a3c5e_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第四十六条（节选）　本条例中下列用语的含义：（一）民用建筑，是指居住建筑、国家机关办公建筑和用于商业、服务业、教育、卫生、交通等其他用途的公共建筑（包括工业用地范围内用于办公、生活服务用途的建筑）；（二）绿色建材，是指在全寿命期内可减少对天然资源消耗、减轻对生态环境影响，具有节能、减排、安全、健康、便利和可循环特征的建材产品；（三）装配式建筑，是指装配率符合国家和本省有关标准要求，由预制部品部件在工地装配而成的建筑。
连续编号分项核对·列举事项的分项归属
-/
def check_86fe564a3c5e_46 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["民用建筑，是指居住建筑、国家机关办公建筑和用于商业、服务业、教育、卫生、交通等其他用途的公共建筑（包括工业用地范围内用于办公、生活服务用途的建筑）", "绿色建材，是指在全寿命期内可减少对天然资源消耗、减轻对生态环境影响，具有节能、减排、安全、健康、便利和可循环特征的建材产品", "装配式建筑，是指装配率符合国家和本省有关标准要求，由预制部品部件在工地装配而成的建筑"]⟩
theorem rule_86fe564a3c5e_46 (e : Evidence) :
    confirmed check_86fe564a3c5e_46 e = true ↔ e.sameCase = true ∧ e.common check_86fe564a3c5e_46.head = .yes ∧
      (∃ s ∈ check_86fe564a3c5e_46.items, matched check_86fe564a3c5e_46 e s = true) ∧
      (requiresAll check_86fe564a3c5e_46.mode = true → ∀ s ∈ check_86fe564a3c5e_46.items, accounted check_86fe564a3c5e_46 e s = true) :=
  confirmed_iff check_86fe564a3c5e_46 e
set_option maxRecDepth 4096 in
example : tests check_86fe564a3c5e_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省职务科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43be0afc6c64
原文节选
第三条（节选）　事业单位负责人和直接责任人员在职务科技成果转化活动中，未违反法律、法规规定，履行了民主决策、信息公开和监督管理职责，勤勉尽责且未牟取非法利益的，免除下列情形的责任：（一）在职务科技成果转让中科技成果定价低于科技成果转让后续价值的；（二）在职务科技成果转让、许可或者作价投资中不进行资产评估的；（三）在职务科技成果转化活动中作价投资亏损的；（四）在职务科技成果转化活动中因技术迭代等客观原因导致相关决策未实现预期目标的。
连续编号分项核对·列举事项的分项归属
-/
def check_0b7806a00ffb_3 : Rule :=
  ⟨"事业单位负责人和直接责任人员在职务科技成果转化活动中，未违反法律、法规规定，履行了民主决策、信息公开和监督管理职责，勤勉尽责且未牟取非法利益的，免除下列情形的责任：", .candidate, ["在职务科技成果转让中科技成果定价低于科技成果转让后续价值的", "在职务科技成果转让、许可或者作价投资中不进行资产评估的", "在职务科技成果转化活动中作价投资亏损的", "在职务科技成果转化活动中因技术迭代等客观原因导致相关决策未实现预期目标的"]⟩
theorem rule_0b7806a00ffb_3 (e : Evidence) :
    confirmed check_0b7806a00ffb_3 e = true ↔ e.sameCase = true ∧ e.common check_0b7806a00ffb_3.head = .yes ∧
      (∃ s ∈ check_0b7806a00ffb_3.items, matched check_0b7806a00ffb_3 e s = true) ∧
      (requiresAll check_0b7806a00ffb_3.mode = true → ∀ s ∈ check_0b7806a00ffb_3.items, accounted check_0b7806a00ffb_3 e s = true) :=
  confirmed_iff check_0b7806a00ffb_3 e
set_option maxRecDepth 4096 in
example : tests check_0b7806a00ffb_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第三十五条（节选）　鼓励下列节能及综合利用能源措施:（一）推广余热、余气、沼气、余压、垃圾、生物质能等资源综合利用发电技术；（二）采用洁净煤燃烧技术及替代燃料油技术，推广液化天然气、压缩天然气和经济合理替代汽油技术；（三）推广蓄冷、蓄热以及其他蓄能技术；（四）采用高效电动机、电机调速节电和电力电子节能技术、高效输变配电技术；（五）推广利用风能、太阳能、海洋能、水能、地热能等可再生能源；（六）采用其他节能新产品、新技术。
连续编号分项核对·列举事项的分项归属
-/
def check_d3d7983851b4_35 : Rule :=
  ⟨"鼓励下列节能及综合利用能源措施:", .candidate, ["推广余热、余气、沼气、余压、垃圾、生物质能等资源综合利用发电技术", "采用洁净煤燃烧技术及替代燃料油技术，推广液化天然气、压缩天然气和经济合理替代汽油技术", "推广蓄冷、蓄热以及其他蓄能技术", "采用高效电动机、电机调速节电和电力电子节能技术、高效输变配电技术", "推广利用风能、太阳能、海洋能、水能、地热能等可再生能源", "采用其他节能新产品、新技术"]⟩
theorem rule_d3d7983851b4_35 (e : Evidence) :
    confirmed check_d3d7983851b4_35 e = true ↔ e.sameCase = true ∧ e.common check_d3d7983851b4_35.head = .yes ∧
      (∃ s ∈ check_d3d7983851b4_35.items, matched check_d3d7983851b4_35 e s = true) ∧
      (requiresAll check_d3d7983851b4_35.mode = true → ∀ s ∈ check_d3d7983851b4_35.items, accounted check_d3d7983851b4_35 e s = true) :=
  confirmed_iff check_d3d7983851b4_35 e
set_option maxRecDepth 4096 in
example : tests check_d3d7983851b4_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第七条（节选）　行政事业性收费的项目设立及其标准制定，遵循以下基本原则：（一）注重公平、公正、公开和效率；（二）合理补偿管理或者服务成本；（三）与社会承受能力相适应；（四）促进经济社会可持续发展。
连续编号分项核对·列举事项的分项归属
-/
def check_f3d71c1a3787_7 : Rule :=
  ⟨"行政事业性收费的项目设立及其标准制定，遵循以下基本原则：", .candidate, ["注重公平、公正、公开和效率", "合理补偿管理或者服务成本", "与社会承受能力相适应", "促进经济社会可持续发展"]⟩
theorem rule_f3d71c1a3787_7 (e : Evidence) :
    confirmed check_f3d71c1a3787_7 e = true ↔ e.sameCase = true ∧ e.common check_f3d71c1a3787_7.head = .yes ∧
      (∃ s ∈ check_f3d71c1a3787_7.items, matched check_f3d71c1a3787_7 e s = true) ∧
      (requiresAll check_f3d71c1a3787_7.mode = true → ∀ s ∈ check_f3d71c1a3787_7.items, accounted check_f3d71c1a3787_7 e s = true) :=
  confirmed_iff check_f3d71c1a3787_7 e
set_option maxRecDepth 4096 in
example : tests check_f3d71c1a3787_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第四条（节选）　县级以上地方人民政府财政部门（以下简称财政部门）依法对财政资金征收部门、国库，本级各预算部门、预算单位和其他受款人的下列有关事项实施财政监督：（一）预算编制、批复、执行、调整和决算情况；（二）预算资金征收、解缴、退库、收纳、划分、留解、退付、支出、拨付和使用效益情况；（三）预算外资金收支及其管理情况；（四）政府债务的管理及债务资金使用效益情况；（五）政府采购制度执行情况；（六）法律、法规规定的其他财政监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_69957600e75c_4 : Rule :=
  ⟨"县级以上地方人民政府财政部门（以下简称财政部门）依法对财政资金征收部门、国库，本级各预算部门、预算单位和其他受款人的下列有关事项实施财政监督：", .candidate, ["预算编制、批复、执行、调整和决算情况", "预算资金征收、解缴、退库、收纳、划分、留解、退付、支出、拨付和使用效益情况", "预算外资金收支及其管理情况", "政府债务的管理及债务资金使用效益情况", "政府采购制度执行情况", "法律、法规规定的其他财政监督事项"]⟩
theorem rule_69957600e75c_4 (e : Evidence) :
    confirmed check_69957600e75c_4 e = true ↔ e.sameCase = true ∧ e.common check_69957600e75c_4.head = .yes ∧
      (∃ s ∈ check_69957600e75c_4.items, matched check_69957600e75c_4 e s = true) ∧
      (requiresAll check_69957600e75c_4.mode = true → ∀ s ∈ check_69957600e75c_4.items, accounted check_69957600e75c_4 e s = true) :=
  confirmed_iff check_69957600e75c_4 e
set_option maxRecDepth 4096 in
example : tests check_69957600e75c_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十七条（节选）　乡村违法建筑按照下列规定处置：（一）在农村集体土地上建设的乡村基础设施、公益设施以及土地使用权人在原有宅基地上建设的住宅，应当取得规划许可而未取得，但符合乡规划、村庄规划的，应当按照规定完善相关批准手续；（二）对于未取得规划许可，或者已经取得规划许可但违反规划许可内容进行建设的，由乡（镇）人民政府责令限期改正；逾期不改正的，责令限期拆除。
连续编号分项核对·列举事项的分项归属
-/
def check_bb9214469b24_17 : Rule :=
  ⟨"乡村违法建筑按照下列规定处置：", .candidate, ["在农村集体土地上建设的乡村基础设施、公益设施以及土地使用权人在原有宅基地上建设的住宅，应当取得规划许可而未取得，但符合乡规划、村庄规划的，应当按照规定完善相关批准手续", "对于未取得规划许可，或者已经取得规划许可但违反规划许可内容进行建设的，由乡（镇）人民政府责令限期改正；逾期不改正的，责令限期拆除"]⟩
theorem rule_bb9214469b24_17 (e : Evidence) :
    confirmed check_bb9214469b24_17 e = true ↔ e.sameCase = true ∧ e.common check_bb9214469b24_17.head = .yes ∧
      (∃ s ∈ check_bb9214469b24_17.items, matched check_bb9214469b24_17 e s = true) ∧
      (requiresAll check_bb9214469b24_17.mode = true → ∀ s ∈ check_bb9214469b24_17.items, accounted check_bb9214469b24_17 e s = true) :=
  confirmed_iff check_bb9214469b24_17 e
set_option maxRecDepth 4096 in
example : tests check_bb9214469b24_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第三条（节选）　本条例所称的闽台关系档案，是指闽台往来过程中直接形成的，印证两岸历史渊源，体现两岸交流交往，承载中华民族记忆，对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录，主要包括：（一）文书、信件、契约、族谱等；（二）个人及其眷属或者相关亲历者的日记、回忆录、口述资料等；（三）书画、印章，匾额、楹联、碑刻及其拓片等；（四）照片、录音、录像等；（五）反映传统礼仪、民俗文化、纪念活动等的资料；（六）其他依法需要保护的历史记录及其载体。
连续编号分项核对·列举事项的分项归属
-/
def check_ed8422b99659_3 : Rule :=
  ⟨"本条例所称的闽台关系档案，是指闽台往来过程中直接形成的，印证两岸历史渊源，体现两岸交流交往，承载中华民族记忆，对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录，主要包括：", .candidate, ["文书、信件、契约、族谱等", "个人及其眷属或者相关亲历者的日记、回忆录、口述资料等", "书画、印章，匾额、楹联、碑刻及其拓片等", "照片、录音、录像等", "反映传统礼仪、民俗文化、纪念活动等的资料", "其他依法需要保护的历史记录及其载体"]⟩
theorem rule_ed8422b99659_3 (e : Evidence) :
    confirmed check_ed8422b99659_3 e = true ↔ e.sameCase = true ∧ e.common check_ed8422b99659_3.head = .yes ∧
      (∃ s ∈ check_ed8422b99659_3.items, matched check_ed8422b99659_3 e s = true) ∧
      (requiresAll check_ed8422b99659_3.mode = true → ∀ s ∈ check_ed8422b99659_3.items, accounted check_ed8422b99659_3 e s = true) :=
  confirmed_iff check_ed8422b99659_3 e
set_option maxRecDepth 4096 in
example : tests check_ed8422b99659_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
