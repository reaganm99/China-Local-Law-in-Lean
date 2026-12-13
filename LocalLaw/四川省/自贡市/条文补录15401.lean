import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十条（节选）　市、县级人民政府采取以下措施促进保护对象的合理利用：（一）制定保护对象的传承利用正面或者负面清单，明确鼓励、支持或者限制、禁止的活动；（二）调整优化业态布局，支持发展文化旅游、文化创意以及传统制作技艺等与传统文化相协调的业态，鼓励开展具有地方特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用活动；（三）通过政策引导、资金补助、费用减免等方式鼓励社会资本和个人参与保护对象的传承利用；（四）通过政府收购、产权置换、减免租金、延长租期等方式，促进历史建筑的合理利用；（五）组织开展与历史文化名城保护相关的学术研究、实践创新、文化宣传和教育活动，支持学校开展与历史文化名城保护相关的实践教育活动；（六）增加专门人才培养投入，培育和引进规划设计、古建筑修复、传统工艺等方面的专业人才；（七）通过大数据、物联网等现代科学技术手段，推动保护对象的展示和管理；（八）其他保护性利用措施。
连续编号分项核对·列举事项的分项归属
-/
def check_336cf44b95eb_40 : Rule :=
  ⟨"市、县级人民政府采取以下措施促进保护对象的合理利用：", .candidate, ["制定保护对象的传承利用正面或者负面清单，明确鼓励、支持或者限制、禁止的活动", "调整优化业态布局，支持发展文化旅游、文化创意以及传统制作技艺等与传统文化相协调的业态，鼓励开展具有地方特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用活动", "通过政策引导、资金补助、费用减免等方式鼓励社会资本和个人参与保护对象的传承利用", "通过政府收购、产权置换、减免租金、延长租期等方式，促进历史建筑的合理利用", "组织开展与历史文化名城保护相关的学术研究、实践创新、文化宣传和教育活动，支持学校开展与历史文化名城保护相关的实践教育活动", "增加专门人才培养投入，培育和引进规划设计、古建筑修复、传统工艺等方面的专业人才", "通过大数据、物联网等现代科学技术手段，推动保护对象的展示和管理", "其他保护性利用措施"]⟩
theorem rule_336cf44b95eb_40 (e : Evidence) :
    confirmed check_336cf44b95eb_40 e = true ↔ e.sameCase = true ∧ e.common check_336cf44b95eb_40.head = .yes ∧
      (∃ s ∈ check_336cf44b95eb_40.items, matched check_336cf44b95eb_40 e s = true) ∧
      (requiresAll check_336cf44b95eb_40.mode = true → ∀ s ∈ check_336cf44b95eb_40.items, accounted check_336cf44b95eb_40 e s = true) :=
  confirmed_iff check_336cf44b95eb_40 e
set_option maxRecDepth 4096 in
example : tests check_336cf44b95eb_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十一条（节选）　市、县级人民政府鼓励和支持单位、个人以下列方式参与历史文化名城的保护和利用：（一）设立博物馆、陈列馆、科普基地，开设非物质文化遗产展示、传习、体验等场所；（二）开展地方传统文化研究，组织传统戏曲、民间艺术表演等活动；（三）设立文化创意基地，开发文化创意产品，打造文化创意品牌，开展影视拍摄、书画创作等活动；（四）制作、销售和展示自贡名优特产品、旅游纪念品，开办文化客栈、主题酒店，开发釜溪游、西湖游、大佛游、美食游等特色文旅产品；（五）成立公益性组织，开展志愿服务活动；（六）其他保护性利用活动。
连续编号分项核对·列举事项的分项归属
-/
def check_336cf44b95eb_41 : Rule :=
  ⟨"市、县级人民政府鼓励和支持单位、个人以下列方式参与历史文化名城的保护和利用：", .candidate, ["设立博物馆、陈列馆、科普基地，开设非物质文化遗产展示、传习、体验等场所", "开展地方传统文化研究，组织传统戏曲、民间艺术表演等活动", "设立文化创意基地，开发文化创意产品，打造文化创意品牌，开展影视拍摄、书画创作等活动", "制作、销售和展示自贡名优特产品、旅游纪念品，开办文化客栈、主题酒店，开发釜溪游、西湖游、大佛游、美食游等特色文旅产品", "成立公益性组织，开展志愿服务活动", "其他保护性利用活动"]⟩
theorem rule_336cf44b95eb_41 (e : Evidence) :
    confirmed check_336cf44b95eb_41 e = true ↔ e.sameCase = true ∧ e.common check_336cf44b95eb_41.head = .yes ∧
      (∃ s ∈ check_336cf44b95eb_41.items, matched check_336cf44b95eb_41 e s = true) ∧
      (requiresAll check_336cf44b95eb_41.mode = true → ∀ s ∈ check_336cf44b95eb_41.items, accounted check_336cf44b95eb_41 e s = true) :=
  confirmed_iff check_336cf44b95eb_41 e
