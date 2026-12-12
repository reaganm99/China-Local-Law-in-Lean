import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第十三条（节选）　市、县（市）、区人民政府应当加强中医药服务数智化建设，推动中医远程医疗、移动医疗、智慧医疗等新型医疗服务和线上线下一体化服务。
并列两项任务
-/
def check_672dc4b1f792_13 : Rule := ⟨"市、县（市）、区人民政府", "加强中医药服务数智化建设", "推动中医远程医疗、移动医疗、智慧医疗等新型医疗服务和线上线下一体化服务", []⟩
theorem rule_672dc4b1f792_13 (x : Record) :
    review check_672dc4b1f792_13 x = .missing ↔ gap check_672dc4b1f792_13 x :=
  missing_iff check_672dc4b1f792_13 x
example : tests check_672dc4b1f792_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当加强中医药文化体验场所建设，引导中医医疗机构设置中医药服务体验展示场所，支持开发创作具有地方特色的中医药文化科普创意产品和文艺作品，宣传中医药文化。
并列四项任务
-/
def check_672dc4b1f792_21 : Rule := ⟨"市、县（市）、区人民政府", "加强中医药文化体验场所建设", "引导中医医疗机构设置中医药服务体验展示场所", ["支持开发创作具有地方特色的中医药文化科普创意产品和文艺作品", "宣传中医药文化"]⟩
theorem rule_672dc4b1f792_21 (x : Record) :
    review check_672dc4b1f792_21 x = .missing ↔ gap check_672dc4b1f792_21 x :=
  missing_iff check_672dc4b1f792_21 x
example : tests check_672dc4b1f792_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第二十二条（节选）　市、县（市）、区人民政府及其教育体育、卫生健康等部门应当推进中医药文化进校园，普及中医药常识。
并列两项任务
-/
def check_672dc4b1f792_22 : Rule := ⟨"市、县（市）、区人民政府及其教育体育、卫生健康等部门", "推进中医药文化进校园", "普及中医药常识", []⟩
theorem rule_672dc4b1f792_22 (x : Record) :
    review check_672dc4b1f792_22 x = .missing ↔ gap check_672dc4b1f792_22 x :=
  missing_iff check_672dc4b1f792_22 x
example : tests check_672dc4b1f792_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第三十二条（节选）　市、县（市）、区人民政府应当建立健全中医药人才教育培训体系，支持医疗机构与省内外院校、中医医院、科研机构合作培养各类中医药人才，构建结构合理、梯次有序的高素质中医药人才队伍。
并列三项任务
-/
def check_672dc4b1f792_32 : Rule := ⟨"市、县（市）、区人民政府", "建立健全中医药人才教育培训体系", "支持医疗机构与省内外院校、中医医院、科研机构合作培养各类中医药人才", ["构建结构合理、梯次有序的高素质中医药人才队伍"]⟩
theorem rule_672dc4b1f792_32 (x : Record) :
    review check_672dc4b1f792_32 x = .missing ↔ gap check_672dc4b1f792_32 x :=
  missing_iff check_672dc4b1f792_32 x
example : tests check_672dc4b1f792_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第三十四条（节选）　市、县（市）、区人民政府卫生健康、市场监管等部门应当规范对中医养生保健机构的管理，依法查处滥用中医药名义、侵犯中医药知识产权等违法行为。
并列两项任务
-/
def check_672dc4b1f792_34 : Rule := ⟨"市、县（市）、区人民政府卫生健康、市场监管等部门", "规范对中医养生保健机构的管理", "依法查处滥用中医药名义、侵犯中医药知识产权等违法行为", []⟩
theorem rule_672dc4b1f792_34 (x : Record) :
    review check_672dc4b1f792_34 x = .missing ↔ gap check_672dc4b1f792_34 x :=
  missing_iff check_672dc4b1f792_34 x
example : tests check_672dc4b1f792_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强大气环境保护宣传教育，鼓励和支持大气污染防治科学技术研究，推广和应用先进的大气污染防治技术；
并列三项任务
-/
def check_d287388a737c_6 : Rule := ⟨"市、县（市、区）人民政府", "加强大气环境保护宣传教育", "鼓励和支持大气污染防治科学技术研究", ["推广和应用先进的大气污染防治技术"]⟩
theorem rule_d287388a737c_6 (x : Record) :
    review check_d287388a737c_6 x = .missing ↔ gap check_d287388a737c_6 x :=
  missing_iff check_d287388a737c_6 x
