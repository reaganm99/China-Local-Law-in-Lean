import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第三十四条（节选）　县级以上人民政府商务、发展改革、外事、市场监督管理等部门应当向涉外中小企业提供以下服务：（一）提供国外特别是南亚东南亚国家和地区法律法规、政策准入、技术标准、供求信息、经贸项目、商品价格、文化习俗等信息咨询；（二）预警、通报有关国家政治、经济和社会重大风险以及对外贸易预警信息，并提供应对指导；（三）组织对外贸易、纠纷解决、知识产权保护等方面的培训；（四）国家和本省规定的其他服务事项。
清单义务适用
-/
def check_4c7f832d92d2_34 : Rule := ⟨.duty, "县级以上人民政府商务、发展改革、外事、市场监督管理等部门应当向涉外中小企业提供以下服务：", ["提供国外特别是南亚东南亚国家和地区法律法规、政策准入、技术标准、供求信息、经贸项目、商品价格、文化习俗等信息咨询", "预警、通报有关国家政治、经济和社会重大风险以及对外贸易预警信息，并提供应对指导", "组织对外贸易、纠纷解决、知识产权保护等方面的培训", "国家和本省规定的其他服务事项"]⟩
theorem rule_4c7f832d92d2_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_4c7f832d92d2_34.items[k]? = some s) (a : eligible e s) :
    review check_4c7f832d92d2_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4c7f832d92d2_34 e k s h a
example : tests check_4c7f832d92d2_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十七条（节选）　政府设立的公共图书馆应当履行下列职能：（一）系统收集地方文献信息，保存和传承地方文化；（二）为少年儿童、老年人、残疾人等群体提供适合其需要的文献信息、无障碍设施设备和服务等；（三）为国家机关制定法律、法规、政策和开展有关问题研究提供文献信息和相关咨询服务；（四）通过流动服务设施、自助服务设施等为社会公众提供便捷服务；（五）加强数字资源建设，配备相应的设施设备，建立线上线下相结合的文献信息共享平台，为社会公众提供优质服务；（六）加强馆内古籍的保护、研究、宣传和利用，传承发展中华优秀传统文化；（七）民族地区公共图书馆应当加强对本地区民族古籍的收集、存藏、保护、修复；（八）法律、法规规定的其他职能。
清单义务适用
-/
def check_3da02191aee0_17 : Rule := ⟨.duty, "政府设立的公共图书馆应当履行下列职能：", ["系统收集地方文献信息，保存和传承地方文化", "为少年儿童、老年人、残疾人等群体提供适合其需要的文献信息、无障碍设施设备和服务等", "为国家机关制定法律、法规、政策和开展有关问题研究提供文献信息和相关咨询服务", "通过流动服务设施、自助服务设施等为社会公众提供便捷服务", "加强数字资源建设，配备相应的设施设备，建立线上线下相结合的文献信息共享平台，为社会公众提供优质服务", "加强馆内古籍的保护、研究、宣传和利用，传承发展中华优秀传统文化", "民族地区公共图书馆应当加强对本地区民族古籍的收集、存藏、保护、修复", "法律、法规规定的其他职能"]⟩
theorem rule_3da02191aee0_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_3da02191aee0_17.items[k]? = some s) (a : eligible e s) :
    review check_3da02191aee0_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3da02191aee0_17 e k s h a
example : tests check_3da02191aee0_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十一条（节选）　申报历史文化名城、名镇、名村、名街，应当提交下列申报材料：（一）申请书；（二）历史沿革和历史文化价值的说明；（三）反映传统格局、历史风貌的音像资料；（四）保护范围及其说明；（五）文物保护单位、历史建筑、历史文化街区的清单及其位置示意图；（六）保护目标和保护要求；（七）有关专家的论证意见。
清单义务适用
-/
def check_de6d0d43c97f_11 : Rule := ⟨.duty, "申报历史文化名城、名镇、名村、名街，应当提交下列申报材料：", ["申请书", "历史沿革和历史文化价值的说明", "反映传统格局、历史风貌的音像资料", "保护范围及其说明", "文物保护单位、历史建筑、历史文化街区的清单及其位置示意图", "保护目标和保护要求", "有关专家的论证意见"]⟩
theorem rule_de6d0d43c97f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_de6d0d43c97f_11.items[k]? = some s) (a : eligible e s) :
    review check_de6d0d43c97f_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de6d0d43c97f_11 e k s h a
example : tests check_de6d0d43c97f_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十七条（节选）　历史文化名城、名镇、名村、名街保护规划应当包括以下内容：（一）保护原则、重点、范围；（二）总体目标；（三）建设控制地带保护要求、实施措施；（四）发展利用的控制要求；（五）各级文物保护单位的保护范围、建设控制地带和界线；（六）其他应当包括的内容。
清单义务适用
-/
def check_de6d0d43c97f_17 : Rule := ⟨.duty, "历史文化名城、名镇、名村、名街保护规划应当包括以下内容：", ["保护原则、重点、范围", "总体目标", "建设控制地带保护要求、实施措施", "发展利用的控制要求", "各级文物保护单位的保护范围、建设控制地带和界线", "其他应当包括的内容"]⟩
theorem rule_de6d0d43c97f_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_de6d0d43c97f_17.items[k]? = some s) (a : eligible e s) :
    review check_de6d0d43c97f_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de6d0d43c97f_17 e k s h a
