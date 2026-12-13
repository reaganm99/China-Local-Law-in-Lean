import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十三条（节选）　中小学校、幼儿园建设资金按照下列渠道筹措：（一）市、县级人民政府依法征收的教育费附加、地方教育费附加和土地出让收益中计提的教育资金等财政拨款；（二）社会组织和个人的投资、捐赠；（三）建设单位纳入综合开发计划的建设资金；（四）法律、法规规定的其他渠道筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_8fee1b776d0f_23 : Rule :=
  ⟨"中小学校、幼儿园建设资金按照下列渠道筹措：", .candidate, ["市、县级人民政府依法征收的教育费附加、地方教育费附加和土地出让收益中计提的教育资金等财政拨款", "社会组织和个人的投资、捐赠", "建设单位纳入综合开发计划的建设资金", "法律、法规规定的其他渠道筹措的资金"]⟩
theorem rule_8fee1b776d0f_23 (e : Evidence) :
    confirmed check_8fee1b776d0f_23 e = true ↔ e.sameCase = true ∧ e.common check_8fee1b776d0f_23.head = .yes ∧
      (∃ s ∈ check_8fee1b776d0f_23.items, matched check_8fee1b776d0f_23 e s = true) ∧
      (requiresAll check_8fee1b776d0f_23.mode = true → ∀ s ∈ check_8fee1b776d0f_23.items, accounted check_8fee1b776d0f_23 e s = true) :=
  confirmed_iff check_8fee1b776d0f_23 e
set_option maxRecDepth 4096 in
example : tests check_8fee1b776d0f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十八条（节选）　在保护对象保护范围内进行建设活动，应当符合保护规划，并遵循下列要求：（一）历史城区保护范围内，不得新建影响传统格局和历史风貌的建筑物、构筑物，电力、通信、供水、排水、燃气等管线应当地下敷设；现状为架空线的应逐步入地敷设；（二）历史文化街区、名镇、名村、历史文化风貌区核心保护范围内，除新建、扩建必要基础设施和公共服务设施外，不得进行其他新建、扩建活动；（三）传统村落保护范围内，新建、改建、扩建建筑物、构筑物的高度、体量、形态和色彩等，不得与传统格局和历史风貌相冲突；（四）历史建筑保护范围内，应当保持历史建筑核心价值要素不变。
连续编号分项核对·逐项要求的履行记录
-/
def check_58cdca8ade8f_28 : Rule :=
  ⟨"在保护对象保护范围内进行建设活动，应当符合保护规划，并遵循下列要求：", .duty, ["历史城区保护范围内，不得新建影响传统格局和历史风貌的建筑物、构筑物，电力、通信、供水、排水、燃气等管线应当地下敷设；现状为架空线的应逐步入地敷设", "历史文化街区、名镇、名村、历史文化风貌区核心保护范围内，除新建、扩建必要基础设施和公共服务设施外，不得进行其他新建、扩建活动", "传统村落保护范围内，新建、改建、扩建建筑物、构筑物的高度、体量、形态和色彩等，不得与传统格局和历史风貌相冲突", "历史建筑保护范围内，应当保持历史建筑核心价值要素不变"]⟩
theorem rule_58cdca8ade8f_28 (e : Evidence) :
    confirmed check_58cdca8ade8f_28 e = true ↔ e.sameCase = true ∧ e.common check_58cdca8ade8f_28.head = .yes ∧
      (∃ s ∈ check_58cdca8ade8f_28.items, matched check_58cdca8ade8f_28 e s = true) ∧
      (requiresAll check_58cdca8ade8f_28.mode = true → ∀ s ∈ check_58cdca8ade8f_28.items, accounted check_58cdca8ade8f_28 e s = true) :=
  confirmed_iff check_58cdca8ade8f_28 e