example : tests check_d287388a737c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当鼓励发展电动、燃气等新能源机动车，推广使用清洁燃料，加快充电桩、加气站等配套基础设施建设。
并列三项任务
-/
def check_d287388a737c_21 : Rule := ⟨"市、县（市、区）人民政府", "鼓励发展电动、燃气等新能源机动车", "推广使用清洁燃料", ["加快充电桩、加气站等配套基础设施建设"]⟩
theorem rule_d287388a737c_21 (x : Record) :
    review check_d287388a737c_21 x = .missing ↔ gap check_d287388a737c_21 x :=
  missing_iff check_d287388a737c_21 x
example : tests check_d287388a737c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十二条（节选）　市、县（市）、区人民政府应当整合利用闲置资源，改造建设居家社区养老服务设施，引导、支持社会力量将具备条件的闲置办公用房、学校、培训中心、宾馆、招待所、医院、厂房、商业设施等改造为居家社区养老服务设施。
并列三项任务
-/
def check_c46b76b7736f_12 : Rule := ⟨"市、县（市）、区人民政府", "整合利用闲置资源", "改造建设居家社区养老服务设施", ["引导、支持社会力量将具备条件的闲置办公用房、学校、培训中心、宾馆、招待所、医院、厂房、商业设施等改造为居家社区养老服务设施"]⟩
theorem rule_c46b76b7736f_12 (x : Record) :
    review check_c46b76b7736f_12 x = .missing ↔ gap check_c46b76b7736f_12 x :=
  missing_iff check_c46b76b7736f_12 x
example : tests check_c46b76b7736f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十七条（节选）　市、县（市）、区人民政府卫生健康、民政、医疗保障等部门应当建立健全医养结合工作机制，促进医疗卫生与居家社区养老服务融合发展。
并列两项任务
-/
def check_c46b76b7736f_27 : Rule := ⟨"市、县（市）、区人民政府卫生健康、民政、医疗保障等部门", "建立健全医养结合工作机制", "促进医疗卫生与居家社区养老服务融合发展", []⟩
theorem rule_c46b76b7736f_27 (x : Record) :
    review check_c46b76b7736f_27 x = .missing ↔ gap check_c46b76b7736f_27 x :=
  missing_iff check_c46b76b7736f_27 x
example : tests check_c46b76b7736f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当建立居家社区养老服务综合监管制度，加强备案、安全、资金、运营秩序、从业人员、应急处置、服务退出等监管，制定监管责任清单，统筹协调相关部门和乡镇人民政府、街道办事处，加强对居家社区养老服务机构的综合监督管理。
并列五项任务
-/
def check_c46b76b7736f_31 : Rule := ⟨"市、县（市）、区人民政府", "建立居家社区养老服务综合监管制度", "加强备案、安全、资金、运营秩序、从业人员、应急处置、服务退出等监管", ["制定监管责任清单", "统筹协调相关部门和乡镇人民政府、街道办事处", "加强对居家社区养老服务机构的综合监督管理"]⟩
theorem rule_c46b76b7736f_31 (x : Record) :
    review check_c46b76b7736f_31 x = .missing ↔ gap check_c46b76b7736f_31 x :=
  missing_iff check_c46b76b7736f_31 x
example : tests check_c46b76b7736f_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十六条（节选）　市、县（市、区）人民政府和精神文明建设工作机构应当加强农村思想道德、公共文化建设，指导村民委员会、居民委员会制定完善村规民约、文明公约，开展移风易俗活动。
并列三项任务
-/
def check_eb4b1286092b_26 : Rule := ⟨"市、县（市、区）人民政府和精神文明建设工作机构", "加强农村思想道德、公共文化建设", "指导村民委员会、居民委员会制定完善村规民约、文明公约", ["开展移风易俗活动"]⟩
theorem rule_eb4b1286092b_26 (x : Record) :
    review check_eb4b1286092b_26 x = .missing ↔ gap check_eb4b1286092b_26 x :=
  missing_iff check_eb4b1286092b_26 x
