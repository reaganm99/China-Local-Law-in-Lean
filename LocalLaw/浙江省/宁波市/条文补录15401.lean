import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第七条（节选）　开发区管委会依法行使下列职权：（一）编制开发区的总体规划和经济、社会发展计划，按审批程序批准后组织实施；（二）制定开发区的行政管理规定，并组织实施；（三）按规定权限对开发区内的投资项目进行审批或者核准、备案；（四）负责开发区的财政、税收、城市管理、人力资源和社会保障、公安、交通、安全生产、口岸、港口、海洋、社会事务等方面的管理工作；（五）管理开发区内的土地和房地产业；（六）保障开发区内的企业依法自主经营；（七）管理开发区的进出口贸易、对外经济技术合作和其他涉外经济活动；（八）处理开发区的涉外事务；（九）统一规划、管理开发区的各项基础设施和公共设施；（十）负责开发区的环境保护和文物保护工作；（十一）兴办和管理开发区的文化、教育、科技、卫生、体育等公益事业；（十二）协调和监督有关部门设在开发区内的分支机构和派出机构的工作；（十三）市人民政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_aaf19dfc6b17_7 : Rule :=
  ⟨"开发区管委会依法行使下列职权：", .candidate, ["编制开发区的总体规划和经济、社会发展计划，按审批程序批准后组织实施", "制定开发区的行政管理规定，并组织实施", "按规定权限对开发区内的投资项目进行审批或者核准、备案", "负责开发区的财政、税收、城市管理、人力资源和社会保障、公安、交通、安全生产、口岸、港口、海洋、社会事务等方面的管理工作", "管理开发区内的土地和房地产业", "保障开发区内的企业依法自主经营", "管理开发区的进出口贸易、对外经济技术合作和其他涉外经济活动", "处理开发区的涉外事务", "统一规划、管理开发区的各项基础设施和公共设施", "负责开发区的环境保护和文物保护工作", "兴办和管理开发区的文化、教育、科技、卫生、体育等公益事业", "协调和监督有关部门设在开发区内的分支机构和派出机构的工作", "市人民政府授予的其他职权"]⟩
theorem rule_aaf19dfc6b17_7 (e : Evidence) :
    confirmed check_aaf19dfc6b17_7 e = true ↔ e.sameCase = true ∧ e.common check_aaf19dfc6b17_7.head = .yes ∧
      (∃ s ∈ check_aaf19dfc6b17_7.items, matched check_aaf19dfc6b17_7 e s = true) ∧
      (requiresAll check_aaf19dfc6b17_7.mode = true → ∀ s ∈ check_aaf19dfc6b17_7.items, accounted check_aaf19dfc6b17_7 e s = true) :=
  confirmed_iff check_aaf19dfc6b17_7 e
set_option maxRecDepth 4096 in
example : tests check_aaf19dfc6b17_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十六条（节选）　管理专利工作的部门处理专利侵权纠纷、查处假冒他人专利行为和冒充专利行为，可以行使下列职权:（一）询问当事人和证人，调查、勘验有关情况；（二）查阅、复制与案件有关的合同、图纸、发票、帐册等资料；（三）检查与案件有关的物品，对有证据证明是假冒专利的产品，可以查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_459260f1d5f9_26 : Rule :=
  ⟨"管理专利工作的部门处理专利侵权纠纷、查处假冒他人专利行为和冒充专利行为，可以行使下列职权:", .candidate, ["询问当事人和证人，调查、勘验有关情况", "查阅、复制与案件有关的合同、图纸、发票、帐册等资料", "检查与案件有关的物品，对有证据证明是假冒专利的产品，可以查封或者扣押"]⟩
theorem rule_459260f1d5f9_26 (e : Evidence) :
    confirmed check_459260f1d5f9_26 e = true ↔ e.sameCase = true ∧ e.common check_459260f1d5f9_26.head = .yes ∧
      (∃ s ∈ check_459260f1d5f9_26.items, matched check_459260f1d5f9_26 e s = true) ∧
      (requiresAll check_459260f1d5f9_26.mode = true → ∀ s ∈ check_459260f1d5f9_26.items, accounted check_459260f1d5f9_26 e s = true) :=
  confirmed_iff check_459260f1d5f9_26 e
