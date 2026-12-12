import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第五条　人民调解活动应当遵守下列原则：
（一）尊重当事人意愿，在自愿平等的基础上进行调解；
（二）不违背法律法规、国家政策和公序良俗；
（三）预防和化解相结合，注重实质性解决争议；
（四）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自身权利。
分项义务 · 「人民调解活动应当遵守下列原则：」
-/
def check_396b79cd5006_5 := review .obligation 4
theorem rule_396b79cd5006_5 (xs : List Item) :
    check_396b79cd5006_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_396b79cd5006_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_396b79cd5006_5 (List.replicate 4 .yes) = .clear := by decide
example : check_396b79cd5006_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_396b79cd5006_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第六条　县级以上人民政府司法行政部门负责指导本行政区域内的人民调解工作，具体履行下列职责：
（一）贯彻实施人民调解工作相关法律、法规和政策；
（二）研究制定人民调解工作发展规划和工作规范；
（三）组织开展人民调解员岗前培训和年度培训；
（四）定期开展人民调解组织和人民调解员考核、表彰奖励；
（五）总结、交流、推广人民调解工作经验；
（六）开展人民调解宣传工作；
（七）法律法规规定的其他职责。
司法所负责本辖区人民调解工作的日常指导。
分项义务 · 「县级以上人民政府司法行政部门负责指导本行政区域内的人民调解工作，具体履行下列职责：」
-/
def check_396b79cd5006_6 := review .obligation 7
theorem rule_396b79cd5006_6 (xs : List Item) :
    check_396b79cd5006_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_396b79cd5006_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_396b79cd5006_6 (List.replicate 7 .yes) = .clear := by decide
example : check_396b79cd5006_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_396b79cd5006_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第四十五条　调解协议书应当载明下列事项：
（一）当事人的基本情况，有委托代理人的，还应当写明委托代理人的基本情况以及委托代理权限；
（二）纠纷的主要事实、争议事项以及各方当事人的责任；
（三）当事人达成调解协议的内容，履行的方式、期限。
调解协议不得损害国家利益、社会公共利益或者他人合法权益，不得违反法律法规的强制性规定、社会道德和公序良俗。
分项义务 · 「调解协议书应当载明下列事项：」
-/
def check_396b79cd5006_45 := review .obligation 3
theorem rule_396b79cd5006_45 (xs : List Item) :
    check_396b79cd5006_45 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_396b79cd5006_45 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_396b79cd5006_45 (List.replicate 3 .yes) = .clear := by decide
example : check_396b79cd5006_45 (List.replicate 3 .unknown) = .pending := by decide
example : check_396b79cd5006_45 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文
第二十一条　辅警具有下列情形之一的，依法解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）年度考核不合格，经教育仍无明显改变，或者连续两年年度考核不合格的；
（三）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（四）严重违反公安机关工作纪律、辅警管理规定，或者不履行工作职责，经教育仍未改变的；
（五）患病或者非因工负伤，医疗期满后仍不能返岗工作，也不能从事由用人公安机关安排的其他工作的；
（六）严重失职，营私舞弊，造成重大损害的；
（七）旷工或者无正当理由逾期不归连续超过十五天，或者一年内累计超过三十天的；
（八）擅自行使应当由人民警察行使的职权造成不良后果的；
（九）违反保密规定，泄露警务工作秘密的；
（十）从事有损公安机关或者辅警形象的活动，造成不良社会影响的；
（十一）被依法追究刑事责任或者受到行政拘留、司法拘留、强制隔离戒毒处罚的；
（十二）参加非法组织、邪教组织、非法出入境或者从事其他危害国家安全、破坏民族团结和影响社会稳定活动的；
（十三）法律法规规定的其他情形。
列举情形之一 · 「辅警具有下列情形之一的，依法解除劳动合同：」
-/
def check_07d966e92372_21 := review .alternative 13
theorem rule_07d966e92372_21 (xs : List Item) :
    check_07d966e92372_21 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_07d966e92372_21 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_07d966e92372_21 (List.replicate 13 .no) = .clear := by decide
example : check_07d966e92372_21 (List.replicate 13 .unknown) = .pending := by decide
example : check_07d966e92372_21 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文
第十二条　国家安全机关在反间谍安全防范工作中应当依法履行下列职责：
（一）制定反间谍安全防范工作指导规范；
（二）推动和指导国家安全人民防线组织建设；
（三）协调和指导有关部门督促本系统、本领域落实反间谍安全防范义务；
（四）指导和监督机关、人民团体、企业事业单位和其他社会组织履行本条例第十三条规定的反间谍安全防范义务；
（五）会同保密行政管理部门制定自治区反间谍安全防范重点单位名录，指导和监督反间谍安全防范重点单位履行本条例第十四条规定的反间谍安全防范义务；
（六）为有关单位反间谍安全防范工作提供专业支持；
（七）依法开展反间谍安全防范工作检查和技术检测，督促有关单位整改安全隐患；
（八）会同有关部门建立健全反间谍安全防范协作机制，分析研究间谍窃密风险等反间谍安全防范形势，完善反间谍安全防范措施；
（九）组织开展反间谍安全防范宣传教育；
（十）会同有关部门建立健全反间谍安全防范信息通报和执法协作机制，加强信息共建共享、技术支持、工作会商、联合督查；
（十一）其他应当依法履行的反间谍安全防范职责。
分项义务 · 「国家安全机关在反间谍安全防范工作中应当依法履行下列职责：」
-/
def check_2e27e3878e01_12 := review .obligation 11
theorem rule_2e27e3878e01_12 (xs : List Item) :
    check_2e27e3878e01_12 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_2e27e3878e01_12 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_2e27e3878e01_12 (List.replicate 11 .yes) = .clear := by decide
example : check_2e27e3878e01_12 (List.replicate 11 .unknown) = .pending := by decide
example : check_2e27e3878e01_12 (List.replicate 10 .no) = .wrongCount := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第十五条　司法鉴定机构应当遵守下列规定：
（一）依法接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；
（二）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；
（三）监督司法鉴定人执业活动；
（四）为司法鉴定人执业活动提供必要的条件和物质保障；
（五）组织司法鉴定人参加教育培训；
（六）接受司法行政部门、司法鉴定协会的监督检查，按照要求提供有关材料；
（七）协助、配合司法行政部门、司法鉴定协会和有关部门调查、处理涉及本机构的举报、投诉；
（八）法律、法规的其他规定。
分项义务 · 「司法鉴定机构应当遵守下列规定：」
-/
def check_81acc089d611_15 := review .obligation 8
theorem rule_81acc089d611_15 (xs : List Item) :
    check_81acc089d611_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_81acc089d611_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_81acc089d611_15 (List.replicate 8 .yes) = .clear := by decide