example : tests check_eb4b1286092b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第三十条（节选）　市、县（市、区）精神文明建设工作机构应当定期组织开展文明指数测评和年度文明行为社会调查，做好民意征集和测评工作。
并列两项任务
-/
def check_eb4b1286092b_30 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", "定期组织开展文明指数测评和年度文明行为社会调查", "做好民意征集和测评工作", []⟩
theorem rule_eb4b1286092b_30 (x : Record) :
    review check_eb4b1286092b_30 x = .missing ↔ gap check_eb4b1286092b_30 x :=
  missing_iff check_eb4b1286092b_30 x
example : tests check_eb4b1286092b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第二十二条（节选）　市、县（市）、区人民政府应当建设应急水源工程，制定生活用水应急预案，完善应急水源保护措施，保障城乡生活用水。
并列四项任务
-/
def check_15da487a9699_22 : Rule := ⟨"市、县（市）、区人民政府", "建设应急水源工程", "制定生活用水应急预案", ["完善应急水源保护措施", "保障城乡生活用水"]⟩
theorem rule_15da487a9699_22 (x : Record) :
    review check_15da487a9699_22 x = .missing ↔ gap check_15da487a9699_22 x :=
  missing_iff check_15da487a9699_22 x
example : tests check_15da487a9699_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第八条（节选）　市、淮阳区人民政府及有关部门应当加强宣传教育，普及淮阳龙湖保护知识，提高公众生态环境保护意识。
并列三项任务
-/
def check_9205a9b4e796_8 : Rule := ⟨"市、淮阳区人民政府及有关部门", "加强宣传教育", "普及淮阳龙湖保护知识", ["提高公众生态环境保护意识"]⟩
theorem rule_9205a9b4e796_8 (x : Record) :
    review check_9205a9b4e796_8 x = .missing ↔ gap check_9205a9b4e796_8 x :=
  missing_iff check_9205a9b4e796_8 x
example : tests check_9205a9b4e796_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十二条（节选）　城市绿化、林业行政主管部门应当加强淮阳龙湖保护区古树名木的保护和管理，建立档案，设立标志，划定保护范围。
并列四项任务
-/
def check_9205a9b4e796_22 : Rule := ⟨"城市绿化、林业行政主管部门", "加强淮阳龙湖保护区古树名木的保护和管理", "建立档案", ["设立标志", "划定保护范围"]⟩
theorem rule_9205a9b4e796_22 (x : Record) :
    review check_9205a9b4e796_22 x = .missing ↔ gap check_9205a9b4e796_22 x :=
  missing_iff check_9205a9b4e796_22 x
example : tests check_9205a9b4e796_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当制定港口和航道安全生产应急救援等预案，建立健全港口和航道安全生产应急救援管理工作机制，建立联动互通的应急救援指挥平台，加强应急救援基地和队伍建设。
并列四项任务
-/
def check_d8893af754f2_45 : Rule := ⟨"市、县（市、区）人民政府", "制定港口和航道安全生产应急救援等预案", "建立健全港口和航道安全生产应急救援管理工作机制", ["建立联动互通的应急救援指挥平台", "加强应急救援基地和队伍建设"]⟩
theorem rule_d8893af754f2_45 (x : Record) :
    review check_d8893af754f2_45 x = .missing ↔ gap check_d8893af754f2_45 x :=
  missing_iff check_d8893af754f2_45 x
example : tests check_d8893af754f2_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第二十六条（节选）　特种设备安全监督主管部门应当制定电梯事故应急预案，指导电梯使用单位、维护保养单位制定本单位电梯事故应急专项预案，督促其按照安全技术规范要求进行演练；
并列三项任务
-/
def check_088736a29cc9_26 : Rule := ⟨"特种设备安全监督主管部门", "制定电梯事故应急预案", "指导电梯使用单位、维护保养单位制定本单位电梯事故应急专项预案", ["督促其按照安全技术规范要求进行演练"]⟩
theorem rule_088736a29cc9_26 (x : Record) :
    review check_088736a29cc9_26 x = .missing ↔ gap check_088736a29cc9_26 x :=
  missing_iff check_088736a29cc9_26 x