set_option maxRecDepth 4096 in
example : tests check_459260f1d5f9_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十条（节选）　下列建设工程在编制项目设计方案时，应当按照规划技术规范配置公共汽车首末站、途经站、枢纽站等公共汽车场站设施或者预留用地:（一）新建、改建、扩建铁路客运站、公路客运站、客运码头、轨道交通车站、机场；（二）大型工业园区、科技园区、商务商贸区，AAAA级以上旅游景区（点），综合性公共文化休闲场所、体育场馆，学校、医院；（三）设计居住人口五千人以上的居住区；（四）新建、改建、扩建城市道路以及需要设置公共汽车场站设施的公路。
连续编号分项核对·列举事项的分项归属
-/
def check_0c395085d9ab_10 : Rule :=
  ⟨"下列建设工程在编制项目设计方案时，应当按照规划技术规范配置公共汽车首末站、途经站、枢纽站等公共汽车场站设施或者预留用地:", .candidate, ["新建、改建、扩建铁路客运站、公路客运站、客运码头、轨道交通车站、机场", "大型工业园区、科技园区、商务商贸区，AAAA级以上旅游景区（点），综合性公共文化休闲场所、体育场馆，学校、医院", "设计居住人口五千人以上的居住区", "新建、改建、扩建城市道路以及需要设置公共汽车场站设施的公路"]⟩
theorem rule_0c395085d9ab_10 (e : Evidence) :
    confirmed check_0c395085d9ab_10 e = true ↔ e.sameCase = true ∧ e.common check_0c395085d9ab_10.head = .yes ∧
      (∃ s ∈ check_0c395085d9ab_10.items, matched check_0c395085d9ab_10 e s = true) ∧
      (requiresAll check_0c395085d9ab_10.mode = true → ∀ s ∈ check_0c395085d9ab_10.items, accounted check_0c395085d9ab_10 e s = true) :=
  confirmed_iff check_0c395085d9ab_10 e
set_option maxRecDepth 4096 in
example : tests check_0c395085d9ab_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十七条（节选）　经营者在线路经营合同期限内有下列情形之一的，市或县（市）公共汽车客运管理机构应当解除线路经营合同，撤销其线路经营权，并可以实施临时接管:（一）未按要求履行合同，经营服务质量不符合标准，并未按公共汽车客运管理机构要求进行整改的；（二）擅自变更、处分线路经营权的；（三）擅自停业、歇业，影响社会公共利益的；（四）发生重大安全生产责任事故或有其他重大违法行为的；（五）经营服务质量评估不合格的；（六）丧失本条例第十五条规定的条件的。
连续编号分项核对·择一事由的触发
-/
def check_0c395085d9ab_17 : Rule :=
  ⟨"经营者在线路经营合同期限内有下列情形之一的，市或县（市）公共汽车客运管理机构应当解除线路经营合同，撤销其线路经营权，并可以实施临时接管:", .reason, ["未按要求履行合同，经营服务质量不符合标准，并未按公共汽车客运管理机构要求进行整改的", "擅自变更、处分线路经营权的", "擅自停业、歇业，影响社会公共利益的", "发生重大安全生产责任事故或有其他重大违法行为的", "经营服务质量评估不合格的", "丧失本条例第十五条规定的条件的"]⟩
theorem rule_0c395085d9ab_17 (e : Evidence) :
    confirmed check_0c395085d9ab_17 e = true ↔ e.sameCase = true ∧ e.common check_0c395085d9ab_17.head = .yes ∧
      (∃ s ∈ check_0c395085d9ab_17.items, matched check_0c395085d9ab_17 e s = true) ∧
      (requiresAll check_0c395085d9ab_17.mode = true → ∀ s ∈ check_0c395085d9ab_17.items, accounted check_0c395085d9ab_17 e s = true) :=
  confirmed_iff check_0c395085d9ab_17 e
set_option maxRecDepth 4096 in
example : tests check_0c395085d9ab_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第十六条（节选）　辅警在履行职责过程中，有下列情形之一的，应当回避：（一）案（事）件的当事人或者当事人的近亲属的；（二）本人或者其近亲属与案（事）件有利害关系的；（三）与案（事）件当事人有其他关系，可能影响公正履职的。
连续编号分项核对·择一事由的触发
-/
def check_8a100655474b_16 : Rule :=
  ⟨"辅警在履行职责过程中，有下列情形之一的，应当回避：", .reason, ["案（事）件的当事人或者当事人的近亲属的", "本人或者其近亲属与案（事）件有利害关系的", "与案（事）件当事人有其他关系，可能影响公正履职的"]⟩