set_option maxRecDepth 4096 in
example : tests check_58cdca8ade8f_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十二条（节选）　通过下列渠道筹集资金，用于本条例规定的保护对象的普查认定、保护修缮、抢险，以及相关的环境整治、基础设施建设，学术研究和规划设计，教育培训，考古，保护利用等工作：（一）市、县级人民政府财政预算安排的保护资金；（二）社会捐赠；（三）历史文化名城所涉及的国有建筑物出租收益；（四）其他依法筹集的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_58cdca8ade8f_32 : Rule :=
  ⟨"通过下列渠道筹集资金，用于本条例规定的保护对象的普查认定、保护修缮、抢险，以及相关的环境整治、基础设施建设，学术研究和规划设计，教育培训，考古，保护利用等工作：", .candidate, ["市、县级人民政府财政预算安排的保护资金", "社会捐赠", "历史文化名城所涉及的国有建筑物出租收益", "其他依法筹集的资金"]⟩
theorem rule_58cdca8ade8f_32 (e : Evidence) :
    confirmed check_58cdca8ade8f_32 e = true ↔ e.sameCase = true ∧ e.common check_58cdca8ade8f_32.head = .yes ∧
      (∃ s ∈ check_58cdca8ade8f_32.items, matched check_58cdca8ade8f_32 e s = true) ∧
      (requiresAll check_58cdca8ade8f_32.mode = true → ∀ s ∈ check_58cdca8ade8f_32.items, accounted check_58cdca8ade8f_32 e s = true) :=
  confirmed_iff check_58cdca8ade8f_32 e
set_option maxRecDepth 4096 in
example : tests check_58cdca8ade8f_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十八条（节选）　城市绿地建设责任按照下列规定确定:（一）公园绿地、广场绿地、防护绿地和道路附属绿地等城市公共绿地由园林绿化主管部门负责;（二）机关、团体、企事业单位附属绿地由本单位负责;（三）新建住宅小区附属绿地由开发建设单位负责;（四）生产绿地、商业服务业和物流仓储附属绿地由土地使用权人负责;（五）责任不明确的绿地由市、县（市、区）人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定负责单位。
连续编号分项核对·列举事项的分项归属
-/
def check_c0c1300d0bb2_18 : Rule :=
  ⟨"城市绿地建设责任按照下列规定确定:", .candidate, ["公园绿地、广场绿地、防护绿地和道路附属绿地等城市公共绿地由园林绿化主管部门负责", "机关、团体、企事业单位附属绿地由本单位负责", "新建住宅小区附属绿地由开发建设单位负责", "生产绿地、商业服务业和物流仓储附属绿地由土地使用权人负责", "责任不明确的绿地由市、县（市、区）人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定负责单位"]⟩
theorem rule_c0c1300d0bb2_18 (e : Evidence) :
    confirmed check_c0c1300d0bb2_18 e = true ↔ e.sameCase = true ∧ e.common check_c0c1300d0bb2_18.head = .yes ∧
      (∃ s ∈ check_c0c1300d0bb2_18.items, matched check_c0c1300d0bb2_18 e s = true) ∧
      (requiresAll check_c0c1300d0bb2_18.mode = true → ∀ s ∈ check_c0c1300d0bb2_18.items, accounted check_c0c1300d0bb2_18 e s = true) :=
  confirmed_iff check_c0c1300d0bb2_18 e
set_option maxRecDepth 4096 in
example : tests check_c0c1300d0bb2_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十八条（节选）　城市绿地养护管理责任人按照下列规定确定：（一）政府投资建设的公园绿地、广场用地、城市道路绿地等公共绿化，在建设期内由建设单位负责，验收合格后交由城市绿化专业养护单位或者园林绿化主管部门负责；（二）单位附属绿地，由单位负责；（三）公路、铁路、河道、湖泊、水库等用地范围内的绿地由相关管理部门或者单位负责；（四）建设工程范围内保留的树木，在建设期间由建设单位负责；（五）居住区附属绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由产权人或者管理单位负责；（六）闲置土地和六个月内未开工建设的建设项目用地的绿化，由土地使用权人、管理人或者建设单位负责；（七）社会投资绿地，由社会投资方或者园林绿化主管部门负责。
连续编号分项核对·列举事项的分项归属
-/
def check_c0c1300d0bb2_38 : Rule :=
  ⟨"城市绿地养护管理责任人按照下列规定确定：", .candidate, ["政府投资建设的公园绿地、广场用地、城市道路绿地等公共绿化，在建设期内由建设单位负责，验收合格后交由城市绿化专业养护单位或者园林绿化主管部门负责", "单位附属绿地，由单位负责", "公路、铁路、河道、湖泊、水库等用地范围内的绿地由相关管理部门或者单位负责", "建设工程范围内保留的树木，在建设期间由建设单位负责", "居住区附属绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由产权人或者管理单位负责", "闲置土地和六个月内未开工建设的建设项目用地的绿化，由土地使用权人、管理人或者建设单位负责", "社会投资绿地，由社会投资方或者园林绿化主管部门负责"]⟩