example : tests check_088736a29cc9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第十九条（节选）　市、贾鲁河流域县、区人民政府应当统筹考虑水环境治理、水生态保护等工作，推进贾鲁河流域上下游、左右岸和有关地区的协同治理，促进贾鲁河流域水环境质量持续改善，维护贾鲁河流域生态安全。
并列四项任务
-/
def check_d6b620e80e3c_19 : Rule := ⟨"市、贾鲁河流域县、区人民政府", "统筹考虑水环境治理、水生态保护等工作", "推进贾鲁河流域上下游、左右岸和有关地区的协同治理", ["促进贾鲁河流域水环境质量持续改善", "维护贾鲁河流域生态安全"]⟩
theorem rule_d6b620e80e3c_19 (x : Record) :
    review check_d6b620e80e3c_19 x = .missing ↔ gap check_d6b620e80e3c_19 x :=
  missing_iff check_d6b620e80e3c_19 x
example : tests check_d6b620e80e3c_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十二条（节选）　市、贾鲁河流域县、区人民政府应当采取水域和岸线生态修复、河道综合治理、水土流失防治等措施，修复贾鲁河流域生态系统结构和功能，提高流域生态环境承载能力，维护流域生态系统健康。
并列四项任务
-/
def check_d6b620e80e3c_22 : Rule := ⟨"市、贾鲁河流域县、区人民政府", "采取水域和岸线生态修复、河道综合治理、水土流失防治等措施", "修复贾鲁河流域生态系统结构和功能", ["提高流域生态环境承载能力", "维护流域生态系统健康"]⟩
theorem rule_d6b620e80e3c_22 (x : Record) :
    review check_d6b620e80e3c_22 x = .missing ↔ gap check_d6b620e80e3c_22 x :=
  missing_iff check_d6b620e80e3c_22 x
example : tests check_d6b620e80e3c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十七条（节选）　市、贾鲁河流域县、区人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理，维护贾鲁河流域生态功能。
并列两项任务
-/
def check_d6b620e80e3c_27 : Rule := ⟨"市、贾鲁河流域县、区人民政府", "组织有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理", "维护贾鲁河流域生态功能", []⟩
theorem rule_d6b620e80e3c_27 (x : Record) :
    review check_d6b620e80e3c_27 x = .missing ↔ gap check_d6b620e80e3c_27 x :=
  missing_iff check_d6b620e80e3c_27 x
example : tests check_d6b620e80e3c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十五条（节选）　市、贾鲁河流域县、区人民政府及其有关部门应当编制突发生态环境事件应急预案并按照规定备案，做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
并列两项任务
-/
def check_d6b620e80e3c_35 : Rule := ⟨"市、贾鲁河流域县、区人民政府及其有关部门", "编制突发生态环境事件应急预案并按照规定备案", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作", []⟩
theorem rule_d6b620e80e3c_35 (x : Record) :
    review check_d6b620e80e3c_35 x = .missing ↔ gap check_d6b620e80e3c_35 x :=
  missing_iff check_d6b620e80e3c_35 x
example : tests check_d6b620e80e3c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十六条（节选）　市、县（市）、区人民政府及其有关部门应当加强节水灌溉工程设施建设，推广喷灌、微灌、管道输水灌溉、渠道防渗输水灌溉、集雨补灌等节水灌溉技术，加强灌区骨干工程和高标准农田田间渠系的有效衔接。
并列三项任务
-/
def check_04415d1bb956_16 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "加强节水灌溉工程设施建设", "推广喷灌、微灌、管道输水灌溉、渠道防渗输水灌溉、集雨补灌等节水灌溉技术", ["加强灌区骨干工程和高标准农田田间渠系的有效衔接"]⟩
theorem rule_04415d1bb956_16 (x : Record) :
    review check_04415d1bb956_16 x = .missing ↔ gap check_04415d1bb956_16 x :=
  missing_iff check_04415d1bb956_16 x
example : tests check_04415d1bb956_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十七条（节选）　市、县人民政府应当加大对农高区建设的资金投入，设立专项资金，落实国家和省支持农业发展的投资倾斜和财税优惠政策，发挥财政资金的引导作用，扶持农高区发展。
并列五项任务
-/
def check_35dabc10bc83_37 : Rule := ⟨"市、县人民政府", "加大对农高区建设的资金投入", "设立专项资金", ["落实国家和省支持农业发展的投资倾斜和财税优惠政策", "发挥财政资金的引导作用", "扶持农高区发展"]⟩
theorem rule_35dabc10bc83_37 (x : Record) :
    review check_35dabc10bc83_37 x = .missing ↔ gap check_35dabc10bc83_37 x :=
  missing_iff check_35dabc10bc83_37 x
example : tests check_35dabc10bc83_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