example : tests check_de6d0d43c97f_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十八条（节选）　历史文化名城、名镇、名村、名街保护详细规划应当包括以下内容：（一）文物建筑控制地带的具体范围；（二）保护范围的具体界线；（三）保护方法、整治实施计划和措施；（四）建筑物、构筑物的年代、价值、性质、结构、风格、体量、外观形态、材料、色彩、建筑高度、建筑密度、建筑间距、绿地等控制指标；（五）重要节点或者建筑立面整治规划设计；（六）历史建筑的保护名录和保护要求；（七）古树名木保护档案、保护标志、保护措施。
清单义务适用
-/
def check_de6d0d43c97f_18 : Rule := ⟨.duty, "历史文化名城、名镇、名村、名街保护详细规划应当包括以下内容：", ["文物建筑控制地带的具体范围", "保护范围的具体界线", "保护方法、整治实施计划和措施", "建筑物、构筑物的年代、价值、性质、结构、风格、体量、外观形态、材料、色彩、建筑高度、建筑密度、建筑间距、绿地等控制指标", "重要节点或者建筑立面整治规划设计", "历史建筑的保护名录和保护要求", "古树名木保护档案、保护标志、保护措施"]⟩
theorem rule_de6d0d43c97f_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_de6d0d43c97f_18.items[k]? = some s) (a : eligible e s) :
    review check_de6d0d43c97f_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de6d0d43c97f_18 e k s h a
example : tests check_de6d0d43c97f_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十四条（节选）　特许经营可以采取下列方式：（一）在一定期限内，通过特许将项目授予经营者投资、建设、经营，期限届满后无偿移交给授权主体；（二）在一定期限内，将政府投资的设施有偿移交特许经营者经营，期限届满后无偿交还授权主体；（三）在一定期限内，委托特许经营者提供公共服务；（四）国家规定的其他方式。
清单许可适用
-/
def check_2a1f5f75a109_24 : Rule := ⟨.option, "特许经营可以采取下列方式：", ["在一定期限内，通过特许将项目授予经营者投资、建设、经营，期限届满后无偿移交给授权主体", "在一定期限内，将政府投资的设施有偿移交特许经营者经营，期限届满后无偿交还授权主体", "在一定期限内，委托特许经营者提供公共服务", "国家规定的其他方式"]⟩
theorem rule_2a1f5f75a109_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_2a1f5f75a109_24.items[k]? = some s) (a : eligible e s) :
    review check_2a1f5f75a109_24 e (k+1) = resolve .option (e.acted s) :=
  applicable check_2a1f5f75a109_24 e k s h a
example : tests check_2a1f5f75a109_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十五条（节选）　学校应当履行下列安全教育、管理职责：（一）建立并落实学校安全教育、管理工作制度；（二）明确负责安全管理工作的机构和人员，确定岗位安全管理责任；（三）开展学校安全宣传、教育和培训；（四）进行学校日常安全管理，开展常态化安全风险隐患排查，并及时采取处理措施；（五）制定完善各类应急预案，定期开展演练；（六）依法处理学校安全事故；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_97b28c9ae061_25 : Rule := ⟨.duty, "学校应当履行下列安全教育、管理职责：", ["建立并落实学校安全教育、管理工作制度", "明确负责安全管理工作的机构和人员，确定岗位安全管理责任", "开展学校安全宣传、教育和培训", "进行学校日常安全管理，开展常态化安全风险隐患排查，并及时采取处理措施", "制定完善各类应急预案，定期开展演练", "依法处理学校安全事故", "法律、法规规定的其他职责"]⟩
theorem rule_97b28c9ae061_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_97b28c9ae061_25.items[k]? = some s) (a : eligible e s) :
    review check_97b28c9ae061_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_97b28c9ae061_25 e k s h a
example : tests check_97b28c9ae061_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十三条（节选）　校园内或者学校组织的校外活动中发生安全事故的，学校应当采取以下措施：（一）按照规定启动相应的应急预案；（二）及时采取救治措施；（三）按照有关规定报告情况；（四）将学生受伤害和救治情况及时告知其父母或者其他监护人及保险公司；（五）配合有关部门开展事故调查和处理工作。
清单义务适用
-/
def check_97b28c9ae061_43 : Rule := ⟨.duty, "校园内或者学校组织的校外活动中发生安全事故的，学校应当采取以下措施：", ["按照规定启动相应的应急预案", "及时采取救治措施", "按照有关规定报告情况", "将学生受伤害和救治情况及时告知其父母或者其他监护人及保险公司", "配合有关部门开展事故调查和处理工作"]⟩
theorem rule_97b28c9ae061_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_97b28c9ae061_43.items[k]? = some s) (a : eligible e s) :
    review check_97b28c9ae061_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_97b28c9ae061_43 e k s h a
