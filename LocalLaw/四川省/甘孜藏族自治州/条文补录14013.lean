import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十二条（节选）　申报州级传统村落应当具备下列条件之一，并经村民会议或者村民代表会议讨论同意：（一）村落主体形成年代久远，传统建筑集中连片分布，或者有较为完整的传统院落结构，或者传统建筑总量超过村落建筑总量三分之一以上，建筑主体结构及风貌基本保存完好，使用功能基本保存齐全，建筑的造型、结构、材料和装饰具有典型地域或者民族特色；（二）村落选址、规划和建造具有较高的历史、文化、科学、艺术价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰体现原有选址理念；（三）历史文化积淀较为深厚，拥有民族特色或者地域特色鲜明的非物质文化遗产资源，传承良好，至今仍活态延续，或者拥有比较丰富且较为集中的文物古迹；（四）拥有较为丰富的红色资源，或者拥有较为集中的与重大历史事件、著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的重要史迹、实物、代表性建筑。
择一事由的触发
-/
def check_1a9fd1a0ccfc_12 : Rule :=
  ⟨"申报州级传统村落应当具备下列条件之一，并经村民会议或者村民代表会议讨论同意：", .reason, ["村落主体形成年代久远，传统建筑集中连片分布，或者有较为完整的传统院落结构，或者传统建筑总量超过村落建筑总量三分之一以上，建筑主体结构及风貌基本保存完好，使用功能基本保存齐全，建筑的造型、结构、材料和装饰具有典型地域或者民族特色", "村落选址、规划和建造具有较高的历史、文化、科学、艺术价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰体现原有选址理念", "历史文化积淀较为深厚，拥有民族特色或者地域特色鲜明的非物质文化遗产资源，传承良好，至今仍活态延续，或者拥有比较丰富且较为集中的文物古迹", "拥有较为丰富的红色资源，或者拥有较为集中的与重大历史事件、著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的重要史迹、实物、代表性建筑"]⟩
theorem rule_1a9fd1a0ccfc_12 (e : Evidence) :
    confirmed check_1a9fd1a0ccfc_12 e = true ↔ e.sameCase = true ∧ e.common check_1a9fd1a0ccfc_12.head = .yes ∧
      (∃ s ∈ check_1a9fd1a0ccfc_12.items, matched check_1a9fd1a0ccfc_12 e s = true) ∧
      (requiresAll check_1a9fd1a0ccfc_12.mode = true → ∀ s ∈ check_1a9fd1a0ccfc_12.items, accounted check_1a9fd1a0ccfc_12 e s = true) :=
  confirmed_iff check_1a9fd1a0ccfc_12 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十七条（节选）　传统村落的保护内容包括：（一）村落的传统选址、格局、风貌以及自然景观等整体空间形态与环境；（二）历史建筑、民族村寨、特色民居等传统建筑；（三）古路桥涵垣、古井塘树、古碉楼、古藏寨、古遗址等历史环境要素；（四）体现民族文化、民俗文化等各个时期的历史记忆；（五）具有历史价值、纪念意义、教育意义的红色资源；（六）非物质文化遗产、文物古迹以及与其相关的实物和场所；（七）其他需要保护的内容。
列举事项的分项归属
-/
def check_1a9fd1a0ccfc_17 : Rule :=
  ⟨"传统村落的保护内容包括：", .candidate, ["村落的传统选址、格局、风貌以及自然景观等整体空间形态与环境", "历史建筑、民族村寨、特色民居等传统建筑", "古路桥涵垣、古井塘树、古碉楼、古藏寨、古遗址等历史环境要素", "体现民族文化、民俗文化等各个时期的历史记忆", "具有历史价值、纪念意义、教育意义的红色资源", "非物质文化遗产、文物古迹以及与其相关的实物和场所", "其他需要保护的内容"]⟩
