import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十四条（节选）　物业服务企业在前期物业管理期间履行以下职责：（一）参与工程的检查，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议；（二）就共用设施设备的安装位置、管线走向等事宜向建设单位提出建议，并参与共用设施设备的安装、调试等工作；（三）建立物业共用部位、共用设施设备等工程信息资料和日常管理档案；（四）根据临时管理规约、前期物业服务合同的约定向业主提供物业服务；（五）配合街道办事处（乡镇人民政府）、县（区）物业管理行政主管部门做好业主大会的成立工作。
清单职责适用
-/
def check_9df7081475d8_34 : Rule := ⟨.responsibility, "物业服务企业在前期物业管理期间履行以下职责：", ["参与工程的检查，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议", "就共用设施设备的安装位置、管线走向等事宜向建设单位提出建议，并参与共用设施设备的安装、调试等工作", "建立物业共用部位、共用设施设备等工程信息资料和日常管理档案", "根据临时管理规约、前期物业服务合同的约定向业主提供物业服务", "配合街道办事处（乡镇人民政府）、县（区）物业管理行政主管部门做好业主大会的成立工作"]⟩
theorem rule_9df7081475d8_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_9df7081475d8_34.items[k]? = some s) (a : eligible e s) :
    review check_9df7081475d8_34 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9df7081475d8_34 e k s h a
example : tests check_9df7081475d8_34 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第二十条（节选）　农贸市场开办者应当履行下列市场经营秩序管理责任：（一）按照农贸市场的建设规范、食用农产品类别合理划分经营区域，实行分区销售；（二）建立并及时更新场内经营者档案，档案信息保存期限不少于经营者停止经营后一年；（三）在显著位置公布投诉举报电话、食用农产品抽样检验结果、诚信经营状况等信息，设置供消费者无偿使用的公平秤；（四）督促场内经营者守法经营，维护市场经营秩序，及时制止哄抬价格、欺行霸市等行为，并报告相关部门；（五）建立消费纠纷解决机制，配合消费者权益保护委员会以及相关部门对消费投诉进行调查处理；（六）法律、法规规定的其他市场经营秩序管理责任。
清单义务适用
-/
def check_713f456be461_20 : Rule := ⟨.duty, "农贸市场开办者应当履行下列市场经营秩序管理责任：", ["按照农贸市场的建设规范、食用农产品类别合理划分经营区域，实行分区销售", "建立并及时更新场内经营者档案，档案信息保存期限不少于经营者停止经营后一年", "在显著位置公布投诉举报电话、食用农产品抽样检验结果、诚信经营状况等信息，设置供消费者无偿使用的公平秤", "督促场内经营者守法经营，维护市场经营秩序，及时制止哄抬价格、欺行霸市等行为，并报告相关部门", "建立消费纠纷解决机制，配合消费者权益保护委员会以及相关部门对消费投诉进行调查处理", "法律、法规规定的其他市场经营秩序管理责任"]⟩
theorem rule_713f456be461_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_713f456be461_20.items[k]? = some s) (a : eligible e s) :
    review check_713f456be461_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_713f456be461_20 e k s h a
example : tests check_713f456be461_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十六条（节选）　生产经营单位分管安全生产工作的负责人应当履行下列安全生产职责：（一）指导制定本单位安全生产制度并指导组织实施；（二）每季度至少组织一次安全生产全面检查，及时研究解决安全生产存在问题，并向主要负责人报告安全生产工作情况；（三）组织落实事故防范、重大危险源监控、安全风险分级管控和事故隐患排查治理双重预防机制，及时消除生产安全事故隐患；（四）发生生产安全事故后，及时赶赴现场，组织抢救，防止事故扩大，防止发生次生衍生事故，保护现场，做好善后工作；（五）法律、法规规定的其他安全生产职责。
清单义务适用
-/
def check_e7605cb52c4c_16 : Rule := ⟨.duty, "生产经营单位分管安全生产工作的负责人应当履行下列安全生产职责：", ["指导制定本单位安全生产制度并指导组织实施", "每季度至少组织一次安全生产全面检查，及时研究解决安全生产存在问题，并向主要负责人报告安全生产工作情况", "组织落实事故防范、重大危险源监控、安全风险分级管控和事故隐患排查治理双重预防机制，及时消除生产安全事故隐患", "发生生产安全事故后，及时赶赴现场，组织抢救，防止事故扩大，防止发生次生衍生事故，保护现场，做好善后工作", "法律、法规规定的其他安全生产职责"]⟩
theorem rule_e7605cb52c4c_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7605cb52c4c_16.items[k]? = some s) (a : eligible e s) :
    review check_e7605cb52c4c_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e7605cb52c4c_16 e k s h a
example : tests check_e7605cb52c4c_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十七条（节选）　应急管理部门应当履行下列综合监督管理职责：（一）分析安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议；（二）指导、协调和监督本级人民政府有关部门、下级人民政府履行安全生产监督管理职责；（三）实施本级人民政府对有关部门、下级人民政府的安全生产巡查和目标责任考核；（四）根据授权组织事故调查，负责事故报告、统计分析和安全生产信息发布工作；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_e7605cb52c4c_37 : Rule := ⟨.duty, "应急管理部门应当履行下列综合监督管理职责：", ["分析安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议", "指导、协调和监督本级人民政府有关部门、下级人民政府履行安全生产监督管理职责", "实施本级人民政府对有关部门、下级人民政府的安全生产巡查和目标责任考核", "根据授权组织事故调查，负责事故报告、统计分析和安全生产信息发布工作", "法律、法规规定的其他职责"]⟩
theorem rule_e7605cb52c4c_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7605cb52c4c_37.items[k]? = some s) (a : eligible e s) :
    review check_e7605cb52c4c_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e7605cb52c4c_37 e k s h a