example : tests check_97b28c9ae061_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十八条（节选）　县级以上人民政府应当履行下列安全生产监督管理职责：（一）健全安全投入保障制度；（二）建立健全安全生产责任体系；（三）定期研究、分析、部署安全生产工作；（四）组织开展安全生产监督检查；（五）建立安全生产巡查、督查、约谈、事故隐患挂牌督办、联席会议等制度；（六）督促本级人民政府有关部门和下级人民政府履行安全生产监督管理职责；（七）组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督；（八）加强安全生产执法能力建设，配备与工作相适应的人员和装备，按照国家规定统一安全生产行政执法标志标识；（九）法律、法规规定的其他职责。
清单义务适用
-/
def check_2f23ad7f1a9c_38 : Rule := ⟨.duty, "县级以上人民政府应当履行下列安全生产监督管理职责：", ["健全安全投入保障制度", "建立健全安全生产责任体系", "定期研究、分析、部署安全生产工作", "组织开展安全生产监督检查", "建立安全生产巡查、督查、约谈、事故隐患挂牌督办、联席会议等制度", "督促本级人民政府有关部门和下级人民政府履行安全生产监督管理职责", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督", "加强安全生产执法能力建设，配备与工作相适应的人员和装备，按照国家规定统一安全生产行政执法标志标识", "法律、法规规定的其他职责"]⟩
theorem rule_2f23ad7f1a9c_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_2f23ad7f1a9c_38.items[k]? = some s) (a : eligible e s) :
    review check_2f23ad7f1a9c_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2f23ad7f1a9c_38 e k s h a
example : tests check_2f23ad7f1a9c_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十九条（节选）　县级以上人民政府应急管理部门应当履行下列安全生产综合监督管理职责：（一）会同有关部门组织编制、实施本地区安全生产工作计划；（二）指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府安全生产工作；（三）按照分类分级监督管理的要求，制定安全生产年度监督检查计划，并按照年度监督检查计划进行监督检查，发现事故隐患，应当及时处理；（四）综合分析安全生产形势，统计报告生产安全事故，发布安全生产信息；（五）定期向本级人民政府报告安全生产工作；（六）组织实施安全生产综合督查和专项检查；（七）根据本级人民政府的授权或者委托，组织、协调、指挥生产安全事故应急救援，依法开展生产安全事故调查处理；（八）法律、法规规定的其他职责。
清单义务适用
-/
def check_2f23ad7f1a9c_39 : Rule := ⟨.duty, "县级以上人民政府应急管理部门应当履行下列安全生产综合监督管理职责：", ["会同有关部门组织编制、实施本地区安全生产工作计划", "指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府安全生产工作", "按照分类分级监督管理的要求，制定安全生产年度监督检查计划，并按照年度监督检查计划进行监督检查，发现事故隐患，应当及时处理", "综合分析安全生产形势，统计报告生产安全事故，发布安全生产信息", "定期向本级人民政府报告安全生产工作", "组织实施安全生产综合督查和专项检查", "根据本级人民政府的授权或者委托，组织、协调、指挥生产安全事故应急救援，依法开展生产安全事故调查处理", "法律、法规规定的其他职责"]⟩
theorem rule_2f23ad7f1a9c_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_2f23ad7f1a9c_39.items[k]? = some s) (a : eligible e s) :
    review check_2f23ad7f1a9c_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2f23ad7f1a9c_39 e k s h a
example : tests check_2f23ad7f1a9c_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第九条（节选）　居民会议行使下列职权：（一）讨论、决定居民委员会的工作报告和工作计划；（二）制定、修改居民公约；（三）补选或者撤换居民委员会成员；（四）监督居民委员会财产的管理和使用；（五）改变或者撤销居民委员会不适当的决定；（六）讨论、决定涉及本居住地区居民利益的其他重要事项。
清单职权适用
-/
def check_ec663dc1983d_9 : Rule := ⟨.power, "居民会议行使下列职权：", ["讨论、决定居民委员会的工作报告和工作计划", "制定、修改居民公约", "补选或者撤换居民委员会成员", "监督居民委员会财产的管理和使用", "改变或者撤销居民委员会不适当的决定", "讨论、决定涉及本居住地区居民利益的其他重要事项"]⟩
theorem rule_ec663dc1983d_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec663dc1983d_9.items[k]? = some s) (a : eligible e s) :
    review check_ec663dc1983d_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_ec663dc1983d_9 e k s h a