example : check_81acc089d611_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_81acc089d611_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第十八条　司法鉴定人执业应当履行下列义务：
（一）受所在司法鉴定机构指派，按时完成司法鉴定事项，出具司法鉴定意见，签名并盖章；
（二）依法回避；
（三）妥善保管送鉴的鉴定材料；
（四）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（五）依法参加鉴定听证、出庭作证，回答与司法鉴定有关的询问；
（六）接受司法行政部门和所在机构的监督管理；
（七）参加岗前培训和继续教育；
（八）法律、法规规定的其他义务。
分项义务 · 「司法鉴定人执业应当履行下列义务：」
-/
def check_81acc089d611_18 := review .obligation 8
theorem rule_81acc089d611_18 (xs : List Item) :
    check_81acc089d611_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_81acc089d611_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_81acc089d611_18 (List.replicate 8 .yes) = .clear := by decide
example : check_81acc089d611_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_81acc089d611_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第二十七条　司法鉴定人有下列情形之一的，应当回避：
（一）是本案当事人或者其近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）参加过同一鉴定事项鉴定的，或者作为专家提供过咨询意见的，或者作为有专门知识的人被聘请参与过同一鉴定事项法庭质证的；
（四）法律、法规规定应当回避的其他情形。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定；委托人要求司法鉴定人回避的，应当向该司法鉴定人所属的司法鉴定机构提出申请并说明理由，由司法鉴定机构决定。
委托人对司法鉴定机构作出的司法鉴定人是否回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_81acc089d611_27 := review .alternative 4
theorem rule_81acc089d611_27 (xs : List Item) :
    check_81acc089d611_27 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_81acc089d611_27 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_81acc089d611_27 (List.replicate 4 .no) = .clear := by decide
example : check_81acc089d611_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_81acc089d611_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第三十一条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_81acc089d611_31 := review .alternative 3
theorem rule_81acc089d611_31 (xs : List Item) :
    check_81acc089d611_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_81acc089d611_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_81acc089d611_31 (List.replicate 3 .no) = .clear := by decide
example : check_81acc089d611_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_81acc089d611_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文
第三十二条　医院、学校、旅游景区（点）、娱乐场所、公共游乐场所、宾馆（饭店）、商（市）场、机场、车站等人员密集场所，以及电动车集中充电、剧本娱乐等场所，应当遵守下列规定：
（一）不得擅自改变场所建筑物主体和承重结构、使用功能或者设置影响逃生和救援的障碍物；
（二）在危险部位设置安全防护设施、设备，并保障正常使用；
（三）设置明显的安全标志，保障安全出口和疏散通道畅通；
（四）按照规定配备应急广播和指挥系统、应急照明设施、消防器材、监控系统，并确保完好、有效；
（五）制定并及时修订生产安全事故应急救援预案，配备应急救援人员，定期组织事故应急救援演练；
（六）场所实际容纳的人员不得超过核定人数，临近准许容纳人数时，应当采取措施严格控制人员进入并及时疏散；
（七）在使用和营业期间不得进行电焊、气焊等具有火灾隐患的作业；确需进行的，应当采取有效的安全防范措施。
分项义务 · 「医院、学校、旅游景区（点）、娱乐场所、公共游乐场所、宾馆（饭店）、商（市）场、机场、车站等人员密集场所，以及电动车集中充电、剧本娱乐等场所，应当遵守下列规定：」
-/
def check_c565314c7ae0_32 := review .obligation 7
theorem rule_c565314c7ae0_32 (xs : List Item) :
    check_c565314c7ae0_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c565314c7ae0_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c565314c7ae0_32 (List.replicate 7 .yes) = .clear := by decide
example : check_c565314c7ae0_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_c565314c7ae0_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文
第三十八条　生产经营单位进行油罐清洗、建设工程拆除、高处作业、临近油气输送管道作业、临近高压输电线路作业、有限空间作业等，应当遵守下列规定：
（一）制定作业方案；
（二）安排负责现场管理的专门人员，确认现场作业条件、作业人员的上岗资质、身体状况符合安全作业要求；
（三）向作业人员详细说明作业内容、主要危险因素、作业安全要求和应急措施等内容；
（四）配备与现场作业活动相适应的劳动防护用品，以及相应的安全警示标志、安全防护设备、应急救援装备；
（五）发现直接危及人身安全的紧急情况，立即采取应急措施，停止作业或者撤出作业人员。
分项义务 · 「生产经营单位进行油罐清洗、建设工程拆除、高处作业、临近油气输送管道作业、临近高压输电线路作业、有限空间作业等，应当遵守下列规定：」
-/
def check_c565314c7ae0_38 := review .obligation 5
theorem rule_c565314c7ae0_38 (xs : List Item) :
    check_c565314c7ae0_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c565314c7ae0_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c565314c7ae0_38 (List.replicate 5 .yes) = .clear := by decide
example : check_c565314c7ae0_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_c565314c7ae0_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文
第五十八条　生产经营单位应当制定并及时修订本单位生产安全事故应急救援预案，按照规定建立应急救援组织并加强培训，配备通信、运输等应急救援装备和物资，每年至少组织演练两次；对从业人员进行应急救援培训，确保其掌握本岗位自救互救和应急处置所需的知识和技能。
生产经营单位制定的生产安全事故应急救援预案，应当包括下列内容：
（一）应急救援组织及其职责；
（二）危险目标的确定和潜在危险性评估；
（三）应急救援预案启动程序；
（四）紧急处置措施方案；
（五）应急救援组织的训练和演练；
（六）应急救援设备器材的储备；
（七）经费保障；
（八）其他事项。
分项义务 · 「生产经营单位制定的生产安全事故应急救援预案，应当包括下列内容：」
-/
def check_c565314c7ae0_58 := review .obligation 8
theorem rule_c565314c7ae0_58 (xs : List Item) :
    check_c565314c7ae0_58 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c565314c7ae0_58 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c565314c7ae0_58 (List.replicate 8 .yes) = .clear := by decide
example : check_c565314c7ae0_58 (List.replicate 8 .unknown) = .pending := by decide
example : check_c565314c7ae0_58 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第十三条　宗教团体应当履行下列职责：
（一）协助党和政府向宗教教职人员和信教公民宣传党的宗教工作方针政策，推动贯彻落实法律、法规、规章，铸牢中华民族共同体意识、推进中华民族共同体建设，推广普及国家通用语言文字，增进“五个认同”，维护宗教和顺与社会和谐；
（二）联系、服务宗教教职人员和信教公民，反映宗教界的意见和合理诉求，维护宗教教职人员和信教公民的合法权益，引导宗教教职人员和信教公民履行公民义务；
（三）推进宗教自我变革，指导宗教教务，制定规章制度并督促落实；
（四）从事宗教文化和典籍研究，开展宗教思想建设，对教义教规做出符合当代中国发展进步要求、符合中华优秀传统文化的阐释；
（五）开展宗教教育培训，培养宗教教职人员，认定、管理宗教教职人员；完善学经制度，优化宗教经典学习，开展政治、法治、文化、国情教育，开展党史、新中国史、改革开放史、社会主义发展史、中华民族发展史以及西藏地方和祖国关系史教育和国家意识、公民意识、法治意识教育，建立健全宗教教职人员考核评价机制；
（六）加强教风建设，建立健全宗教教职人员的奖惩机制和准入、退出机制，引导宗教教职人员加强自我教育、自我管理、自我约束，带头守法持戒，提升宗教修为，全面从严治教；
（七）法律、法规、规章和章程规定的其他职责。
自治区宗教团体按照有关规定认定经师资格，指导和监督宗教院校教育教学活动。
分项义务 · 「宗教团体应当履行下列职责：」
-/
def check_72b689561d53_13 := review .obligation 7
theorem rule_72b689561d53_13 (xs : List Item) :
    check_72b689561d53_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_72b689561d53_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_72b689561d53_13 (List.replicate 7 .yes) = .clear := by decide
