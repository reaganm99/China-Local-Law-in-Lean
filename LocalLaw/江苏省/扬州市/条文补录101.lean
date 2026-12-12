import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文
第七条　市、县（市、区）人民政府应当支持企业、科研机构、高等学校和其他组织按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体、产教融合实训基地等，鼓励建设概念验证中心、检验检测平台、中试熟化基地，协同推进研究开发、应用试验和科技成果转化。
支持利用财政性资金设立的科研机构、高等学校和其他组织开展职务科技成果赋权改革，按照国家和省有关规定赋予科技成果完成人或者团队科技成果所有权或者长期使用权，职务科技成果转化获得的收益用于奖励研发团队的比例不低于百分之八十，并依法依规享受税收优惠。
持续深化科技成果转化体制机制改革，探索建立职务科技成果资产在国有资产管理中单列管理等制度。
比例下限 · 「不低于百分之八十」
-/
def check_a3dfeb309317_7 := fractionMin 80 100
theorem rule_a3dfeb309317_7 (total part : Nat) :
    check_a3dfeb309317_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_a3dfeb309317_7 100 79, check_a3dfeb309317_7 100 80, check_a3dfeb309317_7 100 81, check_a3dfeb309317_7 0 0, check_a3dfeb309317_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文
第十四条　鼓励职业学校聘请企业和行业专家、专业技术人才和高技能人才，以兼职方式承担特定教育教学和实践创新任务。
建立教师企业实践制度，选派教师参与企业实践，专业课教师（含实习指导教师）每五年应当累计不少于六个月到企业或者生产服务一线实践，且每次不少于一个月；公共基础课教师应当定期到企业进行考察、调研和学习。职业学校应当将参与企业实践作为教师业绩考核的内容，具有相关企业或者生产经营管理一线工作经历的专业教师在评聘和晋升职务（职称）、评优表彰等方面，同等条件下优先对待。
职业学校可以自主招聘符合教育教学要求的高技能人才、企业技术人员担任专职或者兼职教师；兼职教师薪酬待遇由校企双方协商确定，纳入职业学校预算管理。鼓励兼职教师依法取得教师资格证书、教师系列专业技术职务。
数量下限 · 「不少于一个月」
-/
def check_ff80da77009e_14 := floorMet 1
theorem rule_ff80da77009e_14 (actual : Nat) : check_ff80da77009e_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ff80da77009e_14 0, check_ff80da77009e_14 1, check_ff80da77009e_14 2) = (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十三条　业主委员会应当在物业管理区域内显著位置向业主公布下列事项：
（一）业主委员会成员姓名、职责分工、联系方式；
（二）管理规约、业主大会议事规则、物业服务合同；
（三）业主大会和业主委员会决定的事项；
（四）建筑物及其附属设施的维修资金筹集、使用情况；
（五）由业主委员会管理的业主共有部分的经营与收益情况；
（六）占用业主共有的道路或者其他场地用于停放汽车的车位处分情况；
（七）业主大会和业主委员会工作经费的收支情况；
（八）法律、法规规定或者业主大会议事规则、管理规约约定的其他应当向业主公布的事项。
前款第四项至第六项应当每年至少公布一次，第七项应当每半年公布一次，公布期均不得少于一个月；其他事项应当常年公布并及时更新。
业主有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以解答。
数量下限 · 「不得少于一个月」
-/
def check_e2d6534afc19_13 := floorMet 1
theorem rule_e2d6534afc19_13 (actual : Nat) : check_e2d6534afc19_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e2d6534afc19_13 0, check_e2d6534afc19_13 1, check_e2d6534afc19_13 2) = (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第三十二条　物业服务企业应当在物业管理区域内显著位置公布下列信息：
（一）物业服务企业营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式、应急处置措施等；
（四）由物业服务企业管理的业主共有部分的经营设施收益收支情况；
（五）物业费收支情况；
（六）共用设施设备水电费分摊情况；
（七）物业服务合同履行情况；
（八）其他依照法律、法规规定和物业服务合同、管理规约约定应当公布的信息。
前款第一项至第三项应当常年公布并及时更新；第四项至第七项应当每年至少公布一次，公布期不得少于一个月。
数量下限 · 「不得少于一个月」
-/
def check_e2d6534afc19_32 := floorMet 1
theorem rule_e2d6534afc19_32 (actual : Nat) : check_e2d6534afc19_32 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e2d6534afc19_32 0, check_e2d6534afc19_32 1, check_e2d6534afc19_32 2) = (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第四十三条　对建设年限较长、标准较低、配套设施不健全、不具备实施市场化物业服务条件的老旧住宅小区，可以组织实施基本物业服务。实施基本物业服务的具体条件由县（市、区）人民政府制定。
县（市、区）人民政府物业管理主管部门可以会同街道办事处（乡镇人民政府），综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、社区布局、社区建设等因素，经征求相关业主意见后，为老旧住宅小区、城市散户划定物业管理区域。
需要实施基本物业服务的老旧住宅小区，由业主大会或者经业主大会授权的业主委员会、物业管理委员会、社区居（村）民委员会向街道办事处（乡镇人民政府）提出申请；符合条件的，街道办事处（乡镇人民政府）应当报县（市、区）人民政府审核。
纳入基本物业服务的老旧住宅小区的范围，由县（市、区）人民政府确定并公示，公示期不得少于十个工作日。
数量下限 · 「不得少于十个工作日」
-/
def check_e2d6534afc19_43 := floorMet 10
theorem rule_e2d6534afc19_43 (actual : Nat) : check_e2d6534afc19_43 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_e2d6534afc19_43 9, check_e2d6534afc19_43 10, check_e2d6534afc19_43 11) = (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第五十二条　负责管理公共收益的物业服务企业或者业主委员会应当将公共收益的收支情况每年至少公布一次，接受业主、业主大会、街道办事处（乡镇人民政府）和社区居（村）民委员会等的监督；公布应当在物业管理区域内的显著位置，公布期不少于一个月。
业主对公共收益的管理和使用有异议的，可以要求物业服务企业或者业主委员会说明情况。
业主大会议事规则可以规定委托专业机构对公共收益收支情况进行审计，并规定审计条件、程序、费用承担、结果公布等。
数量下限 · 「不少于一个月」
-/
def check_e2d6534afc19_52 := floorMet 1
theorem rule_e2d6534afc19_52 (actual : Nat) : check_e2d6534afc19_52 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e2d6534afc19_52 0, check_e2d6534afc19_52 1, check_e2d6534afc19_52 2) = (false, true, true) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第十三条　电梯制造单位或者销售单位对其制造安装、经营销售的电梯承担保修责任；保修期限不得少于五年，自电梯安装监督检验合格之日起计算。在保修期内提供涉及电梯质量问题的修理服务，不得收取修理或者更换零部件费用，法律、法规另有规定的除外。
数量下限 · 「不得少于五年」
-/
def check_a3a0b2eb69ac_13 := floorMet 5
theorem rule_a3a0b2eb69ac_13 (actual : Nat) : check_a3a0b2eb69ac_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a3a0b2eb69ac_13 4, check_a3a0b2eb69ac_13 5, check_a3a0b2eb69ac_13 6) = (false, true, true) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十五条　物业服务企业收取的电梯运行费应当依法用于电梯日常运行的能耗、一般修理、维护保养、检验、检测、安全评估、责任保险，且专款专用。电梯运行费收支情况和分摊情况应当在物业管理区域内显著位置每年至少公布一次，公布期不得少于一个月。
经业主大会决定，利用电梯投放商业广告的收入可以优先用于电梯的维护保养和修理。
数量下限 · 「不得少于一个月」
-/
def check_a3a0b2eb69ac_25 := floorMet 1
theorem rule_a3a0b2eb69ac_25 (actual : Nat) : check_a3a0b2eb69ac_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a3a0b2eb69ac_25 0, check_a3a0b2eb69ac_25 1, check_a3a0b2eb69ac_25 2) = (false, true, true) := by decide

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文
第十八条　市、县（市、区）人民政府及其教育部门应当完善普惠性学前教育和特殊教育体系，加强义务教育均衡和城乡一体化发展，促进高中阶段学校优质特色发展。
学校应当开展下列教育服务工作：
（一）开设生命、健康、国防、科技、食品安全、防灾减灾、防溺水、网络安全、性教育等教育课程；
（二）合理配置心理辅导室，配备专（兼）职心理健康教育教师，开展心理知识教育和心理咨询服务，建立健全学生心理健康评估、预警和干预工作机制，关心引导出现行为偏差、心理障碍的学生，及时与其监护人沟通，并保护学生隐私；
（三）保障学生的课间休息活动时间；
（四）保障体育、美术、音乐、劳动等课时；
（五）保障学生在校期间每天参加不少于一小时体育锻炼，每年至少举办一场体育运动会；
（六）组织开展有利于学生身心健康和成长发展的文体和社会实践活动，建立记录儿童友好成长经历制度；
（七）按照规定开展学生体质监测与评价。
数量下限 · 「不少于一小时」
-/
def check_f52c6c48e12c_18 := floorMet 1
theorem rule_f52c6c48e12c_18 (actual : Nat) : check_f52c6c48e12c_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f52c6c48e12c_18 0, check_f52c6c48e12c_18 1, check_f52c6c48e12c_18 2) = (false, true, true) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第三十条　公园应当定时开放，每日开放时间不得少于十六小时。公园管护单位应当将开放时间在公园入口处公告。
因特殊情况需要闭园的，应当提前三日向社会公布，并向公园行政主管部门备案。
数量下限 · 「不得少于十六小时」
-/
def check_8f2a63b7cb35_30 := floorMet 16
theorem rule_8f2a63b7cb35_30 (actual : Nat) : check_8f2a63b7cb35_30 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_8f2a63b7cb35_30 15, check_8f2a63b7cb35_30 16, check_8f2a63b7cb35_30 17) = (false, true, true) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第十一条　农贸市场开办者应当按照下列要求，履行食品安全管理责任：
（一）建立并落实农贸市场食品安全管理制度；
（二）配备专（兼）职食品安全管理人员、专业技术人员，每年组织食品安全知识培训；
（三）查验食用农产品产地证明或者购货凭证、合格证明文件，并留存相关复印件不少于六个月；
（四）对无产地证明或者购货凭证、合格证明文件的食用农产品，应当进行抽样检验或者快速检测，检验或者检测合格后方可入场销售；
（五）定期对经营环境和条件进行检查；
（六）经营动物、动物产品的农贸市场应当具备国务院农业农村主管部门规定的动物防疫条件，依法建立并落实清洗消毒和无害化处理制度，遵守区域隔离、定期休市的相关规定；
（七）定期检查食品安全事故防范措施落实情况，及时消除质量安全隐患；
（八）发现存在违反食品安全法律法规情形的，应当及时制止，并报告市场监督管理部门；
（九）法律、法规规定的其他食品安全管理责任。
数量下限 · 「不少于六个月」
-/
def check_033bdbfc7ceb_11 := floorMet 6
theorem rule_033bdbfc7ceb_11 (actual : Nat) : check_033bdbfc7ceb_11 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_033bdbfc7ceb_11 5, check_033bdbfc7ceb_11 6, check_033bdbfc7ceb_11 7) = (false, true, true) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第十五条　场内经营者应当依法取得营业执照以及其他相关许可，遵守下列规定：
（一）执行市场分区销售的规定；
（二）遵守合同约定和市场管理制度、规定；
（三）按照规定亮照、亮证经营，实行明码标价，不得有价格欺诈等违法行为；
（四）不得销售不符合食品安全管理规定的食用农产品；
（五）如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证，记录和凭证保存期限不得少于六个月；
（六）按照保证质量安全的要求贮存食用农产品，并配备与之相适应的贮存设施；
（七）经营直接入口食品、豆制品、熟食制品等商品，应当配备使用防尘、防蝇、防鼠、防虫等设备或者设施；
（八）从事动物、动物产品经营或者提供宰杀加工服务的，符合动物疫病防控以及环境保护的相关要求；
（九）使用经检定合格的计量器具，不得故意破坏计量器具精准度，弄虚作假、短秤缺量；
（十）及时清理店（摊）范围内的垃圾、杂物、积水等，保持店（摊）卫生整洁、物品摆放整齐，不得乱泼污水、乱倒垃圾；
（十一）不得有违反消防安全管理规定的行为；
（十二）按照要求落实预防、控制和消除传染病发生与流行的相关措施；
（十三）法律、法规的其他规定。
数量下限 · 「不得少于六个月」
-/
def check_033bdbfc7ceb_15 := floorMet 6
theorem rule_033bdbfc7ceb_15 (actual : Nat) : check_033bdbfc7ceb_15 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_033bdbfc7ceb_15 5, check_033bdbfc7ceb_15 6, check_033bdbfc7ceb_15 7) = (false, true, true) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第二十五条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的代表参加。
常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的三十日前将法规草案及其说明、必要的参阅资料发给代表，并可以组织代表研读讨论，征求代表的意见。
代表应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_3416fc61315e_25 := floorMet 30
theorem rule_3416fc61315e_25 (actual : Nat) : check_3416fc61315e_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3416fc61315e_25 29, check_3416fc61315e_25 30, check_3416fc61315e_25 31) = (false, true, true) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见予以修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3416fc61315e_32 := moreThanHalf
theorem rule_3416fc61315e_32 (total yes : Nat) :
    check_3416fc61315e_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3416fc61315e_32 6 3, check_3416fc61315e_32 6 4, check_3416fc61315e_32 5 3, check_3416fc61315e_32 5 6, check_3416fc61315e_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第四十八条　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会、常务委员会有关工作机构应当听取各方面意见；涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。征求意见可以采取召开座谈会、论证会、听证会，实地调研，委托有关机构调查等多种形式。