theorem rule_c0c1300d0bb2_38 (e : Evidence) :
    confirmed check_c0c1300d0bb2_38 e = true ↔ e.sameCase = true ∧ e.common check_c0c1300d0bb2_38.head = .yes ∧
      (∃ s ∈ check_c0c1300d0bb2_38.items, matched check_c0c1300d0bb2_38 e s = true) ∧
      (requiresAll check_c0c1300d0bb2_38.mode = true → ∀ s ∈ check_c0c1300d0bb2_38.items, accounted check_c0c1300d0bb2_38 e s = true) :=
  confirmed_iff check_c0c1300d0bb2_38 e
set_option maxRecDepth 4096 in
example : tests check_c0c1300d0bb2_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四十四条（节选）　邮政管理部门依法履行快递市场监督管理职责，可以采取下列监督检查措施：（一）进入被检查快递企业或者涉嫌发生违法活动的其他场所实施现场检查;（二）向有关单位和个人了解情况;（三）查阅、复制有关文件、资料、凭证、电子数据;（四）经邮政管理部门负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的快件开拆检查。
连续编号分项核对·列举事项的分项归属
-/
def check_21a3c99fbc5d_44 : Rule :=
  ⟨"邮政管理部门依法履行快递市场监督管理职责，可以采取下列监督检查措施：", .candidate, ["进入被检查快递企业或者涉嫌发生违法活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关文件、资料、凭证、电子数据", "经邮政管理部门负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的快件开拆检查"]⟩
theorem rule_21a3c99fbc5d_44 (e : Evidence) :
    confirmed check_21a3c99fbc5d_44 e = true ↔ e.sameCase = true ∧ e.common check_21a3c99fbc5d_44.head = .yes ∧
      (∃ s ∈ check_21a3c99fbc5d_44.items, matched check_21a3c99fbc5d_44 e s = true) ∧
      (requiresAll check_21a3c99fbc5d_44.mode = true → ∀ s ∈ check_21a3c99fbc5d_44.items, accounted check_21a3c99fbc5d_44 e s = true) :=
  confirmed_iff check_21a3c99fbc5d_44 e
set_option maxRecDepth 4096 in
example : tests check_21a3c99fbc5d_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十四条（节选）　承办单位应当运用热线数据，采取下列措施，主动发现问题、解决问题：（一）定期分析诉求办理情况，改进工作薄弱环节；（二）预判季节性、周期性问题，制定工作方案、应急预案，做好应对准备；（三）研究新业态、新领域问题，加强服务指导和监督管理；（四）积极对接公众、企业需求，开展源头治理。
连续编号分项核对·逐项要求的履行记录
-/
def check_4ef4e43f5313_34 : Rule :=
  ⟨"承办单位应当运用热线数据，采取下列措施，主动发现问题、解决问题：", .duty, ["定期分析诉求办理情况，改进工作薄弱环节", "预判季节性、周期性问题，制定工作方案、应急预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理", "积极对接公众、企业需求，开展源头治理"]⟩