example : tests check_ec663dc1983d_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第六条（节选）　各级妇女联合会依照法律、法规和中华全国妇女联合会章程，在代表和维护各族各界妇女的利益方面，履行以下职责：（一）向本级人民代表大会及其常务委员会、人民政府及有关部门提出保障妇女权益的意见、建议；（二）监督有关保障妇女权益的法律、法规和政策的贯彻实施，协助各级政府和有关部门维护妇女的权益；（三）整合社会资源，做好维护妇女权益的工作；（四）对受害妇女的检举、控告和申诉提供法律帮助；（五）教育、引导妇女遵纪守法，发扬自尊、自信、自立、自强的精神，提高整体素质，促进全面发展。
清单职责适用
-/
def check_8db231baf677_6 : Rule := ⟨.responsibility, "各级妇女联合会依照法律、法规和中华全国妇女联合会章程，在代表和维护各族各界妇女的利益方面，履行以下职责：", ["向本级人民代表大会及其常务委员会、人民政府及有关部门提出保障妇女权益的意见、建议", "监督有关保障妇女权益的法律、法规和政策的贯彻实施，协助各级政府和有关部门维护妇女的权益", "整合社会资源，做好维护妇女权益的工作", "对受害妇女的检举、控告和申诉提供法律帮助", "教育、引导妇女遵纪守法，发扬自尊、自信、自立、自强的精神，提高整体素质，促进全面发展"]⟩
theorem rule_8db231baf677_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_8db231baf677_6.items[k]? = some s) (a : eligible e s) :
    review check_8db231baf677_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8db231baf677_6 e k s h a
example : tests check_8db231baf677_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十条（节选）　成立技术经营机构，应当具备下列条件：（一）有技术经营机构章程；（二）有与业务相适应并能独立支配的财产和资金；（三）有固定的场所；（四）有固定的与业务相适应的专业技术人员和管理人员。
清单义务适用
-/
def check_082ac1a05497_10 : Rule := ⟨.duty, "成立技术经营机构，应当具备下列条件：", ["有技术经营机构章程", "有与业务相适应并能独立支配的财产和资金", "有固定的场所", "有固定的与业务相适应的专业技术人员和管理人员"]⟩
theorem rule_082ac1a05497_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_082ac1a05497_10.items[k]? = some s) (a : eligible e s) :
    review check_082ac1a05497_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_082ac1a05497_10 e k s h a
example : tests check_082ac1a05497_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十一条（节选）　技术经营机构可以从事下列活动：（一）进行技术开发、技术转让、技术咨询、技术服务和技术承包；（二）生产、经营科技中试产品和科技新产品；（三）组织和开展技术成果的推广、应用；（四）进行技术贸易中介服务；（五）其他技术贸易活动。
清单许可适用
-/
def check_082ac1a05497_11 : Rule := ⟨.option, "技术经营机构可以从事下列活动：", ["进行技术开发、技术转让、技术咨询、技术服务和技术承包", "生产、经营科技中试产品和科技新产品", "组织和开展技术成果的推广、应用", "进行技术贸易中介服务", "其他技术贸易活动"]⟩
theorem rule_082ac1a05497_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_082ac1a05497_11.items[k]? = some s) (a : eligible e s) :
    review check_082ac1a05497_11 e (k+1) = resolve .option (e.acted s) :=
  applicable check_082ac1a05497_11 e k s h a
example : tests check_082ac1a05497_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第十一条（节选）　抗旱预案应当包括以下主要内容：（一）防汛抗旱指挥机构及成员单位的职责；（二）干旱等级；（三）旱情的监测和预警；（四）旱灾信息的收集、分析、报告、通报等制度；（五）应急响应；（六）保障措施；（七）善后处理。
清单义务适用
-/
def check_a6530fa5b52f_11 : Rule := ⟨.duty, "抗旱预案应当包括以下主要内容：", ["防汛抗旱指挥机构及成员单位的职责", "干旱等级", "旱情的监测和预警", "旱灾信息的收集、分析、报告、通报等制度", "应急响应", "保障措施", "善后处理"]⟩
theorem rule_a6530fa5b52f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_a6530fa5b52f_11.items[k]? = some s) (a : eligible e s) :
    review check_a6530fa5b52f_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a6530fa5b52f_11 e k s h a
example : tests check_a6530fa5b52f_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十三条（节选）　依法应当进行招标的项目，招标人自行办理招标事宜的，应当具备以下条件：（一）具有项目法人资格或者法人资格；（二）具有与招标项目规模和复杂程度相适应的工程技术、造价、财务和工程管理等方面专业技术人员；（三）设有专门的招标机构或者拥有3名以上取得招标职业资格的人员；（四）具有熟悉和掌握招标投标活动的有关法律、法规、规章的人员。
清单义务适用
-/
def check_9f542fa7761f_13 : Rule := ⟨.duty, "依法应当进行招标的项目，招标人自行办理招标事宜的，应当具备以下条件：", ["具有项目法人资格或者法人资格", "具有与招标项目规模和复杂程度相适应的工程技术、造价、财务和工程管理等方面专业技术人员", "设有专门的招标机构或者拥有3名以上取得招标职业资格的人员", "具有熟悉和掌握招标投标活动的有关法律、法规、规章的人员"]⟩
theorem rule_9f542fa7761f_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_9f542fa7761f_13.items[k]? = some s) (a : eligible e s) :
    review check_9f542fa7761f_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9f542fa7761f_13 e k s h a
