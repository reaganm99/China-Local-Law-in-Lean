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

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文
第九条　教师应当履行下列义务：
（一）遵守宪法、法律、法规和职业道德，为人师表；
（二）全面贯彻国家的教育方针，遵守规章制度，执行学校的教学计划，履行教师聘约，完成教育教学工作任务；
（三）对学生进行宪法所确定的基本原则的教育和爱国主义、民族团结的教育，法制教育以及思想品德、文化、科学技术教育，组织、带领学生开展有益的社会活动；
（四）关心、爱护全体学生，尊重学生人格，促进学生在品德、智力、体质等方面全面发展；
（五）制止有害于学生的行为或者其他侵犯学生合法权益的行为，批评和抵制有害于学生健康成长的现象；
（六）不断提高思想政治觉悟和教育教学业务水平。
分项义务 · 「教师应当履行下列义务：」
-/
def check_76e25cb8a3bc_9 := review .obligation 6
theorem rule_76e25cb8a3bc_9 (xs : List Item) :
    check_76e25cb8a3bc_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_76e25cb8a3bc_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_76e25cb8a3bc_9 (List.replicate 6 .yes) = .clear := by decide
example : check_76e25cb8a3bc_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_76e25cb8a3bc_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文
第四条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
（三）积极参加统一组织的视察、调研活动、执法检查等履职活动；
（四）加强履职学习和调查研究，不断提高执行代表职务的能力；
（五）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（六）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（七）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_2b47bed82cb9_4 := review .obligation 7
theorem rule_2b47bed82cb9_4 (xs : List Item) :
    check_2b47bed82cb9_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2b47bed82cb9_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2b47bed82cb9_4 (List.replicate 7 .yes) = .clear := by decide
example : check_2b47bed82cb9_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b47bed82cb9_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文
第五十五条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会报告：」
-/
def check_2b47bed82cb9_55 := review .alternative 2
theorem rule_2b47bed82cb9_55 (xs : List Item) :
    check_2b47bed82cb9_55 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2b47bed82cb9_55 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2b47bed82cb9_55 (List.replicate 2 .no) = .clear := by decide
example : check_2b47bed82cb9_55 (List.replicate 2 .unknown) = .pending := by decide
example : check_2b47bed82cb9_55 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第十一条　县级和乡级选举委员会履行下列职责：
（一）主持本级人民代表大会代表的选举；
（二）确定选举日期；
（三）制定本行政区域选举工作方案、预选办法、选举办法，培训选举工作人员，部署、宣传、检查、指导选举工作；
（四）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（五）进行选民登记，审查选民资格，公布选民名单，印发选民证，受理对于选民名单不同意见的申诉，并作出决定；
（六）了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（七）监制选票和制定投票办法，主持投票选举，确定选举结果是否有效，公布当选代表名单，颁发代表当选证书；
（八）法律规定的其他职责。
选举委员会应当及时公布选举信息。选举工作结束后，做好选票、统计报表和文书资料的整理归档工作，并作出选举工作的总结报告。
分项义务 · 「县级和乡级选举委员会履行下列职责：」
-/
def check_9dd5f7b353fc_11 := review .obligation 8
theorem rule_9dd5f7b353fc_11 (xs : List Item) :
    check_9dd5f7b353fc_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9dd5f7b353fc_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9dd5f7b353fc_11 (List.replicate 8 .yes) = .clear := by decide
example : check_9dd5f7b353fc_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_9dd5f7b353fc_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第二十条　承包方应当按照承包合同的约定利用土地，依法维持土地的农业用途，不得实施下列行为：
（一）闲置、荒芜耕地；
（二）占用永久基本农田发展林果业和挖塘养鱼等；
（三）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等；
（四）违规占用耕地绿化造林、挖湖造景等；
（五）毁林开垦、开垦草原；
（六）法律、法规禁止的其他改变土地农业用途或者破坏土地的行为。
发包方发现承包方存在以上行为的，应当及时制止，并向乡镇人民政府或者县（市、区）人民政府农业农村、林业和草原、自然资源主管部门报告。
县级以上地方人民政府应当严格控制承包耕地转为林地、草地、园地等其他农用地，根据粮食和重要农产品保供目标任务，加强对承包耕地种植用途管控，落实耕地利用优先序，调整优化种植结构。
分项禁止 · 「承包方应当按照承包合同的约定利用土地，依法维持土地的农业用途，不得实施下列行为：」
-/
def check_80fe59cdfa5f_20 := review .prohibition 6
theorem rule_80fe59cdfa5f_20 (xs : List Item) :
    check_80fe59cdfa5f_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_80fe59cdfa5f_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_80fe59cdfa5f_20 (List.replicate 6 .no) = .clear := by decide
example : check_80fe59cdfa5f_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_80fe59cdfa5f_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第十二条　公安机关作为反恐怖主义工作领导机构成员单位，同时履行下列工作职责：
（一）指导和督促有关部门做好反恐怖主义安全防范工作，会同有关部门指导和督促重点目标的管理单位落实反恐怖主义安全防范措施；
（二）开展日常巡逻防控，加强对重点目标的巡逻、检查；
（三）开展反恐怖主义情报信息的搜集、分析、研判，通报、预警恐怖事件风险；
（四）预防、制止恐怖主义违法犯罪活动，开展涉嫌恐怖活动的调查、恐怖事件的立案侦查；
（五）开展恐怖事件的应对处置；
（六）依法应当履行的其他职责。
分项义务 · 「公安机关作为反恐怖主义工作领导机构成员单位，同时履行下列工作职责：」
-/
def check_2734ba00ba2a_12 := review .obligation 6
theorem rule_2734ba00ba2a_12 (xs : List Item) :
    check_2734ba00ba2a_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2734ba00ba2a_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2734ba00ba2a_12 (List.replicate 6 .yes) = .clear := by decide
example : check_2734ba00ba2a_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_2734ba00ba2a_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第三十一条　重点目标的管理单位除应当履行《中华人民共和国反恐怖主义法》第三十二条规定的职责外，还应当履行下列职责：
（一）建立工作档案，并按照公安机关的要求将重要信息数据及其变更情况及时报告公安机关；
（二）在规划、建设重点目标时，将反恐怖主义安全防范纳入风险评估重要内容；
（三）高风险情况下，按照规定启动应急响应机制，提升重点目标安全防范等级；
（四）及时向公安机关和有关部门报告重点目标的反恐怖主义工作责任人员、机构变更和重大基础设施改造等情况；
（五）依法应当履行的其他职责。
分项义务 · 「重点目标的管理单位除应当履行《中华人民共和国反恐怖主义法》第三十二条规定的职责外，还应当履行下列职责：」
-/
def check_2734ba00ba2a_31 := review .obligation 5
theorem rule_2734ba00ba2a_31 (xs : List Item) :
    check_2734ba00ba2a_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2734ba00ba2a_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2734ba00ba2a_31 (List.replicate 5 .yes) = .clear := by decide
example : check_2734ba00ba2a_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_2734ba00ba2a_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第五十七条　有下列情形之一的，农村村民的宅基地申请不予批准：
（一）除实施国土空间规划进行村庄、集镇改造等国家和省规定的情形外，宅基地面积已达到规定标准，再申请新宅基地的；
（二）出卖、出租、赠与住宅后，再申请宅基地的；
（三）以所有家庭成员作为一户申请批准宅基地后，不具备分户条件而以分户为由申请宅基地的；
（四）法律、法规规定的不符合申请宅基地条件的其他情形。
农村村民申请宅基地的具体条件，由市（州）、县（市、区）人民政府制定。
列举情形之一 · 「有下列情形之一的，农村村民的宅基地申请不予批准：」
-/
def check_151546df6503_57 := review .alternative 4
theorem rule_151546df6503_57 (xs : List Item) :
    check_151546df6503_57 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_151546df6503_57 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_151546df6503_57 (List.replicate 4 .no) = .clear := by decide
example : check_151546df6503_57 (List.replicate 4 .unknown) = .pending := by decide
example : check_151546df6503_57 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第十九条　村民代表应当向其推选户或者村民小组负责，接受村民监督，并履行下列职责：
（一）参加村民代表会议，讨论决定村民会议授权的事项；
（二）联系其推选户或者村民小组，反映推选户或者村民小组的意见和建议；
（三）向推选户或者村民小组传达村民代表会议决定，并动员村民遵守和执行；
（四）村民自治章程、村规民约中规定的其他职责。
分项义务 · 「村民代表应当向其推选户或者村民小组负责，接受村民监督，并履行下列职责：」
-/
def check_e485c6895669_19 := review .obligation 4
theorem rule_e485c6895669_19 (xs : List Item) :
    check_e485c6895669_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e485c6895669_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e485c6895669_19 (List.replicate 4 .yes) = .clear := by decide
example : check_e485c6895669_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_e485c6895669_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第二十四条　村民小组组长应当履行下列职责：
（一）传达、执行村民委员会下达的有关决定和工作任务；
（二）召集村民小组会议讨论决定本实施办法第二十二条规定的事项；
（三）执行村民小组会议的决定；
（四）带领并组织本组村民依法开展多种形式的经济活动；
（五）定期向村民小组会议报告本组年度工作和财务收支情况；
（六）向村民委员会或者乡、民族乡、镇人民政府反映本组村民的意见和要求；
（七）法律规定的其他职责。
分项义务 · 「村民小组组长应当履行下列职责：」
-/
def check_e485c6895669_24 := review .obligation 7
theorem rule_e485c6895669_24 (xs : List Item) :
    check_e485c6895669_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e485c6895669_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e485c6895669_24 (List.replicate 7 .yes) = .clear := by decide
example : check_e485c6895669_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_e485c6895669_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第三十条　村务监督机构及其成员应当履行下列职责：
（一）监督村民会议和村民代表会议决议、决定的执行情况；
（二）监督村民委员会民主决策程序的执行情况；
（三）监督村民自治章程、村规民约的执行情况；
（四）监督村民委员会等村级组织依法履行职责的情况；
（五）监督村务公开制度的执行情况；
（六）监督村级资源、资产、资金管理情况；
（七）监督村、组工程项目招投标、预决算、建设施工、质量标准的实施情况；
（八）监督扶贫政策措施、扶贫资金、扶贫项目的落实情况；
（九）监督惠农政策措施的落实情况；
（十）对村民委员会职责范围内的工作提出意见与建议，并督促村民委员会研究处理；
（十一）对村民委员会违反宪法、法律、法规和国家政策以及村民自治章程、村规民约的行为，提请村民会议或者村民代表会议撤销或者变更，或者向乡、民族乡、镇的人民政府反映；
（十二）主动收集和认真受理村民对村务管理的意见和建议，并督促村民委员会及时办理并回复；
（十三）监督涉及本村村民利益或者村民普遍关心的其他有关事项。
分项义务 · 「村务监督机构及其成员应当履行下列职责：」
-/
def check_e485c6895669_30 := review .obligation 13
theorem rule_e485c6895669_30 (xs : List Item) :
    check_e485c6895669_30 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_e485c6895669_30 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_e485c6895669_30 (List.replicate 13 .yes) = .clear := by decide
