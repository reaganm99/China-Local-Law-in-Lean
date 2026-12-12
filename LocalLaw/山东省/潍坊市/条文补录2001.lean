import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十二条（节选）　历史建筑、传统风貌建筑保护责任人应当履行下列保护责任：（一）保持传统格局、历史风貌、特色装饰和历史环境要素的完整性；（二）保障安全，发现险情及时采取排险措施，并向所在地镇人民政府、街道办事处或者有关行政管理部门报告；（三）按照相关规定配置消防、防灾设备设施，并确保正常使用；（四）按照保护图则的要求和相关规定合法合理的使用、利用，进行维护、修缮；（五）法律法规规定的其他要求。
清单义务适用
-/
def check_25ca18dd5896_22 : Rule := ⟨.duty, "历史建筑、传统风貌建筑保护责任人应当履行下列保护责任：", ["保持传统格局、历史风貌、特色装饰和历史环境要素的完整性", "保障安全，发现险情及时采取排险措施，并向所在地镇人民政府、街道办事处或者有关行政管理部门报告", "按照相关规定配置消防、防灾设备设施，并确保正常使用", "按照保护图则的要求和相关规定合法合理的使用、利用，进行维护、修缮", "法律法规规定的其他要求"]⟩
theorem rule_25ca18dd5896_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_25ca18dd5896_22.items[k]? = some s) (a : eligible e s) :
    review check_25ca18dd5896_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25ca18dd5896_22 e k s h a
example : tests check_25ca18dd5896_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第七条（节选）　市、县（市、区）人民政府应当做好下列居家和社区养老服务工作：（一）将居家和社区养老服务工作纳入养老服务发展规划，并组织实施；（二）加强居家和社区养老服务工作指导，定期研究解决居家和社区养老服务工作重大问题；（三）培育居家和社区养老服务产业，引导、支持社会力量参与居家和社区养老服务活动；（四）推动老年人家庭和社区适老化改造以及养老服务的信息化、智能化建设；（五）其他居家和社区养老服务相关工作。
清单义务适用
-/
def check_00a3dc253861_7 : Rule := ⟨.duty, "市、县（市、区）人民政府应当做好下列居家和社区养老服务工作：", ["将居家和社区养老服务工作纳入养老服务发展规划，并组织实施", "加强居家和社区养老服务工作指导，定期研究解决居家和社区养老服务工作重大问题", "培育居家和社区养老服务产业，引导、支持社会力量参与居家和社区养老服务活动", "推动老年人家庭和社区适老化改造以及养老服务的信息化、智能化建设", "其他居家和社区养老服务相关工作"]⟩
theorem rule_00a3dc253861_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_00a3dc253861_7.items[k]? = some s) (a : eligible e s) :
    review check_00a3dc253861_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_00a3dc253861_7 e k s h a
example : tests check_00a3dc253861_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十条（节选）　海绵城市建设应当达到以下要求：（一）雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高；（二）雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体；（三）城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除；（四）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；（五）国家和省的其他要求。
清单义务适用
-/
def check_4d56495935c9_10 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高", "雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体", "城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解", "国家和省的其他要求"]⟩
theorem rule_4d56495935c9_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d56495935c9_10.items[k]? = some s) (a : eligible e s) :
    review check_4d56495935c9_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d56495935c9_10 e k s h a
example : tests check_4d56495935c9_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十一条（节选）　镇人民政府、街道办事处应当履行下列消防安全工作职责：（一）建立消防安全组织，在辖区内开展防火检查巡查、督促整改火灾隐患、消防宣传教育培训、消防演练等工作；（二）指导、支持和帮助村民委员会、居民委员会开展群众性消防工作，指导、督促辖区内单位履行消防安全职责，协助消防救援机构等部门实施消防监督管理；（三）根据当地经济发展和消防工作需要，建立专职消防队或者志愿消防队，承担火灾扑救工作；（四）法律、法规规定的其他职责。
清单义务适用
-/
def check_7e65bc0b89c6_11 : Rule := ⟨.duty, "镇人民政府、街道办事处应当履行下列消防安全工作职责：", ["建立消防安全组织，在辖区内开展防火检查巡查、督促整改火灾隐患、消防宣传教育培训、消防演练等工作", "指导、支持和帮助村民委员会、居民委员会开展群众性消防工作，指导、督促辖区内单位履行消防安全职责，协助消防救援机构等部门实施消防监督管理", "根据当地经济发展和消防工作需要，建立专职消防队或者志愿消防队，承担火灾扑救工作", "法律、法规规定的其他职责"]⟩
theorem rule_7e65bc0b89c6_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e65bc0b89c6_11.items[k]? = some s) (a : eligible e s) :
    review check_7e65bc0b89c6_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e65bc0b89c6_11 e k s h a