theorem rule_8a100655474b_16 (e : Evidence) :
    confirmed check_8a100655474b_16 e = true ↔ e.sameCase = true ∧ e.common check_8a100655474b_16.head = .yes ∧
      (∃ s ∈ check_8a100655474b_16.items, matched check_8a100655474b_16 e s = true) ∧
      (requiresAll check_8a100655474b_16.mode = true → ∀ s ∈ check_8a100655474b_16.items, accounted check_8a100655474b_16 e s = true) :=
  confirmed_iff check_8a100655474b_16 e
set_option maxRecDepth 4096 in
example : tests check_8a100655474b_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十一条（节选）　出租人应当遵守法律、法规规定的租赁管理要求，包括：（一）向承租人出示身份证明材料、房屋权属证明材料；（二）签订租赁合同时，核对承租人身份证明等材料；（三）告知承租人房屋使用安全事项，对出租房的房屋使用安全工作定期开展检查，及时消除或者督促承租人消除安全隐患；（四）按照规定向住房和城乡建设部门办理房屋租赁登记备案；（五）其他相关管理要求。
连续编号分项核对·列举事项的分项归属
-/
def check_51ede8742c23_21 : Rule :=
  ⟨"出租人应当遵守法律、法规规定的租赁管理要求，包括：", .candidate, ["向承租人出示身份证明材料、房屋权属证明材料", "签订租赁合同时，核对承租人身份证明等材料", "告知承租人房屋使用安全事项，对出租房的房屋使用安全工作定期开展检查，及时消除或者督促承租人消除安全隐患", "按照规定向住房和城乡建设部门办理房屋租赁登记备案", "其他相关管理要求"]⟩
theorem rule_51ede8742c23_21 (e : Evidence) :
    confirmed check_51ede8742c23_21 e = true ↔ e.sameCase = true ∧ e.common check_51ede8742c23_21.head = .yes ∧
      (∃ s ∈ check_51ede8742c23_21.items, matched check_51ede8742c23_21 e s = true) ∧
      (requiresAll check_51ede8742c23_21.mode = true → ∀ s ∈ check_51ede8742c23_21.items, accounted check_51ede8742c23_21 e s = true) :=
  confirmed_iff check_51ede8742c23_21 e