example : check_e485c6895669_30 (List.replicate 13 .unknown) = .pending := by decide
example : check_e485c6895669_30 (List.replicate 12 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第三条　县级以上地方人民政府应当履行下列职责：
（一）制定、完善并组织落实道路交通安全管理规划，保障道路交通安全工作与经济社会发展相适应，为道路交通安全工作创造良好的社会环境；
（二）建立健全道路交通安全责任制和应急机制，将道路交通安全工作纳入社会管理综合治理考核范围；
（三）组织相关主管部门对新建、改建、扩建的城镇道路沿线建设项目进行交通影响评价；
（四）组织协调相关主管部门处理重大道路交通隐患和突出问题；
（五）组织开展道路交通安全宣传教育，表彰奖励在道路交通安全工作中有突出贡献的单位与个人。
乡镇人民政府、城市街道办事处应当建立健全基层交通安全协助机制，督促有关单位落实道路交通安全责任制，做好本辖区内的道路交通安全工作。
分项义务 · 「县级以上地方人民政府应当履行下列职责：」
-/
def check_89eb25c392be_3 := review .obligation 5
theorem rule_89eb25c392be_3 (xs : List Item) :
    check_89eb25c392be_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89eb25c392be_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89eb25c392be_3 (List.replicate 5 .yes) = .clear := by decide
example : check_89eb25c392be_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_89eb25c392be_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第四条　县级以上地方人民政府公安机关交通管理部门负责本辖区内的道路交通安全工作，依法履行下列职责：
（一）维护道路交通安全和秩序；
（二）查处道路交通安全违法行为；
（三）预防和处理道路交通事故；
（四）管理相关车辆和驾驶人；
（五）配合监管道路交通安全设施；
（六）其他法定职责。
没有设立公安机关交通管理机构的乡镇，公安机关派出所应当维护本辖区内的道路交通安全和秩序。
分项义务 · 「县级以上地方人民政府公安机关交通管理部门负责本辖区内的道路交通安全工作，依法履行下列职责：」
-/
def check_89eb25c392be_4 := review .obligation 6
theorem rule_89eb25c392be_4 (xs : List Item) :
    check_89eb25c392be_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_89eb25c392be_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_89eb25c392be_4 (List.replicate 6 .yes) = .clear := by decide
example : check_89eb25c392be_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_89eb25c392be_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第十三条　机动车在道路上行驶应当遵守下列规定：
（一）禁止改装、加装外部照明、信号装置以及其他影响道路交通安全设施功能的装置；除法律法规另有规定外，不得设置影响交通安全的活动广告或者播放广告；
（二）号牌变形、残缺、退色或者字迹模糊的，及时申请换领；号牌不得故意遮挡、污损；除临时行驶车号牌和临时入境车辆号牌外，号牌使用规范的固封装置，禁止使用可变式、遮挡式等号牌装置；
（三）机动车加装压缩天然气或者其他燃料装置的，持法定机构出具的改装合格证明依法办理备案登记，并对加装装置定期检验；
（四）机动车前后风窗玻璃不得粘贴或者悬挂、放置遮挡驾驶人视线的文字、图案或者物品；七座以上载客汽车车窗玻璃的可见光透视比不得少于50%，不得张贴有不透明或者带任何镜面反光材料的色纸或者隔热纸；
（五）除摩托车外的其他机动车，配备有效灭火器和符合国家相关标准的故障车警告标志牌；
（六）不得擅自改变行驶证核定的座位数。
分项义务 · 「机动车在道路上行驶应当遵守下列规定：」
-/
def check_89eb25c392be_13 := review .obligation 6
theorem rule_89eb25c392be_13 (xs : List Item) :
    check_89eb25c392be_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_89eb25c392be_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_89eb25c392be_13 (List.replicate 6 .yes) = .clear := by decide
example : check_89eb25c392be_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_89eb25c392be_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第三十九条　机动车变更车道应当遵守下列规定：
（一）提前开启转向灯；
（二）不得影响所借车道上的车辆或者行人正常与优先通行；
（三）不得一次连续变更两条以上或者频繁变更机动车道；
（四）左右两侧车辆向同一车道变更时，左侧车辆让右侧车辆先行变更。
分项义务 · 「机动车变更车道应当遵守下列规定：」
-/
def check_89eb25c392be_39 := review .obligation 4
theorem rule_89eb25c392be_39 (xs : List Item) :
    check_89eb25c392be_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89eb25c392be_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89eb25c392be_39 (List.replicate 4 .yes) = .clear := by decide
example : check_89eb25c392be_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_89eb25c392be_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第四十一条　机动车不得在设有禁停标志、标线和依法禁止停车的路段临时停车。机动车在道路上临时停车应当遵守下列规定：
（一）按顺行方向停车，车身距道路边缘不超过30厘米；
（二）夜间须开启危险报警闪光灯、示廓灯和后位灯；
（三）驾驶人不得离开车辆，妨碍交通时应当迅速驶离；
（四）公交汽车按序、单排进出站点上下乘客。
分项义务 · 「机动车在道路上临时停车应当遵守下列规定：」
-/
def check_89eb25c392be_41 := review .obligation 4
theorem rule_89eb25c392be_41 (xs : List Item) :
    check_89eb25c392be_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89eb25c392be_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89eb25c392be_41 (List.replicate 4 .yes) = .clear := by decide
example : check_89eb25c392be_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_89eb25c392be_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文
第十九条　生产者、销售者对其生产、销售的产品质量负责。产品质量必须符合下列要求：
（一）不存在危及人身、财产安全的不合理的危险，有保障人体健康，人身、财产安全的国家标准、行业标准的，应当符合该标准；
（二）具备产品应当具备的使用性能，但对产品存在使用性能的瑕疵作出说明的除外；
（三）符合在产品或者其包装上注明采用的产品标准，符合以产品说明、实物样品等方式表明的质量状况。
分项义务 · 「产品质量必须符合下列要求：」
-/
def check_cbb4cd943c9c_19 := review .obligation 3
theorem rule_cbb4cd943c9c_19 (xs : List Item) :
    check_cbb4cd943c9c_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cbb4cd943c9c_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cbb4cd943c9c_19 (List.replicate 3 .yes) = .clear := by decide
example : check_cbb4cd943c9c_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_cbb4cd943c9c_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文
第十条　人民调解委员会委员和人民调解员应当具备下列条件：
（一）公道正派、品行良好、群众公认，热心公益事业；
（二）具有一定的法律知识和政策水平；
（三）熟悉当地社情民意，善于做群众工作。
人民调解员产生后，应当由人民调解委员会报所在地县级司法行政部门备案。
分项义务 · 「人民调解委员会委员和人民调解员应当具备下列条件：」
-/
def check_93e482a949c5_10 := review .obligation 3
theorem rule_93e482a949c5_10 (xs : List Item) :
    check_93e482a949c5_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_93e482a949c5_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_93e482a949c5_10 (List.replicate 3 .yes) = .clear := by decide
example : check_93e482a949c5_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_93e482a949c5_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文
第二十一条　人民调解员调解矛盾纠纷，不得有下列行为：
（一）徇私舞弊，偏袒一方当事人；
（二）压制、侮辱、处罚、打击报复当事人；
（三）泄露国家秘密、商业秘密或者个人隐私；
（四）索取、收受当事人财物或者谋取其他不正当利益；
（五）损害当事人合法权益；
（六）其他违反调解相关规定的行为。
违反上述规定的，由司法行政部门或者人民调解委员会予以纠正，触犯法律的，依法追究其法律责任。
分项禁止 · 「人民调解员调解矛盾纠纷，不得有下列行为：」
-/
def check_93e482a949c5_21 := review .prohibition 6
theorem rule_93e482a949c5_21 (xs : List Item) :
    check_93e482a949c5_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_93e482a949c5_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_93e482a949c5_21 (List.replicate 6 .no) = .clear := by decide
example : check_93e482a949c5_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_93e482a949c5_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文
第十六条　县级以上地方人民政府应当合理利用土地资源，向市场主体供应国有建设用地应当符合下列要求：
（一）征收（拆迁）安置补偿落实到位；
（二）没有法律、经济纠纷；
（三）土地权利清晰并已注销原土地使用证；
（四）规划条件明确；
（五）具备动工开发基本条件。
未按照国有建设用地使用权有偿使用合同或者划拨决定书确定的期限、条件将土地交付给国有建设用地使用权人，致使项目不具备动工开发条件的，应当依法承担相应法律责任。
分项义务 · 「县级以上地方人民政府应当合理利用土地资源，向市场主体供应国有建设用地应当符合下列要求：」
-/
def check_09cb5b8524e2_16 := review .obligation 5
theorem rule_09cb5b8524e2_16 (xs : List Item) :
    check_09cb5b8524e2_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_09cb5b8524e2_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_09cb5b8524e2_16 (List.replicate 5 .yes) = .clear := by decide
example : check_09cb5b8524e2_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_09cb5b8524e2_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文
第二条　本省行政区域内传统村落的保护发展，适用本条例。
本条例所称传统村落，是指村落形成年代久远，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值，能较完整体现传统风貌、民族或者地域文化特色，并列入中国传统村落名录和四川传统村落名录的村落，包括自然村和行政村。
地域和事项 · 「本省行政区域内传统村落的保护发展，适用本条例。」
-/
def domain_2faf9ab3acd2_2 : Domain := ⟨"四川省", "", "传统村落的保护发展", false⟩
def check_2faf9ab3acd2_2 := route domain_2faf9ab3acd2_2
theorem rule_2faf9ab3acd2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2faf9ab3acd2_2 p c fact other = .included ↔ territory domain_2faf9ab3acd2_2 p c ∧
    fact domain_2faf9ab3acd2_2.subject = .yes ∧ (domain_2faf9ab3acd2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2faf9ab3acd2_2 p c fact other
example : check_2faf9ab3acd2_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_2faf9ab3acd2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2faf9ab3acd2_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文
第五十一条　读者在公共图书馆内应当遵守下列规定：
（一）依法合理利用资源，尊重知识产权；
（二）爱护文献信息和设施设备，不得损毁、丢失；
（三）妥善保管并按照规定期限归还所借馆藏文献信息；
（四）遵守公共秩序，不得追逐打闹、高声喧哗等干扰、影响其他读者；
（五）遵守公共图书馆的其他规章制度。
对破坏公共图书馆文献信息、设施设备，或者扰乱公共图书馆秩序的，公共图书馆工作人员有权予以劝阻、制止；经劝阻、制止无效的，公共图书馆可以停止为其提供服务。
分项义务 · 「读者在公共图书馆内应当遵守下列规定：」
-/
def check_34b61cae5968_51 := review .obligation 5
theorem rule_34b61cae5968_51 (xs : List Item) :
    check_34b61cae5968_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_34b61cae5968_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_34b61cae5968_51 (List.replicate 5 .yes) = .clear := by decide
example : check_34b61cae5968_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_34b61cae5968_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文
第二条　本条例适用于本省行政区域内的公共文化服务及其保障活动。
地域和事项 · 「本条例适用于本省行政区域内的公共文化服务及其保障活动。」
-/
def domain_82476df2b9e5_2 : Domain := ⟨"四川省", "", "的公共文化服务及其保障活动", false⟩
def check_82476df2b9e5_2 := route domain_82476df2b9e5_2
theorem rule_82476df2b9e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_82476df2b9e5_2 p c fact other = .included ↔ territory domain_82476df2b9e5_2 p c ∧
    fact domain_82476df2b9e5_2.subject = .yes ∧ (domain_82476df2b9e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_82476df2b9e5_2 p c fact other
example : check_82476df2b9e5_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_82476df2b9e5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_82476df2b9e5_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文
第十七条　内部审计机构应当按照国家有关规定和本单位的要求履行下列职责：
（一）对本单位及所属单位贯彻落实国家重大政策措施情况进行审计；
（二）对本单位及所属单位发展规划、战略决策、重大措施以及年度业务计划执行情况进行审计；
（三）对本单位及所属单位的财政收支、财务收支和固定资产投资项目进行审计；
（四）对本单位及所属单位的自然资源资产管理和生态环境保护责任的履行情况进行审计；
（五）对本单位及所属单位的境外机构、境外资产和境外经济活动进行审计；
（六）对本单位及所属单位的经济管理和效益情况、内部控制和风险管理情况进行审计；
（七）对本单位内部管理的领导人员履行经济责任情况进行审计；
（八）办理本单位要求办理的其他内部审计事项，协助本单位主要负责人督促落实审计发现问题的整改工作；
（九）对本单位所属单位的内部审计工作进行指导、监督和管理；
（十）法律法规和国家规定的其他审计职责。
分项义务 · 「内部审计机构应当按照国家有关规定和本单位的要求履行下列职责：」
-/
def check_d6cd9254226c_17 := review .obligation 10
theorem rule_d6cd9254226c_17 (xs : List Item) :
    check_d6cd9254226c_17 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d6cd9254226c_17 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d6cd9254226c_17 (List.replicate 10 .yes) = .clear := by decide
example : check_d6cd9254226c_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_d6cd9254226c_17 (List.replicate 9 .no) = .wrongCount := by decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文
第三十三条　审计机关应当加强对内部审计工作的业务指导和监督，并履行下列职责：
（一）起草、制定内部审计工作有关制度；
（二）推动单位建立健全内部审计制度；
（三）指导单位统筹安排内部审计计划，突出审计重点；
（四）监督单位内部审计职责履行情况，检查和评价单位的内部审计工作；
（五）总结、推广内部审计工作的先进经验，按照国家有关规定对内部审计工作成效显著的单位和个人予以表彰、奖励；
（六）加强对内部审计自律组织的政策和业务指导；
（七）法律法规规定的其他职责。
分项义务 · 「审计机关应当加强对内部审计工作的业务指导和监督，并履行下列职责：」
-/
def check_d6cd9254226c_33 := review .obligation 7
theorem rule_d6cd9254226c_33 (xs : List Item) :
    check_d6cd9254226c_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d6cd9254226c_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d6cd9254226c_33 (List.replicate 7 .yes) = .clear := by decide
example : check_d6cd9254226c_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_d6cd9254226c_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第二条　本省行政区域内的农村集体经济组织及其经营管理活动，适用本条例。
地域和事项 · 「本省行政区域内的农村集体经济组织及其经营管理活动，适用本条例。」
-/
def domain_54a20cbc41e7_2 : Domain := ⟨"四川省", "", "的农村集体经济组织及其经营管理活动", false⟩
def check_54a20cbc41e7_2 := route domain_54a20cbc41e7_2
theorem rule_54a20cbc41e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54a20cbc41e7_2 p c fact other = .included ↔ territory domain_54a20cbc41e7_2 p c ∧
    fact domain_54a20cbc41e7_2.subject = .yes ∧ (domain_54a20cbc41e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54a20cbc41e7_2 p c fact other
example : check_54a20cbc41e7_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_54a20cbc41e7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54a20cbc41e7_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第十二条　农村集体经济组织成员应当履行下列义务：
（一）遵守本集体经济组织章程和各项规章制度，执行成员大会和理事会的决议；
（二）维护本集体经济组织合法权益；
（三）参与本集体经济组织公益服务活动；
（四）法律、法规和组织章程规定的其他义务。
分项义务 · 「农村集体经济组织成员应当履行下列义务：」
-/
def check_54a20cbc41e7_12 := review .obligation 4
theorem rule_54a20cbc41e7_12 (xs : List Item) :
    check_54a20cbc41e7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_54a20cbc41e7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_54a20cbc41e7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_54a20cbc41e7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_54a20cbc41e7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第十九条　申请设置医疗机构，应当提交下列文件：
（一）设置申请书；
（二）设置可行性研究报告；
（三）选址报告和建筑设计平面图。
分项义务 · 「申请设置医疗机构，应当提交下列文件：」
-/
def check_c250768a7f1e_19 := review .obligation 3
theorem rule_c250768a7f1e_19 (xs : List Item) :
    check_c250768a7f1e_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c250768a7f1e_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c250768a7f1e_19 (List.replicate 3 .yes) = .clear := by decide
example : check_c250768a7f1e_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_c250768a7f1e_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文
第二条　本条例适用于本省行政区域内华侨合法权益的保护。
地域和事项 · 「本条例适用于本省行政区域内华侨合法权益的保护。」
-/
def domain_3b792411e3e0_2 : Domain := ⟨"四川省", "", "华侨合法权益的保护", false⟩
def check_3b792411e3e0_2 := route domain_3b792411e3e0_2
theorem rule_3b792411e3e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b792411e3e0_2 p c fact other = .included ↔ territory domain_3b792411e3e0_2 p c ∧
    fact domain_3b792411e3e0_2.subject = .yes ∧ (domain_3b792411e3e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b792411e3e0_2 p c fact other
example : check_3b792411e3e0_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_3b792411e3e0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b792411e3e0_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文
第二条　本省行政区域内的机关、人民团体、企业事业单位、其他社会组织和公民依法履行反间谍安全防范责任和义务，以及国家安全机关等部门组织实施的反间谍安全防范工作，适用本条例。
地域和事项 · 「本省行政区域内的机关、人民团体、企业事业单位、其他社会组织和公民依法履行反间谍安全防范责任和义务，以及国家安全机关等部门组织实施的反间谍安全防范工作，适用本条例。」
-/
def domain_32913db28e93_2 : Domain := ⟨"四川省", "", "的机关、人民团体、企业事业单位、其他社会组织和公民依法履行反间谍安全防范责任和义务，以及国家安全机关等部门组织实施的反间谍安全防范工作", false⟩
def check_32913db28e93_2 := route domain_32913db28e93_2
theorem rule_32913db28e93_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32913db28e93_2 p c fact other = .included ↔ territory domain_32913db28e93_2 p c ∧
    fact domain_32913db28e93_2.subject = .yes ∧ (domain_32913db28e93_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32913db28e93_2 p c fact other
example : check_32913db28e93_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_32913db28e93_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32913db28e93_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文
第十七条　在反间谍安全防范工作中，国家安全机关应当履行下列职责：
（一）指导和监督机关、人民团体、企业事业单位、其他社会组织和公民履行反间谍安全防范义务；
（二）会同有关部门和单位建立健全反间谍安全防范协作机制，分析研究间谍窃密风险，完善反间谍安全防范措施；
（三）依法开展反间谍安全防范工作检查检测，督促有关部门和单位整改安全隐患；
（四）为有关部门和单位开展反间谍安全防范工作提供专业支持；
（五）其他依法应当履行的反间谍安全防范职责。
分项义务 · 「在反间谍安全防范工作中，国家安全机关应当履行下列职责：」
-/
def check_32913db28e93_17 := review .obligation 5
theorem rule_32913db28e93_17 (xs : List Item) :
    check_32913db28e93_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_32913db28e93_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_32913db28e93_17 (List.replicate 5 .yes) = .clear := by decide
example : check_32913db28e93_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_32913db28e93_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第二十九条　有下列情形之一的，可以申请对古树名木进行移植，实行异地保护：
（一）原生长环境发生改变不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）古树名木可能对公众生命安全造成危害，且无法采取防护措施消除隐患的；
（三）因国家和省重点建设项目确实无法避让且无法对古树名木进行有效保护的。
移植古树名木应当制定移植方案，落实移植、养护费用，并按照有关法律、法规的规定审批。
列举情形之一 · 「有下列情形之一的，可以申请对古树名木进行移植，实行异地保护：」
-/
def check_b4d576b45b1a_29 := review .alternative 3
theorem rule_b4d576b45b1a_29 (xs : List Item) :
    check_b4d576b45b1a_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b4d576b45b1a_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b4d576b45b1a_29 (List.replicate 3 .no) = .clear := by decide
example : check_b4d576b45b1a_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_b4d576b45b1a_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第三十一条　有下列情形之一的，可以申请对古树名木进行砍伐：
（一）符合本条例第二十九条第一款第二项、第三项的规定，且树种生物学特性特殊，现有技术手段不能移植成活的；
（二）感染松材线虫等传播性有害生物，且不可防治的。
砍伐古树名木应当制定砍伐方案，并按照有关法律、法规的规定审批。
列举情形之一 · 「有下列情形之一的，可以申请对古树名木进行砍伐：」
-/
def check_b4d576b45b1a_31 := review .alternative 2
theorem rule_b4d576b45b1a_31 (xs : List Item) :
    check_b4d576b45b1a_31 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_b4d576b45b1a_31 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_b4d576b45b1a_31 (List.replicate 2 .no) = .clear := by decide
example : check_b4d576b45b1a_31 (List.replicate 2 .unknown) = .pending := by decide
example : check_b4d576b45b1a_31 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第十四条　司法鉴定机构应当履行下列职责：
（一）建立健全司法鉴定执业、收费、鉴定材料、业务档案、投诉处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指定司法鉴定人并组织实施司法鉴定；
（三）管理本机构人员，监督司法鉴定人执业活动；
（四）接受司法行政部门监督检查，按照要求提供有关材料；
（五）协助、配合司法行政部门和其他有关部门调查、处理涉及本机构的投诉、举报；
（六）执行司法鉴定收费管理规定；
（七）组织本机构人员的业务培训；
（八）依法承担保密义务；
（九）法律、法规规定的其他职责。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_7268988f6dfc_14 := review .obligation 9
theorem rule_7268988f6dfc_14 (xs : List Item) :
    check_7268988f6dfc_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7268988f6dfc_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7268988f6dfc_14 (List.replicate 9 .yes) = .clear := by decide
example : check_7268988f6dfc_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_7268988f6dfc_14 (List.replicate 8 .no) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第二十一条　司法鉴定人有下列情形之一的，省司法行政部门应当依法办理注销登记手续：
（一）依法申请终止司法鉴定活动的；
（二）司法鉴定人执业证有效期限届满未延续的；
（三）所在司法鉴定机构注销或者被撤销登记的；
（四）相关专业的执业资格被撤销的；
（五）有本条例第十七条第一项、第二项、第三项、第五项规定情形的；
（六）司法鉴定人死亡的；
（七）法律、法规规定的其他情形。
因前款第三项情形被注销登记的司法鉴定人，需要继续从事司法鉴定业务的，应当重新申请登记。
列举情形之一 · 「司法鉴定人有下列情形之一的，省司法行政部门应当依法办理注销登记手续：」
-/
def check_7268988f6dfc_21 := review .alternative 7
theorem rule_7268988f6dfc_21 (xs : List Item) :
    check_7268988f6dfc_21 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7268988f6dfc_21 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7268988f6dfc_21 (List.replicate 7 .no) = .clear := by decide
example : check_7268988f6dfc_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_7268988f6dfc_21 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第二十三条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指定，按照规定时限独立完成鉴定工作，并出具鉴定意见；
（二）对司法鉴定意见负责；
（三）妥善保管鉴定材料；
（四）依法出庭作证，回答与鉴定有关的询问；
（五）自觉接受司法行政部门的管理和监督、检查；
（六）参加司法鉴定教育培训；
（七）法律、法规规定的其他义务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_7268988f6dfc_23 := review .obligation 7
theorem rule_7268988f6dfc_23 (xs : List Item) :
    check_7268988f6dfc_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7268988f6dfc_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7268988f6dfc_23 (List.replicate 7 .yes) = .clear := by decide
example : check_7268988f6dfc_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_7268988f6dfc_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第二十九条　司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与诉讼当事人、鉴定事项涉及的案件有利害关系的；
（二）曾经参加过同一鉴定事项鉴定或者作为专家提供过咨询意见的；
（三）曾被聘请为有专门知识的人参与过同一鉴定事项法庭质证的；
（四）法律规定应当回避的其他情形。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定；委托人要求回避的，应当向司法鉴定机构提出，由司法鉴定机构决定。国家另有规定的，从其规定。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_7268988f6dfc_29 := review .alternative 4
theorem rule_7268988f6dfc_29 (xs : List Item) :
    check_7268988f6dfc_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7268988f6dfc_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7268988f6dfc_29 (List.replicate 4 .no) = .clear := by decide
example : check_7268988f6dfc_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_7268988f6dfc_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第三十二条　在司法鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现有本条例第二十七条第三项至第八项规定情形的；
（二）鉴定材料发生耗损，委托人不能补充提供的；
（三）委托人拒不履行司法鉴定委托书确认的委托义务，被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销鉴定委托的；
（五）委托人、诉讼当事人拒绝支付鉴定费用的；
（六）因不可抗力致使鉴定无法继续进行的；
（七）其他需要终止鉴定的情形。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退还鉴定材料。
列举情形之一 · 「在司法鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_7268988f6dfc_32 := review .alternative 7
theorem rule_7268988f6dfc_32 (xs : List Item) :
    check_7268988f6dfc_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7268988f6dfc_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7268988f6dfc_32 (List.replicate 7 .no) = .clear := by decide
example : check_7268988f6dfc_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_7268988f6dfc_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第三十三条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_7268988f6dfc_33 := review .alternative 3
theorem rule_7268988f6dfc_33 (xs : List Item) :
    check_7268988f6dfc_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7268988f6dfc_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7268988f6dfc_33 (List.replicate 3 .no) = .clear := by decide
example : check_7268988f6dfc_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_7268988f6dfc_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第二十七条　有下列情形之一的，不得担任评标委员会成员：
（一）投标人的主要负责人及其近亲属；
（二）项目主管部门或者行政主管部门的人员；
（三）与投标人有经济利益关系，可能影响对投标公正评审的；
（四）在招标、评标以及其他与招标投标有关的活动中有过违法行为的。
评标委员会成员有前款规定情形之一的，应当主动提出回避。不主动提出回避的，招标人或行政主管部门一经发现，应立即终止其参加评标。
列举情形之一 · 「有下列情形之一的，不得担任评标委员会成员：」
-/
def check_14484e8f536d_27 := review .alternative 4
theorem rule_14484e8f536d_27 (xs : List Item) :
    check_14484e8f536d_27 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_14484e8f536d_27 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_14484e8f536d_27 (List.replicate 4 .no) = .clear := by decide
example : check_14484e8f536d_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_14484e8f536d_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文
第二条　本条例适用于本省行政区域内的土地监察工作。
本条例所称土地监察，是指县级以上国土资源行政主管部门及其土地监察队依法对下级人民政府及其国土资源行政主管部门实施土地管理法律、法规、规章的行为和公民、法人、其他组织遵守土地管理法律、法规、规章的情况进行监督检查，并对违法者依法进行查处的行政执法活动。
地域和事项 · 「本条例适用于本省行政区域内的土地监察工作。」
-/
def domain_adafe324f6f5_2 : Domain := ⟨"四川省", "", "的土地监察工作", false⟩
def check_adafe324f6f5_2 := route domain_adafe324f6f5_2
theorem rule_adafe324f6f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_adafe324f6f5_2 p c fact other = .included ↔ territory domain_adafe324f6f5_2 p c ∧
    fact domain_adafe324f6f5_2.subject = .yes ∧ (domain_adafe324f6f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_adafe324f6f5_2 p c fact other
example : check_adafe324f6f5_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_adafe324f6f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_adafe324f6f5_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文
第四十七条　建设用地有下列情形之一的，土地使用权人应当按照国家、省有关规定开展土壤污染状况调查：
（一）有色和黑色金属矿采选、有色和黑色金属冶炼、石油和天然气开采、石油加工、化学原料和化学制品制造、汽车制造以及铅蓄电池、焦化、电镀、制革、电子废弃物拆解、垃圾焚烧等行业企业关停、搬迁的；
（二）垃圾填埋场、污泥处置场和从事过危险废物贮存、利用、处置活动的场所关闭或者封场的；
（三）土壤污染防治重点监管单位的生产经营用地用途拟变更或者土地使用权拟收回、转让的；
（四）用途变更为居住、公共管理与公共服务用地的；
（五）对土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
（六）法律、法规规定的其他情形。
前款第三项的土壤污染状况调查报告应当作为不动产登记资料送交地方人民政府不动产登记机构，并报地方人民政府生态环境主管部门备案。
土壤污染状况调查报告应当报地方人民政府生态环境主管部门，由地方人民政府生态环境主管部门会同自然资源主管部门组织评审。
土地使用权已收回但尚未完成土壤污染状况调查的，由县级以上地方人民政府在供地前组织完成调查，土壤污染责任人为原土地使用权人的，所需费用由原土地使用权人承担。
列举情形之一 · 「建设用地有下列情形之一的，土地使用权人应当按照国家、省有关规定开展土壤污染状况调查：」
-/
def check_bc2c28dcaf05_47 := review .alternative 6
theorem rule_bc2c28dcaf05_47 (xs : List Item) :
    check_bc2c28dcaf05_47 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_bc2c28dcaf05_47 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_bc2c28dcaf05_47 (List.replicate 6 .no) = .clear := by decide
example : check_bc2c28dcaf05_47 (List.replicate 6 .unknown) = .pending := by decide
example : check_bc2c28dcaf05_47 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文
第五条　省人民政府地方志工作机构统筹规划、组织协调、督促指导全省地方志工作。
县级以上地方人民政府负责地方志工作的机构主管本行政区域内的地方志工作，履行下列职责：
（一）执行有关地方志工作的法律、法规、规章并监督其实施；
（二）组织、指导、督促和检查地方志工作；
（三）拟定地方志工作规划和编纂方案；
（四）组织编纂地方志书、地方综合年鉴和其他相关地情文献；
（五）收集、整理、保存地方志文献及相关地情文献资料，组织整理旧志，推动方志理论研究；
（六）组织开发利用地方志资源。
分项义务 · 「县级以上地方人民政府负责地方志工作的机构主管本行政区域内的地方志工作，履行下列职责：」
-/
def check_aae3b2e48026_5 := review .obligation 6
theorem rule_aae3b2e48026_5 (xs : List Item) :
    check_aae3b2e48026_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aae3b2e48026_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aae3b2e48026_5 (List.replicate 6 .yes) = .clear := by decide
example : check_aae3b2e48026_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_aae3b2e48026_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第六十六条　有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城镇体系规划、城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院、省人民政府批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）发生地震、泥石流等重大自然灾害确需修改规划的；
（六）原规划审批机关认为应当修改规划的其他情形。
修改城镇体系规划、城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；修改涉及城市、镇总体规划强制性内容的，组织编制机关应当依照本条例第二十六条规定征求专家和公众的意见，并向原审批机关提出专题报告，经同意后，方可编制修改方案。
修改后的城镇体系规划、城市总体规划、镇总体规划，应当依照本条例第十条、第十一条、第十二条和第十四条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城镇体系规划、城市总体规划、镇总体规划：」
-/
def check_8797dac80494_66 := review .alternative 6
theorem rule_8797dac80494_66 (xs : List Item) :
    check_8797dac80494_66 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8797dac80494_66 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8797dac80494_66 (List.replicate 6 .no) = .clear := by decide
example : check_8797dac80494_66 (List.replicate 6 .unknown) = .pending := by decide
example : check_8797dac80494_66 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第六十七条　控制性详细规划经批准后不得擅自修改。有下列情形之一，应当由组织编制机关对修改的必要性进行论证，征求规划地段内利害关系人的意见，向原审批机关提出专题报告，经原批准机关同意后，依照本条例第十八条规定的审批程序报批：
（一）城市、镇总体规划发生变更，对控制性详细规划控制区域的功能与布局产生重大影响的；
（二）重大建设工程对控制性详细规划控制地块的功能与布局产生重大影响的；
（三）经组织编制机关论证确需修改控制性详细规划的其他情形。
控制性详细规划修改涉及城市总体规划、镇总体规划强制性内容的，应当依法先修改总体规划。
列举情形之一 · 「有下列情形之一，应当由组织编制机关对修改的必要性进行论证，征求规划地段内利害关系人的意见，向原审批机关提出专题报告，经原批准机关同意后，依照本条例第十八条规定的审批程序报批：」
-/
def check_8797dac80494_67 := review .alternative 3
theorem rule_8797dac80494_67 (xs : List Item) :
    check_8797dac80494_67 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8797dac80494_67 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8797dac80494_67 (List.replicate 3 .no) = .clear := by decide
example : check_8797dac80494_67 (List.replicate 3 .unknown) = .pending := by decide
example : check_8797dac80494_67 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第十二条　城市供水水源应当优先利用地表水，严格保护地下水源。
有下列情形之一的，不得新批准取用地下水：
（一）可以利用地表水供水的；
（二）在地下水超采区域内的；
（三）在建筑物或者构筑物安全保护区内的；
（四）容易造成地下水污染的；
（五）在城市公共供水管网覆盖范围内，取用地下水用于自建设施供水的。
有条件利用地表水作供水水源的地方，对原有取用地下水作供水水源的，应当由县级以上地方人民政府制订限期关闭计划，并监督实施。
列举情形之一 · 「有下列情形之一的，不得新批准取用地下水：」
-/
def check_c9d1e62c7bd2_12 := review .alternative 5
theorem rule_c9d1e62c7bd2_12 (xs : List Item) :
    check_c9d1e62c7bd2_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c9d1e62c7bd2_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c9d1e62c7bd2_12 (List.replicate 5 .no) = .clear := by decide
example : check_c9d1e62c7bd2_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9d1e62c7bd2_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第三十八条　城市供水企业应当遵守下列规定：
（一）保障城市供水不间断供应，不得擅自停水；
（二）具备水质检测能力，供水水质应当符合国家生活饮用水卫生标准；
（三）供水管网压力符合城市供水水压标准的要求；
（四）安装的结算水表符合国家计量规定，并按照规定检定、更换和维修；
（五）按照有关城市供水服务标准，设置经营、维修服务网点，公示收费、维修的标准和期限等；
（六）按照城市供水行政主管部门和疾病预防控制部门的要求，报送有关资料。
分项义务 · 「城市供水企业应当遵守下列规定：」
-/
def check_c9d1e62c7bd2_38 := review .obligation 6
theorem rule_c9d1e62c7bd2_38 (xs : List Item) :
    check_c9d1e62c7bd2_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9d1e62c7bd2_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9d1e62c7bd2_38 (List.replicate 6 .yes) = .clear := by decide
example : check_c9d1e62c7bd2_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9d1e62c7bd2_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第十三条　居民选举委员会履行下列职责：
（一）开展选举的宣传、动员工作，解答居民提出的有关选举方面的问题；
（二）拟定选举工作实施方案和选举办法，提交居民会议或者居民代表会议讨论决定；
（三）开展对选举工作人员培训等工作；
（四）审查、登记并公布参加选举的居民名单；
（五）组织登记参加选举的居民依法产生候选人，公布候选人名单；
（六）公布选举日、投票时间、地点和选举程序；
（七）审核投票委托书，公布委托人和受委托人名单；
（八）制作或者领取选票、制作票箱，布置选举会场或者投票站；
（九）推选计票人、监票人和唱票人，主持选举大会，组织投票选举，公布选举结果，并报街道居民委员会换届选举工作指导小组备案；
（十）总结和上报选举工作情况，整理、建立、移交选举工作档案；
（十一）受理居民意见和申诉；
（十二）主持居民委员会工作移交；
（十三）负责处理其他有关选举的事项。
居民选举委员会的任期，自推选组成之日起，至新老居民委员会完成工作移交时终止。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_460ad363fe79_13 := review .obligation 13
theorem rule_460ad363fe79_13 (xs : List Item) :
    check_460ad363fe79_13 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_460ad363fe79_13 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_460ad363fe79_13 (List.replicate 13 .yes) = .clear := by decide
example : check_460ad363fe79_13 (List.replicate 13 .unknown) = .pending := by decide
example : check_460ad363fe79_13 (List.replicate 12 .no) = .wrongCount := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文
第三条　在本省行政区域内开展城市管理相对集中行政处罚权工作，实施城市管理综合行政执法，适用本条例。
地域和事项 · 「在本省行政区域内开展城市管理相对集中行政处罚权工作，实施城市管理综合行政执法，适用本条例。」
-/
def domain_4e3d0b87b23a_3 : Domain := ⟨"四川省", "", "开展城市管理相对集中行政处罚权工作，实施城市管理综合行政执法", false⟩
def check_4e3d0b87b23a_3 := route domain_4e3d0b87b23a_3
theorem rule_4e3d0b87b23a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e3d0b87b23a_3 p c fact other = .included ↔ territory domain_4e3d0b87b23a_3 p c ∧
    fact domain_4e3d0b87b23a_3.subject = .yes ∧ (domain_4e3d0b87b23a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e3d0b87b23a_3 p c fact other
example : check_4e3d0b87b23a_3 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_4e3d0b87b23a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e3d0b87b23a_3 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文
第二十六条　家庭农场应当遵守农村土地用途管制、耕地保护、农田水利管理、生态环境保护、农产品质量安全管理、植物新品种权保护等相关规定，不得有下列行为：
（一）闲置、荒芜耕地；
（二）损害农田水利、林网等基础设施；
（三）从事掠夺性经营，损害土地、其他农业资源和生态环境；
（四）擅自改变流转经营土地的农业用途；
（五）采取弄虚作假、隐瞒真实情况等手段，套取政府扶持项目和资金；
（六）违反法律、法规的其他行为。
家庭农场有前款所列行为的，依法承担法律责任。
分项禁止 · 「家庭农场应当遵守农村土地用途管制、耕地保护、农田水利管理、生态环境保护、农产品质量安全管理、植物新品种权保护等相关规定，不得有下列行为：」
-/
def check_bbe9936eb733_26 := review .prohibition 6
theorem rule_bbe9936eb733_26 (xs : List Item) :
    check_bbe9936eb733_26 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_bbe9936eb733_26 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_bbe9936eb733_26 (List.replicate 6 .no) = .clear := by decide
example : check_bbe9936eb733_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_bbe9936eb733_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文
第二条　本省行政区域内就业创业促进及其相关服务管理活动，适用本条例。
地域和事项 · 「本省行政区域内就业创业促进及其相关服务管理活动，适用本条例。」
-/
def domain_d6911ad3f3a7_2 : Domain := ⟨"四川省", "", "就业创业促进及其相关服务管理活动", false⟩
def check_d6911ad3f3a7_2 := route domain_d6911ad3f3a7_2
theorem rule_d6911ad3f3a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6911ad3f3a7_2 p c fact other = .included ↔ territory domain_d6911ad3f3a7_2 p c ∧
    fact domain_d6911ad3f3a7_2.subject = .yes ∧ (domain_d6911ad3f3a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6911ad3f3a7_2 p c fact other
example : check_d6911ad3f3a7_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_d6911ad3f3a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6911ad3f3a7_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第十三条　提出工伤认定申请应当提交下列材料：
（一）工伤认定申请表；
（二）与用人单位存在劳动关系（包括事实劳动关系）、人事关系的证明材料；
（三）医疗机构出具的医疗诊断证明（含职工受伤害时的初诊诊断证明）或者依法承担职业病诊断的医疗、卫生机构出具的职业病诊断证明书（或者职业病诊断鉴定书）；
（四）申请人能够提供的其他相关证明材料。
分项义务 · 「提出工伤认定申请应当提交下列材料：」
-/
def check_0b3ea3538ae3_13 := review .obligation 4
theorem rule_0b3ea3538ae3_13 (xs : List Item) :
    check_0b3ea3538ae3_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0b3ea3538ae3_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0b3ea3538ae3_13 (List.replicate 4 .yes) = .clear := by decide
example : check_0b3ea3538ae3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_0b3ea3538ae3_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第二十一条　有下列情形之一的，视为因工作原因受到事故伤害：
（一）职工在连续工作过程中和工作场所内，因工间就餐、休息、如厕等必要的生活、生理活动时受到事故伤害的；
（二）职工由用人单位指派前往依法宣布为疫区的地方工作而感染该传染病的；
（三）在传染病疫情和突发公共卫生事件中的预防、救治等工作中感染该传染病的；
（四）职工参加用人单位组织或者受用人单位指派参加其他单位组织的活动受到事故伤害的，但参加与工作无关的活动除外。
列举情形之一 · 「有下列情形之一的，视为因工作原因受到事故伤害：」
-/
def check_0b3ea3538ae3_21 := review .alternative 4
theorem rule_0b3ea3538ae3_21 (xs : List Item) :
    check_0b3ea3538ae3_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0b3ea3538ae3_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0b3ea3538ae3_21 (List.replicate 4 .no) = .clear := by decide
example : check_0b3ea3538ae3_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_0b3ea3538ae3_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文
第十二条　开发区管理机构是县级以上地方人民政府的派出机构，对开发区实行统一管理，其名称应当与开发区名称对应一致。
开发区管理机构依法履行下列职责：
（一）制定、实施开发区的管理制度和政策措施；
（二）实施开发区发展规划；
（三）根据国家和省有关产业政策，统筹产业布局；
（四）开展招商引资、招才引智工作；
（五）为开发区内的企业和相关机构等提供指导、咨询和服务，创优营商环境；
（六）组织实施开发区内基础设施和公共服务设施的建设和管理；
（七）依法履行国有资产监管职能；
（八）法律、法规规定和县级以上地方人民政府依法赋予的其他职责。
分项义务 · 「开发区管理机构依法履行下列职责：」
-/
def check_5a1f24bec953_12 := review .obligation 8
theorem rule_5a1f24bec953_12 (xs : List Item) :
    check_5a1f24bec953_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5a1f24bec953_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5a1f24bec953_12 (List.replicate 8 .yes) = .clear := by decide
example : check_5a1f24bec953_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_5a1f24bec953_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文
第十一条　志愿者应当履行下列义务：
（一）遵守法律法规，遵守志愿者组织的章程和其他管理制度，维护志愿者的声誉和形象；
（二）接受志愿服务活动的组织者的管理和安排，履行志愿服务承诺；
（三）不得以志愿者身份从事营利性活动或者违背社会公德的活动；不得向志愿服务对象收取或者变相收取报酬；
（四）尊重志愿服务对象的意愿、人格、隐私，不得损害其合法权益；
（五）保守在志愿服务活动中获悉的依法受保护的秘密；
（六）不能继续从事志愿服务活动时，应当及时告知志愿服务活动的组织者；
（七）法律法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_1daca8618902_11 := review .obligation 7
theorem rule_1daca8618902_11 (xs : List Item) :
    check_1daca8618902_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1daca8618902_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1daca8618902_11 (List.replicate 7 .yes) = .clear := by decide
example : check_1daca8618902_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_1daca8618902_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文
第三十一条　审计机关在政府投资建设项目审计中发现被审计单位及其有关人员有下列情形之一的，应当移送有关部门处理：
（一）违反规划、征地用地、招标投标、政府采购、环境保护等建设项目管理法律、法规的；
（二）未经审批部门审批的；
（三）勘察、设计、施工、监理、供货等单位不具备相应资质和生产许可的；
（四）概算调整未按照规定程序报批造成严重失控的；
（五）未按照审批文件确定的建设规模、内容、标准或者国家有关规范、标准实施建设的；
（六）重大设计变更和现场签证未按照规定程序批准的；
（七）高估冒算、虚报冒领工程款数额较大、情节严重的；
（八）工程质量责任事故造成重大损失的；
（九）虚假签证、虚列建设成本、转移、侵占、挪用建设资金情节严重的；
（十）违反法律、法规规定的其他情形。
有关部门对审计机关移送处理事项，应当依法及时调查处理，并将调查处理结果书面告知审计机关。
列举情形之一 · 「审计机关在政府投资建设项目审计中发现被审计单位及其有关人员有下列情形之一的，应当移送有关部门处理：」
-/
def check_cf9894ad5548_31 := review .alternative 10
theorem rule_cf9894ad5548_31 (xs : List Item) :
    check_cf9894ad5548_31 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_cf9894ad5548_31 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_cf9894ad5548_31 (List.replicate 10 .no) = .clear := by decide
example : check_cf9894ad5548_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_cf9894ad5548_31 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文
第十七条　实施督导的督学有下列情形之一的，应当回避：
（一）是被督导单位主要负责人近亲属的；
（二）是被督导单位工作人员的；
（三）从被督导单位离职不满三年的；
（四）其他可能影响客观公正实施教育督导情形的。
督学存在前款回避情形或者被督导单位发现督学存在前款回避情形的，督学或者被督导单位应当向教育督导机构提出回避申请，并由教育督导机构负责人决定。
教育督导机构发现实施督导的督学存在回避情形的，应当决定督学的回避，并决定是否重新开展教育督导工作。
列举情形之一 · 「实施督导的督学有下列情形之一的，应当回避：」
-/
def check_caffaa55116a_17 := review .alternative 4
theorem rule_caffaa55116a_17 (xs : List Item) :
    check_caffaa55116a_17 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_caffaa55116a_17 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_caffaa55116a_17 (List.replicate 4 .no) = .clear := by decide
example : check_caffaa55116a_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_caffaa55116a_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文
第二条　本省行政区域内的旅游规划与资源保护、旅游促进与发展、旅游经营、旅游活动、旅游安全以及相关的监督管理，适用本条例。
地域和事项 · 「本省行政区域内的旅游规划与资源保护、旅游促进与发展、旅游经营、旅游活动、旅游安全以及相关的监督管理，适用本条例。」
-/
def domain_c49cfdfca5ba_2 : Domain := ⟨"四川省", "", "的旅游规划与资源保护、旅游促进与发展、旅游经营、旅游活动、旅游安全以及相关的监督管理", false⟩
def check_c49cfdfca5ba_2 := route domain_c49cfdfca5ba_2
theorem rule_c49cfdfca5ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c49cfdfca5ba_2 p c fact other = .included ↔ territory domain_c49cfdfca5ba_2 p c ∧
    fact domain_c49cfdfca5ba_2.subject = .yes ∧ (domain_c49cfdfca5ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c49cfdfca5ba_2 p c fact other
example : check_c49cfdfca5ba_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_c49cfdfca5ba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c49cfdfca5ba_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第八条　县级以上地方人民政府负责妇女儿童工作的机构履行下列职责：
（一）组织宣传、贯彻落实党中央、国务院，省委、省政府关于未成年人保护工作重大决策部署和相关法律法规；
（二）牵头协调和推动有关部门制定和实施未成年人保护规划、政策、措施；
（三）统筹、协调本行政区域未成年人保护工作，研究审议未成年人保护重大事项；
（四）定期组织有关部门总结交流未成年人保护工作经验，分析研判存在的问题，提出针对性的解决措施，及时回应社会公众对涉及未成年人保护热点问题的关注，并发布有关工作情况；
（五）指导本行政区域和相关部门按照法定职责做好未成年人保护工作；
（六）督办侵犯未成年人合法权益重大案件处置工作；
（七）按照有关规定开展未成年人保护创建示范活动和表彰奖励工作。
分项义务 · 「县级以上地方人民政府负责妇女儿童工作的机构履行下列职责：」
-/
def check_fc14fff78fca_8 := review .obligation 7
theorem rule_fc14fff78fca_8 (xs : List Item) :
    check_fc14fff78fca_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fc14fff78fca_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fc14fff78fca_8 (List.replicate 7 .yes) = .clear := by decide
example : check_fc14fff78fca_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_fc14fff78fca_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第十三条　村民选举委员会履行下列职责：
（一）开展选举的宣传、动员工作，解答村民提出的有关选举方面的问题；
（二）拟定选举工作实施方案和选举办法，提交村民会议或者村民代表会议讨论决定；
（三）开展对选举工作人员培训等工作；
（四）审查、登记并公布参加选举的村民名单；
（五）组织登记参加选举的村民依法产生候选人，公布候选人名单；
（六）公布选举日、投票时间、地点和选举程序；
（七）审核投票委托书，公布委托人和受委托人名单；
（八）制作或者领取选票、制作票箱，布置选举会场或者投票站；
（九）推选计票人、监票人和唱票人，主持选举大会，组织投票选举，公布选举结果，并报乡、民族乡、镇村民委员会换届选举工作指导小组备案；
（十）总结和上报选举工作情况，整理、建立、移交选举工作档案；
（十一）受理村民意见和申诉；
（十二）主持村民委员会工作移交；
（十三）负责处理其他有关选举的事项。
村民选举委员会的任期，自推选组成之日起，至新老村民委员会完成工作移交时终止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_68b2532774be_13 := review .obligation 13
theorem rule_68b2532774be_13 (xs : List Item) :
    check_68b2532774be_13 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_68b2532774be_13 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_68b2532774be_13 (List.replicate 13 .yes) = .clear := by decide
example : check_68b2532774be_13 (List.replicate 13 .unknown) = .pending := by decide
example : check_68b2532774be_13 (List.replicate 12 .no) = .wrongCount := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第三十三条　供水单位应当遵守下列规定：
（一）定期检查、维护供水设施，保证供水正常；
（二）供水水质、水量和水压符合国家规定标准；
（三）依照村镇供水价格标准计量收费；
（四）接受用水户的监督；
（五）接受水行政及卫生、环境保护、价格、审计、质量技术监督等有关部门的监督检查。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_1bf635de57c3_33 := review .obligation 5
theorem rule_1bf635de57c3_33 (xs : List Item) :
    check_1bf635de57c3_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1bf635de57c3_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1bf635de57c3_33 (List.replicate 5 .yes) = .clear := by decide
example : check_1bf635de57c3_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_1bf635de57c3_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文
第九条　村镇规划的编制应当遵循下列原则：
（一）根据国民经济和社会发展规划，结合当地经济发展的现状和要求，以及自然环境、资源条件、历史特点，统筹兼顾，综合部署村镇的各项建设；
（二）正确处理近期建设和远景发展的关系，使村镇的性质和建设的规模、速度、标准同当地经济发展、农民生活水平相适应；
（三）合理用地，节约用地，各项建设应当相对集中，充分利用原有建设用地，新建、扩建工程及住宅应尽量不占用耕地和林地；
（四）合理布局，配套建设，有利生产，方便生活；
（五）保护和改善生态环境，防治污染和其它公害，加强村镇绿化和村容镇貌、环境卫生建设；
（六）保护文物、历史遗迹和自然景观，弘扬民族传统，突出地方特色。
分项义务 · 「村镇规划的编制应当遵循下列原则：」
-/
def check_2ae89507143a_9 := review .obligation 6
theorem rule_2ae89507143a_9 (xs : List Item) :
    check_2ae89507143a_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2ae89507143a_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2ae89507143a_9 (List.replicate 6 .yes) = .clear := by decide
example : check_2ae89507143a_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_2ae89507143a_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文
第七条　本省档案馆分为地方国家档案馆、部门档案馆和企业事业单位档案馆。地方国家档案馆包括综合档案馆和专门档案馆。
地方国家档案馆应当配备与其职责和规模相适应的专业人员，履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能；
（五）开展本馆档案信息化建设。
部门档案馆和企业事业单位档案馆参照前款规定依法履行相应职责。
分项义务 · 「地方国家档案馆应当配备与其职责和规模相适应的专业人员，履行下列职责：」
-/
def check_0228fd29d47e_7 := review .obligation 5
theorem rule_0228fd29d47e_7 (xs : List Item) :
    check_0228fd29d47e_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0228fd29d47e_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0228fd29d47e_7 (List.replicate 5 .yes) = .clear := by decide
example : check_0228fd29d47e_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_0228fd29d47e_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文
第二十八条　气象灾害防御重点单位应当履行下列职责：
（一）根据本单位特点开展风险隐患识别和评估；
（二）制定相应气象灾害应急预案，定期组织应急演练，开展气象灾害防御知识培训；
（三）确定气象灾害应急管理人，组织实施本单位的气象灾害应急管理工作；
（四）建立健全防御重点部位和关键环节检查制度，及时消除气象灾害风险隐患；
（五）建设必要的气象灾害监测设施和紧急避难场所，配备必要的救援装备；
（六）法律、法规规定的其他职责。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_4be96bf117c6_28 := review .obligation 6
theorem rule_4be96bf117c6_28 (xs : List Item) :
    check_4be96bf117c6_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4be96bf117c6_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4be96bf117c6_28 (List.replicate 6 .yes) = .clear := by decide
example : check_4be96bf117c6_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_4be96bf117c6_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第十一条　水上交通生产经营单位的主要负责人对本单位的安全生产工作全面负责，履行下列职责：
（一）建立健全安全管理制度和安全管理责任制度；
（二）建立健全内部安全监督机构，配备安全管理人员；
（三）制定船舶和其他安全设施、设备的使用管理、维护、检修、保养制度及操作规程、规范，完善安全生产和劳动保护措施；
（四）督促、检查安全工作，及时消除生产安全隐患，按照规定上报水上交通安全生产事故；
（五）组织制定并实施安全应急救援预案；
（六）保证安全生产和安全管理工作必要的资金、技术投入。
分项义务 · 「水上交通生产经营单位的主要负责人对本单位的安全生产工作全面负责，履行下列职责：」
-/
def check_034771c40f9d_11 := review .obligation 6
theorem rule_034771c40f9d_11 (xs : List Item) :
    check_034771c40f9d_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_034771c40f9d_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_034771c40f9d_11 (List.replicate 6 .yes) = .clear := by decide
example : check_034771c40f9d_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_034771c40f9d_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第十八条　申请办理河道采砂许可证应当提交下列材料：
（一）河道采砂申请书；
（二）营业执照；
（三）开采的总量、地点、控制高程和范围（附范围图）；
（四）符合要求的采砂设备和采砂技术人员证明材料；
（五）砂石堆放地点，弃料处理及现场清理、平整方案；
（六）采砂与第三方有利害关系的，与第三方达成的协议或者相关材料；
（七）法律法规规定应当提供的其他材料。
利用采砂船舶作业的，还应当提供采砂船舶、船员的有效证书和证件。
分项义务 · 「申请办理河道采砂许可证应当提交下列材料：」
-/
def check_eed328498255_18 := review .obligation 7
theorem rule_eed328498255_18 (xs : List Item) :
    check_eed328498255_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eed328498255_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eed328498255_18 (List.replicate 7 .yes) = .clear := by decide
example : check_eed328498255_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_eed328498255_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第八条　县人民政府履行下列职责：
（一）统筹推进泸沽湖生态保护与经济社会的协调发展；
（二）组织编制泸沽湖保护和科学利用专项规划以及其他专项规划，报上级人民政府和有关主管部门批准后组织实施，并纳入国土空间规划“一张图”系统管理；
（三）协调、督促有关职能部门履行泸沽湖保护和管理职责；
（四）负责落实泸沽湖保护和管理的重大决策事项；
（五）法律、法规规定的其他职责。
分项义务 · 「县人民政府履行下列职责：」
-/
def check_1c156a77d699_8 := review .obligation 5
theorem rule_1c156a77d699_8 (xs : List Item) :
    check_1c156a77d699_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1c156a77d699_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1c156a77d699_8 (List.replicate 5 .yes) = .clear := by decide
example : check_1c156a77d699_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_1c156a77d699_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第九条　泸沽湖管理机构履行下列职责：
（一）宣传和贯彻执行泸沽湖保护有关法律、法规、规章和政策；
（二）制定泸沽湖保护和管理措施，报经批准后实施；
（三）配合编制泸沽湖保护和科学利用专项规划以及其他专项规划并组织实施；
（四）建设、维护、管理基础设施、公共设施和其他保护管理设施；
（五）依法对新建、改建和扩建项目进行审核，并对建设活动进行监督检查；
（六）组织泸沽湖保护、治理、开发、利用的科学研究；
（七）按照法律法规授权、省人民政府决定，或者接受有关行政机关的委托，在泸沽湖行使行政处罚权；
（八）建立泸沽湖日常巡查和执法责任制，及时制止并上报侵占湖岸、湖体，违法占地、违法取水、违法建设、违规排放等行为；
（九）会同有关部门对泸沽湖的自然资源、人文资源、地质遗迹、重要景观、生态环境进行调查和监测，并建立档案；
（十）开展珍贵、濒危野生动植物等自然资源和古树名木的保护工作；
（十一）负责民族传统文化保护工作；
（十二）落实四川、云南两省共同保护治理泸沽湖的具体工作。
分项义务 · 「泸沽湖管理机构履行下列职责：」
-/
def check_1c156a77d699_9 := review .obligation 12
theorem rule_1c156a77d699_9 (xs : List Item) :
    check_1c156a77d699_9 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_1c156a77d699_9 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_1c156a77d699_9 (List.replicate 12 .yes) = .clear := by decide
example : check_1c156a77d699_9 (List.replicate 12 .unknown) = .pending := by decide
example : check_1c156a77d699_9 (List.replicate 11 .no) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第十条　镇人民政府履行下列职责：
（一）配合实施泸沽湖保护和科学利用专项规划、相关方案和措施；
（二）协助开展泸沽湖保护和管理行政执法工作，配合查处有关违法行为；
（三）防治面源污染，加强泸沽湖沿岸、入湖河道沿岸污染源治理；
（四）负责入湖河道、沟渠的管护和村、社区卫生工作；
（五）按照规定清理、清运生活垃圾和其他固体废弃物；
（六）法律、法规规定的其他职责。
镇人民政府指导相关村（居）民委员会通过村规民约（居民公约）强化泸沽湖保护管理。
分项义务 · 「镇人民政府履行下列职责：」
-/
def check_1c156a77d699_10 := review .obligation 6
theorem rule_1c156a77d699_10 (xs : List Item) :
    check_1c156a77d699_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1c156a77d699_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1c156a77d699_10 (List.replicate 6 .yes) = .clear := by decide
example : check_1c156a77d699_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c156a77d699_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第十九条　生态保护核心区禁止下列行为：
（一）新建、改建、扩建建筑物、构筑物，但是经依法批准的生态环境保护、水利、水文、地质灾害防治、公共安全、通信、步道、廊道、绿道、科研、码头和执行公务、应急救援、生态环境监测、科学考察船舶停靠等设施除外；
（二）非法侵占河湖水域，或者违法利用、占用河湖岸线；
（三）网箱、围栏（网）养殖；
（四）电鱼、毒鱼、炸鱼等；
（五）在湖内游泳；
（六）在泸沽湖水体清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品；
（七）搭棚、摆摊、烧烤、野炊、露营；
（八）生态保护缓冲区和绿色发展区禁止的行为；
（九）法律、法规规定的其他禁止性行为。
分项禁止 · 「生态保护核心区禁止下列行为：」
-/
def check_1c156a77d699_19 := review .prohibition 9
theorem rule_1c156a77d699_19 (xs : List Item) :
    check_1c156a77d699_19 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1c156a77d699_19 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1c156a77d699_19 (List.replicate 9 .no) = .clear := by decide
example : check_1c156a77d699_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_1c156a77d699_19 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第二十条　生态保护缓冲区禁止下列行为：
（一）设置排污口（城镇污水集中处理设施排污口、农村污水处理设施排污口除外）；
（二）移动、损毁界标；
（三）绿色发展区禁止的行为；
（四）法律、法规规定的其他禁止性行为。
分项禁止 · 「生态保护缓冲区禁止下列行为：」
-/
def check_1c156a77d699_20 := review .prohibition 4
theorem rule_1c156a77d699_20 (xs : List Item) :
    check_1c156a77d699_20 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1c156a77d699_20 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1c156a77d699_20 (List.replicate 4 .no) = .clear := by decide
example : check_1c156a77d699_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c156a77d699_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文
第二十一条　绿色发展区禁止下列行为：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、挖沙、取土等活动，开山、采石、开矿、开荒、修坟立碑等破坏景观、植被、地形地貌的活动，但是，法律、行政法规另有规定的除外；
（二）建设严重污染环境、破坏资源或者自然景观的项目；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）生产、销售、使用含磷洗涤用品和除杀鼠剂以外的限制使用类农药；
（五）向入湖河道、沟渠倾倒粪便、污水，丢弃农药、农药包装物；
（六）向入湖河道、沟渠、河道岸坡及湖泊滩地排放、倾倒和填埋油类、酸液、碱液、剧毒废液废渣；
（七）随意倾倒、填埋、抛撒、堆放或者焚烧生活垃圾以及丢弃畜禽尸体等废弃物；
（八）畜禽规模养殖；
（九）擅自释放或者丢弃外来物种，种植、养殖不符合生态要求的生物物种；
（十）损毁防汛、水文、水利、气象、生态环境监测等设施；
（十一）酒吧、娱乐、音像店、棋牌室等经营场所产生超过国家规定的环境噪声排放标准的边界噪声；
（十二）违规野外用火，未经批准的计划烧除和森林抚育等行为；
（十三）擅自取水或者违反取水许可规定取水；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「绿色发展区禁止下列行为：」
-/
def check_1c156a77d699_21 := review .prohibition 14
theorem rule_1c156a77d699_21 (xs : List Item) :
    check_1c156a77d699_21 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_1c156a77d699_21 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_1c156a77d699_21 (List.replicate 14 .no) = .clear := by decide
example : check_1c156a77d699_21 (List.replicate 14 .unknown) = .pending := by decide
example : check_1c156a77d699_21 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第三十五条　房地产经营者有下列情形之一的，消费者有权解除商品房买卖合同，房地产经营者应当退还已收购房款及支付利息，并赔偿损失：
（一）因房屋主体结构质量不合格到期不能交付使用，或者房屋交付使用后，房屋主体结构质量经检验确属不合格；
（二）因房屋质量问题严重影响正常居住使用；
（三）商品房买卖合同约定或者《城市房地产开发经营管理条例》第三十三条规定的办理土地使用权变更和房屋所有权登记的期限届满后超过一年，由于房地产经营者的原因，导致消费者无法办理土地使用权变更和房屋所有权登记的。
消费者选择解除合同退房时，现时房价高于合同房价的，按现时房价计算；现时房价低于合同房价的，按合同房价计算。
列举情形之一 · 「房地产经营者有下列情形之一的，消费者有权解除商品房买卖合同，房地产经营者应当退还已收购房款及支付利息，并赔偿损失：」
-/
def check_4ba3cd5029e6_35 := review .alternative 3
theorem rule_4ba3cd5029e6_35 (xs : List Item) :
    check_4ba3cd5029e6_35 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4ba3cd5029e6_35 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4ba3cd5029e6_35 (List.replicate 3 .no) = .clear := by decide
example : check_4ba3cd5029e6_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ba3cd5029e6_35 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第四十三条　农业生产资料的经营者不得有下列行为：
（一）用虚假广告诱导销售农业生产资料；
（二）以附加不合理条件提供商品或者服务；
（三）非因技术原因要求一次性购买一定数量的农业生产资料；
（四）销售的农业生产资料按规定应当提供售后服务，而不提供、不完全提供或者不按期限提供服务。
经营者销售的种子类、苗木类、畜禽类商品未经检疫或者检验，检疫或者检验不合格，造成消费者损失的，应当承担赔偿责任。
分项禁止 · 「农业生产资料的经营者不得有下列行为：」
-/
def check_4ba3cd5029e6_43 := review .prohibition 4
theorem rule_4ba3cd5029e6_43 (xs : List Item) :
    check_4ba3cd5029e6_43 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_4ba3cd5029e6_43 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_4ba3cd5029e6_43 (List.replicate 4 .no) = .clear := by decide
example : check_4ba3cd5029e6_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_4ba3cd5029e6_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第五十二条　保护消费者权益委员会应当履行下列职责：
（一）在国家机关制定、实施涉及消费者权益的规定时，提出意见和建议；
（二）开展保护消费者合法权益的法律宣传、消费指导活动；
（三）向行业管理部门、行业协会就该行业的商品、服务问题提出建议，并要求该行业的经营者采取必要措施维护消费者权益；
（四）对商品或者服务的质量、价格、售后服务、广告情况、消费者投诉及处理情况，进行定期或者不定期调查、比较和分析，并公布结果，发布消费警示；
参与有关行政管理部门、行业协会对商品和服务进行监督检查；
（五）受理消费者的投诉，对投诉进行调查、调解，提请法定机构检验、鉴定、测量，或者将投诉转送有关单位处理；
（六）对保护消费者合法权益有突出成绩的单位和个人予以表彰，对侵害消费者合法权益的行为予以揭露、批评，向大众传播媒介披露，进行社会舆论监督；
（七）支持或者接受消费者委托对侵害消费者合法权益的行为向人民法院提起民事诉讼。
其他依法成立的消费者维权组织应当依法开展活动。
分项义务 · 「保护消费者权益委员会应当履行下列职责：」
-/
def check_4ba3cd5029e6_52 := review .obligation 7
theorem rule_4ba3cd5029e6_52 (xs : List Item) :
    check_4ba3cd5029e6_52 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4ba3cd5029e6_52 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4ba3cd5029e6_52 (List.replicate 7 .yes) = .clear := by decide
example : check_4ba3cd5029e6_52 (List.replicate 7 .unknown) = .pending := by decide
example : check_4ba3cd5029e6_52 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第十六条　机关、团体、企业、事业等单位是消防安全的责任主体，其主要负责人、法定代表人或者实际控制人是本单位消防安全责任人，对本单位消防安全全面负责。
机关、团体、企业、事业等单位除依法履行《中华人民共和国消防法》规定的消防安全职责外，还应当履行下列职责：
（一）明确承担消防安全管理工作的机构或者确定专、兼职消防管理人员；
（二）保障消防安全工作经费投入；
（三）加强经常性消防宣传教育培训，提升检查消除火灾隐患、保障疏散通道和安全出口等畅通、组织扑救初起火灾和组织人员疏散逃生等能力。
符合消防安全重点单位界定标准的个体工商户，履行《中华人民共和国消防法》和本条例规定的单位消防安全职责。
分项义务 · 「机关、团体、企业、事业等单位除依法履行《中华人民共和国消防法》规定的消防安全职责外，还应当履行下列职责：」
-/
def check_f0d06874fe7c_16 := review .obligation 3
theorem rule_f0d06874fe7c_16 (xs : List Item) :
    check_f0d06874fe7c_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f0d06874fe7c_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f0d06874fe7c_16 (List.replicate 3 .yes) = .clear := by decide
example : check_f0d06874fe7c_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_f0d06874fe7c_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第十七条　价格鉴证结论书应当载明下列内容：
（一）价格鉴证范围、基准日；
（二）价格鉴证依据；
（三）价格鉴证方法和过程；
（四）价格鉴证结论；
（五）对价格鉴证结论需要说明的其他事项。
价格鉴证结论书应当附价格鉴证机构资质证复印件和价格鉴证人员证书复印件。
价格鉴证结论书由价格鉴证人员和价格鉴证机构负责人签名、注明日期、加盖价格鉴证机构公章后生效。
分项义务 · 「价格鉴证结论书应当载明下列内容：」
-/
def check_c5d6f5f885ee_17 := review .obligation 5
theorem rule_c5d6f5f885ee_17 (xs : List Item) :
    check_c5d6f5f885ee_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c5d6f5f885ee_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c5d6f5f885ee_17 (List.replicate 5 .yes) = .clear := by decide
example : check_c5d6f5f885ee_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_c5d6f5f885ee_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第二条　在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。」
-/
def domain_23adc7135764_2 : Domain := ⟨"四川省", "", "从事港口规划、建设、维护、经营、管理及其相关活动", false⟩
def check_23adc7135764_2 := route domain_23adc7135764_2
theorem rule_23adc7135764_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23adc7135764_2 p c fact other = .included ↔ territory domain_23adc7135764_2 p c ∧
    fact domain_23adc7135764_2.subject = .yes ∧ (domain_23adc7135764_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23adc7135764_2 p c fact other
example : check_23adc7135764_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_23adc7135764_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23adc7135764_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第二十七条　筹备组应当履行下列职责：
（一）确定召开首次业主大会会议的时间、地点、内容和形式；
（二）拟定管理规约草案和业主大会议事规则草案；
（三）确认业主身份、人数和业主专有部分面积；
（四）拟定业主委员会选举办法草案；
（五）审核业主委员会成员候选人资格，提出候选人建议名单；
（六）依法确定首次业主大会会议表决规则；
（七）召开首次业主大会会议的其他准备工作。
前款第一项至第六项的内容应当在首次业主大会会议召开十五日前在物业服务区域显著位置公示。业主对公示内容提出异议的，筹备组应当予以复核并将复核结果书面告知提出异议者。
需要查询建筑物面积清册、核实业主身份等事项的，自然资源、住房城乡建设等有关主管部门应当依法予以协助。
筹备组不得将业主资料用于与筹备无关的活动。
分项义务 · 「筹备组应当履行下列职责：」
-/
def check_c3961b007c34_27 := review .obligation 7
theorem rule_c3961b007c34_27 (xs : List Item) :
    check_c3961b007c34_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c3961b007c34_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c3961b007c34_27 (List.replicate 7 .yes) = .clear := by decide
example : check_c3961b007c34_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3961b007c34_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十六条　业主委员会应当履行下列职责：
（一）执行业主大会的决定和决议，维护业主共同权益；
（二）召集业主大会会议，报告业主委员会履职情况；
（三）制定业主委员会财务、印章、会议等管理制度，并建立相关档案；
（四）拟定共有部分经营方案和共有资金使用与管理办法并提请业主共同决定；
（五）拟定物业服务人选聘、续聘、解聘方案并提请业主共同决定；
（六）代表业主与业主大会选聘的物业服务人签订物业服务合同，与退出的物业服务人进行交接；
（七）听取业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（八）调解业主之间因物业使用、维护和管理产生的纠纷；
（九）支持、配合居（村）民委员会依法履行职责，接受社区（村）党组织、居（村）民委员会的指导和监督；
（十）监督管理规约的实施；
（十一）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_c3961b007c34_36 := review .obligation 11
theorem rule_c3961b007c34_36 (xs : List Item) :
    check_c3961b007c34_36 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_c3961b007c34_36 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_c3961b007c34_36 (List.replicate 11 .yes) = .clear := by decide
example : check_c3961b007c34_36 (List.replicate 11 .unknown) = .pending := by decide
example : check_c3961b007c34_36 (List.replicate 10 .no) = .wrongCount := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十八条　业主委员会及其成员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（三）索取、收受建设单位、物业服务人或者利害关系人的不正当利益；
（四）明示、暗示物业服务人减免物业费；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（七）擅自使用业主大会、业主委员会印章；
（八）拒不执行业主共同决定的事项；
（九）违反法律、法规规定或者侵害业主合法权益的其他行为。
有前款行为的，业主、利害关系人有权向有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_c3961b007c34_38 := review .prohibition 9
theorem rule_c3961b007c34_38 (xs : List Item) :
    check_c3961b007c34_38 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_c3961b007c34_38 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_c3961b007c34_38 (List.replicate 9 .no) = .clear := by decide
example : check_c3961b007c34_38 (List.replicate 9 .unknown) = .pending := by decide
example : check_c3961b007c34_38 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第四十条　业主委员会成员有下列情形之一的，其资格终止：
（一）不再是本物业服务区域的业主的；
（二）单位业主终止其代表资格的；
（三）被依法追究刑事责任或者被人民法院纳入失信被执行人名单的；
（四）有本条例第三十八条规定的禁止性行为之一且受到行政处罚的；
（五）本人、配偶以及本人和配偶的近亲属在本物业服务区域的物业服务人任职的；
（六）以书面形式向业主大会或者业主委员会提出辞职之日起满三十日的；
（七）法律、法规规定或者业主大会议事规则约定的其他情形。
业主大会议事规则可以对业主委员会主任、财务负责人离任审计事项作出约定。
业主委员会应当在业主委员会成员资格终止之日起七日内，将有关情况在物业服务区域显著位置公示。资格终止的业主委员会成员应当在终止之日起七日内向业主委员会移交由其保管的文件资料及财物。
列举情形之一 · 「业主委员会成员有下列情形之一的，其资格终止：」
-/
def check_c3961b007c34_40 := review .alternative 7
theorem rule_c3961b007c34_40 (xs : List Item) :
    check_c3961b007c34_40 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_c3961b007c34_40 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_c3961b007c34_40 (List.replicate 7 .no) = .clear := by decide
example : check_c3961b007c34_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3961b007c34_40 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第七十四条　物业服务区域内禁止下列行为：
（一）房屋装饰装修损坏房屋承重结构、主体结构；
（二）违章搭建建筑物和构筑物；
（三）侵占、损坏楼道、公共园林绿地等物业共有部分；
（四）擅自改变住宅、车库、绿地或者其他附属设施的使用性质；
（五）随意堆放、倾倒垃圾、杂物；
（六）堆放易燃、易爆、剧毒、放射性、腐蚀性物品，排放有毒、有害物质；
（七）占用、堵塞、封闭避难层、疏散通道，消防车通道和安全出口；
（八）超过规定标准排放噪声或者产生振动；
（九）在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电，用电梯轿厢运载电动自行车；
（十）从建筑物中抛掷物品；
（十一）毁坏电梯及其安全保护装置、警示标志等相关设施设备；
（十二）违反规定饲养动物；
（十三）法律、法规和管理规约禁止的其他行为。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_c3961b007c34_74 := review .prohibition 13
theorem rule_c3961b007c34_74 (xs : List Item) :
    check_c3961b007c34_74 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_c3961b007c34_74 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_c3961b007c34_74 (List.replicate 13 .no) = .clear := by decide
example : check_c3961b007c34_74 (List.replicate 13 .unknown) = .pending := by decide
example : check_c3961b007c34_74 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文
第十三条　专项规划编制机关在报批规划草案时，应当提交下列文件：
（一）规划的生态环境影响报告书；
（二）规划草案采纳生态环境影响报告书的情况说明；
（三）对可能造成不良生态环境影响并直接涉及公众生态环境权益的规划草案，应当依法提交听证会、论证会等所反映的意见以及采纳情况的说明。
分项义务 · 「专项规划编制机关在报批规划草案时，应当提交下列文件：」
-/
def check_138321ee86d2_13 := review .obligation 3
theorem rule_138321ee86d2_13 (xs : List Item) :
    check_138321ee86d2_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_138321ee86d2_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_138321ee86d2_13 (List.replicate 3 .yes) = .clear := by decide
example : check_138321ee86d2_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_138321ee86d2_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第十四条　任何单位和个人不得实施下列危害电力设施的行为：
（一）盗窃、破坏、哄抢电力设施及器材；
（二）冲击调度、交易等电力生产经营场所；
（三）损坏发电厂、变电站、水电站的建筑物、构筑物；
（四）拆卸输变电设施、杆塔或者拉线上的器材及附属设备，堵塞发电设施附属的输水、输油、输煤、排灰、供热、送汽等管道；
（五）损坏、封堵发电厂、变电站的专用铁路、公路、通道或者码头；
（六）擅自攀爬变压器台架、电力杆塔；
（七）在火力发电厂冷却池、输水管道、沟渠的进出水口禁区范围内游泳、捕鱼；
（八）在水电厂禁区范围内游泳、捕鱼、停泊船筏、挖沙取土；
（九）在电力设施保护区燃放烟花鞭炮、垂钓或者放风筝、气球及其他空中物体；
（十）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施的行为：」
-/
def check_3d0f2a230e2c_14 := review .prohibition 10
theorem rule_3d0f2a230e2c_14 (xs : List Item) :
    check_3d0f2a230e2c_14 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_3d0f2a230e2c_14 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_3d0f2a230e2c_14 (List.replicate 10 .no) = .clear := by decide
example : check_3d0f2a230e2c_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_3d0f2a230e2c_14 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第十七条　进行可能危及架空电力线路、杆塔、拉线安全的作业应当遵守下列规定：
（一）预留电力设施维护、检修和事故抢修人员、车辆通行道路；
（二）可能导致杆塔、拉线基础不稳定的，应当修筑符合技术标准或者安全要求的防护加固设施；
（三）不得损害电力设施接地装置或者改变其埋设深度。
分项义务 · 「进行可能危及架空电力线路、杆塔、拉线安全的作业应当遵守下列规定：」
-/
def check_3d0f2a230e2c_17 := review .obligation 3
theorem rule_3d0f2a230e2c_17 (xs : List Item) :
    check_3d0f2a230e2c_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3d0f2a230e2c_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3d0f2a230e2c_17 (List.replicate 3 .yes) = .clear := by decide
example : check_3d0f2a230e2c_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_3d0f2a230e2c_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第二条　本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理服务等工作，适用本条例。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理服务等工作，适用本条例。」
-/
def domain_7458e3c7f8a3_2 : Domain := ⟨"四川省", "", "的禁毒宣传教育、毒品管制、戒毒管理服务等工作", false⟩
def check_7458e3c7f8a3_2 := route domain_7458e3c7f8a3_2
theorem rule_7458e3c7f8a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7458e3c7f8a3_2 p c fact other = .included ↔ territory domain_7458e3c7f8a3_2 p c ∧
    fact domain_7458e3c7f8a3_2.subject = .yes ∧ (domain_7458e3c7f8a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7458e3c7f8a3_2 p c fact other
example : check_7458e3c7f8a3_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_7458e3c7f8a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7458e3c7f8a3_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文
第二十三条　红色物质资源实行保护责任人制度。红色物质资源所有人或者使用人为保护责任人；权属不明确的，由县级人民政府指定保护责任人，或者所在地乡（镇）人民政府、街道办事处为保护责任人。
保护责任人应当履行下列责任：
（一）开展日常巡查、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向所在地乡（镇）人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_0896c3aaf8a9_23 := review .obligation 5
theorem rule_0896c3aaf8a9_23 (xs : List Item) :
    check_0896c3aaf8a9_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0896c3aaf8a9_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0896c3aaf8a9_23 (List.replicate 5 .yes) = .clear := by decide
example : check_0896c3aaf8a9_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_0896c3aaf8a9_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十九条　县级以上地方各级人民政府统计机构或者有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关依法给予处分：
（一）违法公布统计资料的；
（二）泄露统计调查对象的商业秘密、个人信息或者提供、泄露在统计调查中获得的能够识别或者推断单个统计调查对象身份的资料的；
（三）违反国家有关规定，造成统计资料毁损、灭失的。
统计人员有前款所列行为之一的，依法给予处分。
列举情形之一 · 「县级以上地方各级人民政府统计机构或者有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关依法给予处分：」
-/
def check_931a7814ace7_39 := review .alternative 3
theorem rule_931a7814ace7_39 (xs : List Item) :
    check_931a7814ace7_39 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_931a7814ace7_39 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_931a7814ace7_39 (List.replicate 3 .no) = .clear := by decide
example : check_931a7814ace7_39 (List.replicate 3 .unknown) = .pending := by decide
example : check_931a7814ace7_39 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文
第十七条　老鹰水库饮用水水源保护区、准保护区内除应当遵守国家、省有关法律、法规的规定外，还应当遵守下列规定：
（一）禁止在二级保护区库区水域范围内进行游泳、垂钓等污染饮用水水源的活动；
（二）禁止在二级保护区内消落区从事农作物种植或者畜禽、水产养殖活动；
（三）禁止在保护区、准保护区内入库渠道、河道滩地沿线区域倾倒、堆放秸秆等农作物废弃物；
（四）禁止在保护区、准保护区水域养殖、投放外来物种或者其他非本地物种种质资源；
（五）禁止非法捕捞水库渔业资源。
分项义务 · 「老鹰水库饮用水水源保护区、准保护区内除应当遵守国家、省有关法律、法规的规定外，还应当遵守下列规定：」
-/
def check_e9444439b58a_17 := review .obligation 5
theorem rule_e9444439b58a_17 (xs : List Item) :
    check_e9444439b58a_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e9444439b58a_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e9444439b58a_17 (List.replicate 5 .yes) = .clear := by decide
example : check_e9444439b58a_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_e9444439b58a_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文
第二条　本条例适用于本省行政区域内的企业、事业单位。
地域和事项 · 「本条例适用于本省行政区域内的企业、事业单位。」
-/
def domain_74559b725473_2 : Domain := ⟨"四川省", "", "的企业、事业单位", false⟩
def check_74559b725473_2 := route domain_74559b725473_2
theorem rule_74559b725473_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74559b725473_2 p c fact other = .included ↔ territory domain_74559b725473_2 p c ∧
    fact domain_74559b725473_2.subject = .yes ∧ (domain_74559b725473_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74559b725473_2 p c fact other
example : check_74559b725473_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_74559b725473_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74559b725473_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文
第三条　本条例适用于本省行政区域内的各类型各级别的自然保护区的保护、建设和管理工作。
地域和事项 · 「本条例适用于本省行政区域内的各类型各级别的自然保护区的保护、建设和管理工作。」
-/
def domain_b90efb018fd0_3 : Domain := ⟨"四川省", "", "的各类型各级别的自然保护区的保护、建设和管理工作", false⟩
def check_b90efb018fd0_3 := route domain_b90efb018fd0_3
theorem rule_b90efb018fd0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b90efb018fd0_3 p c fact other = .included ↔ territory domain_b90efb018fd0_3 p c ∧
    fact domain_b90efb018fd0_3.subject = .yes ∧ (domain_b90efb018fd0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b90efb018fd0_3 p c fact other
example : check_b90efb018fd0_3 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_b90efb018fd0_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b90efb018fd0_3 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第二条　本条例适用于本省行政区域内行政执法监督工作。
地域和事项 · 「本条例适用于本省行政区域内行政执法监督工作。」
-/
def domain_1f564556526d_2 : Domain := ⟨"四川省", "", "行政执法监督工作", false⟩
def check_1f564556526d_2 := route domain_1f564556526d_2
theorem rule_1f564556526d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f564556526d_2 p c fact other = .included ↔ territory domain_1f564556526d_2 p c ∧
    fact domain_1f564556526d_2.subject = .yes ∧ (domain_1f564556526d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f564556526d_2 p c fact other
example : check_1f564556526d_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f564556526d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f564556526d_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第三十三条　被监督机关具有下列情形之一的，行政执法监督机关应当发出行政执法监督通知书，责令其改正：
（一）行政执法主体、执法权限、执法程序不合法的；
（二）执法决定不合法或者明显不适当的；
（三）不履行法定职责的；
（四）侵害市场主体财产性权益，干扰市场主体合法生产经营活动，限制市场主体平等参与市场竞争的；
（五）粗暴、野蛮等不文明执法的；
（六）落实行政执法制度不规范的；
（七）其他违反法律、法规、规章等规定的情形。
经调查，行政执法行为不存在违法或者不适当情形的，应当撤销立案并通知被监督机关。
列举情形之一 · 「被监督机关具有下列情形之一的，行政执法监督机关应当发出行政执法监督通知书，责令其改正：」
-/
def check_1f564556526d_33 := review .alternative 7
theorem rule_1f564556526d_33 (xs : List Item) :
    check_1f564556526d_33 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_1f564556526d_33 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_1f564556526d_33 (List.replicate 7 .no) = .clear := by decide
example : check_1f564556526d_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_1f564556526d_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文
第十三条　法定计量检定机构和县级以上地方人民政府计量行政部门授权的计量检定、校准机构(以下统称计量检定机构)，对计量器具进行检定、校准、测试必须符合下列要求：
(一)
使用的计量标准器具具有县级以上地方人民政府计量行政部门发给的考核合格证；
(二) 在县级以上地方人民政府计量行政部门限定的区域和项目范围内进行；
(三) 执行相应的计量检定规程和校检方法；
(四) 计量检定人员必须经考核合格。
分项义务 · 「法定计量检定机构和县级以上地方人民政府计量行政部门授权的计量检定、校准机构(以下统称计量检定机构)，对计量器具进行检定、校准、测试必须符合下列要求：」
-/
def check_1cb93e0d50bb_13 := review .obligation 4
theorem rule_1cb93e0d50bb_13 (xs : List Item) :
    check_1cb93e0d50bb_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1cb93e0d50bb_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1cb93e0d50bb_13 (List.replicate 4 .yes) = .clear := by decide
example : check_1cb93e0d50bb_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_1cb93e0d50bb_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第十四条　客运经营者应当履行下列义务：
（一）向旅客连续提供运输服务，因不可抗力确需变更车辆或者交他人承运的，不得重复收费；导致服务标准降低的，应当向旅客退回相应的票款；
（二）为旅客提供良好的乘车环境，保持车辆清洁、卫生；
（三）提供必要条件，照顾残疾人等特殊人群的出行需求；
（四）采取必要的措施防止在运输过程中发生侵害旅客人身、财产安全的违法行为；
（五）按照规定向道路运输管理机构报送相关统计资料；
（六）法律法规规定的其他义务。
分项义务 · 「客运经营者应当履行下列义务：」
-/
def check_64d4165d6897_14 := review .obligation 6
theorem rule_64d4165d6897_14 (xs : List Item) :
    check_64d4165d6897_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_64d4165d6897_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_64d4165d6897_14 (List.replicate 6 .yes) = .clear := by decide
example : check_64d4165d6897_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_64d4165d6897_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文
第三十六条　禁止实施下列危害铁路运营安全和站车秩序的行为：
（一）攀爬铁路线路设施设备，击打铁路行车设施设备；
（二）干扰检票闸机或者车门开、关，强行进出检票闸门、上下列车；
（三）擅自跨越铁路线路或者进入其他禁止通行区域；
（四）擅自进入列车司机室、机械室、乘务室等工作区域或者进入设备管理和行车调度等工作场所；
（五）殴打、谩骂、侮辱铁路工作人员；
（六）违反疫情防控规定；
（七）围堵列车、阻碍发车等影响列车正常运行；
（八）在禁止吸烟的列车、列车禁烟区域内使用产生烟雾的香烟替代品；
（九）法律、法规规定的其他危害铁路运营安全的行为。
分项禁止 · 「禁止实施下列危害铁路运营安全和站车秩序的行为：」
-/
def check_48c372b2187b_36 := review .prohibition 9
theorem rule_48c372b2187b_36 (xs : List Item) :
    check_48c372b2187b_36 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_48c372b2187b_36 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_48c372b2187b_36 (List.replicate 9 .no) = .clear := by decide
example : check_48c372b2187b_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_48c372b2187b_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文
第五十一条　地震发生后，地震灾区进入震后应急期。
地震灾区县级以上地方人民政府除依法采取的紧急措施外，还应当采取下列措施：
（一）公告震情、灾情、抗震救灾动态信息；
（二）组织公民参加抗震救灾；
（三）情况紧急时，依法向单位和个人征用抗震救灾设施装备、场地和其他物资；
（四）其他应急措施。
分项义务 · 「地震灾区县级以上地方人民政府除依法采取的紧急措施外，还应当采取下列措施：」
-/
def check_e6dde9287e30_51 := review .obligation 4
theorem rule_e6dde9287e30_51 (xs : List Item) :
    check_e6dde9287e30_51 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e6dde9287e30_51 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e6dde9287e30_51 (List.replicate 4 .yes) = .clear := by decide
example : check_e6dde9287e30_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_e6dde9287e30_51 (List.replicate 3 .no) = .wrongCount := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第二十七条　保护单位应当履行下列职责：
（一）制定、实施项目保护计划及措施，向有关文化主管部门定期报告项目保护情况并接受监督；
（二）收集有关实物、资料，并登记、整理、建档；
（三）保护有关实物、资料和场所；
（四）开展项目传承、展示、学术研究等活动；
（五）培养项目传承人，为传承活动提供必要条件。
分项义务 · 「保护单位应当履行下列职责：」
-/
def check_250e377c926c_27 := review .obligation 5
theorem rule_250e377c926c_27 (xs : List Item) :
    check_250e377c926c_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_250e377c926c_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_250e377c926c_27 (List.replicate 5 .yes) = .clear := by decide
example : check_250e377c926c_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_250e377c926c_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第三十条　传承人应当履行下列义务：
（一）采取收徒、办学等方式，开展传承活动，培养后继人才；
（二）妥善保存相关实物、资料；
（三）配合文化主管部门及有关部门进行非物质文化遗产调查工作；
（四）参与非物质文化遗产公益性宣传、展示、传播活动。
分项义务 · 「传承人应当履行下列义务：」
-/
def check_250e377c926c_30 := review .obligation 4
theorem rule_250e377c926c_30 (xs : List Item) :
    check_250e377c926c_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_250e377c926c_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_250e377c926c_30 (List.replicate 4 .yes) = .clear := by decide
example : check_250e377c926c_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_250e377c926c_30 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