example : tests check_9f542fa7761f_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十条（节选）　用电检查人员检查中发现用户涉嫌窃电的，可以采取下列措施：（一）向有关当事人和证人调查，制作调查笔录；（二）查阅、复印有关资料；（三）采用录像、摄影等手段收集窃电的证据；（四）查封窃电的装置；（五）申请证据保全。
清单许可适用
-/
def check_14a00067ac08_10 : Rule := ⟨.option, "用电检查人员检查中发现用户涉嫌窃电的，可以采取下列措施：", ["向有关当事人和证人调查，制作调查笔录", "查阅、复印有关资料", "采用录像、摄影等手段收集窃电的证据", "查封窃电的装置", "申请证据保全"]⟩
theorem rule_14a00067ac08_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_14a00067ac08_10.items[k]? = some s) (a : eligible e s) :
    review check_14a00067ac08_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_14a00067ac08_10 e k s h a
example : tests check_14a00067ac08_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第七条（节选）　申请设立专用水文测站应当具备以下条件：（一）具有开展水文监测工作必要的场地和基础设施；（二）具有必需的水文监测专用技术装备和计量器具；（三）具备水文或者相关专业知识的技术人员。
清单义务适用
-/
def check_233b9ca539c8_7 : Rule := ⟨.duty, "申请设立专用水文测站应当具备以下条件：", ["具有开展水文监测工作必要的场地和基础设施", "具有必需的水文监测专用技术装备和计量器具", "具备水文或者相关专业知识的技术人员"]⟩
theorem rule_233b9ca539c8_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_233b9ca539c8_7.items[k]? = some s) (a : eligible e s) :
    review check_233b9ca539c8_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_233b9ca539c8_7 e k s h a
example : tests check_233b9ca539c8_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十六条（节选）　牛栏江流域内的县（市、区）人民政府，除履行本条例第十五条第一、三、四项规定的职责外，还应当履行下列保护管理职责：（一）实施牛栏江流域突发水污染事件应急预案；（二）执行牛栏江流域重点水污染物排放总量控制指标；（三）负责生态修复、防治水土流失，建设和保护生态湿地、生态林地、草地，改善生态环境；（四）依法履行有关牛栏江流域保护的其他职责。
清单义务适用
-/
def check_2acda9c27ecf_16 : Rule := ⟨.duty, "牛栏江流域内的县（市、区）人民政府，除履行本条例第十五条第一、三、四项规定的职责外，还应当履行下列保护管理职责：", ["实施牛栏江流域突发水污染事件应急预案", "执行牛栏江流域重点水污染物排放总量控制指标", "负责生态修复、防治水土流失，建设和保护生态湿地、生态林地、草地，改善生态环境", "依法履行有关牛栏江流域保护的其他职责"]⟩
theorem rule_2acda9c27ecf_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_2acda9c27ecf_16.items[k]? = some s) (a : eligible e s) :
    review check_2acda9c27ecf_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2acda9c27ecf_16 e k s h a
example : tests check_2acda9c27ecf_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十六条（节选）　城市建成区内的单位和经营者，应当按照城市管理部门划分的卫生责任区履行下列义务：（一）保持市容整洁，无乱设摊点及搭建、粘贴、涂写、刻画、吊挂、堆放等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹和蚊蝇孳生地等；（三）按照规定设置环境卫生设施并保持其整洁、完好；（四）法律、法规规定的其他义务。
清单义务适用
-/
def check_b9e686adc1df_16 : Rule := ⟨.duty, "城市建成区内的单位和经营者，应当按照城市管理部门划分的卫生责任区履行下列义务：", ["保持市容整洁，无乱设摊点及搭建、粘贴、涂写、刻画、吊挂、堆放等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹和蚊蝇孳生地等", "按照规定设置环境卫生设施并保持其整洁、完好", "法律、法规规定的其他义务"]⟩
theorem rule_b9e686adc1df_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9e686adc1df_16.items[k]? = some s) (a : eligible e s) :
    review check_b9e686adc1df_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b9e686adc1df_16 e k s h a
example : tests check_b9e686adc1df_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十六条（节选）　城市建成区内，禁止下列噪声污染活动：（一）在医院、学校、科研机构、机关、居民住宅等区域内从事产生环境噪声污染的加工、维修等活动；（二）酒吧、歌舞厅、棋牌室等娱乐场所产生的边界噪声超过国家规定的环境噪声排放标准；（三）商业经营活动中使用扩音喇叭、高噪声设备干扰居民工作生活；（四）在公共场所组织娱乐、健身、集会等活动，使用音响器材音量超标，干扰周边居民工作和生活；（五）当日22时至次日7时期间，未经批准进行产生环境噪声污染的建筑施工、装修和加工活动。
清单禁止适用
-/
def check_b9e686adc1df_26 : Rule := ⟨.prohibition, "城市建成区内，禁止下列噪声污染活动：", ["在医院、学校、科研机构、机关、居民住宅等区域内从事产生环境噪声污染的加工、维修等活动", "酒吧、歌舞厅、棋牌室等娱乐场所产生的边界噪声超过国家规定的环境噪声排放标准", "商业经营活动中使用扩音喇叭、高噪声设备干扰居民工作生活", "在公共场所组织娱乐、健身、集会等活动，使用音响器材音量超标，干扰周边居民工作和生活", "当日22时至次日7时期间，未经批准进行产生环境噪声污染的建筑施工、装修和加工活动"]⟩
theorem rule_b9e686adc1df_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9e686adc1df_26.items[k]? = some s) (a : eligible e s) :
    review check_b9e686adc1df_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b9e686adc1df_26 e k s h a
