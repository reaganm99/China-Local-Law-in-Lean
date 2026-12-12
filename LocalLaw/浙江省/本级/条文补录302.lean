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

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第六条　绍兴市曹娥江保护管理机构行使绍兴市人民政府依法授予的曹娥江流域水环境保护工作的组织、协调、监督以及其他有关职权，具体履行下列职责：
（一）组织编制曹娥江流域水环境保护规划；
（二）对绍兴市人民政府有关主管部门和流域有关县级人民政府的水环境保护工作进行监督检查和考核评价；
（三）定期公布曹娥江流域水环境保护的有关信息，对流域水环境保护情况开展调查研究；
（四）组织建立曹娥江流域跨界水污染防治联动协调机制，协调和督促跨界水污染重大事件的及时处理；
（五）绍兴市人民政府依法授予的其他职责。
分项义务 · 「绍兴市曹娥江保护管理机构行使绍兴市人民政府依法授予的曹娥江流域水环境保护工作的组织、协调、监督以及其他有关职权，具体履行下列职责：」
-/
def check_cd402b52b1fa_6 := review .obligation 5
theorem rule_cd402b52b1fa_6 (xs : List Item) :
    check_cd402b52b1fa_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cd402b52b1fa_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cd402b52b1fa_6 (List.replicate 5 .yes) = .clear := by decide
example : check_cd402b52b1fa_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_cd402b52b1fa_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第七条　曹娥江流域水环境保护规划是曹娥江流域水环境保护、管理的基本依据。
编制曹娥江流域水环境保护规划应当遵循下列原则：
（一）符合国土空间规划和水功能区、水环境功能区划分方案，并与流域水污染防治规划等相衔接；
（二）妥善处理生态环境保护与经济社会发展、居民生产生活的关系；
（三）保护沿岸历史文化遗产和河流自然景观。
绍兴市人民政府在通过曹娥江流域水环境保护规划前，应当将规划草案提请绍兴市人民代表大会常务委员会审议，听取常务委员会组成人员的意见。
分项义务 · 「编制曹娥江流域水环境保护规划应当遵循下列原则：」
-/
def check_cd402b52b1fa_7 := review .obligation 3
theorem rule_cd402b52b1fa_7 (xs : List Item) :
    check_cd402b52b1fa_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cd402b52b1fa_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cd402b52b1fa_7 (List.replicate 3 .yes) = .clear := by decide
example : check_cd402b52b1fa_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_cd402b52b1fa_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第四条　县级以上人民政府妇女儿童工作委员会负责未成年人保护工作的组织、协调、指导、督促，履行下列职责：
（一）组织成员单位和有关部门开展未成年人保护法律法规和政策的宣传，并对法律法规和政策的实施情况进行监督、检查和评估；
（二）组织制定和实施未成年人保护工作规划以及年度计划，研究相关重大事项和落实措施；
（三）督促成员单位和有关部门及时处理侵害未成年人合法权益的投诉、检举、控告，协调相关部门为未成年人提供法律援助、困难帮助等；
（四）督促成员单位和有关部门做好本单位、本部门（行业）的未成年人保护工作并按照规定报告未成年人保护工作情况；对履职不力、造成不良影响的单位和部门，按照规定程序和权限提出问责建议；
（五）做好未成年人保护的其他工作。
县级以上人民政府妇女儿童工作委员会主任由本级人民政府负责人担任。工作委员会应当定期召开全体会议，并根据需要不定期召开专题会议。
县级以上人民政府妇女儿童工作委员会办事机构设在妇女联合会。办事机构承担工作委员会的日常工作。县级以上人民政府应当保障办事机构必要工作力量。
分项义务 · 「县级以上人民政府妇女儿童工作委员会负责未成年人保护工作的组织、协调、指导、督促，履行下列职责：」
-/
def check_ccccba7c81f0_4 := review .obligation 5
theorem rule_ccccba7c81f0_4 (xs : List Item) :
    check_ccccba7c81f0_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ccccba7c81f0_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ccccba7c81f0_4 (List.replicate 5 .yes) = .clear := by decide
example : check_ccccba7c81f0_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_ccccba7c81f0_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第三十九条　未成年人的父母或者其他监护人应当规范自身网络使用行为，加强对未成年人使用网络行为的引导和监督，履行下列职责：
（一）通过在智能终端产品上安装未成年人网络保护软件、选择适合其身心发展的服务模式和管理功能等方式，避免未成年人接触危害或者可能影响其身心健康的网络信息；
（二）合理安排未成年人使用网络的时间，关注并及时发现、制止和矫正未成年人不当网络行为，预防未成年人网络沉迷；
（三）督促未成年人参与网络游戏时以真实身份验证，防止其使用成年人的网络支付账户、网络游戏账号；
（四）在未成年人遭受网络侵害时及时向网信、公安等部门举报、投诉，并做好心理疏导工作。
分项义务 · 「未成年人的父母或者其他监护人应当规范自身网络使用行为，加强对未成年人使用网络行为的引导和监督，履行下列职责：」
-/
def check_ccccba7c81f0_39 := review .obligation 4
theorem rule_ccccba7c81f0_39 (xs : List Item) :
    check_ccccba7c81f0_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ccccba7c81f0_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ccccba7c81f0_39 (List.replicate 4 .yes) = .clear := by decide
example : check_ccccba7c81f0_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_ccccba7c81f0_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第十八条　排气污染检测机构应当遵守下列规定：
（一）按照国家和省规定的检测方法、技术规范和排放限值标准进行检测，并如实出具检测报告；
（二）使用经依法检定合格的设备，定期进行设备维护保养，保证设备正常使用；
（三）与生态环境主管部门联网，实现检验数据实时共享；
（四）向社会公开检测过程；
（五）依法应当遵守的其他规定事项。
排气污染检测机构不得从事任何形式的机动车排气污染维修业务。
排气污染检测机构应当健全管理制度，提供便捷服务，公开检测方法、检测流程、排放限值标准、收费标准和监督投诉电话等，接受社会监督。
分项义务 · 「排气污染检测机构应当遵守下列规定：」
-/
def check_77ad534b25e0_18 := review .obligation 5
theorem rule_77ad534b25e0_18 (xs : List Item) :
    check_77ad534b25e0_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_77ad534b25e0_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_77ad534b25e0_18 (List.replicate 5 .yes) = .clear := by decide
example : check_77ad534b25e0_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_77ad534b25e0_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第七条　省、设区的市根据需要可以成立村民委员会选举工作指导机构，履行组织实施换届选举、培训选举工作人员、依法处理选举问题等职责。
县（市、区）和乡、镇应当成立村民委员会选举工作指导机构，履行下列职责：
（一）宣传有关法律、法规；
（二）制定选举工作计划并组织实施；
（三）培训选举工作人员；
（四）指导、督促村民选举委员会拟订具体选举工作方案和选举办法；
（五）指导、帮助村民选举委员会对候选人的具体条件进行审查；
（六）依法处理有关选举的问题，确认特殊情况下的选举结果，决定是否重新组织选举；
（七）指导村民小组组长、村民代表的推选工作；
（八）监督选票的印制、保管工作；
（九）统计、汇总选举情况，建立健全选举工作档案；
（十）办理选举工作中的其他事项。
分项义务 · 「县（市、区）和乡、镇应当成立村民委员会选举工作指导机构，履行下列职责：」
-/
def check_0a37f9b61e1a_7 := review .obligation 10
theorem rule_0a37f9b61e1a_7 (xs : List Item) :
    check_0a37f9b61e1a_7 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0a37f9b61e1a_7 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0a37f9b61e1a_7 (List.replicate 10 .yes) = .clear := by decide
example : check_0a37f9b61e1a_7 (List.replicate 10 .unknown) = .pending := by decide
example : check_0a37f9b61e1a_7 (List.replicate 9 .no) = .wrongCount := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第十条　村民选举委员会履行下列职责：
（一）宣传有关法律、法规；
（二）制定选举工作方案；
（三）依法拟订具体选举办法，提交村民会议或者村民代表会议讨论通过后公布；
（四）确定、培训选举工作人员；
（五）组织选民登记，审查选民资格，公布选民名单；
（六）组织选民提名候选人，对候选人的具体条件进行审查，公布候选人名单；
（七）组织候选人与选民见面；
（八）确定和公布选举日期，组织和主持投票选举，审核和公布选举结果；
（九）受理和调查、处理选民有关选举的检举和申诉；
（十）负责选票的印制、保管工作；
（十一）主持村民委员会工作移交；
（十二）总结和上报选举工作情况，建立选举工作档案；
（十三）办理选举工作中的其他事项。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_0a37f9b61e1a_10 := review .obligation 13
theorem rule_0a37f9b61e1a_10 (xs : List Item) :
    check_0a37f9b61e1a_10 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0a37f9b61e1a_10 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0a37f9b61e1a_10 (List.replicate 13 .yes) = .clear := by decide
example : check_0a37f9b61e1a_10 (List.replicate 13 .unknown) = .pending := by decide
example : check_0a37f9b61e1a_10 (List.replicate 12 .no) = .wrongCount := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三十八条　对有下列行为之一的，村民有权向乡、镇人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及有关部门举报，由乡、镇人民政府或者县级人民政府负责调查并依法处理：
（一）以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段，妨害村民行使选举权、被选举权，破坏村民委员会选举的；
（二）砸毁票箱、撕毁选票、冲击选举会场的；
（三）对检举村民委员会选举中的违法行为或者提出罢免要求的村民进行打击、报复的；
（四）其他破坏、妨害选举的行为。
有前款规定行为，情节轻微的，由乡、镇人民政府和县级人民政府有关部门进行批评教育；违反治安管理规定的，由公安机关依法予以处罚；构成犯罪的，由司法机关依法追究刑事责任。
列举情形之一 · 「对有下列行为之一的，村民有权向乡、镇人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及有关部门举报，由乡、镇人民政府或者县级人民政府负责调查并依法处理：」
-/
def check_0a37f9b61e1a_38 := review .alternative 4
theorem rule_0a37f9b61e1a_38 (xs : List Item) :
    check_0a37f9b61e1a_38 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0a37f9b61e1a_38 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0a37f9b61e1a_38 (List.replicate 4 .no) = .clear := by decide