example : tests check_7e65bc0b89c6_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十三条（节选）　市、县（市、区）消防救援机构应当履行下列消防安全工作职责：（一）依法行使消防安全综合监管职能，推动落实消防安全责任制；（二）按照相关规定确定本行政区域内的消防安全重点单位和火灾高危单位，按程序报本级人民政府备案并向社会公布；（三）承担城乡综合性消防救援工作，统一组织和指挥火灾现场扑救；（四）依法开展消防监督检查，督促整改火灾隐患，对发现的重大火灾隐患、区域性火灾隐患，按程序报告本级人民政府；（五）开展消防业务指导、宣传教育和培训；（六）依法查处消防违法行为、开展火灾事故调查；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_7e65bc0b89c6_13 : Rule := ⟨.duty, "市、县（市、区）消防救援机构应当履行下列消防安全工作职责：", ["依法行使消防安全综合监管职能，推动落实消防安全责任制", "按照相关规定确定本行政区域内的消防安全重点单位和火灾高危单位，按程序报本级人民政府备案并向社会公布", "承担城乡综合性消防救援工作，统一组织和指挥火灾现场扑救", "依法开展消防监督检查，督促整改火灾隐患，对发现的重大火灾隐患、区域性火灾隐患，按程序报告本级人民政府", "开展消防业务指导、宣传教育和培训", "依法查处消防违法行为、开展火灾事故调查", "法律、法规规定的其他职责"]⟩
theorem rule_7e65bc0b89c6_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e65bc0b89c6_13.items[k]? = some s) (a : eligible e s) :
    review check_7e65bc0b89c6_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e65bc0b89c6_13 e k s h a
example : tests check_7e65bc0b89c6_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十五条（节选）　市、县（市、区）住房和城乡建设主管部门应当履行下列消防工作职责：（一）建立健全建设工程消防验收、消防验收备案和抽查制度，依法履行特殊建设工程消防验收和其他建设工程消防验收备案、抽查职能，在职权范围内依法查处相关消防违法行为；（二）参与建设工程火灾事故调查处理；（三）法律法规规定的其他职责。
清单义务适用
-/
def check_7e65bc0b89c6_15 : Rule := ⟨.duty, "市、县（市、区）住房和城乡建设主管部门应当履行下列消防工作职责：", ["建立健全建设工程消防验收、消防验收备案和抽查制度，依法履行特殊建设工程消防验收和其他建设工程消防验收备案、抽查职能，在职权范围内依法查处相关消防违法行为", "参与建设工程火灾事故调查处理", "法律法规规定的其他职责"]⟩
theorem rule_7e65bc0b89c6_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e65bc0b89c6_15.items[k]? = some s) (a : eligible e s) :
    review check_7e65bc0b89c6_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e65bc0b89c6_15 e k s h a
example : tests check_7e65bc0b89c6_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十七条（节选）　村民委员会、居民委员会应当履行下列消防安全工作职责：（一）确定消防安全管理人，制定防火安全公约并公布实施；（二）开展日常防火检查巡查和消防宣传教育；（三）对发现的火灾隐患及时提醒改正，拒不改正的及时向有关部门报告；（四）保护火灾现场，协助调查火灾原因；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_7e65bc0b89c6_17 : Rule := ⟨.duty, "村民委员会、居民委员会应当履行下列消防安全工作职责：", ["确定消防安全管理人，制定防火安全公约并公布实施", "开展日常防火检查巡查和消防宣传教育", "对发现的火灾隐患及时提醒改正，拒不改正的及时向有关部门报告", "保护火灾现场，协助调查火灾原因", "法律、法规规定的其他职责"]⟩
theorem rule_7e65bc0b89c6_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e65bc0b89c6_17.items[k]? = some s) (a : eligible e s) :
    review check_7e65bc0b89c6_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e65bc0b89c6_17 e k s h a
example : tests check_7e65bc0b89c6_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