set_option maxRecDepth 4096 in
example : tests check_51ede8742c23_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第二十四条（节选）　医疗纠纷发生后，医疗机构和患方可以通过下列途径解决纠纷：（一）双方自愿协商；（二）向医疗纠纷人民调解委员会申请调解；（三）向卫生健康主管部门申请行政调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_50d1ce11ad48_24 : Rule :=
  ⟨"医疗纠纷发生后，医疗机构和患方可以通过下列途径解决纠纷：", .candidate, ["双方自愿协商", "向医疗纠纷人民调解委员会申请调解", "向卫生健康主管部门申请行政调解", "向人民法院提起诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_50d1ce11ad48_24 (e : Evidence) :
    confirmed check_50d1ce11ad48_24 e = true ↔ e.sameCase = true ∧ e.common check_50d1ce11ad48_24.head = .yes ∧
      (∃ s ∈ check_50d1ce11ad48_24.items, matched check_50d1ce11ad48_24 e s = true) ∧
      (requiresAll check_50d1ce11ad48_24.mode = true → ∀ s ∈ check_50d1ce11ad48_24.items, accounted check_50d1ce11ad48_24 e s = true) :=
  confirmed_iff check_50d1ce11ad48_24 e
set_option maxRecDepth 4096 in
example : tests check_50d1ce11ad48_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十一条（节选）　实施设施类更新的，应当完善市政基础、公共安全、公共服务等设施的供给体系，并遵循下列要求：（一）完善道路、停车场、市容环卫、供水、排水、供电、供气、通信等设施，统筹道路施工、地下管线、地下管廊建设，实现同步规划、同步设计、同步实施；（二）完善城市防洪、防涝、防灾等设施，改造现有雨水管网和排涝设施，动态消除城市内涝积水点，提升城市安全水平和防范重大风险能力；（三）利用存量资源完善养老、托育、医疗、教育、文化、体育等公共服务设施，提升公共服务能力；（四）推进轨道交通、公共汽车客运等交通场站、接驳设施建设与周边区域一体化更新、综合利用，完善连续、通畅、安全、便捷的步行和非机动车道网络等慢行交通系统；（五）加强公共充电桩、物流快递设施等新型集约化基础设施建设，合理布局新能源汽车、电动自行车公共充电设施。
连续编号分项核对·逐项要求的履行记录
-/
def check_f29068d5e79f_21 : Rule :=
  ⟨"实施设施类更新的，应当完善市政基础、公共安全、公共服务等设施的供给体系，并遵循下列要求：", .duty, ["完善道路、停车场、市容环卫、供水、排水、供电、供气、通信等设施，统筹道路施工、地下管线、地下管廊建设，实现同步规划、同步设计、同步实施", "完善城市防洪、防涝、防灾等设施，改造现有雨水管网和排涝设施，动态消除城市内涝积水点，提升城市安全水平和防范重大风险能力", "利用存量资源完善养老、托育、医疗、教育、文化、体育等公共服务设施，提升公共服务能力", "推进轨道交通、公共汽车客运等交通场站、接驳设施建设与周边区域一体化更新、综合利用，完善连续、通畅、安全、便捷的步行和非机动车道网络等慢行交通系统", "加强公共充电桩、物流快递设施等新型集约化基础设施建设，合理布局新能源汽车、电动自行车公共充电设施"]⟩
theorem rule_f29068d5e79f_21 (e : Evidence) :
    confirmed check_f29068d5e79f_21 e = true ↔ e.sameCase = true ∧ e.common check_f29068d5e79f_21.head = .yes ∧
      (∃ s ∈ check_f29068d5e79f_21.items, matched check_f29068d5e79f_21 e s = true) ∧
      (requiresAll check_f29068d5e79f_21.mode = true → ∀ s ∈ check_f29068d5e79f_21.items, accounted check_f29068d5e79f_21 e s = true) :=
  confirmed_iff check_f29068d5e79f_21 e
set_option maxRecDepth 4096 in
example : tests check_f29068d5e79f_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）城市绿地，是指城市、镇规划区内的公园绿地、生产绿地、防护绿地、附属绿地和其他绿地；（二）公园绿地，是指向公众开放，以游憩为主要功能兼具生态、美化、防灾等作用的绿地。
连续编号分项核对·列举事项的分项归属
-/
def check_ff74d3ef57ae_49 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["城市绿地，是指城市、镇规划区内的公园绿地、生产绿地、防护绿地、附属绿地和其他绿地", "公园绿地，是指向公众开放，以游憩为主要功能兼具生态、美化、防灾等作用的绿地"]⟩
theorem rule_ff74d3ef57ae_49 (e : Evidence) :
    confirmed check_ff74d3ef57ae_49 e = true ↔ e.sameCase = true ∧ e.common check_ff74d3ef57ae_49.head = .yes ∧
      (∃ s ∈ check_ff74d3ef57ae_49.items, matched check_ff74d3ef57ae_49 e s = true) ∧
      (requiresAll check_ff74d3ef57ae_49.mode = true → ∀ s ∈ check_ff74d3ef57ae_49.items, accounted check_ff74d3ef57ae_49 e s = true) :=
  confirmed_iff check_ff74d3ef57ae_49 e
set_option maxRecDepth 4096 in
example : tests check_ff74d3ef57ae_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十条（节选）　市和区（县、市）人民政府应当将下列基层公共卫生服务建设和发展相关内容纳入医疗卫生服务体系规划：（一）基层公共卫生服务体系建设；（二）基层公共卫生事业发展主要指标；（三）基层医疗卫生机构、专业公共卫生机构设置标准、建设标准、规划布局和实施保障要求；（四）基层公共卫生应急能力建设；（五）其他基层公共卫生服务内容。
连续编号分项核对·列举事项的分项归属
-/
def check_13ec7d6d111d_10 : Rule :=
  ⟨"市和区（县、市）人民政府应当将下列基层公共卫生服务建设和发展相关内容纳入医疗卫生服务体系规划：", .candidate, ["基层公共卫生服务体系建设", "基层公共卫生事业发展主要指标", "基层医疗卫生机构、专业公共卫生机构设置标准、建设标准、规划布局和实施保障要求", "基层公共卫生应急能力建设", "其他基层公共卫生服务内容"]⟩
theorem rule_13ec7d6d111d_10 (e : Evidence) :
    confirmed check_13ec7d6d111d_10 e = true ↔ e.sameCase = true ∧ e.common check_13ec7d6d111d_10.head = .yes ∧
      (∃ s ∈ check_13ec7d6d111d_10.items, matched check_13ec7d6d111d_10 e s = true) ∧
      (requiresAll check_13ec7d6d111d_10.mode = true → ∀ s ∈ check_13ec7d6d111d_10.items, accounted check_13ec7d6d111d_10 e s = true) :=
  confirmed_iff check_13ec7d6d111d_10 e
set_option maxRecDepth 4096 in
example : tests check_13ec7d6d111d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第三条（节选）　居家养老服务主要包括下列内容：（一）日间托养、助餐、助浴、助洁、助行、代缴代购等生活照料服务；（二）家庭护理、健康体检、保健指导、医疗康复、紧急援助、临终关怀等健康护理服务；（三）关怀访视、心理咨询、法律咨询、情绪疏导等精神慰藉服务；（四）文化娱乐、体育健身、知识讲座等有益于老年人身心健康的服务。
连续编号分项核对·列举事项的分项归属
-/
def check_ee6df81f37b6_3 : Rule :=
  ⟨"居家养老服务主要包括下列内容：", .candidate, ["日间托养、助餐、助浴、助洁、助行、代缴代购等生活照料服务", "家庭护理、健康体检、保健指导、医疗康复、紧急援助、临终关怀等健康护理服务", "关怀访视、心理咨询、法律咨询、情绪疏导等精神慰藉服务", "文化娱乐、体育健身、知识讲座等有益于老年人身心健康的服务"]⟩
theorem rule_ee6df81f37b6_3 (e : Evidence) :
    confirmed check_ee6df81f37b6_3 e = true ↔ e.sameCase = true ∧ e.common check_ee6df81f37b6_3.head = .yes ∧
      (∃ s ∈ check_ee6df81f37b6_3.items, matched check_ee6df81f37b6_3 e s = true) ∧
      (requiresAll check_ee6df81f37b6_3.mode = true → ∀ s ∈ check_ee6df81f37b6_3.items, accounted check_ee6df81f37b6_3 e s = true) :=
  confirmed_iff check_ee6df81f37b6_3 e
set_option maxRecDepth 4096 in
example : tests check_ee6df81f37b6_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十条（节选）　征收土地预公告发布后，拟征收土地范围内有下列情形的，不作为增加补偿的依据：（一）办理土地使用权、房屋所有权的转移与抵押登记；（二）以拟征收土地范围内的房屋为注册地址办理营业注册登记、变更手续；（三）从事新建、改建、扩建建筑物、构筑物等设施以及实施房屋装饰装修工程等抢建活动；（四）擅自改变土地、房屋用途。
连续编号分项核对·列举事项的分项归属
-/
def check_1c9aab94460e_10 : Rule :=
  ⟨"征收土地预公告发布后，拟征收土地范围内有下列情形的，不作为增加补偿的依据：", .candidate, ["办理土地使用权、房屋所有权的转移与抵押登记", "以拟征收土地范围内的房屋为注册地址办理营业注册登记、变更手续", "从事新建、改建、扩建建筑物、构筑物等设施以及实施房屋装饰装修工程等抢建活动", "擅自改变土地、房屋用途"]⟩
theorem rule_1c9aab94460e_10 (e : Evidence) :
    confirmed check_1c9aab94460e_10 e = true ↔ e.sameCase = true ∧ e.common check_1c9aab94460e_10.head = .yes ∧
      (∃ s ∈ check_1c9aab94460e_10.items, matched check_1c9aab94460e_10 e s = true) ∧
      (requiresAll check_1c9aab94460e_10.mode = true → ∀ s ∈ check_1c9aab94460e_10.items, accounted check_1c9aab94460e_10 e s = true) :=
  confirmed_iff check_1c9aab94460e_10 e
set_option maxRecDepth 4096 in
example : tests check_1c9aab94460e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十三条（节选）　被补偿人选择提供安置房方式的，其补偿安置适用下列规定：（一）被征地住宅用房和安置房按照重置价结合成新计算差价；（二）安置房建筑面积与可安置面积相等部分，按照安置房价格扣除重置价结合成新，与被征地住宅用房市场平均价格扣除相同等级安置房重置价计算差价；低于可安置面积的部分，按照被征地住宅用房市场平均价格扣除相同等级安置房重置价计算；超过可安置面积的部分，按照安置房价格扣除重置价结合成新计算。
连续编号分项核对·列举事项的分项归属
-/
def check_1c9aab94460e_33 : Rule :=
  ⟨"被补偿人选择提供安置房方式的，其补偿安置适用下列规定：", .candidate, ["被征地住宅用房和安置房按照重置价结合成新计算差价", "安置房建筑面积与可安置面积相等部分，按照安置房价格扣除重置价结合成新，与被征地住宅用房市场平均价格扣除相同等级安置房重置价计算差价；低于可安置面积的部分，按照被征地住宅用房市场平均价格扣除相同等级安置房重置价计算；超过可安置面积的部分，按照安置房价格扣除重置价结合成新计算"]⟩
theorem rule_1c9aab94460e_33 (e : Evidence) :
    confirmed check_1c9aab94460e_33 e = true ↔ e.sameCase = true ∧ e.common check_1c9aab94460e_33.head = .yes ∧
      (∃ s ∈ check_1c9aab94460e_33.items, matched check_1c9aab94460e_33 e s = true) ∧
      (requiresAll check_1c9aab94460e_33.mode = true → ∀ s ∈ check_1c9aab94460e_33.items, accounted check_1c9aab94460e_33 e s = true) :=
  confirmed_iff check_1c9aab94460e_33 e
set_option maxRecDepth 4096 in
example : tests check_1c9aab94460e_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第三条（节选）　本条例所称文物保护点，是指具有历史、艺术、科学价值，尚未核定公布为文物保护单位的下列不可移动文物：（一）古文化遗址、古墓葬、古建筑、古石刻；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、代表性建筑；（三）老字号、手工作坊、工业遗产等反映宁波社会生产发展史的代表性建筑；（四）反映宁波社会主义建设重大成就的代表性建筑；（五）经调查勘探确认的地下、水下文物埋藏区。
连续编号分项核对·列举事项的分项归属
-/
def check_d78dbc6c625a_3 : Rule :=
  ⟨"本条例所称文物保护点，是指具有历史、艺术、科学价值，尚未核定公布为文物保护单位的下列不可移动文物：", .candidate, ["古文化遗址、古墓葬、古建筑、古石刻", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、代表性建筑", "老字号、手工作坊、工业遗产等反映宁波社会生产发展史的代表性建筑", "反映宁波社会主义建设重大成就的代表性建筑", "经调查勘探确认的地下、水下文物埋藏区"]⟩
theorem rule_d78dbc6c625a_3 (e : Evidence) :
    confirmed check_d78dbc6c625a_3 e = true ↔ e.sameCase = true ∧ e.common check_d78dbc6c625a_3.head = .yes ∧
      (∃ s ∈ check_d78dbc6c625a_3.items, matched check_d78dbc6c625a_3 e s = true) ∧
      (requiresAll check_d78dbc6c625a_3.mode = true → ∀ s ∈ check_d78dbc6c625a_3.items, accounted check_d78dbc6c625a_3 e s = true) :=
  confirmed_iff check_d78dbc6c625a_3 e
set_option maxRecDepth 4096 in
example : tests check_d78dbc6c625a_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第十一条（节选）　文物保护点保护管理责任人按照下列规定确定：（一）文物保护点为国有的，管理单位和使用人为责任人；无管理单位和使用人的，由所在地县（市）、区人民政府确定责任人；（二）文物保护点为非国有的，所有人为责任人；所有人无法履行保护管理责任的，使用人为责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_d78dbc6c625a_11 : Rule :=
  ⟨"文物保护点保护管理责任人按照下列规定确定：", .candidate, ["文物保护点为国有的，管理单位和使用人为责任人；无管理单位和使用人的，由所在地县（市）、区人民政府确定责任人", "文物保护点为非国有的，所有人为责任人；所有人无法履行保护管理责任的，使用人为责任人"]⟩
theorem rule_d78dbc6c625a_11 (e : Evidence) :
    confirmed check_d78dbc6c625a_11 e = true ↔ e.sameCase = true ∧ e.common check_d78dbc6c625a_11.head = .yes ∧
      (∃ s ∈ check_d78dbc6c625a_11.items, matched check_d78dbc6c625a_11 e s = true) ∧
      (requiresAll check_d78dbc6c625a_11.mode = true → ∀ s ∈ check_d78dbc6c625a_11.items, accounted check_d78dbc6c625a_11 e s = true) :=
  confirmed_iff check_d78dbc6c625a_11 e
set_option maxRecDepth 4096 in
example : tests check_d78dbc6c625a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十一条（节选）　生活垃圾应当按照下列规定分类处置：（一）厨余垃圾由专业处置企业，采取生化处理、堆肥等方式处置；（二）可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处置；（三）有害垃圾采取无害化方式处置，其中属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置；（四）其他垃圾由生活垃圾处置企业，采取焚烧发电、供热等资源化利用的方式处置，或者由卫生填埋场所进行填埋处置。
连续编号分项核对·列举事项的分项归属
-/
def check_1532cc55f251_31 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处置：", .candidate, ["厨余垃圾由专业处置企业，采取生化处理、堆肥等方式处置", "可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处置", "有害垃圾采取无害化方式处置，其中属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置", "其他垃圾由生活垃圾处置企业，采取焚烧发电、供热等资源化利用的方式处置，或者由卫生填埋场所进行填埋处置"]⟩
theorem rule_1532cc55f251_31 (e : Evidence) :
    confirmed check_1532cc55f251_31 e = true ↔ e.sameCase = true ∧ e.common check_1532cc55f251_31.head = .yes ∧
      (∃ s ∈ check_1532cc55f251_31.items, matched check_1532cc55f251_31 e s = true) ∧
      (requiresAll check_1532cc55f251_31.mode = true → ∀ s ∈ check_1532cc55f251_31.items, accounted check_1532cc55f251_31 e s = true) :=
  confirmed_iff check_1532cc55f251_31 e
set_option maxRecDepth 4096 in
example : tests check_1532cc55f251_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十七条（节选）　精神障碍者的监护人应当履行下列看护职责：（一）妥善保护精神障碍者，避免其因病伤害自身、危害他人或者社会；（二）根据医嘱，确保精神障碍者接受门诊或者住院治疗，代为、协助办理住院或者出院手续；（三）协助精神障碍者进行康复治疗或者职业技能培训，增强其参与社会生活的能力。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_37398e1d1bef_37 : Rule :=
  ⟨"精神障碍者的监护人应当履行下列看护职责：", .role, ["妥善保护精神障碍者，避免其因病伤害自身、危害他人或者社会", "根据医嘱，确保精神障碍者接受门诊或者住院治疗，代为、协助办理住院或者出院手续", "协助精神障碍者进行康复治疗或者职业技能培训，增强其参与社会生活的能力"]⟩
theorem rule_37398e1d1bef_37 (e : Evidence) :
    confirmed check_37398e1d1bef_37 e = true ↔ e.sameCase = true ∧ e.common check_37398e1d1bef_37.head = .yes ∧
      (∃ s ∈ check_37398e1d1bef_37.items, matched check_37398e1d1bef_37 e s = true) ∧
      (requiresAll check_37398e1d1bef_37.mode = true → ∀ s ∈ check_37398e1d1bef_37.items, accounted check_37398e1d1bef_37 e s = true) :=
  confirmed_iff check_37398e1d1bef_37 e
set_option maxRecDepth 4096 in
example : tests check_37398e1d1bef_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第五条（节选）　新区管委会主要履行下列职责：（一）贯彻实施有关法律、法规、规章和政策；（二）组织编制新区城市总体规划、详细规划和专项规划，经宁波市人民政府批准后组织实施。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_434b2668630b_5 : Rule :=
  ⟨"新区管委会主要履行下列职责：", .role, ["贯彻实施有关法律、法规、规章和政策", "组织编制新区城市总体规划、详细规划和专项规划，经宁波市人民政府批准后组织实施"]⟩
theorem rule_434b2668630b_5 (e : Evidence) :
    confirmed check_434b2668630b_5 e = true ↔ e.sameCase = true ∧ e.common check_434b2668630b_5.head = .yes ∧
      (∃ s ∈ check_434b2668630b_5.items, matched check_434b2668630b_5 e s = true) ∧
      (requiresAll check_434b2668630b_5.mode = true → ∀ s ∈ check_434b2668630b_5.items, accounted check_434b2668630b_5 e s = true) :=
  confirmed_iff check_434b2668630b_5 e
set_option maxRecDepth 4096 in
example : tests check_434b2668630b_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