example : tests check_b9e686adc1df_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十条（节选）　电信业务经营者在电信设施保护工作中应当履行以下义务：（一）按照国家规定在电信设施周围设置警示标识，并采取必要的保护措施；（二）开展保护宣传，加强巡回检查、检修和设施维护，及时发现、处置安全隐患；（三）建立健全电信设施安全分级保护、风险评估制度；（四）制定应对突发事件的通信保障应急预案，建立通信应急队伍，保障应急设备、物资的储备，组织通信应急演练。
清单义务适用
-/
def check_8c89f888c171_20 : Rule := ⟨.duty, "电信业务经营者在电信设施保护工作中应当履行以下义务：", ["按照国家规定在电信设施周围设置警示标识，并采取必要的保护措施", "开展保护宣传，加强巡回检查、检修和设施维护，及时发现、处置安全隐患", "建立健全电信设施安全分级保护、风险评估制度", "制定应对突发事件的通信保障应急预案，建立通信应急队伍，保障应急设备、物资的储备，组织通信应急演练"]⟩
theorem rule_8c89f888c171_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_8c89f888c171_20.items[k]? = some s) (a : eligible e s) :
    review check_8c89f888c171_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8c89f888c171_20 e k s h a
example : tests check_8c89f888c171_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二十六条（节选）　在发电厂、变电站专用的水、油、气、灰、渣、煤等输送管道（沟）、专用道路保护区内，任何单位和个人不得进行下列活动：（一）擅自取土、挖沙、采石、打桩、钻探、葬坟等作业；（二）兴建建筑物、构筑物；（三）倾倒垃圾、矿渣及排放腐蚀性化学物品和其他废弃物。
清单禁止适用
-/
def check_b5cedd6ce132_26 : Rule := ⟨.prohibition, "在发电厂、变电站专用的水、油、气、灰、渣、煤等输送管道（沟）、专用道路保护区内，任何单位和个人不得进行下列活动：", ["擅自取土、挖沙、采石、打桩、钻探、葬坟等作业", "兴建建筑物、构筑物", "倾倒垃圾、矿渣及排放腐蚀性化学物品和其他废弃物"]⟩
theorem rule_b5cedd6ce132_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b5cedd6ce132_26.items[k]? = some s) (a : eligible e s) :
    review check_b5cedd6ce132_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b5cedd6ce132_26 e k s h a
example : tests check_b5cedd6ce132_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十条（节选）　申请职业技能鉴定应当提交下列证件、资料：（一）职业技能鉴定申请表；（二）本人身份证件；（三）本人资历和能力水平证明。
清单义务适用
-/
def check_e4a7f96d9fec_10 : Rule := ⟨.duty, "申请职业技能鉴定应当提交下列证件、资料：", ["职业技能鉴定申请表", "本人身份证件", "本人资历和能力水平证明"]⟩
theorem rule_e4a7f96d9fec_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e4a7f96d9fec_10.items[k]? = some s) (a : eligible e s) :
    review check_e4a7f96d9fec_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e4a7f96d9fec_10 e k s h a
example : tests check_e4a7f96d9fec_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十五条（节选）　国有及国有控股企业职工代表大会行使下列职权：（一）听取审议企业负责人关于企业的经营方针、发展规划和年度计划，重大技术改造方案，年度财务预算和决算，职工培训计划，企业改制、改组和关闭破产实施方案，社会保险费的缴纳情况，以及实行厂务公开、履行集体合同情况的报告，并提出意见和建议；（二）审议通过集体合同草案、工资集体协议草案、企业年金方案、裁员分流方案、职工工资调整和奖金分配方案、企业改制和改组及关闭破产时的职工安置方案，以及劳动安全卫生保护措施、职工奖惩办法等重要规章制度；（三）审议决定职工福利基金、公益金使用方案，以及有关职工生活福利的重大事项；（四）按照国家规定，民主评议、监督企业中层以上管理人员，并提出奖惩和任免建议；（五）依法选举、罢免职工董事、职工监事和参加平等协商的职工方代表，并对其履行职责的情况进行监督。
清单职权适用
-/
def check_70e25de10976_15 : Rule := ⟨.power, "国有及国有控股企业职工代表大会行使下列职权：", ["听取审议企业负责人关于企业的经营方针、发展规划和年度计划，重大技术改造方案，年度财务预算和决算，职工培训计划，企业改制、改组和关闭破产实施方案，社会保险费的缴纳情况，以及实行厂务公开、履行集体合同情况的报告，并提出意见和建议", "审议通过集体合同草案、工资集体协议草案、企业年金方案、裁员分流方案、职工工资调整和奖金分配方案、企业改制和改组及关闭破产时的职工安置方案，以及劳动安全卫生保护措施、职工奖惩办法等重要规章制度", "审议决定职工福利基金、公益金使用方案，以及有关职工生活福利的重大事项", "按照国家规定，民主评议、监督企业中层以上管理人员，并提出奖惩和任免建议", "依法选举、罢免职工董事、职工监事和参加平等协商的职工方代表，并对其履行职责的情况进行监督"]⟩
theorem rule_70e25de10976_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_70e25de10976_15.items[k]? = some s) (a : eligible e s) :
    review check_70e25de10976_15 e (k+1) = resolve .power (e.acted s) :=
  applicable check_70e25de10976_15 e k s h a