地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和代表等方面的意见。论证情况应当向常务委员会报告。
地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、代表和社会有关方面的意见。听证情况应当向常务委员会报告。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送县（市、区）人民代表大会常务委员会、相关领域的代表、基层立法联系点、立法咨询专家顾问以及有关部门、组织等征求意见。
数量下限 · 「不少于三十日」
-/
def check_3416fc61315e_48 := floorMet 30
theorem rule_3416fc61315e_48 (actual : Nat) : check_3416fc61315e_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3416fc61315e_48 29, check_3416fc61315e_48 30, check_3416fc61315e_48 31) = (false, true, true) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第五十四条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3416fc61315e_54 := moreThanHalf
theorem rule_3416fc61315e_54 (total yes : Nat) :
    check_3416fc61315e_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3416fc61315e_54 6 3, check_3416fc61315e_54 6 4, check_3416fc61315e_54 5 3, check_3416fc61315e_54 5 6, check_3416fc61315e_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第六十六条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关、批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_3416fc61315e_66 := floorMet 30
theorem rule_3416fc61315e_66 (actual : Nat) : check_3416fc61315e_66 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3416fc61315e_66 29, check_3416fc61315e_66 30, check_3416fc61315e_66 31) = (false, true, true) := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第二十条　设置消防控制室的单位应当将消防设施运行状态信息接入城市消防远程监控中心监测系统并实时传输，保证联网设施和传输网络正常使用，不得擅自拆除或者停用；实行二十四小时值班制度，每班值班力量不得少于两人；能够通过消防设施联网实时监测、预警并实现远程操作消防控制室所有控制功能的，可以实行单人值班。
数量下限 · 「不得少于两人」
-/
def check_7479e7864e22_20 := floorMet 2
theorem rule_7479e7864e22_20 (actual : Nat) : check_7479e7864e22_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7479e7864e22_20 1, check_7479e7864e22_20 2, check_7479e7864e22_20 3) = (false, true, true) := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第三十九条　公安、应急管理、住房和城乡建设、水利（水务）、交通运输、气象等部门应当根据火灾扑救和应急救援任务需要，向消防救援机构提供建筑图纸、预警信息、地理数据、专业设备、专业技术等支持。
公安机关交通管理部门应当根据消防救援机构的要求，采取沿途优化交通指示灯、疏导车辆和行人让行等方式保障执行火灾扑救和应急救援任务的消防车优先通行。
交通运输部门、海事管理机构应当支持消防救援机构在长江水域等建设消防船艇码头或者为消防船艇停靠提供便利。
卫生健康等部门和机构应当建立消防救援和院前医疗急救联动机制，实行119消防报警和120急救中心应急合作，提升救援救治效率。
供电、供气等企业应当建立完善灭火救援现场室内外快速断电、断气保障机制，协助消防救援机构做好火灾事故处置工作。
通信管理部门、基础电信企业应当根据消防救援机构应急指挥通信需求，健全通信保障应急体系，组织落实基础电信企业职责范围内的通信应急保障工作。
供水企业因工程施工、设备维修等确需停止供水或者降压供水，影响消防灭火的，应当提前二十四小时告知消防救援机构。
提前量 · 「提前二十四小时」
-/
def check_7479e7864e22_39 := leadDifference 24
theorem rule_7479e7864e22_39 (actual : Nat) : check_7479e7864e22_39 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_7479e7864e22_39 23, check_7479e7864e22_39 24, check_7479e7864e22_39 25) = (-1, 0, 1) := by decide

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文
第二十三条　老年人患病住院治疗期间，鼓励用人单位为老年人子女或者其他负有赡养、扶养义务的人员提供时间、工作安排等方面的便利和支持。
老年人患病住院期间，子女每年享受累计不少于五天的护理假。护理假期间，工资福利待遇不变，不影响晋升或者晋级。
数量下限 · 「不少于五天」
-/
def check_cf29c02bb1a5_23 := floorMet 5
theorem rule_cf29c02bb1a5_23 (actual : Nat) : check_cf29c02bb1a5_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cf29c02bb1a5_23 4, check_cf29c02bb1a5_23 5, check_cf29c02bb1a5_23 6) = (false, true, true) := by decide

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文
第二十四条　老年人免费进入政府举办的公园、公共文化设施。六十五周岁以上的老年人免费进入政府举办的旅游景点、免费乘坐公共汽车，不满六十五周岁的老年人享受半价优惠。
未满周岁 · 「不满六十五周岁」
-/
def check_cf29c02bb1a5_24 := younger 65
theorem rule_cf29c02bb1a5_24 (actual : Nat) : check_cf29c02bb1a5_24 actual = true ↔ 0 < 65 - actual :=
  younger_gap 65 actual
example : (check_cf29c02bb1a5_24 64, check_cf29c02bb1a5_24 65, check_cf29c02bb1a5_24 66) = (true, false, false) := by decide

end LocalLaw.Supplement