example : check_72b689561d53_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_72b689561d53_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第三十一条　宗教教职人员应当履行下列义务：
（一）维护国家利益和社会公共利益，在法律、法规和规章规定的范围内开展活动，接受宗教事务部门和其他有关部门的管理；
（二）遵守宗教团体和宗教活动场所制定的规章制度，接受所在宗教团体、宗教院校、宗教活动场所的管理；
（三）服务信教公民，引导信教公民爱国守法；
（四）维护宗教活动正常秩序，抵制非法宗教活动和宗教极端思想，抵御境外势力利用宗教进行渗透，不得接受境外组织或者个人的指令从事宗教教务活动，不得为境外非法组织或者个人提供资金；
（五）维护和促进不同宗教之间、同一宗教内部以及信教公民和不信教公民之间的和睦；
（六）法律、法规和规章规定的其他义务。
分项义务 · 「宗教教职人员应当履行下列义务：」
-/
def check_72b689561d53_31 := review .obligation 6
theorem rule_72b689561d53_31 (xs : List Item) :
    check_72b689561d53_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_72b689561d53_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_72b689561d53_31 (List.replicate 6 .yes) = .clear := by decide
example : check_72b689561d53_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_72b689561d53_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第三十二条　宗教教职人员有下列情形之一，应当撤销宗教教职人员资格：
（一）被依法追究刑事责任的；
（二）违反法律、法规、规章，受到行政处罚、影响恶劣的；
（三）违反本宗教教义教规，应当撤销资格的。
宗教教职人员自愿放弃宗教教职人员资格或者死亡的，丧失宗教教职人员资格。
宗教教职人员被撤销或者丧失宗教教职人员资格的，宗教团体应当办理注销备案手续，收回其宗教教职人员证书，并予以公告。
列举情形之一 · 「宗教教职人员有下列情形之一，应当撤销宗教教职人员资格：」
-/
def check_72b689561d53_32 := review .alternative 3
theorem rule_72b689561d53_32 (xs : List Item) :
    check_72b689561d53_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_72b689561d53_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_72b689561d53_32 (List.replicate 3 .no) = .clear := by decide
example : check_72b689561d53_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_72b689561d53_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文
第三条　科技成果转化活动应当遵循下列原则：
(一)有利于加快实施创新驱动发展战略，促进科技与经济的结合；
(二)有利于提高经济效益、社会效益和保护环境、合理利用资源，有利于促进经济建设、社会发展和维护国家安全；
(三)尊重市场规律，发挥企业的主体作用，符合国家、自治区产业政策和科技政策；
(四)自愿、互利、公平、诚实信用；
(五)依照法律法规规定和合同约定享受权益，承担风险；
(六)保护知识产权；
(七)遵守法律法规，维护国家利益和科技成果转化各方的合法权益，不得损害社会公共利益和他人合法权益。
分项义务 · 「科技成果转化活动应当遵循下列原则：」
-/
def check_62a7c8aac3fc_3 := review .obligation 7
theorem rule_62a7c8aac3fc_3 (xs : List Item) :
    check_62a7c8aac3fc_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_62a7c8aac3fc_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_62a7c8aac3fc_3 (List.replicate 7 .yes) = .clear := by decide
example : check_62a7c8aac3fc_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_62a7c8aac3fc_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第十一条　选举委员会履行下列职责：
（一）宣传和贯彻执行《选举法》、本细则和选举工作有关规定，依法解答有关选举的问题；
（二）主持本级人民代表大会代表的选举，制定选举工作计划和选举办法，培训选举工作人员，部署和指导选举工作；
（三）划分选区，分配代表名额；
（四）进行选民登记，审查选民资格，公布选民名单，制发选民证，受理对选民名单不同意见的申诉；
（五）确定选举日期；
（六）组织选民推荐代表候选人，公布代表候选人名单，了解核实并介绍代表候选人的情况，确定和公布正式代表候选人的名单；
（七）监制选票和制定投票方法，主持投票选举，确定选举结果是否有效，公布当选代表名单，颁发代表当选证书；
（八）管理使用选举经费；
（九）做好选票统计报表和文书资料的整理归档工作；
（十）受理对选举中违纪违法行为的检举和控告；
（十一）公布选举信息；
（十二）法律规定的其他职责。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_758e72528b0c_11 := review .obligation 12
theorem rule_758e72528b0c_11 (xs : List Item) :
    check_758e72528b0c_11 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_758e72528b0c_11 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_758e72528b0c_11 (List.replicate 12 .yes) = .clear := by decide