example : check_0a37f9b61e1a_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a37f9b61e1a_38 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第三条　本省行政区域内村经济合作社设立、分立、合并、运行、终止活动，适用本条例。
地域和事项 · 「本省行政区域内村经济合作社设立、分立、合并、运行、终止活动，适用本条例。」
-/
def domain_edb23f184acc_3 : Domain := ⟨"浙江省", "", "村经济合作社设立、分立、合并、运行、终止活动", false⟩
def check_edb23f184acc_3 := route domain_edb23f184acc_3
theorem rule_edb23f184acc_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_edb23f184acc_3 p c fact other = .included ↔ territory domain_edb23f184acc_3 p c ∧
    fact domain_edb23f184acc_3.subject = .yes ∧ (domain_edb23f184acc_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_edb23f184acc_3 p c fact other
example : check_edb23f184acc_3 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_edb23f184acc_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_edb23f184acc_3 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第十二条　村经济合作社章程应当符合法律、法规、规章的规定。章程应当载明下列事项：
（一）名称和住所；
（二）职责范围；
（三）社员资格取得、保留及丧失条件；
（四）社员的权利和义务；
（五）组织机构及其选举和罢免、辞职的办法、职权、任期、议事规则；
（六）财务管理、资产和收益分配；
（七）章程修改程序；
（八）公告事项及发布方式；
（九）需要规定的其他事项。
分项义务 · 「章程应当载明下列事项：」
-/
def check_edb23f184acc_12 := review .obligation 9
theorem rule_edb23f184acc_12 (xs : List Item) :
    check_edb23f184acc_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_edb23f184acc_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_edb23f184acc_12 (List.replicate 9 .yes) = .clear := by decide
example : check_edb23f184acc_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_edb23f184acc_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第二条　本省行政区域内松材线虫病的防治工作，适用本条例。
地域和事项 · 「本省行政区域内松材线虫病的防治工作，适用本条例。」
-/
def domain_8c7969bfd8c5_2 : Domain := ⟨"浙江省", "", "松材线虫病的防治工作", false⟩
def check_8c7969bfd8c5_2 := route domain_8c7969bfd8c5_2
theorem rule_8c7969bfd8c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c7969bfd8c5_2 p c fact other = .included ↔ territory domain_8c7969bfd8c5_2 p c ∧
    fact domain_8c7969bfd8c5_2.subject = .yes ∧ (domain_8c7969bfd8c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c7969bfd8c5_2 p c fact other
example : check_8c7969bfd8c5_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8c7969bfd8c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c7969bfd8c5_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第六条　省、设区的市标准化主管部门统一管理本行政区域内的标准化工作，依法履行下列职责：
（一）开展标准化研究，组织制定本行政区域标准化工作规划、计划；
（二）负责地方标准的立项、审查、批准、编号、发布、宣传、复审；
（三）对标准的制定进行指导和监督，对标准的实施进行监督检查；
（四）管理本级标准化技术委员会；
（五）加强国际标准化工作；
（六）法律、法规规定的其他职责。
县级人民政府标准化主管部门依照法定职责统一管理本行政区域内的标准化工作。
分项义务 · 「省、设区的市标准化主管部门统一管理本行政区域内的标准化工作，依法履行下列职责：」
-/
def check_93dc882ded32_6 := review .obligation 6
theorem rule_93dc882ded32_6 (xs : List Item) :
    check_93dc882ded32_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_93dc882ded32_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_93dc882ded32_6 (List.replicate 6 .yes) = .clear := by decide
example : check_93dc882ded32_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_93dc882ded32_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第七条　省、设区的市有关主管部门分工管理本行政区域内本部门、本行业的标准化工作，依法履行下列职责：
（一）制定本部门、本行业的标准化工作计划，建立标准化工作与业务工作同步规划、落实的工作机制；
（二）负责本部门、本行业地方标准的立项申请、组织起草、征求意见、提出复审建议；
（三）推动和指导本部门、本行业团体标准、企业标准的制定；
（四）组织本部门、本行业国家标准、行业标准和地方标准的宣传和实施，对标准的实施进行监督检查；
（五）协助管理本部门、本行业的标准化技术委员会；
（六）推进本部门、本行业国际标准化工作；
（七）法律、法规规定的其他职责。
县级人民政府有关主管部门分工管理本行政区域内本部门、本行业的标准化工作。
分项义务 · 「省、设区的市有关主管部门分工管理本行政区域内本部门、本行业的标准化工作，依法履行下列职责：」
-/
def check_93dc882ded32_7 := review .obligation 7
theorem rule_93dc882ded32_7 (xs : List Item) :
    check_93dc882ded32_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_93dc882ded32_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_93dc882ded32_7 (List.replicate 7 .yes) = .clear := by decide
example : check_93dc882ded32_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_93dc882ded32_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位、其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。档案的具体范围按照国家和省有关规定执行。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动，适用本条例。」
-/
def domain_d499ecdbddb1_2 : Domain := ⟨"浙江省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动", false⟩
def check_d499ecdbddb1_2 := route domain_d499ecdbddb1_2
theorem rule_d499ecdbddb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d499ecdbddb1_2 p c fact other = .included ↔ territory domain_d499ecdbddb1_2 p c ∧
    fact domain_d499ecdbddb1_2.subject = .yes ∧ (domain_d499ecdbddb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d499ecdbddb1_2 p c fact other
example : check_d499ecdbddb1_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d499ecdbddb1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d499ecdbddb1_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第五十二条　有下列情形之一的，责令停止违法行为，并按照《森林法》《森林法实施条例》有关滥伐林木的规定处罚：
（一）未取得林木采伐许可证或者违反林木采伐许可证规定的数量、树种、方式、时间或者地点，采伐本单位或者本人所有林木的，但农村居民采伐自留地、房前屋后个人所有的零星林木除外；
（二）在林木采伐许可证规定的地点以内，违反时间、数量、树种或者方式等规定采伐他人所有林木的；
林木权属争议一方在林木权属确定之前擅自采伐有争议林木的，按照前款规定处罚。
列举情形之一 · 「有下列情形之一的，责令停止违法行为，并按照《森林法》《森林法实施条例》有关滥伐林木的规定处罚：」
-/
def check_1c112990b7c6_52 := review .alternative 2
theorem rule_1c112990b7c6_52 (xs : List Item) :
    check_1c112990b7c6_52 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_1c112990b7c6_52 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_1c112990b7c6_52 (List.replicate 2 .no) = .clear := by decide
example : check_1c112990b7c6_52 (List.replicate 2 .unknown) = .pending := by decide
example : check_1c112990b7c6_52 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第二条　本条例适用于本省行政区域内的殡葬活动及其管理。
地域和事项 · 「本条例适用于本省行政区域内的殡葬活动及其管理。」
-/
def domain_a5d48e7916ba_2 : Domain := ⟨"浙江省", "", "的殡葬活动及其管理", false⟩
def check_a5d48e7916ba_2 := route domain_a5d48e7916ba_2
theorem rule_a5d48e7916ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5d48e7916ba_2 p c fact other = .included ↔ territory domain_a5d48e7916ba_2 p c ∧
    fact domain_a5d48e7916ba_2.subject = .yes ∧ (domain_a5d48e7916ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5d48e7916ba_2 p c fact other
example : check_a5d48e7916ba_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_a5d48e7916ba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5d48e7916ba_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文
第二条　本省行政区域内设区的市、县（市、区）、乡镇民生实事项目的征集和提出、审议和票决、实施和监督及相关活动，适用本规定。
本规定所称的民生实事项目，是指设区的市、县（市、区）、乡镇人民政府在广泛征集人民群众意见和建议基础上提出，经本级人民代表大会全体会议投票决定，交由本级人民政府组织实施的民生类公共事业项目。
地域和事项 · 「本省行政区域内设区的市、县（市、区）、乡镇民生实事项目的征集和提出、审议和票决、实施和监督及相关活动，适用本规定。」
-/
def domain_c7aa86c76a68_2 : Domain := ⟨"浙江省", "", "设区的市、县（市、区）、乡镇民生实事项目的征集和提出、审议和票决、实施和监督及相关活动", false⟩
def check_c7aa86c76a68_2 := route domain_c7aa86c76a68_2
theorem rule_c7aa86c76a68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7aa86c76a68_2 p c fact other = .included ↔ territory domain_c7aa86c76a68_2 p c ∧
    fact domain_c7aa86c76a68_2.subject = .yes ∧ (domain_c7aa86c76a68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7aa86c76a68_2 p c fact other
example : check_c7aa86c76a68_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_c7aa86c76a68_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7aa86c76a68_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文
第二条　本省行政区域内民用机场规划建设、运营管理、安全环境保护以及低空飞行促进、航空产业发展等活动，适用本条例。
地域和事项 · 「本省行政区域内民用机场规划建设、运营管理、安全环境保护以及低空飞行促进、航空产业发展等活动，适用本条例。」
-/
def domain_a1ecc1898a52_2 : Domain := ⟨"浙江省", "", "民用机场规划建设、运营管理、安全环境保护以及低空飞行促进、航空产业发展等活动", false⟩
def check_a1ecc1898a52_2 := route domain_a1ecc1898a52_2
theorem rule_a1ecc1898a52_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1ecc1898a52_2 p c fact other = .included ↔ territory domain_a1ecc1898a52_2 p c ∧
    fact domain_a1ecc1898a52_2.subject = .yes ∧ (domain_a1ecc1898a52_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1ecc1898a52_2 p c fact other
example : check_a1ecc1898a52_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_a1ecc1898a52_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1ecc1898a52_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第十七条　引导和支持民营企业发展对外贸易，积极参与"一带一路"项目建设，依法合理有序开展境外投资活动。
商务、发展和改革、司法行政、市场监督管理等部门应当加强与国家派驻浙江的税务、海关、金融监督管理、外汇管理、国家安全等机构在服务和监管方面的协作，并履行下列职责：
（一）提供本省主要出口、投资国家和地区相关政策法规以及国际惯例的信息服务；
（二）预警、通报有关国家政治、经济和社会重大风险以及对外贸易预警信息，并提供应对指导；
（三）组织对外贸易、境外投资、贸易摩擦应对、知识产权保护等方面的培训；
（四）国家和省规定的其他职责。
分项义务 · 「商务、发展和改革、司法行政、市场监督管理等部门应当加强与国家派驻浙江的税务、海关、金融监督管理、外汇管理、国家安全等机构在服务和监管方面的协作，并履行下列职责：」
-/
def check_e1daa62f07b2_17 := review .obligation 4
theorem rule_e1daa62f07b2_17 (xs : List Item) :
    check_e1daa62f07b2_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e1daa62f07b2_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e1daa62f07b2_17 (List.replicate 4 .yes) = .clear := by decide
example : check_e1daa62f07b2_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1daa62f07b2_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第三十条　民营企业及其经营管理者的合法权益受法律保护。任何单位或者个人不得实施下列行为：
（一）干预依法应当由民营企业自主决策的事项；
（二）使用刑事措施处理不涉嫌犯罪的经济纠纷；
（三）强制或者变相强制民营企业捐款捐助或者向民营企业摊派；
（四）其他侵害民营企业及其经营管理者合法权益的行为。
分项禁止 · 「任何单位或者个人不得实施下列行为：」
-/
def check_e1daa62f07b2_30 := review .prohibition 4
theorem rule_e1daa62f07b2_30 (xs : List Item) :
    check_e1daa62f07b2_30 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e1daa62f07b2_30 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e1daa62f07b2_30 (List.replicate 4 .no) = .clear := by decide
example : check_e1daa62f07b2_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1daa62f07b2_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第十一条　乡镇人民政府、街道办事处应当对本管辖区内水上交通安全管理履行下列职责：
（一）确定船舶水上交通安全管理的专（兼）职人员；
（二）负责内河农（林）自用船舶的编号造册、船号牌发放，开展必要的安全和救生知识宣传；
（三）指导、督促村（居）民委员会、船舶所有人建立健全船舶安全责任制；
（四）协助开展安全检查，督促村（居）民委员会、船舶所有人落实安全隐患的防范和整改工作。
分项义务 · 「乡镇人民政府、街道办事处应当对本管辖区内水上交通安全管理履行下列职责：」
-/
def check_b99909327e05_11 := review .obligation 4
theorem rule_b99909327e05_11 (xs : List Item) :
    check_b99909327e05_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b99909327e05_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b99909327e05_11 (List.replicate 4 .yes) = .clear := by decide
example : check_b99909327e05_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_b99909327e05_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第十五条　船舶的所有人或者经营人对其船舶的水上交通安全承担主体责任，应当履行下列义务：
（一）建立健全并落实安全生产、安全管理制度和措施；
（二）按照规定要求设立安全管理机构、配备安全管理人员，制定船舶的调度、使用、维修、保养制度及操作规程，保证船舶适航、船员适任；
（三）制定水上交通安全应急预案，并定期演练；
（四）保证安全生产和安全管理工作必要的资金、技术投入；
（五）客运经营企业定期开展客运航线安全评估；
（六）法律、法规规定的其他义务。
分项义务 · 「船舶的所有人或者经营人对其船舶的水上交通安全承担主体责任，应当履行下列义务：」
-/
def check_b99909327e05_15 := review .obligation 6
theorem rule_b99909327e05_15 (xs : List Item) :
    check_b99909327e05_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b99909327e05_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b99909327e05_15 (List.replicate 6 .yes) = .clear := by decide
example : check_b99909327e05_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_b99909327e05_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第四十一条　受气象、海况、水情、技术状况等客观条件限制，水上搜救行动无法进行的，水上搜救机构可以决定中止水上搜救行动；中止原因消除后，应当立即恢复水上搜救行动。
有下列情形之一的，水上搜救机构可以按照规定权限决定终止水上搜救行动：
（一）所有可能存在遇险人员的区域均已搜寻；
（二）遇险人员在当时的气温、水温、风浪等自然条件下已经不可能生存；
（三）遇险人员已经成功获救或者紧急情况已经消除；
（四）水域污染事件的危害已经得到控制或者消除。
决定终止水上搜救行动的，水上搜救机构应当及时向参加水上搜救的船舶、设施、航空器、单位和人员通报。
列举情形之一 · 「有下列情形之一的，水上搜救机构可以按照规定权限决定终止水上搜救行动：」
-/
def check_b99909327e05_41 := review .alternative 4
theorem rule_b99909327e05_41 (xs : List Item) :
    check_b99909327e05_41 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b99909327e05_41 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b99909327e05_41 (List.replicate 4 .no) = .clear := by decide
example : check_b99909327e05_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_b99909327e05_41 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第二条　本省行政区域内水利工程的安全管理，适用本条例。
本条例所称的水利工程，是指开发、利用、控制、调配、保护水资源和防洪、防风暴潮的各类工程。
地域和事项 · 「本省行政区域内水利工程的安全管理，适用本条例。」
-/
def domain_5235ea733c1f_2 : Domain := ⟨"浙江省", "", "水利工程的安全管理", false⟩
def check_5235ea733c1f_2 := route domain_5235ea733c1f_2
theorem rule_5235ea733c1f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5235ea733c1f_2 p c fact other = .included ↔ territory domain_5235ea733c1f_2 p c ∧
    fact domain_5235ea733c1f_2.subject = .yes ∧ (domain_5235ea733c1f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5235ea733c1f_2 p c fact other
example : check_5235ea733c1f_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5235ea733c1f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5235ea733c1f_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文
第二条　本条例适用于本省行政区域内的水文活动及其管理。
本条例所称水文活动，是指水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动。
地域和事项 · 「本条例适用于本省行政区域内的水文活动及其管理。」
-/
def domain_611dfddf80fa_2 : Domain := ⟨"浙江省", "", "的水文活动及其管理", false⟩
def check_611dfddf80fa_2 := route domain_611dfddf80fa_2
theorem rule_611dfddf80fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_611dfddf80fa_2 p c fact other = .included ↔ territory domain_611dfddf80fa_2 p c ∧
    fact domain_611dfddf80fa_2.subject = .yes ∧ (domain_611dfddf80fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_611dfddf80fa_2 p c fact other
example : check_611dfddf80fa_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_611dfddf80fa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_611dfddf80fa_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文
第二条　本条例适用于本省行政区域内地表水体及地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内地表水体及地下水体的污染防治。」
-/
def domain_f995474ca4e9_2 : Domain := ⟨"浙江省", "", "地表水体及地下水体的污染防治", false⟩
def check_f995474ca4e9_2 := route domain_f995474ca4e9_2
theorem rule_f995474ca4e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f995474ca4e9_2 p c fact other = .included ↔ territory domain_f995474ca4e9_2 p c ∧
    fact domain_f995474ca4e9_2.subject = .yes ∧ (domain_f995474ca4e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f995474ca4e9_2 p c fact other
example : check_f995474ca4e9_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f995474ca4e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f995474ca4e9_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文
第二条　本省行政区域内开发、利用、节约、保护和管理水资源等活动，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「本省行政区域内开发、利用、节约、保护和管理水资源等活动，适用本条例。」
-/
def domain_9a4be0f5e2d3_2 : Domain := ⟨"浙江省", "", "开发、利用、节约、保护和管理水资源等活动", false⟩
def check_9a4be0f5e2d3_2 := route domain_9a4be0f5e2d3_2
theorem rule_9a4be0f5e2d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a4be0f5e2d3_2 p c fact other = .included ↔ territory domain_9a4be0f5e2d3_2 p c ∧
    fact domain_9a4be0f5e2d3_2.subject = .yes ∧ (domain_9a4be0f5e2d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a4be0f5e2d3_2 p c fact other
example : check_9a4be0f5e2d3_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9a4be0f5e2d3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a4be0f5e2d3_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第四条　公安边防部门负责沿海船舶边防治安管理，依法履行下列职责：
（一）对出海船舶以及船舶上的人员实施出海边防证件管理；
（二）开展边防巡查；
（三）预防、制止、侦查海上违法犯罪活动；
（四）法律、法规以及国家规定的其他职责。
未设公安边防部门的地方，由县级以上公安机关及其派出机构负责沿海船舶边防治安管理工作。
海洋与渔业、交通运输、海事、海关等部门按照各自职责，配合做好沿海船舶边防治安管理工作。
出海船舶较多的乡镇（街道）、社区、村和企业，可以根据需要建立边防治安管理群众性组织，配备协管人员，在当地公安边防部门指导下开展工作。
分项义务 · 「公安边防部门负责沿海船舶边防治安管理，依法履行下列职责：」
-/
def check_2a1744aeb26f_4 := review .obligation 4
theorem rule_2a1744aeb26f_4 (xs : List Item) :
    check_2a1744aeb26f_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a1744aeb26f_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a1744aeb26f_4 (List.replicate 4 .yes) = .clear := by decide
example : check_2a1744aeb26f_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a1744aeb26f_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第十四条　未经有关部门批准，出海船舶及其人员不得从事下列行为：
（一）进入、停靠国家禁止或者限制进入的海域、岛屿以及临时性警戒区域；
（二）搭靠境外船舶；
（三）将境外船舶引领到未向其开放的港口、锚地。
出海船舶及其人员因不可抗力等原因发生前款第一项、第二项情形的，原因消除后应当立即离开，并在返港后二十四小时内向公安边防部门报告情况，接受调查。
出海船舶需要搭靠停泊在港口、锚地的境外船舶与之进行贸易等活动的，应当按照规定向公安边防部门办理搭靠、登船手续并接受检查。
分项禁止 · 「未经有关部门批准，出海船舶及其人员不得从事下列行为：」
-/
def check_2a1744aeb26f_14 := review .prohibition 3
theorem rule_2a1744aeb26f_14 (xs : List Item) :
    check_2a1744aeb26f_14 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_2a1744aeb26f_14 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_2a1744aeb26f_14 (List.replicate 3 .no) = .clear := by decide
example : check_2a1744aeb26f_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_2a1744aeb26f_14 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第十八条　有下列情形之一的，法律援助机构可以先决定提供法律援助，再进行审查：
（一）诉讼时效即将届满的；
（二）必须立即采取财产保全措施的；
（三）有其他紧急或者特殊情形的。
法律援助机构经审查发现先行提供法律援助不符合条件的，应当终止法律援助，因先行提供法律援助而发生的费用，由申请人负担。
列举情形之一 · 「有下列情形之一的，法律援助机构可以先决定提供法律援助，再进行审查：」
-/
def check_8bd008931384_18 := review .alternative 3
theorem rule_8bd008931384_18 (xs : List Item) :
    check_8bd008931384_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8bd008931384_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8bd008931384_18 (List.replicate 3 .no) = .clear := by decide
example : check_8bd008931384_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_8bd008931384_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文
第二条　本省行政区域内海塘建设、维护和相关监督管理活动，适用本条例。
本条例所称海塘，是指沿海、海岛及河口地区抵御海水侵袭和风暴潮灾害的堤防工程，包括海塘塘身及其附属建筑物（构筑物）、护塘河以及沿塘水闸、沿塘泵站等设施。
地域和事项 · 「本省行政区域内海塘建设、维护和相关监督管理活动，适用本条例。」
-/
def domain_6ee22d207577_2 : Domain := ⟨"浙江省", "", "海塘建设、维护和相关监督管理活动", false⟩
def check_6ee22d207577_2 := route domain_6ee22d207577_2
theorem rule_6ee22d207577_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ee22d207577_2 p c fact other = .included ↔ territory domain_6ee22d207577_2 p c ∧
    fact domain_6ee22d207577_2.subject = .yes ∧ (domain_6ee22d207577_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ee22d207577_2 p c fact other
example : check_6ee22d207577_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_6ee22d207577_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ee22d207577_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文
第二条　本省行政区域内海洋经济发展以及相关活动，适用本条例。
本条例所称海洋经济，是指开发、利用和保护海洋的各类产业活动，以及与之相关联的生产、服务活动的总和。
地域和事项 · 「本省行政区域内海洋经济发展以及相关活动，适用本条例。」
-/
def domain_b83d6c81f783_2 : Domain := ⟨"浙江省", "", "海洋经济发展以及相关活动", false⟩
def check_b83d6c81f783_2 := route domain_b83d6c81f783_2
theorem rule_b83d6c81f783_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b83d6c81f783_2 p c fact other = .included ↔ territory domain_b83d6c81f783_2 p c ∧
    fact domain_b83d6c81f783_2.subject = .yes ∧ (domain_b83d6c81f783_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b83d6c81f783_2 p c fact other
example : check_b83d6c81f783_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_b83d6c81f783_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b83d6c81f783_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十八条　消防救援、住房城乡建设等部门和公安派出所、乡镇人民政府、街道办事处及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行法定监督检查职责的；
（二）对不符合消防安全要求的消防设计文件和建设工程以及公众聚集场所准予审查合格、消防验收合格、消防安全检查合格的；
（三）无故拖延消防设计审查、消防验收、消防安全检查，不在法定期限内履行审批职责的；
（四）发现火灾隐患不及时通知有关单位或者个人整改的；
（五）为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位的；
（六）违法实施行政处罚的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
有关行政机关及其工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处分。
列举情形之一 · 「消防救援、住房城乡建设等部门和公安派出所、乡镇人民政府、街道办事处及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3c86310b273e_68 := review .alternative 7
theorem rule_3c86310b273e_68 (xs : List Item) :
    check_3c86310b273e_68 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_3c86310b273e_68 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_3c86310b273e_68 (List.replicate 7 .no) = .clear := by decide
example : check_3c86310b273e_68 (List.replicate 7 .unknown) = .pending := by decide
example : check_3c86310b273e_68 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第九条　单位和个人使用全民所有的水域、滩涂从事养殖生产的，应当向县级以上人民政府渔业行政主管部门申领养殖证。
申领养殖证应当符合下列条件：
（一）申请养殖的范围符合水域综合利用规划；
（二）养殖品种、规模和方式等符合水产养殖规划；
（三）有相应的生产经营能力；
（四）法律、法规规定的其他条件。
县级以上人民政府渔业行政主管部门应当对申请人提供的材料和有关情况进行审核。符合条件的，报本级人民政府批准，核发养殖证；不符合条件的，不予核发养殖证，并书面说明理由。
分项义务 · 「申领养殖证应当符合下列条件：」
-/
def check_1ff1733f35b3_9 := review .obligation 4
theorem rule_1ff1733f35b3_9 (xs : List Item) :
    check_1ff1733f35b3_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1ff1733f35b3_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1ff1733f35b3_9 (List.replicate 4 .yes) = .clear := by decide
example : check_1ff1733f35b3_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_1ff1733f35b3_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第二条　本条例适用于本省行政区域内渔港的建设、使用和管理，渔业船舶的建造（修理）、使用和管理，以及其他相关活动的管理。
地域和事项 · 「本条例适用于本省行政区域内渔港的建设、使用和管理，渔业船舶的建造（修理）、使用和管理，以及其他相关活动的管理。」
-/
def domain_2b02537c1054_2 : Domain := ⟨"浙江省", "", "渔港的建设、使用和管理，渔业船舶的建造（修理）、使用和管理，以及其他相关活动的管理", false⟩
def check_2b02537c1054_2 := route domain_2b02537c1054_2
theorem rule_2b02537c1054_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b02537c1054_2 p c fact other = .included ↔ territory domain_2b02537c1054_2 p c ∧
    fact domain_2b02537c1054_2.subject = .yes ∧ (domain_2b02537c1054_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b02537c1054_2 p c fact other
example : check_2b02537c1054_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b02537c1054_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b02537c1054_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文
第二条　本省行政区域内能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动，适用本条例。
地域和事项 · 「本省行政区域内能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动，适用本条例。」
-/
def domain_6b589c75caf0_2 : Domain := ⟨"浙江省", "", "能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动", false⟩
def check_6b589c75caf0_2 := route domain_6b589c75caf0_2
theorem rule_6b589c75caf0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b589c75caf0_2 p c fact other = .included ↔ territory domain_6b589c75caf0_2 p c ∧
    fact domain_6b589c75caf0_2.subject = .yes ∧ (domain_6b589c75caf0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b589c75caf0_2 p c fact other
example : check_6b589c75caf0_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b589c75caf0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b589c75caf0_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第二条　本条例适用于本省行政区域内港口的规划、建设、维护、经营、管理及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内港口的规划、建设、维护、经营、管理及其相关活动。」
-/
def domain_8c2858cb0fb8_2 : Domain := ⟨"浙江省", "", "港口的规划、建设、维护、经营、管理及其相关活动", false⟩
def check_8c2858cb0fb8_2 := route domain_8c2858cb0fb8_2
theorem rule_8c2858cb0fb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c2858cb0fb8_2 p c fact other = .included ↔ territory domain_8c2858cb0fb8_2 p c ∧
    fact domain_8c2858cb0fb8_2.subject = .yes ∧ (domain_8c2858cb0fb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c2858cb0fb8_2 p c fact other
example : check_8c2858cb0fb8_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8c2858cb0fb8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c2858cb0fb8_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第二十条　从事港口经营，应当具备下列条件：
（一）有固定的经营场所；
（二）有与经营业务相适应的港口设施、设备；
（三）有与经营业务相适应的专业技术人员和管理人员；
（四）法律、法规规定的其他条件。
从事危险货物港口装卸作业的港口经营人，还应当依法取得由所在地港口主管部门核发的危险货物港口作业资质证书，其装卸作业人员应当具备相应专业知识。其中，从事危险化学品港口装卸作业的港口经营人，其装卸管理人员应当取得港口主管部门按规定核发的从业资格证。
从事港口经营的具体条件，由省交通运输主管部门根据本条例和国家有关规定，结合本省沿海和内河港口实际作出规定，并向社会公布。
分项义务 · 「从事港口经营，应当具备下列条件：」
-/
def check_8c2858cb0fb8_20 := review .obligation 4
theorem rule_8c2858cb0fb8_20 (xs : List Item) :
    check_8c2858cb0fb8_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c2858cb0fb8_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c2858cb0fb8_20 (List.replicate 4 .yes) = .clear := by decide
example : check_8c2858cb0fb8_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c2858cb0fb8_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第三十四条　有下列情形之一的，港口经营人应当立即采取应急措施，并及时报告所在地港口主管部门：
（一）发现未申报或者申报不实的危险货物；
（二）在普通货物中发现危险货物；
（三）在已申报的危险货物中发现性质相抵触的危险货物，且不满足国家标准及行业标准中有关积载、隔离、堆码要求；
（四）其他可能危及港口安全的情形。
港口主管部门接到港口经营人报告后，应当按照预案的要求和有关规定及时提出处理意见，并告知港口经营人。
列举情形之一 · 「有下列情形之一的，港口经营人应当立即采取应急措施，并及时报告所在地港口主管部门：」
-/
def check_8c2858cb0fb8_34 := review .alternative 4
theorem rule_8c2858cb0fb8_34 (xs : List Item) :
    check_8c2858cb0fb8_34 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8c2858cb0fb8_34 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8c2858cb0fb8_34 (List.replicate 4 .no) = .clear := by decide
example : check_8c2858cb0fb8_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c2858cb0fb8_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第二十一条　设立省级湿地公园，应当由所在地设区的市或者县（市、区）人民政府提出申请。省级湿地公园跨县（市、区）行政区域的，由相关县（市、区）人民政府或者其共同的上一级人民政府提出申请。
设立省级湿地公园，应当提交下列材料：
（一）湿地资源状况调查报告和影像资料；
（二）土地（水域、海域）权属清楚、无争议的材料；
（三）妥善处理相关权利人合法权益的方案；
（四）拟报批的湿地公园总体规划，包括名称、面积、范围边界及其矢量数据、位置、资源分布、土地利用现状、功能分区、保护和利用方案等。
省林业主管部门受理省级湿地公园设立申请后，应当会同有关部门组织专家进行评审，并审核提出意见，报省人民政府批准。
经批准设立的省级湿地公园，不得擅自调整面积和范围边界。确需调整的，按照原批准程序办理。
分项义务 · 「设立省级湿地公园，应当提交下列材料：」
-/
def check_bb778b941e24_21 := review .obligation 4
theorem rule_bb778b941e24_21 (xs : List Item) :
    check_bb778b941e24_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bb778b941e24_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bb778b941e24_21 (List.replicate 4 .yes) = .clear := by decide
example : check_bb778b941e24_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_bb778b941e24_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第十五条　申请管道燃气特许经营权的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有相应的履约能力及责任承担能力；
（四）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（五）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（六）承诺接受特许经营协议的有关强制性要求；
（七）法律、法规规定的其他条件。
管道燃气特许经营权的授予，应当遵守法律、法规规定，遵循公开、公平、公正原则。
分项义务 · 「申请管道燃气特许经营权的企业，应当具备下列条件：」
-/
def check_f8c3d578aea2_15 := review .obligation 7
theorem rule_f8c3d578aea2_15 (xs : List Item) :
    check_f8c3d578aea2_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f8c3d578aea2_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f8c3d578aea2_15 (List.replicate 7 .yes) = .clear := by decide
example : check_f8c3d578aea2_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_f8c3d578aea2_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第十八条　瓶装燃气经营实行许可制度。未取得瓶装燃气经营许可证的单位和个人，不得从事瓶装燃气经营活动。
从事瓶装燃气经营的单位和个人，应当具备下列条件：
（一）有稳定的、符合国家和省有关标准的燃气气源；
（二）有符合国家标准的贮存、充装、配送等相应的场地、设施、设备和工具；
（三）有与经营规模相适应的管理、技术人员；
（四）有完善的安全管理制度和健全的经营方案，并明确安全责任人；
（五）有相应的安全事故责任承担能力；
（六）法律、法规规定的其他条件。
本条第二款第五项规定的安全事故责任承担能力的具体标准，由省燃气主管部门制定，并报省人民政府批准后执行。
从事瓶装燃气充装的，还应当依法取得气瓶充装许可证。
分项义务 · 「从事瓶装燃气经营的单位和个人，应当具备下列条件：」
-/
def check_f8c3d578aea2_18 := review .obligation 6
theorem rule_f8c3d578aea2_18 (xs : List Item) :
    check_f8c3d578aea2_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f8c3d578aea2_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f8c3d578aea2_18 (List.replicate 6 .yes) = .clear := by decide
example : check_f8c3d578aea2_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_f8c3d578aea2_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第二十条　从事瓶装燃气经营的单位和个人应当遵守下列规定：
（一）不得向无瓶装燃气经营许可证的单位和个人供应用于销售的燃气；
（二）不得向燃气用户提供非法制造、报废、改装的气瓶或者超期限未检验、检验不合格的气瓶；
（三）不得为非法制造、报废、改装的气瓶或者超期限未检验、检验不合格的气瓶充装燃气；
（四）不得在未经核准的场地存放已充装气瓶；
（五）燃气充装量应当在国家规定的允许误差范围内；
（六）瓶装燃气残液量超过规定的，应当先抽出残液后再充装燃气；
（七）气瓶充装后，应当标明充装单位；
（八）瓶装燃气的运输应当符合国家和省有关危险品运输的规定；
（九）法律、法规的其他有关规定。
分项义务 · 「从事瓶装燃气经营的单位和个人应当遵守下列规定：」
-/
def check_f8c3d578aea2_20 := review .obligation 9
theorem rule_f8c3d578aea2_20 (xs : List Item) :
    check_f8c3d578aea2_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f8c3d578aea2_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f8c3d578aea2_20 (List.replicate 9 .yes) = .clear := by decide
example : check_f8c3d578aea2_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_f8c3d578aea2_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文
第二条　本省行政区域内的爱国卫生工作及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_798d0aa54709_2 : Domain := ⟨"浙江省", "", "的爱国卫生工作及其监督管理", false⟩
def check_798d0aa54709_2 := route domain_798d0aa54709_2
theorem rule_798d0aa54709_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_798d0aa54709_2 p c fact other = .included ↔ territory domain_798d0aa54709_2 p c ∧
    fact domain_798d0aa54709_2.subject = .yes ∧ (domain_798d0aa54709_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_798d0aa54709_2 p c fact other
example : check_798d0aa54709_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_798d0aa54709_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_798d0aa54709_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文
第二条　本条例适用于本省行政区域内的生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的生态环境保护及其监督管理活动。」
-/
def domain_2f965052cd82_2 : Domain := ⟨"浙江省", "", "的生态环境保护及其监督管理活动", false⟩
def check_2f965052cd82_2 := route domain_2f965052cd82_2
theorem rule_2f965052cd82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f965052cd82_2 p c fact other = .included ↔ territory domain_2f965052cd82_2 p c ∧
    fact domain_2f965052cd82_2.subject = .yes ∧ (domain_2f965052cd82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f965052cd82_2 p c fact other
example : check_2f965052cd82_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2f965052cd82_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f965052cd82_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文
第十八条　依法应当编制生态环境影响报告书、生态环境影响报告表的建设项目，在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的污染防治设施进行验收。
建设项目的污染防治设施已建成并有下列情形之一的，建设单位可以先行验收：
（一）建设项目未达到生态环境影响评价批准文件确定的生产规模，但符合国家和省产业政策规定的最低产能要求的；
（二）建设项目符合污染防治设施竣工验收的其他条件，但生产负荷无法达到国家污染防治设施竣工验收技术规范规定要求的。
前款建设项目的生产规模达到生态环境影响评价批准文件确定的规模、生产负荷达到国家污染防治设施竣工验收技术规范规定要求的，建设单位应当重新对污染防治设施进行验收。
列举情形之一 · 「建设项目的污染防治设施已建成并有下列情形之一的，建设单位可以先行验收：」
-/
def check_2f965052cd82_18 := review .alternative 2
theorem rule_2f965052cd82_18 (xs : List Item) :
    check_2f965052cd82_18 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2f965052cd82_18 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2f965052cd82_18 (List.replicate 2 .no) = .clear := by decide
example : check_2f965052cd82_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_2f965052cd82_18 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文
第十九条　推行环境污染防治协议制度。有下列情形之一的，设区的市、县（市、区）人民政府或者其指定的部门可以与排污单位签订环境污染防治协议，明确相应的权利和义务：
（一）根据生态环境治理要求，排污单位主动提出执行严于法律、法规和国家、省有关标准规定的排放要求的；
（二）根据自身技术改进情况和污染防治水平，排污单位主动提出削减排放要求的；
（三）排污单位排放国家、省尚未制定排放标准的污染物的。
环境污染防治协议应当明确污染物减排目标、措施、期限、奖励和支持措施等内容。环境污染防治协议的示范文本由省生态环境主管部门制定。
列举情形之一 · 「有下列情形之一的，设区的市、县（市、区）人民政府或者其指定的部门可以与排污单位签订环境污染防治协议，明确相应的权利和义务：」
-/
def check_2f965052cd82_19 := review .alternative 3
theorem rule_2f965052cd82_19 (xs : List Item) :
    check_2f965052cd82_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2f965052cd82_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2f965052cd82_19 (List.replicate 3 .no) = .clear := by decide
example : check_2f965052cd82_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f965052cd82_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第二条　本省行政区域内生活垃圾的源头减量、分类、投放、收集、运输、处理以及相关设施的规划建设等活动及其监督管理，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本省行政区域内生活垃圾的源头减量、分类、投放、收集、运输、处理以及相关设施的规划建设等活动及其监督管理，适用本条例。」
-/
def domain_8356279fe0f8_2 : Domain := ⟨"浙江省", "", "生活垃圾的源头减量、分类、投放、收集、运输、处理以及相关设施的规划建设等活动及其监督管理", false⟩
def check_8356279fe0f8_2 := route domain_8356279fe0f8_2
theorem rule_8356279fe0f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8356279fe0f8_2 p c fact other = .included ↔ territory domain_8356279fe0f8_2 p c ∧
    fact domain_8356279fe0f8_2.subject = .yes ∧ (domain_8356279fe0f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8356279fe0f8_2 p c fact other
example : check_8356279fe0f8_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8356279fe0f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8356279fe0f8_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第三十一条　生活垃圾分类投放管理责任人应当履行下列义务：
（一）建立生活垃圾分类投放责任制和日常管理制度；
（二）开展生活垃圾分类知识宣传，指导、监督单位和个人分类投放生活垃圾；
（三）按照有关规定设置、清洁和维护生活垃圾分类投放收集容器；
（四）将分类投放的生活垃圾交给符合规定条件的生活垃圾收集、运输单位；
（五）对不按照规定分类投放生活垃圾的单位和个人，予以劝导，并督促改正；拒不改正的，及时向所在地乡镇人民政府、街道办事处或者生活垃圾管理部门报告。
乡镇人民政府、街道办事处应当对辖区内管理责任人履行管理责任的情况进行监督，对违反生活垃圾分类投放规定依法应当给予处罚的，及时报告生活垃圾管理部门。物业服务企业作为管理责任人的，物业主管部门应当将其履行管理责任的情况纳入行业监管内容。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列义务：」
-/
def check_8356279fe0f8_31 := review .obligation 5
theorem rule_8356279fe0f8_31 (xs : List Item) :
    check_8356279fe0f8_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8356279fe0f8_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8356279fe0f8_31 (List.replicate 5 .yes) = .clear := by decide
example : check_8356279fe0f8_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_8356279fe0f8_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第三十三条　生活垃圾的收集、运输单位，应当遵守下列规定：
（一）使用符合规定的生活垃圾类别标志、标识的密闭化车辆、船舶；
（二）将分类收集的生活垃圾按照规定的频次、时间运输至规定的地点，不得沿途丢弃、遗撒生活垃圾；
（三）不得将分类投放的生活垃圾混合收集、运输；
（四）建立管理台账，记录生活垃圾来源、类别、数量和去向，定期向生活垃圾管理部门报送信息。
生活垃圾的收集、运输单位发现生活垃圾分类投放管理责任人交运的生活垃圾未按规定分类的，应当及时向所在地乡镇人民政府、街道办事处或者生活垃圾管理部门报告。
分项义务 · 「生活垃圾的收集、运输单位，应当遵守下列规定：」
-/
def check_8356279fe0f8_33 := review .obligation 4
theorem rule_8356279fe0f8_33 (xs : List Item) :
    check_8356279fe0f8_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8356279fe0f8_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8356279fe0f8_33 (List.replicate 4 .yes) = .clear := by decide
example : check_8356279fe0f8_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_8356279fe0f8_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第三十八条　生活垃圾处理单位应当遵守下列规定：
（一）保持生活垃圾处理设施、设备正常运行，按照国家、省有关标准分类接收和处理生活垃圾；
（二）按照技术规范、操作规程和污染控制标准处理生活垃圾，及时处理产生的废水、废气、废渣；
（三）建立管理台账，如实记录接收的生活垃圾来源、种类、数量以及再生产品去向等信息，并定期向生活垃圾管理部门报送信息；
（四）建立健全生态环境信息公开制度，依法安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时向社会公开；监测设备应当与所在地生态环境主管部门的监控设备联网。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_8356279fe0f8_38 := review .obligation 4
theorem rule_8356279fe0f8_38 (xs : List Item) :
    check_8356279fe0f8_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8356279fe0f8_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8356279fe0f8_38 (List.replicate 4 .yes) = .clear := by decide
example : check_8356279fe0f8_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_8356279fe0f8_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第七十二条　任何单位和个人不得从事下列危害发电设施、变电设施安全的行为：
（一）在发电厂、变电站（所）、换流站（接地极址）围墙外侧三米内修建可能危及电力设施安全的建筑物、构筑物，种植可能危及电力设施安全的植物；
（二）在发电厂、变电站（所）、换流站（接地极址）围墙外侧五米内堆放或者焚烧谷物、草料、木材、稻秆和油料等易燃易爆或者可能危及电力设施安全的物品；
（三）在火力发电设施水工建筑物周围一百米的水域内炸鱼、捕鱼、游泳、划船以及其他可能危及水工建筑物安全的行为；
（四）以封堵、拆卸等方式破坏与电力生产运行有关的供水、排水、供电、供气、通道等设施；
（五）其他危害发电设施、变电设施安全的行为。
分项禁止 · 「任何单位和个人不得从事下列危害发电设施、变电设施安全的行为：」
-/
def check_db3c70e51283_72 := review .prohibition 5
theorem rule_db3c70e51283_72 (xs : List Item) :
    check_db3c70e51283_72 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_db3c70e51283_72 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_db3c70e51283_72 (List.replicate 5 .no) = .clear := by decide
example : check_db3c70e51283_72 (List.replicate 5 .unknown) = .pending := by decide
example : check_db3c70e51283_72 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二条　本省行政区域内的电动自行车生产、销售、登记、通行、停放及其相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具备脚踏骑行功能和电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本省行政区域内的电动自行车生产、销售、登记、通行、停放及其相关管理活动，适用本条例。」
-/
def domain_a30362540735_2 : Domain := ⟨"浙江省", "", "的电动自行车生产、销售、登记、通行、停放及其相关管理活动", false⟩
def check_a30362540735_2 := route domain_a30362540735_2
theorem rule_a30362540735_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a30362540735_2 p c fact other = .included ↔ territory domain_a30362540735_2 p c ∧
    fact domain_a30362540735_2.subject = .yes ∧ (domain_a30362540735_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a30362540735_2 p c fact other
example : check_a30362540735_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_a30362540735_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a30362540735_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第二条　本条例适用于本省行政区域内知识产权的保护和促进以及相关活动。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本条例适用于本省行政区域内知识产权的保护和促进以及相关活动。」
-/
def domain_d649c9985651_2 : Domain := ⟨"浙江省", "", "知识产权的保护和促进以及相关活动", false⟩
def check_d649c9985651_2 := route domain_d649c9985651_2
theorem rule_d649c9985651_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d649c9985651_2 p c fact other = .included ↔ territory domain_d649c9985651_2 p c ∧
    fact domain_d649c9985651_2.subject = .yes ∧ (domain_d649c9985651_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d649c9985651_2 p c fact other
example : check_d649c9985651_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d649c9985651_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d649c9985651_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文
第二条　本省行政区域内的社会养老服务及其监督管理工作，适用本条例。
本条例所称社会养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府的基本公共服务、社会组织的公益性和互助性服务、企业的市场化服务共同组成的为老年人养老提供的社会化服务，包括居家养老服务、机构养老服务等。
地域和事项 · 「本省行政区域内的社会养老服务及其监督管理工作，适用本条例。」
-/
def domain_cc537830a43c_2 : Domain := ⟨"浙江省", "", "的社会养老服务及其监督管理工作", false⟩
def check_cc537830a43c_2 := route domain_cc537830a43c_2
theorem rule_cc537830a43c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc537830a43c_2 p c fact other = .included ↔ territory domain_cc537830a43c_2 p c ∧
    fact domain_cc537830a43c_2.subject = .yes ∧ (domain_cc537830a43c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc537830a43c_2 p c fact other
example : check_cc537830a43c_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_cc537830a43c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc537830a43c_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文
第五十一条　有下列情形之一的，应当停止救助：
（一）家庭收入和财产状况经核查超出规定标准的；
（二）不按照规定如实申报家庭收入和财产状况的；
（三）拒绝接受社会救助管理部门对其家庭收入和财产状况进行核查的；
（四）采取虚报、隐瞒、伪造等手段骗取救助的；
（五）法律、法规规定的其他情形。
社会救助管理部门决定停止救助的，应当书面说明理由。
列举情形之一 · 「有下列情形之一的，应当停止救助：」
-/
def check_f99aa438d81a_51 := review .alternative 5
theorem rule_f99aa438d81a_51 (xs : List Item) :
    check_f99aa438d81a_51 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f99aa438d81a_51 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f99aa438d81a_51 (List.replicate 5 .no) = .clear := by decide
example : check_f99aa438d81a_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_f99aa438d81a_51 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第三条　县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，依法履行下列职责：
（一）组织宣传禁毒法律、法规、政策和毒品预防知识；
（二）明确成员单位禁毒工作职责分工，协调解决禁毒工作中的重大问题；
（三）组织制定和实施禁毒工作规划和年度工作计划，监督检查成员单位和下级人民政府年度禁毒工作目标完成情况；
（四）组织开展毒情监测、评估、预警工作，建立健全药物滥用监测预警和毒情通报机制，定期研判和发布毒情形势；
（五）督促落实禁毒工作责任并组织考核，组织开展禁毒示范创建和禁毒重点整治；
（六）上级禁毒委员会和本级人民政府规定的其他职责。
县级以上人民政府禁毒委员会办公室设在同级公安机关，配备必要工作人员，承担禁毒委员会的日常工作。
县级以上人民政府禁毒委员会成员单位应当按照禁毒委员会和上级主管部门要求，履行禁毒工作职责，并定期向禁毒委员会报告禁毒工作情况。
分项义务 · 「县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，依法履行下列职责：」
-/
def check_45cded9256a2_3 := review .obligation 6
theorem rule_45cded9256a2_3 (xs : List Item) :
    check_45cded9256a2_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_45cded9256a2_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_45cded9256a2_3 (List.replicate 6 .yes) = .clear := by decide
example : check_45cded9256a2_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_45cded9256a2_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文
第二条　本省行政区域内的科学技术普及工作以及相关活动，适用本条例。
本条例所称的科学技术普及（以下简称科普），是指国家和社会采取公众易于理解、接受、参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本省行政区域内的科学技术普及工作以及相关活动，适用本条例。」
-/
def domain_3d9c7892e2ec_2 : Domain := ⟨"浙江省", "", "的科学技术普及工作以及相关活动", false⟩
def check_3d9c7892e2ec_2 := route domain_3d9c7892e2ec_2
theorem rule_3d9c7892e2ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d9c7892e2ec_2 p c fact other = .included ↔ territory domain_3d9c7892e2ec_2 p c ∧
    fact domain_3d9c7892e2ec_2.subject = .yes ∧ (domain_3d9c7892e2ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d9c7892e2ec_2 p c fact other
example : check_3d9c7892e2ec_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_3d9c7892e2ec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d9c7892e2ec_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文
第二条　本省行政区域内从事科学技术进步以及相关服务和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内从事科学技术进步以及相关服务和管理等活动，适用本条例。」
-/
def domain_84498656d85e_2 : Domain := ⟨"浙江省", "", "从事科学技术进步以及相关服务和管理等活动", false⟩
def check_84498656d85e_2 := route domain_84498656d85e_2
theorem rule_84498656d85e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84498656d85e_2 p c fact other = .included ↔ territory domain_84498656d85e_2 p c ∧
    fact domain_84498656d85e_2.subject = .yes ∧ (domain_84498656d85e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84498656d85e_2 p c fact other
example : check_84498656d85e_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_84498656d85e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84498656d85e_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文
第七十七条　研究开发机构、高等学校、企业、医疗卫生机构及其科学技术人员有下列情形之一的，由有关部门依法予以处理，记入科研诚信档案，直接负责的主管人员和其他直接责任人员在规定的期限内不得承担或者参与财政性科学技术资金支持的科学技术活动、申请相关科学技术活动行政许可：
（一）泄露国家科学技术秘密的；
（二）开展危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术活动的；
（三）侵犯他人知识产权的；
（四）窃取科学技术秘密的；
（五）未按照规定使用财政性科学技术资金的；
（六）在科学技术活动中弄虚作假的；
（七）法律、法规规定的其他情形。
列举情形之一 · 「研究开发机构、高等学校、企业、医疗卫生机构及其科学技术人员有下列情形之一的，由有关部门依法予以处理，记入科研诚信档案，直接负责的主管人员和其他直接责任人员在规定的期限内不得承担或者参与财政性科学技术资金支持的科学技术活动、申请相关科学技术活动行政许可：」
-/
def check_84498656d85e_77 := review .alternative 7
theorem rule_84498656d85e_77 (xs : List Item) :
    check_84498656d85e_77 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_84498656d85e_77 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_84498656d85e_77 (List.replicate 7 .no) = .clear := by decide
example : check_84498656d85e_77 (List.replicate 7 .unknown) = .pending := by decide
example : check_84498656d85e_77 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第二条　本省行政区域内从事粮食生产、储备、流通、应急和监管等粮食安全保障活动，适用本条例。
本条例所称粮食，是指谷物（稻谷、小麦、玉米和其他谷物）及其成品粮、豆类、薯类。
本条例所称粮食安全，是指粮食生产稳定发展，粮食供求基本平衡，市场粮食价格基本稳定，居民生活和社会生产对粮食的需求基本满足，粮食质量安全符合国家规定。
地域和事项 · 「本省行政区域内从事粮食生产、储备、流通、应急和监管等粮食安全保障活动，适用本条例。」
-/
def domain_eb63b04da706_2 : Domain := ⟨"浙江省", "", "从事粮食生产、储备、流通、应急和监管等粮食安全保障活动", false⟩
def check_eb63b04da706_2 := route domain_eb63b04da706_2
theorem rule_eb63b04da706_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb63b04da706_2 p c fact other = .included ↔ territory domain_eb63b04da706_2 p c ∧
    fact domain_eb63b04da706_2.subject = .yes ∧ (domain_eb63b04da706_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb63b04da706_2 p c fact other
example : check_eb63b04da706_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb63b04da706_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb63b04da706_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第二十五条　取得粮食收购资格的粮食经营者收购粮食，应当遵守下列规定：
（一）在收购场所公示收购粮食的品种、等级、计价单位和收购价格等有关内容；
（二）按照粮食质量标准和食品安全标准及有关规定，对相关粮食质量安全项目进行检验；
（三）不得将粮食与可能对粮食产生污染的有害物质混存；
（四）法律、法规、规章的其他规定。
分项义务 · 「取得粮食收购资格的粮食经营者收购粮食，应当遵守下列规定：」
-/
def check_eb63b04da706_25 := review .obligation 4
theorem rule_eb63b04da706_25 (xs : List Item) :
    check_eb63b04da706_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eb63b04da706_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eb63b04da706_25 (List.replicate 4 .yes) = .clear := by decide
example : check_eb63b04da706_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_eb63b04da706_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第二十九条　粮食经营者从事政策性粮食经营活动，不得有下列行为：
（一）擅自动用政策性粮食，以政策性粮食为任何单位和个人的债务提供担保，或者改变政策性粮食指定用途；
（二）通过以陈顶新、低收高转、虚假购销、虚假轮换、虚增库存等方式套取粮食价差、财政补贴，骗取政策性粮食贷款；
（三）挤占、挪用政策性粮食贷款；
（四）阻挠、拖延或者拒不执行政策性粮食计划指令；
（五）其他违反法律、法规、规章规定的行为。
前款所称政策性粮食，是指政府指定或者委托粮食经营者购买、储存、加工、销售，并给予财政、金融等方面政策性支持的粮食，包括地方储备粮、最低收购价粮等。
分项禁止 · 「粮食经营者从事政策性粮食经营活动，不得有下列行为：」
-/
def check_eb63b04da706_29 := review .prohibition 5
theorem rule_eb63b04da706_29 (xs : List Item) :
    check_eb63b04da706_29 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_eb63b04da706_29 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_eb63b04da706_29 (List.replicate 5 .no) = .clear := by decide
example : check_eb63b04da706_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_eb63b04da706_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文
第二条　本省行政区域内开展公民心理健康促进和精神障碍预防、诊断、治疗、康复等活动，适用本条例。
地域和事项 · 「本省行政区域内开展公民心理健康促进和精神障碍预防、诊断、治疗、康复等活动，适用本条例。」
-/
def domain_66259d4643ca_2 : Domain := ⟨"浙江省", "", "开展公民心理健康促进和精神障碍预防、诊断、治疗、康复等活动", false⟩
def check_66259d4643ca_2 := route domain_66259d4643ca_2
theorem rule_66259d4643ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66259d4643ca_2 p c fact other = .included ↔ territory domain_66259d4643ca_2 p c ∧
    fact domain_66259d4643ca_2.subject = .yes ∧ (domain_66259d4643ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66259d4643ca_2 p c fact other
example : check_66259d4643ca_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_66259d4643ca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66259d4643ca_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文
第二十六条　精神障碍患者的监护人应当履行下列职责：
（一）积极参加相关培训，提升精神卫生知识水平，增强患者护理和自我保护以及意外事件预防、应对、处置能力；
（二）妥善看护患者，照料其日常生活，防止其伤害自身或者危害他人；
（三）及时安排或者协助患者就诊，配合开展治疗，并按照规定为其办理住院和出院手续；
（四）按照医嘱督促患者按时服药、接受治疗，配合社区随访等服务管理活动；
（五）帮助患者进行居家康复训练，协助社区康复机构开展康复训练；
（六）患者出现肇事肇祸行为或者危险时，及时报告所在地公安机关和村（居）民委员会，并协助做好应急处置。
卫生健康、民政、残疾人联合会等部门和团体以及乡（镇）人民政府、街道办事处、村（居）民委员会在工作中发现精神障碍患者的监护人怠于履行监护职责的，应当对其进行批评、教育，督促其履行监护职责；情节严重的，由公安机关予以训诫，并责令改正。
分项义务 · 「精神障碍患者的监护人应当履行下列职责：」
-/
def check_66259d4643ca_26 := review .obligation 6
theorem rule_66259d4643ca_26 (xs : List Item) :
    check_66259d4643ca_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_66259d4643ca_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_66259d4643ca_26 (List.replicate 6 .yes) = .clear := by decide
example : check_66259d4643ca_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_66259d4643ca_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文
第二条　本省行政区域内开展红十字工作及相关活动，适用本条例。
地域和事项 · 「本省行政区域内开展红十字工作及相关活动，适用本条例。」
-/
def domain_2f95ac4c9517_2 : Domain := ⟨"浙江省", "", "开展红十字工作及相关活动", false⟩
def check_2f95ac4c9517_2 := route domain_2f95ac4c9517_2
theorem rule_2f95ac4c9517_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f95ac4c9517_2 p c fact other = .included ↔ territory domain_2f95ac4c9517_2 p c ∧
    fact domain_2f95ac4c9517_2.subject = .yes ∧ (domain_2f95ac4c9517_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f95ac4c9517_2 p c fact other
example : check_2f95ac4c9517_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2f95ac4c9517_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f95ac4c9517_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文
第二条　本省行政区域内开展综合行政执法及其他相关工作，适用本条例。
本条例所称综合行政执法，是指按照整体政府理念，以数字化改革为牵引，通过优化配置执法职责、整合精简执法队伍、下沉执法权限和力量、创新执法方式，开展跨部门、跨区域、跨层级的行政执法活动。
地域和事项 · 「本省行政区域内开展综合行政执法及其他相关工作，适用本条例。」
-/
def domain_b411474446e1_2 : Domain := ⟨"浙江省", "", "开展综合行政执法及其他相关工作", false⟩
def check_b411474446e1_2 := route domain_b411474446e1_2
theorem rule_b411474446e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b411474446e1_2 p c fact other = .included ↔ territory domain_b411474446e1_2 p c ∧
    fact domain_b411474446e1_2.subject = .yes ∧ (domain_b411474446e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b411474446e1_2 p c fact other
example : check_b411474446e1_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_b411474446e1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b411474446e1_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文
第十三条　设区的市、县（市、区）人民政府应当推行联合执法制度，对同一监管对象涉及多个执法主体的事项可以按照一件事进行集成，推动综合监管，防止监管缺位、避免重复检查。具体办法由省综合行政执法指导机构组织制定。
行政执法活动有下列情形之一的，可以组织开展联合执法：
（一）涉及两个以上行政执法机关职责的；
（二）涉及不同行政执法机关、区域或者层级之间职责衔接的；
（三）不同行政执法机关对同一检查对象实施的不同行政检查,可以同时一次性开展的。
同一行政执法机关对同一检查对象实施多项行政检查的，原则上应当同时一次性开展。
列举情形之一 · 「行政执法活动有下列情形之一的，可以组织开展联合执法：」
-/
def check_b411474446e1_13 := review .alternative 3
theorem rule_b411474446e1_13 (xs : List Item) :
    check_b411474446e1_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b411474446e1_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b411474446e1_13 (List.replicate 3 .no) = .clear := by decide
example : check_b411474446e1_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_b411474446e1_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文
第二条　本省行政区域内能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动，适用本条例。
地域和事项 · 「本省行政区域内能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动，适用本条例。」
-/
def domain_d7b78ac9e847_2 : Domain := ⟨"浙江省", "", "能源、工业、交通运输、城乡建设、农业、居民生活等领域绿色低碳转型相关活动", false⟩
def check_d7b78ac9e847_2 := route domain_d7b78ac9e847_2
theorem rule_d7b78ac9e847_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7b78ac9e847_2 p c fact other = .included ↔ territory domain_d7b78ac9e847_2 p c ∧
    fact domain_d7b78ac9e847_2.subject = .yes ∧ (domain_d7b78ac9e847_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7b78ac9e847_2 p c fact other
example : check_d7b78ac9e847_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d7b78ac9e847_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7b78ac9e847_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第二条　在本省行政区域内从事与绿色建筑相关的规划、建设、运营、改造等活动，以及对绿色建筑活动的监督管理和引导激励，适用本条例。
本条例所称绿色建筑，是指在建筑全寿命周期内，符合节能、节水、节地、节材和减少污染、保护环境要求，为人们提供健康、适用和高效的使用空间，与自然和谐共生的民用建筑。
本条例所称民用建筑，是指居住建筑、国家机关办公建筑和用于商业、服务业、教育、卫生等其他用途的公共建筑。
地域和事项 · 「在本省行政区域内从事与绿色建筑相关的规划、建设、运营、改造等活动，以及对绿色建筑活动的监督管理和引导激励，适用本条例。」
-/
def domain_1084ab218d70_2 : Domain := ⟨"浙江省", "", "从事与绿色建筑相关的规划、建设、运营、改造等活动，以及对绿色建筑活动的监督管理和引导激励", false⟩
def check_1084ab218d70_2 := route domain_1084ab218d70_2
theorem rule_1084ab218d70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1084ab218d70_2 p c fact other = .included ↔ territory domain_1084ab218d70_2 p c ∧
    fact domain_1084ab218d70_2.subject = .yes ∧ (domain_1084ab218d70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1084ab218d70_2 p c fact other
example : check_1084ab218d70_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1084ab218d70_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1084ab218d70_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第二十条　绿色建筑的运营应当符合下列要求：
（一）节能、节水、室内外环境维护等管理制度完备；
（二）节能、节水和建筑用能分项计量及数据采集传输装置等设施设备运行正常；
（三）供暖、通风、空调、照明等设备的自动监控系统运行正常，空调使用遵守国家规定的温度控制要求；
（四）运行过程中产生的废气、污水等污染物达标排放；
（五）分类收集生活垃圾，规范设置垃圾收集容器。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_1084ab218d70_20 := review .obligation 5
theorem rule_1084ab218d70_20 (xs : List Item) :
    check_1084ab218d70_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1084ab218d70_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1084ab218d70_20 (List.replicate 5 .yes) = .clear := by decide
example : check_1084ab218d70_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_1084ab218d70_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第三十九条　县级以上劳动保障行政部门履行下列职责：
（一）贯彻实施有关基本养老保险的法律、法规和政策；
（二）拟定基本养老保险事业发展规划；
（三）拟订基本养老保险基金预算、决算草案；
（四）指导社会保险经办机构开展基本养老保险业务；
（五）对基本养老保险基金的使用依法进行监督检查；
（六）对基本养老保险基金承受能力进行风险预测；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「县级以上劳动保障行政部门履行下列职责：」
-/
def check_e81b1a594a42_39 := review .obligation 7
theorem rule_e81b1a594a42_39 (xs : List Item) :
    check_e81b1a594a42_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e81b1a594a42_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e81b1a594a42_39 (List.replicate 7 .yes) = .clear := by decide
example : check_e81b1a594a42_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_e81b1a594a42_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第四十条　社会保险经办机构具体办理职工基本养老保险事务，履行下列职责：
（一）负责办理基本养老保险登记；
（二）核定参保人员应缴纳的基本养老保险费；
（三）负责基本养老保险个人账户和档案的建立、记录和管理工作；
（四）审核参保人员享受基本养老保险待遇的资格，审定并支付基本养老保险待遇；
（五）开展基本养老保险调查、宣传和咨询服务工作；
（六）开展对退休人员的社会化服务工作；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「社会保险经办机构具体办理职工基本养老保险事务，履行下列职责：」
-/
def check_e81b1a594a42_40 := review .obligation 7
theorem rule_e81b1a594a42_40 (xs : List Item) :
    check_e81b1a594a42_40 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e81b1a594a42_40 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e81b1a594a42_40 (List.replicate 7 .yes) = .clear := by decide
example : check_e81b1a594a42_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_e81b1a594a42_40 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第四十一条　县级以上财政部门履行下列职责：
（一）负责基本养老保险基金财政投入的预算安排；
（二）负责基本养老保险基金预算、决算草案审核；
（三）负责基本养老保险基金的专户管理和保值增值；
（四）负责制定基本养老保险基金财务会计制度实施细则；
（五）法律、法规和省人民政府规定的其他职责。
分项义务 · 「县级以上财政部门履行下列职责：」
-/
def check_e81b1a594a42_41 := review .obligation 5
theorem rule_e81b1a594a42_41 (xs : List Item) :
    check_e81b1a594a42_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e81b1a594a42_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e81b1a594a42_41 (List.replicate 5 .yes) = .clear := by decide
example : check_e81b1a594a42_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_e81b1a594a42_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第二条　本省行政区域内航道和国家确定由本省管理的沿海航道的规划、建设、养护、保护和管理，适用本条例。
本条例所称航道，是指本省境内江河、湖泊、水库、运河及沿海海域中，根据航道规划和通航标准确定的供船舶和排筏航行的通道，包括航道整治建筑物、通航建筑物、航标等航道设施。
地域和事项 · 「本省行政区域内航道和国家确定由本省管理的沿海航道的规划、建设、养护、保护和管理，适用本条例。」
-/
def domain_ca370df2a79b_2 : Domain := ⟨"浙江省", "", "航道和国家确定由本省管理的沿海航道的规划、建设、养护、保护和管理", false⟩
def check_ca370df2a79b_2 := route domain_ca370df2a79b_2
theorem rule_ca370df2a79b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca370df2a79b_2 p c fact other = .included ↔ territory domain_ca370df2a79b_2 p c ∧
    fact domain_ca370df2a79b_2.subject = .yes ∧ (domain_ca370df2a79b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca370df2a79b_2 p c fact other
example : check_ca370df2a79b_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ca370df2a79b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca370df2a79b_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文
第二条　本省行政区域内开展艾滋病防治及其监督管理工作，适用本条例。
地域和事项 · 「本省行政区域内开展艾滋病防治及其监督管理工作，适用本条例。」
-/
def domain_c27d52a2c860_2 : Domain := ⟨"浙江省", "", "开展艾滋病防治及其监督管理工作", false⟩
def check_c27d52a2c860_2 := route domain_c27d52a2c860_2
theorem rule_c27d52a2c860_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c27d52a2c860_2 p c fact other = .included ↔ territory domain_c27d52a2c860_2 p c ∧
    fact domain_c27d52a2c860_2.subject = .yes ∧ (domain_c27d52a2c860_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c27d52a2c860_2 p c fact other
example : check_c27d52a2c860_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_c27d52a2c860_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c27d52a2c860_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第二十四条　有下列情形之一，可能影响蚕种供应的，蚕种生产者、经营者应当及时报告当地县（市、区）农业农村主管部门：
（一）家蚕微粒子病等蚕病或者桑园病虫害暴发的；
（二）生产基地遭受较大面积污染的；
（三）发生重大农药中毒事故的；
（四）遭受严重自然灾害的。
当地县（市、区）农业农村主管部门接到报告后，应当及时采取相应措施，避免或者减轻损失，并上报省农业农村主管部门。
列举情形之一 · 「有下列情形之一，可能影响蚕种供应的，蚕种生产者、经营者应当及时报告当地县（市、区）农业农村主管部门：」
-/
def check_ea62e8493e30_24 := review .alternative 4
theorem rule_ea62e8493e30_24 (xs : List Item) :
    check_ea62e8493e30_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ea62e8493e30_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ea62e8493e30_24 (List.replicate 4 .no) = .clear := by decide
example : check_ea62e8493e30_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_ea62e8493e30_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文
第九条　人大街道工委根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本条例规定，履行下列工作职责：
（一）宣传和贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的人民代表大会代表，反映代表的建议、批评和意见；
（三）加强代表联络站建设，为代表联系群众提供服务保障；
（四）组织街道辖区内的县级人民代表大会代表，对街道辖区内经济社会文化发展方面的重大事项、社会普遍关注的问题开展视察和专题调研；
（五）为街道辖区内的县级人民代表大会代表出席人民代表大会提供服务保障，协助代表提出议案、建议、批评和意见；
（六）督促街道办事处和县级人民政府有关部门、司法机关派驻街道工作机构办理县级人民代表大会代表建议、批评和意见；
（七）对街道预算草案提出意见；
（八）组织成立街道居民议事组织，组织召开街道居民议事组织会议，联系街道居民议事组织成员；
（九）受理和接待来信来访，反映群众的建议、批评和意见；
（十）依法承担的其他工作。
分项义务 · 「人大街道工委根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本条例规定，履行下列工作职责：」
-/
def check_ce53aa3e66e1_9 := review .obligation 10
theorem rule_ce53aa3e66e1_9 (xs : List Item) :
    check_ce53aa3e66e1_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ce53aa3e66e1_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ce53aa3e66e1_9 (List.replicate 10 .yes) = .clear := by decide
example : check_ce53aa3e66e1_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_ce53aa3e66e1_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文
第二条　在本省行政区域内见义勇为行为的确认及对见义勇为人员的奖励、保障，适用本条例。
本条例所称见义勇为行为，是指公民在法定职责之外，为保护国家、集体利益和他人的人身、财产安全，不顾个人安危，同违法犯罪行为作斗争或者抢险救灾的行为。
地域和事项 · 「在本省行政区域内见义勇为行为的确认及对见义勇为人员的奖励、保障，适用本条例。」
-/
def domain_a218555e218d_2 : Domain := ⟨"浙江省", "", "见义勇为行为的确认及对见义勇为人员的奖励、保障", false⟩
def check_a218555e218d_2 := route domain_a218555e218d_2
theorem rule_a218555e218d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a218555e218d_2 p c fact other = .included ↔ territory domain_a218555e218d_2 p c ∧
    fact domain_a218555e218d_2.subject = .yes ∧ (domain_a218555e218d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a218555e218d_2 p c fact other
example : check_a218555e218d_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_a218555e218d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a218555e218d_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第二条　本条例适用于本省行政区域内的计量活动及其监督管理。
本条例所称计量活动，包括使用计量单位，建立计量标准，制造、修理、销售、使用计量器具，进行计量器具检定、校准，出具计量数据，对商品或者服务进行计量结算以及其他有关活动。
地域和事项 · 「本条例适用于本省行政区域内的计量活动及其监督管理。」
-/
def domain_1bc26374fed5_2 : Domain := ⟨"浙江省", "", "的计量活动及其监督管理", false⟩
def check_1bc26374fed5_2 := route domain_1bc26374fed5_2
theorem rule_1bc26374fed5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1bc26374fed5_2 p c fact other = .included ↔ territory domain_1bc26374fed5_2 p c ∧
    fact domain_1bc26374fed5_2.subject = .yes ∧ (domain_1bc26374fed5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1bc26374fed5_2 p c fact other
example : check_1bc26374fed5_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1bc26374fed5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1bc26374fed5_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务经营和相关管理活动，适用本条例。
本条例所称道路运输经营，是指单位或者个人以汽车为他人提供道路旅客运输或者道路货物运输服务的经营活动，包括班车客运、包车客运、公共汽车客运、出租车客运（包括巡游出租车客运和网约出租车客运）等道路旅客运输经营和道路货物运输经营。
本条例所称道路运输相关业务经营，包括道路运输站（场）经营、机动车维修经营、机动车驾驶员培训经营和汽车租赁经营。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务经营和相关管理活动，适用本条例。」
-/
def domain_d5b278273081_2 : Domain := ⟨"浙江省", "", "从事道路运输经营、道路运输相关业务经营和相关管理活动", false⟩
def check_d5b278273081_2 := route domain_d5b278273081_2
theorem rule_d5b278273081_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5b278273081_2 p c fact other = .included ↔ territory domain_d5b278273081_2 p c ∧
    fact domain_d5b278273081_2.subject = .yes ∧ (domain_d5b278273081_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5b278273081_2 p c fact other
example : check_d5b278273081_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d5b278273081_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5b278273081_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第十五条　公共汽车客运经营者应当遵守下列规定：
（一）按照核定的线路、站点、车次和时间营运；
（二）为车辆配备线路走向示意图、价格表、乘客须知、禁烟标志、特殊乘客专用座位、监督投诉电话等服务设施和标志；
（三）制定从业人员安全运行、进出站台提示、乘运秩序维持和车辆卫生保持等操作规程并监督实施；
（四）依法应当遵守的其他规定。
分项义务 · 「公共汽车客运经营者应当遵守下列规定：」
-/
def check_d5b278273081_15 := review .obligation 4
theorem rule_d5b278273081_15 (xs : List Item) :
    check_d5b278273081_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d5b278273081_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d5b278273081_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d5b278273081_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d5b278273081_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第二十一条　取得巡游出租车营运权的经营者在投入营运前，应当取得市、县交通运输主管部门核发的经营许可证。
申请经营许可证，应当符合下列条件：
（一）已取得企业营业执照或者个体工商户营业执照；
（二）有符合规定条件的驾驶人员和规定标准的车辆；
（三）有健全的安全生产管理制度、服务质量保障制度以及相应的责任承担能力；
（四）法律、法规规定的其他条件。
经营许可证的申请人为个人的，核准的经营许可事项可以在其车辆营运证上一并注明，不再单独核发经营许可证。
分项义务 · 「申请经营许可证，应当符合下列条件：」
-/
def check_d5b278273081_21 := review .obligation 4
theorem rule_d5b278273081_21 (xs : List Item) :
    check_d5b278273081_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d5b278273081_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d5b278273081_21 (List.replicate 4 .yes) = .clear := by decide
example : check_d5b278273081_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_d5b278273081_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第二十四条　客运出租车驾驶人员应当遵守下列规定：
（一）持经注册的从业资格证上岗，并在车辆醒目位置放置服务监督标志；
（二）在核定的营运区域内营运，不得异地驻点营运；
（三）不得途中甩客、故意绕道，未经乘客同意不得拼载或者搭载其他乘客；
（四）巡游出租车驾驶人员按照规定使用计价器和专用待租、暂停营业标志，显示空车时不得拒绝载客；
（五）巡游出租车驾驶人员收取运费不得超过计价器明示的金额，但价格主管部门核准可以收取其他费用的除外；
（六）网约出租车驾驶人员不得巡游揽客。
巡游出租车经营者通过网络预约方式揽客的，可以按照计价器显示金额收取运费，也可以按照网约车计价规则收取运费，但应当事先在平台以醒目方式告知乘客。巡游出租车经营者按照网约车计价规则收取运费的，应当事先加入网约出租车平台，按照网约出租车相关规定从事经营活动，平台经营者依法承担承运人责任。
客运出租车驾驶人员应当保持车容整洁、卫生干净、行驶安全和车内安静等良好乘坐环境。
分项义务 · 「客运出租车驾驶人员应当遵守下列规定：」
-/
def check_d5b278273081_24 := review .obligation 6
theorem rule_d5b278273081_24 (xs : List Item) :
    check_d5b278273081_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d5b278273081_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d5b278273081_24 (List.replicate 6 .yes) = .clear := by decide
example : check_d5b278273081_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_d5b278273081_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第四十九条　机动车维修经营者应当遵守下列规定：
（一）按照国家有关技术规范对机动车进行维修，不得使用假冒伪劣配件维修机动车；
（二）向托修方出具规定格式的机动车维修凭证；维修凭证应当载明维修部位、配件生产商名称、保修期限等内容；
（三）未经托修方同意不得擅自增减维修作业项目；
（四）对机动车进行整车修理、总成修理、二级维护的，应当采用机动车维修合同示范文本与托修方签订书面合同，并按照规定要求建立机动车维修档案。
分项义务 · 「机动车维修经营者应当遵守下列规定：」
-/
def check_d5b278273081_49 := review .obligation 4
theorem rule_d5b278273081_49 (xs : List Item) :
    check_d5b278273081_49 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d5b278273081_49 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d5b278273081_49 (List.replicate 4 .yes) = .clear := by decide
example : check_d5b278273081_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_d5b278273081_49 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第二条　本省行政区域内与铁路安全有关的活动及其监督管理，适用本条例。
本条例所称的铁路，包括国家铁路、地方铁路、专用铁路和铁路专用线。
地域和事项 · 「本省行政区域内与铁路安全有关的活动及其监督管理，适用本条例。」
-/
def domain_e87d283d2616_2 : Domain := ⟨"浙江省", "", "与铁路安全有关的活动及其监督管理", false⟩
def check_e87d283d2616_2 := route domain_e87d283d2616_2
theorem rule_e87d283d2616_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e87d283d2616_2 p c fact other = .included ↔ territory domain_e87d283d2616_2 p c ∧
    fact domain_e87d283d2616_2.subject = .yes ∧ (domain_e87d283d2616_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e87d283d2616_2 p c fact other
example : check_e87d283d2616_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e87d283d2616_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e87d283d2616_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第二条　本省行政区域内防汛防台抗旱活动，适用本条例。
地域和事项 · 「本省行政区域内防汛防台抗旱活动，适用本条例。」
-/
def domain_95084866da84_2 : Domain := ⟨"浙江省", "", "防汛防台抗旱活动", false⟩
def check_95084866da84_2 := route domain_95084866da84_2
theorem rule_95084866da84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_95084866da84_2 p c fact other = .included ↔ territory domain_95084866da84_2 p c ∧
    fact domain_95084866da84_2.subject = .yes ∧ (domain_95084866da84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_95084866da84_2 p c fact other
example : check_95084866da84_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_95084866da84_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_95084866da84_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第八条　乡镇人民政府、街道办事处应当在上级人民政府防汛防台抗旱指挥机构领导下，负责本辖区防汛防台抗旱工作，履行下列职责：
（一）明确防汛防台网格责任区和责任人；
（二）按照管理权限组织开展小型水库、山塘、堤防、水闸、泵站、堰坝和抗旱供水设施等工程设施的检查，落实安全措施；
（三）组织编制本辖区防汛防台抗旱应急预案和开展应急演练；
（四）配合开展农村住房防灾能力调查；
（五）按照规定储备防汛防台抗旱应急物资；
（六）组织落实群众转移和安置；
（七）统计灾情；
（八）法律、法规和规章规定的其他职责。
乡镇人民政府、街道办事处应当明确由主要负责人担任指挥长的防汛防台抗旱指挥机构，承担日常事务的具体工作机构由乡镇人民政府、街道办事处确定。
分项义务 · 「乡镇人民政府、街道办事处应当在上级人民政府防汛防台抗旱指挥机构领导下，负责本辖区防汛防台抗旱工作，履行下列职责：」
-/
def check_95084866da84_8 := review .obligation 8
theorem rule_95084866da84_8 (xs : List Item) :
    check_95084866da84_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_95084866da84_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_95084866da84_8 (List.replicate 8 .yes) = .clear := by decide
example : check_95084866da84_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_95084866da84_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文
第二条　本条例适用于本省行政区域内的防震减灾活动。
地域和事项 · 「本条例适用于本省行政区域内的防震减灾活动。」
-/
def domain_3c5f1e60fb23_2 : Domain := ⟨"浙江省", "", "的防震减灾活动", false⟩
def check_3c5f1e60fb23_2 := route domain_3c5f1e60fb23_2
theorem rule_3c5f1e60fb23_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c5f1e60fb23_2 p c fact other = .included ↔ territory domain_3c5f1e60fb23_2 p c ∧
    fact domain_3c5f1e60fb23_2.subject = .yes ∧ (domain_3c5f1e60fb23_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c5f1e60fb23_2 p c fact other
example : check_3c5f1e60fb23_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_3c5f1e60fb23_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c5f1e60fb23_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文
第二条　本省行政区域内院前医疗急救及其保障和监督管理等活动，适用本条例。
本条例所称院前医疗急救，是指院前医疗急救机构按照统一指挥调度，对送达医疗机构救治前的急危重症患者，在医疗机构外开展的以现场抢救、转运途中紧急救治以及医疗监护为主的医疗活动。
本条例所称院前医疗急救机构，包括急救中心、急救站和承担院前医疗急救任务的其他医疗机构（以下简称其他院前医疗急救机构）。
地域和事项 · 「本省行政区域内院前医疗急救及其保障和监督管理等活动，适用本条例。」
-/
def domain_eadb481e1c82_2 : Domain := ⟨"浙江省", "", "院前医疗急救及其保障和监督管理等活动", false⟩
def check_eadb481e1c82_2 := route domain_eadb481e1c82_2
theorem rule_eadb481e1c82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eadb481e1c82_2 p c fact other = .included ↔ territory domain_eadb481e1c82_2 p c ∧
    fact domain_eadb481e1c82_2.subject = .yes ∧ (domain_eadb481e1c82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eadb481e1c82_2 p c fact other
example : check_eadb481e1c82_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_eadb481e1c82_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eadb481e1c82_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文
第十五条　急救中心、急救站履行下列职责：
（一）统一受理院前医疗急救呼叫，指挥调度院前医疗急救任务；
（二）执行院前医疗急救任务；
（三）开展突发事件紧急医疗救援；
（四）开展急救知识和技能普及、宣传与培训；
（五）开展院前医疗急救科研与教学；
（六）执行政府指令性医疗保障任务；
（七）法律、法规和规章规定的其他职责。
其他院前医疗急救机构应当按照急救中心、急救站的统一指挥调度执行院前医疗急救、突发事件紧急医疗救援以及政府指令性医疗保障等任务。
其他院前医疗急救机构应当加强对其院前医疗急救人员和相关设施设备的管理，并接受急救中心、急救站的业务指导。
分项义务 · 「急救中心、急救站履行下列职责：」
-/
def check_eadb481e1c82_15 := review .obligation 7
theorem rule_eadb481e1c82_15 (xs : List Item) :
    check_eadb481e1c82_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eadb481e1c82_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eadb481e1c82_15 (List.replicate 7 .yes) = .clear := by decide
example : check_eadb481e1c82_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_eadb481e1c82_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第二条　本省行政区域内的企业、个体经济组织、民办非企业单位等组织（以下统称用人单位），与劳动者一方就劳动关系有关事项进行集体协商和签订、履行集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业、个体经济组织、民办非企业单位等组织（以下统称用人单位），与劳动者一方就劳动关系有关事项进行集体协商和签订、履行集体合同，适用本条例。」
-/
def domain_b368bf21137f_2 : Domain := ⟨"浙江省", "", "的企业、个体经济组织、民办非企业单位等组织（以下统称用人单位），与劳动者一方就劳动关系有关事项进行集体协商和签订、履行集体合同", false⟩
def check_b368bf21137f_2 := route domain_b368bf21137f_2
theorem rule_b368bf21137f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b368bf21137f_2 p c fact other = .included ↔ territory domain_b368bf21137f_2 p c ∧
    fact domain_b368bf21137f_2.subject = .yes ∧ (domain_b368bf21137f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b368bf21137f_2 p c fact other
example : check_b368bf21137f_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_b368bf21137f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b368bf21137f_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第十五条　协商代表应当履行下列职责：
（一）参加集体协商；
（二）收集集体协商有关情况和资料，在集体协商中充分表达本方的意见；
（三）及时向本方人员公布协商情况，听取本方人员的意见建议，回答本方人员的询问；
（四）参加集体协商争议的处理；
（五）监督集体合同的履行；
（六）法律、法规和规章规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_b368bf21137f_15 := review .obligation 6
theorem rule_b368bf21137f_15 (xs : List Item) :
    check_b368bf21137f_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b368bf21137f_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b368bf21137f_15 (List.replicate 6 .yes) = .clear := by decide
example : check_b368bf21137f_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_b368bf21137f_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第二十条　一个工资年度内有下列情形之一的，劳动者一方可以提出增长工资的要求，与用人单位进行集体协商：
（一）当地人民政府发布的工资指导线提高的；
（二）本地区城镇居民消费价格指数增长的；
（三）国家和省规定的其他情形。
用人单位确因生产经营状况发生重大变化难以履行工资专项集体合同的，可以提出工资调整方案，与劳动者一方进行集体协商。
列举情形之一 · 「一个工资年度内有下列情形之一的，劳动者一方可以提出增长工资的要求，与用人单位进行集体协商：」
-/
def check_b368bf21137f_20 := review .alternative 3
theorem rule_b368bf21137f_20 (xs : List Item) :
    check_b368bf21137f_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b368bf21137f_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b368bf21137f_20 (List.replicate 3 .no) = .clear := by decide
example : check_b368bf21137f_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_b368bf21137f_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第三十二条　有下列情形之一的，可以变更或者解除集体合同：
（一）订立集体合同所依据的法律、法规被修改或者废止的；
（二）因不可抗力致使集体合同部分不能履行或者全部不能履行的；
（三）企业发生破产、兼并、解散等重大变化，致使集体合同无法履行的；
（四）集体合同约定的变更或者解除条件出现的；
（五）法律、法规规定可以变更或者解除的其他情形。
一方提出变更或者解除集体合同要求的，应当提供相关证明材料并说明理由。
列举情形之一 · 「有下列情形之一的，可以变更或者解除集体合同：」
-/
def check_b368bf21137f_32 := review .alternative 5
theorem rule_b368bf21137f_32 (xs : List Item) :
    check_b368bf21137f_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b368bf21137f_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b368bf21137f_32 (List.replicate 5 .no) = .clear := by decide
example : check_b368bf21137f_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_b368bf21137f_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第二条　本省行政区域内非物质文化遗产的保护和管理，适用本条例。
本条例所称非物质文化遗产，是指各族人民世代相承的、与群众生活密切相关的各种传统文化表现形式和文化空间，包括：
（一）口头传统，包括作为文化载体的语言；
（二）传统表演艺术和传统竞技；
（三）传统手工艺技能和民间美术；
（四）传统礼仪、节庆、民俗活动；
（五）民间传统知识和实践；
（六）与上述传统文化表现形式相关的资料、实物和文化空间；
（七）其他需要保护的非物质文化遗产。
地域和事项 · 「本省行政区域内非物质文化遗产的保护和管理，适用本条例。」
-/
def domain_27d97e437ab1_2 : Domain := ⟨"浙江省", "", "非物质文化遗产的保护和管理", false⟩
def check_27d97e437ab1_2 := route domain_27d97e437ab1_2
theorem rule_27d97e437ab1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27d97e437ab1_2 p c fact other = .included ↔ territory domain_27d97e437ab1_2 p c ∧
    fact domain_27d97e437ab1_2.subject = .yes ∧ (domain_27d97e437ab1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27d97e437ab1_2 p c fact other
example : check_27d97e437ab1_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_27d97e437ab1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27d97e437ab1_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第二十一条　代表性传承人和代表性传承单位应当履行下列义务：
（一）保存、保护所掌握的知识、技艺及有关原始资料、实物、场所；
（二）积极开展展示、传播等活动；
（三）按照师承形式或者其他方式培养新的传承人；
（四）其他与非物质文化遗产保护相关的义务。
分项义务 · 「代表性传承人和代表性传承单位应当履行下列义务：」
-/
def check_27d97e437ab1_21 := review .obligation 4
theorem rule_27d97e437ab1_21 (xs : List Item) :
    check_27d97e437ab1_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_27d97e437ab1_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_27d97e437ab1_21 (List.replicate 4 .yes) = .clear := by decide
example : check_27d97e437ab1_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_27d97e437ab1_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文
第二条　本省行政区域内预防和制止家庭暴力，适用本条例。
地域和事项 · 「本省行政区域内预防和制止家庭暴力，适用本条例。」
-/
def domain_87c4c658a4ee_2 : Domain := ⟨"浙江省", "", "预防和制止家庭暴力", false⟩
def check_87c4c658a4ee_2 := route domain_87c4c658a4ee_2
theorem rule_87c4c658a4ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87c4c658a4ee_2 p c fact other = .included ↔ territory domain_87c4c658a4ee_2 p c ∧
    fact domain_87c4c658a4ee_2.subject = .yes ∧ (domain_87c4c658a4ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87c4c658a4ee_2 p c fact other
example : check_87c4c658a4ee_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_87c4c658a4ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87c4c658a4ee_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第二条　本省行政区域内风景名胜区的设立、规划、建设、保护和管理，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、建设、保护和管理，适用本条例。」
-/
def domain_5e3d94522811_2 : Domain := ⟨"浙江省", "", "风景名胜区的设立、规划、建设、保护和管理", false⟩
def check_5e3d94522811_2 := route domain_5e3d94522811_2
theorem rule_5e3d94522811_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e3d94522811_2 p c fact other = .included ↔ territory domain_5e3d94522811_2 p c ∧
    fact domain_5e3d94522811_2.subject = .yes ∧ (domain_5e3d94522811_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e3d94522811_2 p c fact other
example : check_5e3d94522811_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5e3d94522811_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e3d94522811_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文
第二条　本省行政区域内对食品和食用农产品生产、加工、销售以及餐饮服务环节的食品安全数字化追溯，适用本规定。
本规定所称食品安全数字化追溯，是指通过全省统一的食品安全追溯管理系统（以下简称省食品安全追溯系统），运用现代信息技术手段，依法采集、留存、传递、应用生产经营相关追溯信息，实现规定类别、品种的食品和食用农产品来源、去向、问题可追溯的活动。
地域和事项 · 「本省行政区域内对食品和食用农产品生产、加工、销售以及餐饮服务环节的食品安全数字化追溯，适用本规定。」
-/
def domain_d3d79a263e8a_2 : Domain := ⟨"浙江省", "", "对食品和食用农产品生产、加工、销售以及餐饮服务环节的食品安全数字化追溯", false⟩
def check_d3d79a263e8a_2 := route domain_d3d79a263e8a_2
theorem rule_d3d79a263e8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3d79a263e8a_2 p c fact other = .included ↔ territory domain_d3d79a263e8a_2 p c ∧
    fact domain_d3d79a263e8a_2.subject = .yes ∧ (domain_d3d79a263e8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3d79a263e8a_2 p c fact other
example : check_d3d79a263e8a_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d3d79a263e8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3d79a263e8a_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