example : tests check_70e25de10976_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十六条（节选）　集体企业职工代表大会行使下列职权：（一）制定、修改企业章程和其他重要规章制度；（二）按照国家规定选举、罢免、聘用、解聘企业负责人；（三）审议决定企业经营管理的重大事项及企业奖金和分红方案；（四）审议决定企业工资分配和调整方案等有关职工生活福利的重大事项；（五）审议通过集体合同草案，裁员分流方案，企业改制及关闭破产方案、职工安置方案、劳动用工管理规章制度，以及劳动安全卫生保护措施；（六）听取企业社会保险费的缴纳情况；（七）选举、罢免参加平等协商的职工方代表，并对其履行职责的情况进行监督。
清单职权适用
-/
def check_70e25de10976_16 : Rule := ⟨.power, "集体企业职工代表大会行使下列职权：", ["制定、修改企业章程和其他重要规章制度", "按照国家规定选举、罢免、聘用、解聘企业负责人", "审议决定企业经营管理的重大事项及企业奖金和分红方案", "审议决定企业工资分配和调整方案等有关职工生活福利的重大事项", "审议通过集体合同草案，裁员分流方案，企业改制及关闭破产方案、职工安置方案、劳动用工管理规章制度，以及劳动安全卫生保护措施", "听取企业社会保险费的缴纳情况", "选举、罢免参加平等协商的职工方代表，并对其履行职责的情况进行监督"]⟩
theorem rule_70e25de10976_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_70e25de10976_16.items[k]? = some s) (a : eligible e s) :
    review check_70e25de10976_16 e (k+1) = resolve .power (e.acted s) :=
  applicable check_70e25de10976_16 e k s h a
example : tests check_70e25de10976_16 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十七条（节选）　非公有制企业职工代表大会行使下列职权：（一）听取企业社会保险费缴纳情况、企业的规章制度以及履行集体合同情况的报告，并提出意见和建议；（二）按照国家规定，审议通过企业集体合同草案、工资集体协议草案，以及劳动安全卫生措施方案；（三）监督企业执行劳动法律、法规的情况；（四）选举、罢免职工监事以及参加平等协商的职工方代表。
清单职权适用
-/
def check_70e25de10976_17 : Rule := ⟨.power, "非公有制企业职工代表大会行使下列职权：", ["听取企业社会保险费缴纳情况、企业的规章制度以及履行集体合同情况的报告，并提出意见和建议", "按照国家规定，审议通过企业集体合同草案、工资集体协议草案，以及劳动安全卫生措施方案", "监督企业执行劳动法律、法规的情况", "选举、罢免职工监事以及参加平等协商的职工方代表"]⟩
theorem rule_70e25de10976_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_70e25de10976_17.items[k]? = some s) (a : eligible e s) :
    review check_70e25de10976_17 e (k+1) = resolve .power (e.acted s) :=
  applicable check_70e25de10976_17 e k s h a
example : tests check_70e25de10976_17 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十八条（节选）　事业单位职工代表大会行使下列职权：（一）听取审议单位负责人所作的工作报告和本单位发展规划、重大改制及改革方案、财务工作、社会保险费缴纳情况的报告，并提出意见和建议；（二）审议通过本单位提出的与职工权益有关的重要规章制度。
清单职权适用
-/
def check_70e25de10976_18 : Rule := ⟨.power, "事业单位职工代表大会行使下列职权：", ["听取审议单位负责人所作的工作报告和本单位发展规划、重大改制及改革方案、财务工作、社会保险费缴纳情况的报告，并提出意见和建议", "审议通过本单位提出的与职工权益有关的重要规章制度"]⟩
theorem rule_70e25de10976_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_70e25de10976_18.items[k]? = some s) (a : eligible e s) :
    review check_70e25de10976_18 e (k+1) = resolve .power (e.acted s) :=
  applicable check_70e25de10976_18 e k s h a
example : tests check_70e25de10976_18 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十一条（节选）　民政部门应当履行下列救助职责：（一）将生活困难的感染者和病人及其共同生活的家庭成员纳入城乡低保范围；（二）将符合特困人员救助供养条件的感染者，纳入特困人员救助供养范围；（三）将受艾滋病影响的未成年人纳入孤儿、艾滋病感染儿童和事实无人抚养儿童基本生活保障范围，确保其基本生活；（四）将生活困难的感染者和病人纳入临时救助范围。
清单义务适用
-/
def check_e18947a3f914_51 : Rule := ⟨.duty, "民政部门应当履行下列救助职责：", ["将生活困难的感染者和病人及其共同生活的家庭成员纳入城乡低保范围", "将符合特困人员救助供养条件的感染者，纳入特困人员救助供养范围", "将受艾滋病影响的未成年人纳入孤儿、艾滋病感染儿童和事实无人抚养儿童基本生活保障范围，确保其基本生活", "将生活困难的感染者和病人纳入临时救助范围"]⟩
theorem rule_e18947a3f914_51 (e : Evidence) (k : Nat) (s : String)
    (h : check_e18947a3f914_51.items[k]? = some s) (a : eligible e s) :
    review check_e18947a3f914_51 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e18947a3f914_51 e k s h a