example : check_758e72528b0c_11 (List.replicate 12 .unknown) = .pending := by decide
example : check_758e72528b0c_11 (List.replicate 11 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第四十三条　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示后，报乡镇人民政府审核批准。
有下列情形之一的，宅基地申请不予批准：
（一）宅基地面积已达到规定标准，再申请宅基地的；
（二）出卖、出租、赠与住宅后，再申请宅基地的；
（三）法律法规规定的不符合申请宅基地条件的其他情形。
申请宅基地涉及占用农用地的，由县（区、市）人民政府自然资源主管部门拟定农用地转用方案，报有批准权的人民政府批准。自治区人民政府审批权限内的农村宅基地农用地转用事项可以依法委托县（区、市）人民政府批准。
列举情形之一 · 「有下列情形之一的，宅基地申请不予批准：」
-/
def check_b0e19c782bc7_43 := review .alternative 3
theorem rule_b0e19c782bc7_43 (xs : List Item) :
    check_b0e19c782bc7_43 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b0e19c782bc7_43 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b0e19c782bc7_43 (List.replicate 3 .no) = .clear := by decide
example : check_b0e19c782bc7_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_b0e19c782bc7_43 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第五十一条　劳务派遣单位应当履行下列职责：
（一）根据用工单位需求，招录劳动者；
（二）告知被派遣劳动者《劳务派遣协议》内容；
（三）依法按月向被派遣劳动者支付劳动报酬，并不得克扣用工单位按照劳务派遣协议支付给被派遣劳动者的劳动报酬；
（四）依法为被派遣劳动者缴纳社会保险费；
（五）与用工单位共同协商处理劳动争议；
（六）协助用工单位做好被派遣劳动者的日常管理工作；
（七）接收被用工单位依法辞退的被派遣劳动者，并重新派遣至其他工作岗位工作或对其进行职业技能培训后重新安排工作岗位；
（八）为被派遣劳动者提供劳动保障事务代理服务。
分项义务 · 「劳务派遣单位应当履行下列职责：」
-/
def check_c2c340bb3ca0_51 := review .obligation 8
theorem rule_c2c340bb3ca0_51 (xs : List Item) :
    check_c2c340bb3ca0_51 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c2c340bb3ca0_51 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c2c340bb3ca0_51 (List.replicate 8 .yes) = .clear := by decide
example : check_c2c340bb3ca0_51 (List.replicate 8 .unknown) = .pending := by decide
example : check_c2c340bb3ca0_51 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文
第十六条　县级以上人民政府档案行政部门主要履行下列职责：
（一）贯彻执行档案法律、法规和方针、政策；
（二）制定本行政区域内的档案事业发展计划和档案工作制度；
（三）监督和指导本行政区域内的档案工作；
（四）组织档案专业教育，培训档案工作人员；
（五）组织、指导档案理论与科学技术研究等。
分项义务 · 「县级以上人民政府档案行政部门主要履行下列职责：」
-/
def check_2baa97a9bbce_16 := review .obligation 5
theorem rule_2baa97a9bbce_16 (xs : List Item) :
    check_2baa97a9bbce_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2baa97a9bbce_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2baa97a9bbce_16 (List.replicate 5 .yes) = .clear := by decide
example : check_2baa97a9bbce_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_2baa97a9bbce_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文
第十七条　国家机关、社会团体、企业事业单位及其他组织主要履行下列职责：
（一）贯彻执行档案法律、法规和方针、政策；
（二）建立健全档案工作制度；
（三）为开展档案工作提供必要的保障；
（四）集中管理档案；
（五）按照本办法规定对档案进行规范整理，安全保管；
（六）按照本办法第三十一条的规定向档案馆移交档案；
（七）其他应当履行的职责。
分项义务 · 「国家机关、社会团体、企业事业单位及其他组织主要履行下列职责：」
-/
def check_2baa97a9bbce_17 := review .obligation 7
theorem rule_2baa97a9bbce_17 (xs : List Item) :
    check_2baa97a9bbce_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2baa97a9bbce_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2baa97a9bbce_17 (List.replicate 7 .yes) = .clear := by decide
example : check_2baa97a9bbce_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_2baa97a9bbce_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第十条　申请养殖证必须具备下列条件：
（一）有固定的生产场地，水源充足；
（二）生产条件和设施符合渔业养殖技术规程的要求；
（三）有与渔业养殖相适应的专业技术人员。
审批部门应当自接到申请之日起10个工作日以内，作出决定。对符合条件的，予以批准；对不符合条件的，书面告知申请人，并说明理由。
分项义务 · 「申请养殖证必须具备下列条件：」
-/
def check_aa2f8c3a4e9c_10 := review .obligation 3
theorem rule_aa2f8c3a4e9c_10 (xs : List Item) :
    check_aa2f8c3a4e9c_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_aa2f8c3a4e9c_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_aa2f8c3a4e9c_10 (List.replicate 3 .yes) = .clear := by decide
example : check_aa2f8c3a4e9c_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_aa2f8c3a4e9c_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文
第二十五条　单位和个人有下列情形之一的，依法不需要办理种子生产经营许可证：
（一）只从事非主要农作物、非主要林木种子生产的；
（二）在种子生产经营许可证载明的有效区域设立分支机构的；
（三）专门经营不再分装的包装种子的；
（四）受具有种子生产经营许可证的生产经营者书面委托生产、代销其种子的；
（五）农民个人自繁自用的常规剩余种子，在当地集贸市场出售、串换的。
前款规定的第二项、第三项、第四项情形应当向当地农业农村、林业和草原主管部门备案。
列举情形之一 · 「单位和个人有下列情形之一的，依法不需要办理种子生产经营许可证：」
-/
def check_ff32757226c4_25 := review .alternative 5
theorem rule_ff32757226c4_25 (xs : List Item) :
    check_ff32757226c4_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_ff32757226c4_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_ff32757226c4_25 (List.replicate 5 .no) = .clear := by decide
example : check_ff32757226c4_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_ff32757226c4_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文
第二十五条　科普组织应当履行下列义务：
（一）倡导科学精神，捍卫科学尊严；
（二）以开展科普活动为主业，通过改进和更新科普活动的形式和内容，提高科普工作水平；
（三）反映科普工作者的意见和要求，维护科普工作者的合法权益；
（四）法律、法规规定的其他义务。
分项义务 · 「科普组织应当履行下列义务：」
-/
def check_e2d48b415f45_25 := review .obligation 4
theorem rule_e2d48b415f45_25 (xs : List Item) :
    check_e2d48b415f45_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2d48b415f45_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2d48b415f45_25 (List.replicate 4 .yes) = .clear := by decide
example : check_e2d48b415f45_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2d48b415f45_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文
第二十八条　科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）开展或参加科普活动，传播普及科学技术知识，推广应用先进实用技术，承担并完成科普工作的其他任务；
（三）不断提高自身科学文化素质和科普工作能力；
（四）抵制和反对伪科学、反科学活动；
（五）法律、法规规定的其他义务。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_e2d48b415f45_28 := review .obligation 5
theorem rule_e2d48b415f45_28 (xs : List Item) :
    check_e2d48b415f45_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e2d48b415f45_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e2d48b415f45_28 (List.replicate 5 .yes) = .clear := by decide
example : check_e2d48b415f45_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2d48b415f45_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第二十条　制定地方统计调查项目，应当具备下列条件：
（一）确为公共管理和公共服务所必需；
（二）在已实施的统计调查中，无法取得相关必要的统计资料；
（三）主要的统计指标、数据不能通过现有的统计资料、行政记录加工整理获得；
（四）各项统计调查内容不与现行国家、部门和地方统计调查的主要内容重复交叉，相互矛盾。
不符合前款条件的，申请机关应当根据项目审批机关的意见作出修改或者调整；经修改或者调整后仍不符合前款规定条件的，项目审批机关应当作出不予批准的书面决定，并说明理由。
分项义务 · 「制定地方统计调查项目，应当具备下列条件：」
-/
def check_e43192586c54_20 := review .obligation 4
theorem rule_e43192586c54_20 (xs : List Item) :
    check_e43192586c54_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e43192586c54_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e43192586c54_20 (List.replicate 4 .yes) = .clear := by decide
example : check_e43192586c54_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_e43192586c54_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第四十三条　自治区、市（地）以及以畜牧业为主的县应当设立草原监督管理机构。草原监督管理机构履行下列职责：
（一）宣传、贯彻草原法律、法规；
（二）监督、检查草原法律、法规的执行情况，对违法行为进行查处；
（三）办理草原使用权证、承包经营权证的登记、造册工作；
（四）办理征收、征用临时占用草原的有关事宜；
（五）对征收、征用草原和草原建设项目等进行现场勘验；
（六）参与草原争议的调解，办理调剂使用草原的相关工作；
（七）办理其他有关草原监督管理事项。
分项义务 · 「草原监督管理机构履行下列职责：」
-/
def check_8d22e6f31869_43 := review .obligation 7
theorem rule_8d22e6f31869_43 (xs : List Item) :
    check_8d22e6f31869_43 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8d22e6f31869_43 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8d22e6f31869_43 (List.replicate 7 .yes) = .clear := by decide
example : check_8d22e6f31869_43 (List.replicate 7 .unknown) = .pending := by decide
example : check_8d22e6f31869_43 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第十九条　自治区人民政府可以从自治区级非物质文化遗产代表性项目名录中向国务院文化主管部门推荐列入国家级非物质文化遗产代表性项目名录的项目。
市（地）、县（市、区）人民政府可以从本级非物质文化遗产代表性项目名录中向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
推荐时应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；
（四）有助于说明项目的视听资料等材料。
分项义务 · 「推荐时应当提交下列材料：」
-/
def check_2f78473c90f6_19 := review .obligation 4
theorem rule_2f78473c90f6_19 (xs : List Item) :
    check_2f78473c90f6_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2f78473c90f6_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2f78473c90f6_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2f78473c90f6_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2f78473c90f6_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第三十一条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传；
（五）其他与非物质文化遗产保护、保存相关的义务。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_2f78473c90f6_31 := review .obligation 5
theorem rule_2f78473c90f6_31 (xs : List Item) :
    check_2f78473c90f6_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2f78473c90f6_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2f78473c90f6_31 (List.replicate 5 .yes) = .clear := by decide
example : check_2f78473c90f6_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_2f78473c90f6_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第三十二条　非物质文化遗产代表性项目保护单位应当履行下列义务：
（一）全面收集该项目的实物、资料，并登记、整理、建档；
（二）为该项目的传承及相关活动提供必要条件；
（三）有效保护该项目相关的文化场所；
（四）推荐代表性传承人；
（五）积极开展该项目的宣传展示活动；
（六）向负责该项目具体保护工作的所在地县级人民政府文化主管部门报告项目保护实施情况，并接受其监督检查；
（七）其他与非物质文化遗产保护、保存相关的义务。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列义务：」
-/
def check_2f78473c90f6_32 := review .obligation 7
theorem rule_2f78473c90f6_32 (xs : List Item) :
    check_2f78473c90f6_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2f78473c90f6_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2f78473c90f6_32 (List.replicate 7 .yes) = .clear := by decide
example : check_2f78473c90f6_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_2f78473c90f6_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文
第三十三条　对被判处管制、宣告缓刑、假释和暂予监外执行的未成年犯，依法实行社区矫正。社区矫正机构应当对接受社区矫正的未成年人履行下列职责：
（一）针对未成年人的年龄、心理特点、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）协调教育行政、人力资源和社会保障等相关部门，为未成年人在就学、就业创业等方面提供帮助和指导；
（三）督促、帮助未成年人父母或者其他监护人履行监护职责，承担抚养、管教等义务；
（四）其他有利于未成年人融入社会的必要措施。
接受社区矫正的未成年人的父母或者其他监护人、学校、村（居）民委员会等，应当协助做好社区矫正工作。
对未成年人的社区矫正应当与成年人分别进行，实行分类管理，采取与其身心发育相适应的矫治措施。
分项义务 · 「社区矫正机构应当对接受社区矫正的未成年人履行下列职责：」
-/
def check_b7d1c1323c52_33 := review .obligation 4
theorem rule_b7d1c1323c52_33 (xs : List Item) :
    check_b7d1c1323c52_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b7d1c1323c52_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b7d1c1323c52_33 (List.replicate 4 .yes) = .clear := by decide
example : check_b7d1c1323c52_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_b7d1c1323c52_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文
第九条　自治区平安西藏建设组织协调机构履行下列职责：
（一）宣传、组织实施平安建设相关法律、法规、规章和政策；
（二）贯彻落实党中央、国务院及平安中国建设协调小组关于平安中国建设的决策部署；
（三）贯彻落实自治区党委、政府决策部署，统筹协调推进平安建设工作，研究制定平安建设的重大原则、方针政策、总体方案、制度机制；
（四）研究解决推进平安建设工作中的重大事项、重大问题和重要工作；
（五）指导、督促、推进平安建设重大政策措施的组织实施；
（六）统筹协调、整体推进、督促落实事关全区政治安全、国家安全、社会安全、公共安全等安全稳定和市域社会治理现代化工作；
（七）掌握平安建设动态，定期分析社会治安形势，评估社会治安风险；
（八）建立完善和组织实施平安建设领导责任制，督导检查各级各部门平安建设工作情况，开展考核、表彰、奖励等工作；
（九）总结推广平安建设成功经验，推进理论研究和实践创新；
（十）协调处理平安建设其他工作。
分项义务 · 「自治区平安西藏建设组织协调机构履行下列职责：」
-/
def check_80f33d97f99c_9 := review .obligation 10
theorem rule_80f33d97f99c_9 (xs : List Item) :
    check_80f33d97f99c_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_80f33d97f99c_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_80f33d97f99c_9 (List.replicate 10 .yes) = .clear := by decide
example : check_80f33d97f99c_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_80f33d97f99c_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文
第四十三条　县级以上人民政府住房和城乡建设主管部门或者其他有关部门应当履行下列监督管理职责：
（一）监督检查国家和自治区有关建设工程安全生产法律、法规和工程建设强制性标准的执行情况；
（二）监督检查建设工程中各方主体的施工安全行为和安全措施落实情况；
（三）组织建设工程施工安全宣传、教育和培训；
（四）参与建设工程施工安全事故调查；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「县级以上人民政府住房和城乡建设主管部门或者其他有关部门应当履行下列监督管理职责：」
-/
def check_0fc350cb0dbe_43 := review .obligation 5
theorem rule_0fc350cb0dbe_43 (xs : List Item) :
    check_0fc350cb0dbe_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0fc350cb0dbe_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0fc350cb0dbe_43 (List.replicate 5 .yes) = .clear := by decide
example : check_0fc350cb0dbe_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_0fc350cb0dbe_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文
第十一条　志愿者应当履行下列义务：
（一）遵守志愿者组织章程和其他管理规定，维护志愿者组织、志愿者的形象和声誉；
（二）提供本人真实、准确的基本信息；
（三）履行志愿服务承诺和服务协议约定的义务，完成志愿者组织安排的工作；
（四）尊重志愿服务对象的意愿和人格，保守志愿服务对象的隐私和秘密，不得损害志愿服务对象的合法权益；
（五）尊重当地风俗习惯；
（六）因故不能完成志愿服务任务时，及时告知志愿者组织；
（七）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_4981980315b6_11 := review .obligation 7
theorem rule_4981980315b6_11 (xs : List Item) :
    check_4981980315b6_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4981980315b6_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4981980315b6_11 (List.replicate 7 .yes) = .clear := by decide
example : check_4981980315b6_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_4981980315b6_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文
第十四条　志愿者组织履行下列职责：
（一）制定志愿服务章程，组织实施志愿服务活动；
（二）负责志愿者的招募、注册、培训、考核、表彰、管理等工作；
（三）为志愿者提供帮助，维护志愿者的合法权益；
（四）依法筹集、使用、管理志愿服务活动的资金和物资；
（五）开展志愿服务的宣传和对外交流活动；
（六）志愿者组织章程规定的其他职责。
分项义务 · 「志愿者组织履行下列职责：」
-/
def check_4981980315b6_14 := review .obligation 6
theorem rule_4981980315b6_14 (xs : List Item) :
    check_4981980315b6_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4981980315b6_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4981980315b6_14 (List.replicate 6 .yes) = .clear := by decide
example : check_4981980315b6_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_4981980315b6_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文
第九条　督学应当符合下列条件：
（一）坚持党的基本路线，拥有正确的国家观、历史观、民族观、文化观、宗教观，坚决反对分裂、维护祖国统一和民族团结，热爱社会主义教育事业，热爱教育督导工作；
（二）熟悉教育法律、法规、规章和国家教育方针、政策以及自治区教育政策，熟悉教育督导业务，具有相应的专业知识和业务能力；
（三）坚持原则，办事公道，品行端正，廉洁自律；
（四）具有大学本科以上学历，从事教育管理、教学或者教育研究工作十年以上，工作实绩突出；
（五）具有较强的组织协调能力和表达能力；
（六）身体健康，能胜任教育督导工作；
（七）能够保证教育督导工作时间，能够深入一线、深入学校、深入师生开展教育督导工作。
符合前款规定条件的人员经教育督导机构考核合格，由县级以上人民政府任命为专职督学，或者由教育督导机构聘任为兼职督学。
分项义务 · 「督学应当符合下列条件：」
-/
def check_23ef6a56e9fa_9 := review .obligation 7
theorem rule_23ef6a56e9fa_9 (xs : List Item) :
    check_23ef6a56e9fa_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_23ef6a56e9fa_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_23ef6a56e9fa_9 (List.replicate 7 .yes) = .clear := by decide
example : check_23ef6a56e9fa_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_23ef6a56e9fa_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第十三条　旅游者应当履行下列义务：
（一）遵守社会秩序和社会公德，文明旅游；
（二）尊重当地风俗习惯、文化传统和宗教信仰；
（三）自觉保护旅游资源、历史文化遗产和生态环境；
（四）遵守旅游公共秩序，爱护旅游设施；
（五）对因重大突发事件暂时限制旅游活动的措施以及有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，应当予以配合；
（六）法律法规规定的其他义务。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_88912db05c36_13 := review .obligation 6
theorem rule_88912db05c36_13 (xs : List Item) :
    check_88912db05c36_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_88912db05c36_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_88912db05c36_13 (List.replicate 6 .yes) = .clear := by decide
example : check_88912db05c36_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_88912db05c36_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第七条　价格认定提出机关向同级人民政府价格主管部门的价格认定机构提出价格认定的，应当出具价格认定协助书，并提供价格认定相关材料。
价格认定协助书应当包括下列内容：
（一）价格认定目的；
（二）涉案财物的名称、数量、质量、规格、种类、型号、来源以及购置、使用的时间及其他与该涉案财物相关的情况；
（三）价格内涵；
（四）价格认定基准日；
（五）提供材料的名称、份数；
（六）提出协助的日期；
（七）价格认定提出机关名称、联系地址、联系人、联系方式；
（八）其他需要说明的事项。
价格认定提出机关对前款材料的真实性、合法性负责。价格认定协助书和相关材料应当加盖单位公章。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_d7f4c34d8333_7 := review .obligation 8
theorem rule_d7f4c34d8333_7 (xs : List Item) :
    check_d7f4c34d8333_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d7f4c34d8333_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d7f4c34d8333_7 (List.replicate 8 .yes) = .clear := by decide
example : check_d7f4c34d8333_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_d7f4c34d8333_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第十条　有下列情形之一的，价格主管部门的价格认定机构应当书面通知价格认定提出机关补充相关材料：
（一）价格认定协助书内容不符合要求以及相关材料不齐全的；
（二）应当提供有效的真伪、质量、技术等鉴定、检测报告而未提供的；
（三）提出涉案财物价格认定时，涉案财物已灭失或者其状态与价格认定基准日相比发生较大变化，价格认定提出机关未确定其在价格认定基准日状态的。
价格认定提出机关补充相关材料后，符合价格认定受理条件的，价格主管部门的价格认定机构应当及时受理。
列举情形之一 · 「有下列情形之一的，价格主管部门的价格认定机构应当书面通知价格认定提出机关补充相关材料：」
-/
def check_d7f4c34d8333_10 := review .alternative 3
theorem rule_d7f4c34d8333_10 (xs : List Item) :
    check_d7f4c34d8333_10 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d7f4c34d8333_10 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d7f4c34d8333_10 (List.replicate 3 .no) = .clear := by decide
example : check_d7f4c34d8333_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_d7f4c34d8333_10 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第十四条　价格认定人员有下列情形之一的，应当回避：
（一）是涉案财物价格认定事项当事人或者其近亲属的；
（二）本人或者其近亲属与涉案财物价格认定事项有利害关系的；
（三）与涉案财物价格认定事项当事人有其他关系，可能影响价格认定公正的。
价格认定人员的回避由价格主管部门的价格认定机构负责人决定；价格主管部门的价格认定机构负责人的回避由本级价格主管部门决定。
列举情形之一 · 「价格认定人员有下列情形之一的，应当回避：」
-/
def check_d7f4c34d8333_14 := review .alternative 3
theorem rule_d7f4c34d8333_14 (xs : List Item) :
    check_d7f4c34d8333_14 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d7f4c34d8333_14 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d7f4c34d8333_14 (List.replicate 3 .no) = .clear := by decide
example : check_d7f4c34d8333_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_d7f4c34d8333_14 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第二十二条　价格主管部门的价格认定机构完成涉案财物价格认定后，应当出具价格认定结论书，价格认定结论书应当包括下列内容：
（一）涉案财物价格认定事项描述；
（二）价格认定依据；
（三）价格认定过程以及方法；
（四）价格认定结论；
（五）价格认定限定条件；
（六）其他需要说明的事项。
价格认定结论书应当加盖单位公章。
分项义务 · 「价格主管部门的价格认定机构完成涉案财物价格认定后，应当出具价格认定结论书，价格认定结论书应当包括下列内容：」
-/
def check_d7f4c34d8333_22 := review .obligation 6
theorem rule_d7f4c34d8333_22 (xs : List Item) :
    check_d7f4c34d8333_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d7f4c34d8333_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d7f4c34d8333_22 (List.replicate 6 .yes) = .clear := by decide
example : check_d7f4c34d8333_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_d7f4c34d8333_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第九条　申请开展登山活动，应当提交下列材料：
（一）申请书；
（二）登山计划书、安全防范与应急救援处置方案和环境保护措施；
（三）登山活动发起单位法人资格证明；
（四）登山团队成员的姓名、性别、国籍、职业、登山简历、住所、联系方式和二级以上医院出具的体检报告，登山教练员、高山向导的资格证书；
（五）登山物资、装备清单。
登山计划书应当包括攀登山峰名称、海拔高度、地理位置、登山时间和登山路线等内容。
申请开展登山附带科学考察、测绘、影视拍摄等活动，还应当提交科学考察、测绘、影视拍摄等计划。
分项义务 · 「申请开展登山活动，应当提交下列材料：」
-/
def check_f134837770a5_9 := review .obligation 5
theorem rule_f134837770a5_9 (xs : List Item) :
    check_f134837770a5_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f134837770a5_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f134837770a5_9 (List.replicate 5 .yes) = .clear := by decide
example : check_f134837770a5_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_f134837770a5_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第十五条　开展登山活动期间，自治区人民政府体育主管部门根据对山峰海拔高度和团队规模等因素的综合分析评估，指派联络官负责总协调工作。
联络官应当履行下列职责：
（一）监督登山人员遵守法律法规和安全标准；
（二）配合实施登山计划；
（三）掌握登山进度，核实登顶或者登高情况并及时报告；
（四）及时协调处理登山事故，并向自治区人民政府体育主管部门提交书面事故报告；
（五）监督登山团队履行环境保护义务；
（六）协调处理其他事宜。
分项义务 · 「联络官应当履行下列职责：」
-/
def check_f134837770a5_15 := review .obligation 6
theorem rule_f134837770a5_15 (xs : List Item) :
    check_f134837770a5_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f134837770a5_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f134837770a5_15 (List.replicate 6 .yes) = .clear := by decide
example : check_f134837770a5_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_f134837770a5_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十五条　转让采矿权，应当具备下列条件：
（一）已经取得采矿权的矿山企业，因企业合并、分立，与他人合资、合作经营，或者因企业资产出售以及有其他变更企业资产产权的情形，需要变更采矿权主体的；
（二）采矿权人投入采矿生产满一年；
（三）采矿权属无争议；
（四）按照国家和自治区有关规定已经缴纳资源税、矿产资源补偿费、采矿权使用费和采矿权价款；
（五）国务院和自治区地质矿产主管部门规定的其他条件。
国有矿山企业在申请转让采矿权前，应当征得矿山企业主管部门的同意。
分项义务 · 「转让采矿权，应当具备下列条件：」
-/
def check_94352a7cabee_35 := review .obligation 5
theorem rule_94352a7cabee_35 (xs : List Item) :
    check_94352a7cabee_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94352a7cabee_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94352a7cabee_35 (List.replicate 5 .yes) = .clear := by decide
example : check_94352a7cabee_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_94352a7cabee_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十八条　出租采矿权，必须具备下列条件：
（一）在采矿许可证有效期内；
（二）采矿权属无争议；
（三）采矿权人完成预算投入的45%以上；
（四）承租人具有与所开采的矿种和矿产储量规模相适应的资金、设备和技术条件；
（五）国务院和自治区地质矿产主管部门规定的其他条件。
国有矿山企业出租采矿权时，还应当提交主管部门同意采矿权出租的批准文件。
分项义务 · 「出租采矿权，必须具备下列条件：」
-/
def check_94352a7cabee_38 := review .obligation 5
theorem rule_94352a7cabee_38 (xs : List Item) :
    check_94352a7cabee_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94352a7cabee_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94352a7cabee_38 (List.replicate 5 .yes) = .clear := by decide
example : check_94352a7cabee_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_94352a7cabee_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第三十五条　企事业单位工会委员会应当履行下列职责：
（一）组织职工选举职工代表；
（二）负责和组织职工代表大会的筹备和组织工作；
（三）征集职工代表提案，提出职工代表大会建议议题并在大会召开七日前向职工代表公开；
（四）提出职工代表大会主席团、专门委员会或者专门小组的设立方案；组织专门委员会或者专门小组、职工代表开展日常的巡视、监督和调查研究，向职工代表大会提出建议；
（五）组织职工落实职工代表大会的决议、决定，监督检查本单位执行职工代表大会决议、决定和办理、落实提案的情况；
（六）制定职工代表培训计划，定期培训职工代表，组织职工代表学习法律、法规、政策和企业管理知识，提高职工代表的素质；
（七）建立与职工代表的联系制度，受理职工代表的申诉和建议，维护职工代表的合法权益；
（八）提名职工董事、职工监事及职工一方参加平等协商、劳动争议调解组织中的代表候选人；
（九）完成职工代表大会交办的其他工作。
分项义务 · 「企事业单位工会委员会应当履行下列职责：」
-/
def check_573444d651a1_35 := review .obligation 9
theorem rule_573444d651a1_35 (xs : List Item) :
    check_573444d651a1_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_573444d651a1_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_573444d651a1_35 (List.replicate 9 .yes) = .clear := by decide
example : check_573444d651a1_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_573444d651a1_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十五条　行政执法机关的行政执法决定有下列情形之一的，由行政执法监督机关依法予以撤销或者部分撤销：
（一）事实不清、证据不足的；
（二）适用依据错误的；
（三）违反法定程序的；
（四）超越或者滥用职权的；
（五）行政执法行为明显不当的；
（六）法律、法规、规章规定的其他应当撤销的情形。
行政执法决定被撤销或者部分撤销的，行政执法机关应当依法重新作出行政执法决定。
列举情形之一 · 「行政执法机关的行政执法决定有下列情形之一的，由行政执法监督机关依法予以撤销或者部分撤销：」
-/
def check_d6e4d08b4c84_35 := review .alternative 6
theorem rule_d6e4d08b4c84_35 (xs : List Item) :
    check_d6e4d08b4c84_35 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_d6e4d08b4c84_35 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_d6e4d08b4c84_35 (List.replicate 6 .no) = .clear := by decide
example : check_d6e4d08b4c84_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_d6e4d08b4c84_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第二十三条　被监督检查单位有下列行为之一的，由县级以上人民政府财政部门责令其限期纠正或予以撤销：
（一）制定与分税制财政管理体制不一致的规定；
（二）自行制定行政事业性收费规定；
（三）擅自设置专项基金项目和标准；
（四）制定乱摊派或违规集资的规定；
（五）违反国家规定制定会计制度或核算办法；
（六）违反国家规定制定提高补贴、奖金、工资标准等规定。
因上述行为有违法收入的，责令其退还；拒不退还的，予以收缴；有违法支出的，予以追回。
列举情形之一 · 「被监督检查单位有下列行为之一的，由县级以上人民政府财政部门责令其限期纠正或予以撤销：」
-/
def check_0ca0e597db78_23 := review .alternative 6
theorem rule_0ca0e597db78_23 (xs : List Item) :
    check_0ca0e597db78_23 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0ca0e597db78_23 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0ca0e597db78_23 (List.replicate 6 .no) = .clear := by decide
example : check_0ca0e597db78_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_0ca0e597db78_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第三十九条　驾驶机动车应当遵守下列规定：
（一）机动车掉头时不得妨碍正常行驶的车辆和行人通行；
（二）不得在禁止鸣喇叭的区域鸣喇叭；
（三）不得在机动车驾驶室的前后窗范围内悬挂、放置妨碍安全的物品；
（四）进入导向车道后应当按规定方向行驶；
（五）向右转弯遇同车道内有车辆等候放行信号时不得强行转弯。
分项义务 · 「驾驶机动车应当遵守下列规定：」
-/
def check_cd73cbb174f5_39 := review .obligation 5
theorem rule_cd73cbb174f5_39 (xs : List Item) :
    check_cd73cbb174f5_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cd73cbb174f5_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cd73cbb174f5_39 (List.replicate 5 .yes) = .clear := by decide
example : check_cd73cbb174f5_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_cd73cbb174f5_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第四十条　机动车借道通行或者变更车道的，应当遵守下列规定：
（一）让所借道路内行驶的机动车、行人优先通行；
（二）依次按顺序借道通行或者变更车道，不得频繁变更车道；
（三）不得连续变更两条以上机动车道；
（四）同方向行驶左右两侧车道的机动车向同一车道变更时，左侧车道的机动车让右侧车道的机动车先行。
机动车在狭窄道路上会车时，有条件让行的车辆应当让没有条件让行的车辆先行；没有会车条件的路段，后进入该路段的车辆应当让先进入的车辆先行。
机动车进出非机动车道、人行道、停车场（库）或者临时停车泊位，不得妨碍其他车辆、行人正常通行。
分项义务 · 「机动车借道通行或者变更车道的，应当遵守下列规定：」
-/
def check_cd73cbb174f5_40 := review .obligation 4
theorem rule_cd73cbb174f5_40 (xs : List Item) :
    check_cd73cbb174f5_40 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd73cbb174f5_40 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd73cbb174f5_40 (List.replicate 4 .yes) = .clear := by decide
example : check_cd73cbb174f5_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd73cbb174f5_40 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第四十一条　拖拉机进入道路行驶的，驾驶人应当遵守下列规定：
（一）不得进入城区禁行道路；
（二）在道路右侧机动车道内通行；
（三）通过没有交通信号灯、交通警察指挥的路口时，应当减速慢行或停车观察，确保安全后通行；
（四）在夜间上道路行驶时，应当在车尾粘贴反光标识、安装尾灯等警示标志。
拖拉机因作业需要通过限制通行的道路，应当向公安机关交通管理部门申请办理通行证件后方可通行。
分项义务 · 「拖拉机进入道路行驶的，驾驶人应当遵守下列规定：」
-/
def check_cd73cbb174f5_41 := review .obligation 4
theorem rule_cd73cbb174f5_41 (xs : List Item) :
    check_cd73cbb174f5_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd73cbb174f5_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd73cbb174f5_41 (List.replicate 4 .yes) = .clear := by decide
example : check_cd73cbb174f5_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd73cbb174f5_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第四十八条　乘车人乘坐机动车应当遵守下列规定：
（一）车辆未停稳时不得上、下车；
（二）不得从车窗上、下车；
（三）不得在车辆行驶时向车外抛洒物品；
（四）在机动车前排座位就坐时应当系安全带；
（五）乘坐摩托车应当正向骑乘并带安全头盔；
（六）不得在机动车道上拦车；
（七）不得携带易燃易爆等危险物品；
（八）不得将身体伸出窗外。
分项义务 · 「乘车人乘坐机动车应当遵守下列规定：」
-/
def check_cd73cbb174f5_48 := review .obligation 8
theorem rule_cd73cbb174f5_48 (xs : List Item) :
    check_cd73cbb174f5_48 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cd73cbb174f5_48 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cd73cbb174f5_48 (List.replicate 8 .yes) = .clear := by decide
example : check_cd73cbb174f5_48 (List.replicate 8 .unknown) = .pending := by decide
example : check_cd73cbb174f5_48 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第七十四条　有下列行为之一的，由公安机关交通管理部门处二百元以上一千二百元以下罚款：
（一）未取得机动车驾驶证、机动车驾驶证被吊销或者机动车驾驶证被暂扣期间驾驶机动车的；
（二）将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的；
（三）造成交通事故后逃逸，尚不构成犯罪的；
（四）机动车行驶速度超过规定时速百分之五十的；
（五）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（六）违反交通管制的规定强行通行，不听劝阻的；
（七）故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的；
（八）非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的。
行为人有前款第二项、第四项情形之一的，可以并处吊销机动车驾驶证；有第一项、第三项、第五项至第八项情形之一的，可以依法并处十五日以下拘留。
列举情形之一 · 「有下列行为之一的，由公安机关交通管理部门处二百元以上一千二百元以下罚款：」
-/
def check_cd73cbb174f5_74 := review .alternative 8
theorem rule_cd73cbb174f5_74 (xs : List Item) :
    check_cd73cbb174f5_74 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_cd73cbb174f5_74 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_cd73cbb174f5_74 (List.replicate 8 .no) = .clear := by decide
example : check_cd73cbb174f5_74 (List.replicate 8 .unknown) = .pending := by decide
example : check_cd73cbb174f5_74 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第九十条　交通警察有下列行为之一的，依法给予行政处分：
（一）为不符合法定条件的机动车发放机动车登记证书、号牌、行驶证、检验合格标志的；
（二）批准不符合法定条件的机动车安装、使用警车、消防车、救护车、工程救险车的警报器、标志灯具，喷涂标志图案的；
（三）为不符合驾驶许可条件、未经考试或者考试不合格人员发放机动车驾驶证的；
（四）不执行罚款决定与罚款收缴分离制度或者不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的；
（五）举办或者参与举办驾驶学校或者驾驶培训班、机动车修理厂或者收费停车场等经营活动的；
（六）利用职务上的便利收受他人财物或者谋取其他利益的；
（七）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的；
（八）使用依法扣留的车辆的；
（九）当场收取罚款不开具罚款收据或者不如实填写罚款额的；
（十）徇私舞弊，不公正处理交通事故的；
（十一）故意刁难，拖延办理机动车牌证的；
（十二）非执行紧急任务时使用警报器、标志灯具的；
（十三）违反规定拦截、检查正常行驶的车辆的；
（十四）非执行紧急公务时拦截搭乘机动车的；
（十五）不履行法定职责的。
公安机关交通管理部门有前款所列行为之一的，对直接负责的主管人员和其他直接责任人员给予相应的行政处分。
列举情形之一 · 「交通警察有下列行为之一的，依法给予行政处分：」
-/
def check_cd73cbb174f5_90 := review .alternative 15
theorem rule_cd73cbb174f5_90 (xs : List Item) :
    check_cd73cbb174f5_90 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_cd73cbb174f5_90 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_cd73cbb174f5_90 (List.replicate 15 .no) = .clear := by decide
example : check_cd73cbb174f5_90 (List.replicate 15 .unknown) = .pending := by decide
example : check_cd73cbb174f5_90 (List.replicate 14 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