example : tests check_e7605cb52c4c_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十八条（节选）　负有安全生产监督管理职责的部门应当履行下列监督管理职责：（一）组织开展安全生产法律、法规和安全生产知识的宣传培训教育；（二）建立健全常态化的安全生产检查机制，查处安全生产违法行为，参与事故调查。
清单义务适用
-/
def check_e7605cb52c4c_38 : Rule := ⟨.duty, "负有安全生产监督管理职责的部门应当履行下列监督管理职责：", ["组织开展安全生产法律、法规和安全生产知识的宣传培训教育", "建立健全常态化的安全生产检查机制，查处安全生产违法行为，参与事故调查"]⟩
theorem rule_e7605cb52c4c_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7605cb52c4c_38.items[k]? = some s) (a : eligible e s) :
    review check_e7605cb52c4c_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e7605cb52c4c_38 e k s h a
example : tests check_e7605cb52c4c_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第二十二条（节选）　发展改革部门应当履行下列工业固体废物污染环境防治职责：（一）拟定资源节约和综合利用规划、政策并协调实施；（二）引导企业应用先进技术成果，推广粉煤灰、化工煤渣等大宗工业固体废物综合利用技术、装备；（三）法律、法规规定的其他职责。
清单义务适用
-/
def check_ba91a7143633_22 : Rule := ⟨.duty, "发展改革部门应当履行下列工业固体废物污染环境防治职责：", ["拟定资源节约和综合利用规划、政策并协调实施", "引导企业应用先进技术成果，推广粉煤灰、化工煤渣等大宗工业固体废物综合利用技术、装备", "法律、法规规定的其他职责"]⟩
theorem rule_ba91a7143633_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba91a7143633_22.items[k]? = some s) (a : eligible e s) :
    review check_ba91a7143633_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba91a7143633_22 e k s h a
example : tests check_ba91a7143633_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十一条（节选）　海绵城市建设应当达到以下要求：（一）雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高；（二）雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体；（三）城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除；（四）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；（五）其他要求。
清单义务适用
-/
def check_2e2b94654fd9_11 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高", "雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体", "城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解", "其他要求"]⟩
theorem rule_2e2b94654fd9_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e2b94654fd9_11.items[k]? = some s) (a : eligible e s) :
    review check_2e2b94654fd9_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e2b94654fd9_11 e k s h a
example : tests check_2e2b94654fd9_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第二十六条（节选）　市、县（区）人民政府在海绵城市建设与管理中履行以下职责：（一）将海绵城市建设的进度和绩效纳入年度考核；（二）加强专业人才队伍建设；（三）鼓励、支持开展科学技术研究，推广新技术、新工艺、新材料；（四）完善产业扶持政策，发展壮大海绵城市建设相关产业；（五）鼓励引导社会资本参与海绵城市投资、建设和运行维护；（六）引导和鼓励社会公众参与海绵城市建设；（七）其他应当依法履行的职责。
清单职责适用
-/
def check_2e2b94654fd9_26 : Rule := ⟨.responsibility, "市、县（区）人民政府在海绵城市建设与管理中履行以下职责：", ["将海绵城市建设的进度和绩效纳入年度考核", "加强专业人才队伍建设", "鼓励、支持开展科学技术研究，推广新技术、新工艺、新材料", "完善产业扶持政策，发展壮大海绵城市建设相关产业", "鼓励引导社会资本参与海绵城市投资、建设和运行维护", "引导和鼓励社会公众参与海绵城市建设", "其他应当依法履行的职责"]⟩
theorem rule_2e2b94654fd9_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e2b94654fd9_26.items[k]? = some s) (a : eligible e s) :
    review check_2e2b94654fd9_26 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_2e2b94654fd9_26 e k s h a
example : tests check_2e2b94654fd9_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十三条（节选）　施工单位进行动火作业应当遵守下列消防安全规定：（一）按照单位用火管理制度办理动火审批手续；（二）制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定；（三）制定灭火和应急疏散专项预案并组织演练。
清单义务适用
-/
def check_f98c956b8467_23 : Rule := ⟨.duty, "施工单位进行动火作业应当遵守下列消防安全规定：", ["按照单位用火管理制度办理动火审批手续", "制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定", "制定灭火和应急疏散专项预案并组织演练"]⟩
theorem rule_f98c956b8467_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_f98c956b8467_23.items[k]? = some s) (a : eligible e s) :
    review check_f98c956b8467_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f98c956b8467_23 e k s h a
example : tests check_f98c956b8467_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十九条（节选）　从事白酒生产、酿造的场所除履行法律、法规明确的消防责任外，还应当符合下列消防安全规定：（一）在发酵、蒸馏、储酒区设置乙醇浓度检测报警装置，控制明火与高温设备安全距离；（二）制定并落实输送管道防静电、储罐区防雷击管理制度；（三）制定乙醇泄漏处置应急预案并定期开展演练。
清单义务适用
-/
def check_f98c956b8467_29 : Rule := ⟨.duty, "从事白酒生产、酿造的场所除履行法律、法规明确的消防责任外，还应当符合下列消防安全规定：", ["在发酵、蒸馏、储酒区设置乙醇浓度检测报警装置，控制明火与高温设备安全距离", "制定并落实输送管道防静电、储罐区防雷击管理制度", "制定乙醇泄漏处置应急预案并定期开展演练"]⟩
theorem rule_f98c956b8467_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_f98c956b8467_29.items[k]? = some s) (a : eligible e s) :
    review check_f98c956b8467_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f98c956b8467_29 e k s h a
example : tests check_f98c956b8467_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