theorem rule_1a9fd1a0ccfc_17 (e : Evidence) :
    confirmed check_1a9fd1a0ccfc_17 e = true ↔ e.sameCase = true ∧ e.common check_1a9fd1a0ccfc_17.head = .yes ∧
      (∃ s ∈ check_1a9fd1a0ccfc_17.items, matched check_1a9fd1a0ccfc_17 e s = true) ∧
      (requiresAll check_1a9fd1a0ccfc_17.mode = true → ∀ s ∈ check_1a9fd1a0ccfc_17.items, accounted check_1a9fd1a0ccfc_17 e s = true) :=
  confirmed_iff check_1a9fd1a0ccfc_17 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十三条（节选）　自治州、县（市）精神文明建设指导机构及其办事机构应当履行下列职责：（一）制定精神文明建设规划，建立文明行为促进工作责任落实机制；（二）指导部门、单位、行业协会、基层组织参与文明行为促进工作，组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动，引导和促进文明行为；（三）组织开展革命传统、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育，增强全民道德观念和法治意识；（四）其他应当履行的职责。
职责清单中适用项目的记录
-/
def check_dbdef0fec394_23 : Rule :=
  ⟨"自治州、县（市）精神文明建设指导机构及其办事机构应当履行下列职责：", .role, ["制定精神文明建设规划，建立文明行为促进工作责任落实机制", "指导部门、单位、行业协会、基层组织参与文明行为促进工作，组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动，引导和促进文明行为", "组织开展革命传统、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育，增强全民道德观念和法治意识", "其他应当履行的职责"]⟩
theorem rule_dbdef0fec394_23 (e : Evidence) :
    confirmed check_dbdef0fec394_23 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_23.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_23.items, matched check_dbdef0fec394_23 e s = true) ∧
      (requiresAll check_dbdef0fec394_23.mode = true → ∀ s ∈ check_dbdef0fec394_23.items, accounted check_dbdef0fec394_23 e s = true) :=
  confirmed_iff check_dbdef0fec394_23 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第七条（节选）　自治州、县（市）人民政府水行政主管部门应当履行下列主要职责：（一）负责对饮用水水源保护区河道采砂实施禁采管理；（二）加强水源保护和优化水资源管理，科学调度水资源，优先满足饮用水水源取水需求；（三）会同有关部门依法查处饮用水水源保护区河道、库区内违法构（建）筑物；（四）监督饮用水水源保护区内沿河、沿库乡镇和水库管理机构清除河道、库区的垃圾；（五）协调做好饮用水水源调控工作，实施取水许可制度；（六）指导农村饮用水水源保护和供水保障工程建设管护工作；（七）指导地下水开发利用和地下水资源管理保护，组织指导地下水超采区综合治理；（八）法律、法规规定的其他监督管理职责。
职责清单中适用项目的记录
-/
def check_723ccc214c44_7 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门应当履行下列主要职责：", .role, ["负责对饮用水水源保护区河道采砂实施禁采管理", "加强水源保护和优化水资源管理，科学调度水资源，优先满足饮用水水源取水需求", "会同有关部门依法查处饮用水水源保护区河道、库区内违法构（建）筑物", "监督饮用水水源保护区内沿河、沿库乡镇和水库管理机构清除河道、库区的垃圾", "协调做好饮用水水源调控工作，实施取水许可制度", "指导农村饮用水水源保护和供水保障工程建设管护工作", "指导地下水开发利用和地下水资源管理保护，组织指导地下水超采区综合治理", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_723ccc214c44_7 (e : Evidence) :
    confirmed check_723ccc214c44_7 e = true ↔ e.sameCase = true ∧ e.common check_723ccc214c44_7.head = .yes ∧
      (∃ s ∈ check_723ccc214c44_7.items, matched check_723ccc214c44_7 e s = true) ∧
      (requiresAll check_723ccc214c44_7.mode = true → ∀ s ∈ check_723ccc214c44_7.items, accounted check_723ccc214c44_7 e s = true) :=
  confirmed_iff check_723ccc214c44_7 e
set_option maxRecDepth 4096 in
example : tests check_723ccc214c44_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