theorem rule_4ef4e43f5313_34 (e : Evidence) :
    confirmed check_4ef4e43f5313_34 e = true ↔ e.sameCase = true ∧ e.common check_4ef4e43f5313_34.head = .yes ∧
      (∃ s ∈ check_4ef4e43f5313_34.items, matched check_4ef4e43f5313_34 e s = true) ∧
      (requiresAll check_4ef4e43f5313_34.mode = true → ∀ s ∈ check_4ef4e43f5313_34.items, accounted check_4ef4e43f5313_34 e s = true) :=
  confirmed_iff check_4ef4e43f5313_34 e
set_option maxRecDepth 4096 in
example : tests check_4ef4e43f5313_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第九条（节选）　职业学校和企业可以根据就业市场需求和产业发展方向，在人才培养、技术创新、就业创业、社会服务、文化传承等方面，开展以下合作：（一）合作举办股份制、混合所有制的职业教育机构，共同组建产教联盟、产业学院等职业教育产教融合平台；（二）联合开展教育教学改革，合作设置专业、研发专业标准，开发课程体系、教学标准以及教材、教学辅助产品，加强专业建设；（三）共建技术攻关与创新平台，联合开展科技攻关、技术服务、产品研发、成果转化，促进创新成果和技术产业化；（四）合作开展学徒制、订单式人才培养，联合招收学员，按照工学结合模式，实行校企双主体育人；（五）以“校中厂”“厂中校”的方式共建学生实习实训基地，联合开展实习实训、岗位体验、就业实践；（六）共建职工培训中心、继续教育基地，联合实施技术技能人才继续教育和培训；（七）共建教师实践流动站、“双师型”教师培养培训基地等，联合开展职业教育教师培养培训和教学创新团队建设，建立完善产业导师、工匠之师等制度；（八）组织开展职业技能竞赛、产教融合型企业建设试点、优秀企业文化传承和社会服务等活动；（九）捐赠或者设立职业教育产教融合奖励基金、职业教育产教融合奖学金和助学金等；（十）联合推进职业教育产教融合国际合作，培养国际化技术技能人才；（十一）依法开展的其他合作。
连续编号分项核对·列举事项的分项归属
-/
def check_47a37fefe171_9 : Rule :=
  ⟨"职业学校和企业可以根据就业市场需求和产业发展方向，在人才培养、技术创新、就业创业、社会服务、文化传承等方面，开展以下合作：", .candidate, ["合作举办股份制、混合所有制的职业教育机构，共同组建产教联盟、产业学院等职业教育产教融合平台", "联合开展教育教学改革，合作设置专业、研发专业标准，开发课程体系、教学标准以及教材、教学辅助产品，加强专业建设", "共建技术攻关与创新平台，联合开展科技攻关、技术服务、产品研发、成果转化，促进创新成果和技术产业化", "合作开展学徒制、订单式人才培养，联合招收学员，按照工学结合模式，实行校企双主体育人", "以“校中厂”“厂中校”的方式共建学生实习实训基地，联合开展实习实训、岗位体验、就业实践", "共建职工培训中心、继续教育基地，联合实施技术技能人才继续教育和培训", "共建教师实践流动站、“双师型”教师培养培训基地等，联合开展职业教育教师培养培训和教学创新团队建设，建立完善产业导师、工匠之师等制度", "组织开展职业技能竞赛、产教融合型企业建设试点、优秀企业文化传承和社会服务等活动", "捐赠或者设立职业教育产教融合奖励基金、职业教育产教融合奖学金和助学金等", "联合推进职业教育产教融合国际合作，培养国际化技术技能人才", "依法开展的其他合作"]⟩
theorem rule_47a37fefe171_9 (e : Evidence) :
    confirmed check_47a37fefe171_9 e = true ↔ e.sameCase = true ∧ e.common check_47a37fefe171_9.head = .yes ∧
      (∃ s ∈ check_47a37fefe171_9.items, matched check_47a37fefe171_9 e s = true) ∧
      (requiresAll check_47a37fefe171_9.mode = true → ∀ s ∈ check_47a37fefe171_9.items, accounted check_47a37fefe171_9 e s = true) :=
  confirmed_iff check_47a37fefe171_9 e
set_option maxRecDepth 4096 in
example : tests check_47a37fefe171_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