set_option maxRecDepth 4096 in
example : tests check_336cf44b95eb_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十一条（节选）　施工单位应当按照规定在施工现场醒目位置公告以下内容：（一）建设工程项目名称、施工范围和总建筑面积；（二）建设单位、勘察单位、设计单位、施工单位、工程监理单位名称及工程项目负责人姓名、管理人员、监理人员名单及监督投诉电话；（三）开工、竣工日期；（四）施工总平面图；（五）安全、消防、卫生、文明施工具体措施；（六）扬尘等污染防治措施、责任人、监督管理部门等信息；（七）渣土运输单位、运输车辆、运输路线和管理责任人等信息；（八）施工现场重大危险源和危险性较大的分部分项工程信息；（九）建筑工人工资支付、工人维权事项等信息；（十）依照法律、法规规定应当公告的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_873902405857_21 : Rule :=
  ⟨"施工单位应当按照规定在施工现场醒目位置公告以下内容：", .candidate, ["建设工程项目名称、施工范围和总建筑面积", "建设单位、勘察单位、设计单位、施工单位、工程监理单位名称及工程项目负责人姓名、管理人员、监理人员名单及监督投诉电话", "开工、竣工日期", "施工总平面图", "安全、消防、卫生、文明施工具体措施", "扬尘等污染防治措施、责任人、监督管理部门等信息", "渣土运输单位、运输车辆、运输路线和管理责任人等信息", "施工现场重大危险源和危险性较大的分部分项工程信息", "建筑工人工资支付、工人维权事项等信息", "依照法律、法规规定应当公告的其他内容"]⟩
theorem rule_873902405857_21 (e : Evidence) :
    confirmed check_873902405857_21 e = true ↔ e.sameCase = true ∧ e.common check_873902405857_21.head = .yes ∧
      (∃ s ∈ check_873902405857_21.items, matched check_873902405857_21 e s = true) ∧
      (requiresAll check_873902405857_21.mode = true → ∀ s ∈ check_873902405857_21.items, accounted check_873902405857_21 e s = true) :=
  confirmed_iff check_873902405857_21 e
set_option maxRecDepth 4096 in
example : tests check_873902405857_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十四条（节选）　市、县级人民政府文化主管部门应当采取下列措施，支持彩灯传统制作技艺代表人开展传承、传播活动：（一）提供必要的传习场所；（二）支持开展授徒、传艺、交流等活动，提供必要的资金补助；（三）支持开展彩灯传统制作技艺的记录、整理、建档、研究、出版、展览、展示、展演等活动；（四）支持参加学习、培训等活动；（五）支持参加与彩灯文化相关的社会公益性活动；（六）其他有利于彩灯传统制作技艺传承、传播的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0c4a4018ba94_14 : Rule :=
  ⟨"市、县级人民政府文化主管部门应当采取下列措施，支持彩灯传统制作技艺代表人开展传承、传播活动：", .candidate, ["提供必要的传习场所", "支持开展授徒、传艺、交流等活动，提供必要的资金补助", "支持开展彩灯传统制作技艺的记录、整理、建档、研究、出版、展览、展示、展演等活动", "支持参加学习、培训等活动", "支持参加与彩灯文化相关的社会公益性活动", "其他有利于彩灯传统制作技艺传承、传播的活动"]⟩
theorem rule_0c4a4018ba94_14 (e : Evidence) :
    confirmed check_0c4a4018ba94_14 e = true ↔ e.sameCase = true ∧ e.common check_0c4a4018ba94_14.head = .yes ∧
      (∃ s ∈ check_0c4a4018ba94_14.items, matched check_0c4a4018ba94_14 e s = true) ∧
      (requiresAll check_0c4a4018ba94_14.mode = true → ∀ s ∈ check_0c4a4018ba94_14.items, accounted check_0c4a4018ba94_14 e s = true) :=
  confirmed_iff check_0c4a4018ba94_14 e
set_option maxRecDepth 4096 in
example : tests check_0c4a4018ba94_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第三十四条（节选）　本条例下列用语的含义：（一）大型户外广告，是指户外广告设施任一边边长大于等于4米或者单面面积大于等于10平方米的广告；（二）中型户外广告，是指户外广告设施任一边边长大于2米小于4米或者单面面积大于2.5平方米小于10平方米的广告；（三）小型户外广告，是指户外广告设施任一边边长小于等于2米或者单面面积小于等于2.5平方米的广告；（四）噪声敏感建筑物集中区域，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域；（五）夜间，是指晚上十点至次日早晨六点之间的期间。
连续编号分项核对·列举事项的分项归属
-/
def check_fc82d0858a7d_34 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["大型户外广告，是指户外广告设施任一边边长大于等于4米或者单面面积大于等于10平方米的广告", "中型户外广告，是指户外广告设施任一边边长大于2米小于4米或者单面面积大于2.5平方米小于10平方米的广告", "小型户外广告，是指户外广告设施任一边边长小于等于2米或者单面面积小于等于2.5平方米的广告", "噪声敏感建筑物集中区域，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域", "夜间，是指晚上十点至次日早晨六点之间的期间"]⟩
theorem rule_fc82d0858a7d_34 (e : Evidence) :
    confirmed check_fc82d0858a7d_34 e = true ↔ e.sameCase = true ∧ e.common check_fc82d0858a7d_34.head = .yes ∧
      (∃ s ∈ check_fc82d0858a7d_34.items, matched check_fc82d0858a7d_34 e s = true) ∧
      (requiresAll check_fc82d0858a7d_34.mode = true → ∀ s ∈ check_fc82d0858a7d_34.items, accounted check_fc82d0858a7d_34 e s = true) :=
  confirmed_iff check_fc82d0858a7d_34 e
set_option maxRecDepth 4096 in
example : tests check_fc82d0858a7d_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