example : tests check_e18947a3f914_51 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十一条（节选）　非物质文化遗产项目的保护责任单位应当履行以下职责：（一）收集该项目的实物、资料，并登记、整理、建立档案；（二）推荐该项目代表性传承人；（三）保护与该项目有关的实物和场所；（四）开展该项目的研究、展示和宣传活动；（五）为该项目传承及相关活动提供必要条件；（六）制定该项目的保护规划和实施方案并组织实施；（七）其他应当履行的职责。
清单义务适用
-/
def check_f5ea3bef7e3b_11 : Rule := ⟨.duty, "非物质文化遗产项目的保护责任单位应当履行以下职责：", ["收集该项目的实物、资料，并登记、整理、建立档案", "推荐该项目代表性传承人", "保护与该项目有关的实物和场所", "开展该项目的研究、展示和宣传活动", "为该项目传承及相关活动提供必要条件", "制定该项目的保护规划和实施方案并组织实施", "其他应当履行的职责"]⟩
theorem rule_f5ea3bef7e3b_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f5ea3bef7e3b_11.items[k]? = some s) (a : eligible e s) :
    review check_f5ea3bef7e3b_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f5ea3bef7e3b_11 e k s h a
example : tests check_f5ea3bef7e3b_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十三条（节选）　县级以上风景名胜区主管部门按照职权履行以下职责：（一）宣传和贯彻执行有关法律、法规、规章和政策，依法开展行政执法监督工作；（二）组织开展风景名胜资源普查、专项调查、论证评价和风景名胜区申报工作；（三）负责风景名胜区有关规划的编制、评估、报批、审批工作；（四）监督、检查、指导风景名胜区规划的实施和保护利用等工作，开展业务培训；（五）法律、法规规定的其他职责。
清单职责适用
-/
def check_4527826d65d0_33 : Rule := ⟨.responsibility, "县级以上风景名胜区主管部门按照职权履行以下职责：", ["宣传和贯彻执行有关法律、法规、规章和政策，依法开展行政执法监督工作", "组织开展风景名胜资源普查、专项调查、论证评价和风景名胜区申报工作", "负责风景名胜区有关规划的编制、评估、报批、审批工作", "监督、检查、指导风景名胜区规划的实施和保护利用等工作，开展业务培训", "法律、法规规定的其他职责"]⟩
theorem rule_4527826d65d0_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_4527826d65d0_33.items[k]? = some s) (a : eligible e s) :
    review check_4527826d65d0_33 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4527826d65d0_33 e k s h a
example : tests check_4527826d65d0_33 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十四条（节选）　风景名胜区管理机构履行以下职责：（一）宣传和贯彻执行有关法律、法规、规章和政策；（二）保护风景名胜资源和生态环境，维护风景名胜区的自然风貌和人文景观；（三）制定风景名胜区保护、利用和管理的具体制度并组织实施；（四）组织实施风景名胜区规划，对风景名胜区内的建设项目进行初审，并按照规定的程序报批；（五）对风景名胜区内的生态环境、资源保护、项目建设、经营服务等实行统一管理，开展风景名胜区的营销推介工作；（六）负责风景名胜区门票的管理和风景名胜资源有偿使用费的收取；（七）对管理人员、经营者开展法律、法规及业务培训；（八）依法查处风景名胜区内的违法行为；（九）改善交通、服务设施和游览条件，及时公布风景名胜区天气、主要景点游客容量等与旅游相关的信息；（十）法律、法规规定的其他职责。
清单职责适用
-/
def check_4527826d65d0_34 : Rule := ⟨.responsibility, "风景名胜区管理机构履行以下职责：", ["宣传和贯彻执行有关法律、法规、规章和政策", "保护风景名胜资源和生态环境，维护风景名胜区的自然风貌和人文景观", "制定风景名胜区保护、利用和管理的具体制度并组织实施", "组织实施风景名胜区规划，对风景名胜区内的建设项目进行初审，并按照规定的程序报批", "对风景名胜区内的生态环境、资源保护、项目建设、经营服务等实行统一管理，开展风景名胜区的营销推介工作", "负责风景名胜区门票的管理和风景名胜资源有偿使用费的收取", "对管理人员、经营者开展法律、法规及业务培训", "依法查处风景名胜区内的违法行为", "改善交通、服务设施和游览条件，及时公布风景名胜区天气、主要景点游客容量等与旅游相关的信息", "法律、法规规定的其他职责"]⟩
theorem rule_4527826d65d0_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_4527826d65d0_34.items[k]? = some s) (a : eligible e s) :
    review check_4527826d65d0_34 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4527826d65d0_34 e k s h a
example : tests check_4527826d65d0_34 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
