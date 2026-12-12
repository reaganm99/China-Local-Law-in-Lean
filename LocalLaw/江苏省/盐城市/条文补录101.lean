import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第二十九条　机动车停车应当遵守下列规定：
（一）按照停车种类、停车方向、停车标线有序停车，车身不得超出停车泊位；
（二）按规定缴纳停车费用；
（三）不得故意损坏停车设施、设备；
（四）不得违规占用无障碍停车位、新能源车充电停车位；
（五）不得违法停放载有易燃、易爆、有毒、有害等危险物品的机动车；
（六）不得占用、堵塞、封闭消防通道、消防车登高操作场地、疏散通道、安全出口；
（七）不得在盲道、公交站点以及设置有禁止停车标志、标线的路段停放；
（八）在城市免费道路停车泊位持续停车不得超过二十四小时，在政府投资建设的免费公共停车场持续停车不得超过二十日；
（九）限时段道路临时停车泊位按照规定时间要求停车；
（十）法律、法规规定的其他要求。
数量上限 · 「不得超过二十四小时」
-/
def check_03b784ddc9c4_29 := ceilingMet 24
theorem rule_03b784ddc9c4_29 (actual : Nat) : check_03b784ddc9c4_29 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_03b784ddc9c4_29 23, check_03b784ddc9c4_29 24, check_03b784ddc9c4_29 25) = (true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第二十六条　重点管理区内，养犬人临时寄养犬只超过一个月的，应当到公安机关报备。
接收临时寄养犬只的个人，应当符合本条例规定的养犬条件，且寄养犬只已办理养犬登记。接收临时寄养的犬只不得超过一只，寄养期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_4fa7f10b09c5_26 := ceilingMet 6
theorem rule_4fa7f10b09c5_26 (actual : Nat) : check_4fa7f10b09c5_26 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_4fa7f10b09c5_26 5, check_4fa7f10b09c5_26 6, check_4fa7f10b09c5_26 7) = (true, true, false) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第三十条　政府投资举办的养老机构床位费、护理费实行政府定价，伙食费按照非营利原则据实收取。
政府投资建设由社会力量运营的养老机构服务收费项目和标准，由运营方依据委托协议合理确定，并报民政部门备案。
社会力量举办的养老机构服务收费实行市场调节价，由经营者自主确定。
养老机构的服务收费项目和标准应当向社会公开并接受监督。收费标准应当保持相对稳定，调整周期不得少于一年，并于调整前六十日告知收住老年人及其监护人、代理人。
数量下限 · 「不得少于一年」
-/
def check_b2f8fe3a0bd9_30 := floorMet 1
theorem rule_b2f8fe3a0bd9_30 (actual : Nat) : check_b2f8fe3a0bd9_30 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b2f8fe3a0bd9_30 0, check_b2f8fe3a0bd9_30 1, check_b2f8fe3a0bd9_30 2) = (false, true, true) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第二十二条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例规定的有关程序进行审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈；专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
拟提请市人民代表大会审议的地方性法规案，常务委员会应当将法规草案向社会公布，广泛征求意见。向社会征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_3cc0e546483a_22 := floorMet 30
theorem rule_3cc0e546483a_22 (actual : Nat) : check_3cc0e546483a_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3cc0e546483a_22 29, check_3cc0e546483a_22 30, check_3cc0e546483a_22 31) = (false, true, true) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3cc0e546483a_35 := moreThanHalf
theorem rule_3cc0e546483a_35 (total yes : Nat) :
    check_3cc0e546483a_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3cc0e546483a_35 6 3, check_3cc0e546483a_35 6 4, check_3cc0e546483a_35 5 3, check_3cc0e546483a_35 5 6, check_3cc0e546483a_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第四十六条　地方性法规案经常务委员会会议第一次审议后，应当将地方性法规草案及其起草、修改的说明等向社会公布，广泛征求意见。向社会公开征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会可以将地方性法规草案分送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等方面征求意见。
各机关、组织和公民等方面提出的意见送法制工作委员会，法制工作委员会将意见整理后分送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_3cc0e546483a_46 := floorMet 30
theorem rule_3cc0e546483a_46 (actual : Nat) : check_3cc0e546483a_46 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3cc0e546483a_46 29, check_3cc0e546483a_46 30, check_3cc0e546483a_46 31) = (false, true, true) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第五十条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3cc0e546483a_50 := moreThanHalf
theorem rule_3cc0e546483a_50 (total yes : Nat) :
    check_3cc0e546483a_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3cc0e546483a_50 6 3, check_3cc0e546483a_50 6 4, check_3cc0e546483a_50 5 3, check_3cc0e546483a_50 5 6, check_3cc0e546483a_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第五十九条　地方性法规一般应当包括立法目的、立法依据、适用范围、主管机关、调整对象、行为规范、法律责任等内容。
地方性法规应当明确规定施行日期；除必须立即实施的外，从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_3cc0e546483a_59 := floorMet 30
theorem rule_3cc0e546483a_59 (actual : Nat) : check_3cc0e546483a_59 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3cc0e546483a_59 29, check_3cc0e546483a_59 30, check_3cc0e546483a_59 31) = (false, true, true) := by decide

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文
第二十条　餐饮服务经营者违反本规定，设置最低消费额的，由市场监督管理部门责令改正；拒不改正的，可以处违法所得一倍以上三倍以下，但最高不超过三万元的罚款；没有违法所得的，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_fed31ad9f2e7_20 := ceilingMet 500000
theorem rule_fed31ad9f2e7_20 (actual : Nat) : check_fed31ad9f2e7_20 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_fed31ad9f2e7_20 499999, check_fed31ad9f2e7_20 500000, check_fed31ad9f2e7_20 500001) = (true, true, false) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第二十三条　国有土地使用权出让前，市、县（市）人民政府城乡规划主管部门应当依据控制性详细规划、修建性详细规划确定拟出让地块的规划条件，作为国有土地使用权出让合同的组成部分。涉及环境要求的，规划条件中应当明确出让地块周边道路、河堤、绿化等规划要求。
规划条件应当明确出让地块的位置、范围和面积，使用性质，容积率、建筑密度、建筑高度、建筑退让、绿地率、出入口方位、停车泊位、必须配置的公共服务设施和市政基础设施、地下空间开发利用等规划要求，以及绿色建筑、装配式建筑、成品房比例等规划引导要素。房地产开发项目的规划条件还应当明确同步建设的基础设施、公共服务设施的内容和建设时序。
确定规划条件应当同时明确其有效期。规划条件的有效期不得少于一年。超过有效期出让国有土地使用权的，应当在出让前重新核定规划条件。
数量下限 · 「不得少于一年」
-/
def check_28c886dec12c_23 := floorMet 1
theorem rule_28c886dec12c_23 (actual : Nat) : check_28c886dec12c_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_28c886dec12c_23 0, check_28c886dec12c_23 1, check_28c886dec12c_23 2) = (false, true, true) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第二十八条　建设单位或者个人应当根据控制性详细规划、规划条件编制修建性详细规划或者开展建设工程方案设计，由市或者县（市）人民政府城乡规划主管部门会同公安、生态环境、住房和城乡建设、城市管理、应急管理等部门进行审查，并提出审定意见。
建设项目位于文物保护单位建设控制地带、风景名胜区和历史文化街区内的，城乡规划主管部门在审定前，应当征求相关主管部门意见，组织专家论证并公示。
审定意见的有效期不得少于一年。建设单位或者个人应当在有效期内向城乡规划主管部门申领建设工程规划许可证。逾期不申领的，审定意见自行失效，建设单位或者个人应当重新申报。
数量下限 · 「不得少于一年」
-/
def check_28c886dec12c_28 := floorMet 1
theorem rule_28c886dec12c_28 (actual : Nat) : check_28c886dec12c_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_28c886dec12c_28 0, check_28c886dec12c_28 1, check_28c886dec12c_28 2) = (false, true, true) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第三十八条　对需要办理施工许可证的建设项目，建设单位或者个人应当在取得建设工程规划许可证、乡村建设规划许可证一年内向住房和城乡建设主管部门申请办理施工许可证。未能按期办理施工许可证的，申请人应当在建设工程规划许可证或者乡村建设规划许可证有效期届满前三十日内向城乡规划主管部门申请延期。申请延期的次数不得超过一次，延续的期限不得超过一年。逾期未申请延期、延期申请未获批准或者逾期未办理施工许可证的，相应的建设工程规划许可证、乡村建设规划许可证失效，城乡规划主管部门应当予以注销。
数量上限 · 「不得超过一次」
-/
def check_28c886dec12c_38 := ceilingMet 1
theorem rule_28c886dec12c_38 (actual : Nat) : check_28c886dec12c_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_28c886dec12c_38 0, check_28c886dec12c_38 1, check_28c886dec12c_38 2) = (true, true, false) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第四十条　在城市、镇规划区进行临时建设的，应当向市或者县（市）人民政府城乡规划主管部门申请办理临时建设工程规划许可证。临时建设不得开发、利用地下空间，不得妨碍城市交通和公共安全，不得影响城市景观和周围建筑物的使用，不得影响近期建设规划和控制性详细规划的实施。
临时建设不得改变临时建设工程规划许可证确定的用途，不得转让或者租赁。
临时建设工程规划许可证的有效期不得超过两年。有效期届满确需延期的，应当在有效期届满前三十日内向城乡规划主管部门申请延期。申请延期的次数不得超过一次，延续的期限不得超过一年。
临时建设应当在临时建设工程规划许可证的有效期届满前自行拆除。拒不拆除的，按照违法建设依法查处。
数量上限 · 「不得超过两年」
-/
def check_28c886dec12c_40 := ceilingMet 2
theorem rule_28c886dec12c_40 (actual : Nat) : check_28c886dec12c_40 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_28c886dec12c_40 1, check_28c886dec12c_40 2, check_28c886dec12c_40 3) = (true, true, false) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第五十二条　对违法建设无法确定当事人的，执法部门应当在违法建设现场和政府网站、新闻媒体发布公告，要求当事人限期依法接受处理，公告期限不得少于十五日。公告期届满仍然无法确定当事人的，市或者县（市）人民政府可以责成执法部门在向公证机关办理证据保全手续后，依法予以强制拆除或者恢复原状。
数量下限 · 「不得少于十五日」
-/
def check_28c886dec12c_52 := floorMet 15
theorem rule_28c886dec12c_52 (actual : Nat) : check_28c886dec12c_52 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_28c886dec12c_52 14, check_28c886dec12c_52 15, check_28c886dec12c_52 16) = (false, true, true) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文
第二十七条　对列入排污许可重点管理的排水户和排水主管部门确定的对排水设施安全运行影响较大的排水户，应当作为重点排水户进行管理。
重点排水户应当建立档案管理制度，对污水预处理设施、内部排水管网、与公共排水设施的连接管、专用检测井的运行维护情况、发生异常的原因和采取的措施等进行记录，记录保存期限不少于五年。
数量下限 · 「不少于五年」
-/
def check_3f62efd9da1e_27 := floorMet 5
theorem rule_3f62efd9da1e_27 (actual : Nat) : check_3f62efd9da1e_27 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3f62efd9da1e_27 4, check_3f62efd9da1e_27 5, check_3f62efd9da1e_27 6) = (false, true, true) := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文
第四十六条　市、县（市、区）福利彩票公益金每年安排不低于百分之二十的经费用于残疾人事业。
市、县（市、区）体育部门每年在体育彩票的本级留成公益金群众体育经费中，安排一定比例的经费用于支持残疾人体育事业。
比例下限 · 「不低于百分之二十」
-/
def check_2b8fd40a3316_46 := fractionMin 20 100
theorem rule_2b8fd40a3316_46 (total part : Nat) :
    check_2b8fd40a3316_46 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_2b8fd40a3316_46 100 19, check_2b8fd40a3316_46 100 20, check_2b8fd40a3316_46 100 21, check_2b8fd40a3316_46 0 0, check_2b8fd40a3316_46 100 101) =
    (false, true, true, false, false) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第二十九条　市、县（市、区）人民政府应当将数字消防纳入数字城市统一建设，推动大数据、物联网、云计算、人工智能等先进技术在消防安全领域的应用，提升火灾防控、火灾扑救和应急救援水平。鼓励单位采用消防远程监控、电气火灾监测、物联网技术等物防技防措施，提升消防安全管理水平。
建筑物、构筑物设有火灾自动报警系统等自动消防设施的，应当按照规定与城市消防安全远程监测中心联网。联网设施和传输网络应当保持正常使用，不得擅自拆除或者停用。
设有消防控制室的单位应当实行二十四小时值班制度，每班值班力量不少于两人；能够通过消防设施联网实时监测、预警，实现远程操作消防控制室所有设备控制功能的，可以实行单人值班。
数量下限 · 「不少于两人」
-/
def check_95551916b0be_29 := floorMet 2
theorem rule_95551916b0be_29 (actual : Nat) : check_95551916b0be_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95551916b0be_29 1, check_95551916b0be_29 2, check_95551916b0be_29 3) = (false, true, true) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第四十四条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
提前量 · 「提前六十日」
-/
def check_f185a5f37f86_44 := leadDifference 60
theorem rule_f185a5f37f86_44 (actual : Nat) : check_f185a5f37f86_44 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_f185a5f37f86_44 59, check_f185a5f37f86_44 60, check_f185a5f37f86_44 61) = (-1, 0, 1) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第十三条　电梯土建工程质量不符合相关标准的，负责工程质量检查和竣工验收的部门不得出具质量合格文件或者验收合格证明。
电梯土建工程防渗漏保修期限自工程竣工验收合格之日起计算，不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_47ce0af61449_13 := floorMet 5
theorem rule_47ce0af61449_13 (actual : Nat) : check_47ce0af61449_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_47ce0af61449_13 4, check_47ce0af61449_13 5, check_47ce0af61449_13 6) = (false, true, true) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第十八条　电梯生产单位应当明确电梯的主要部件和安全保护装置质量保证期限自监督检验合格起不得低于五年。在质量保证期限内，存在质量问题的，电梯生产单位应当负责免费修理或者更换。
数量下限 · 「不得低于五年」
-/
def check_47ce0af61449_18 := floorMet 5
theorem rule_47ce0af61449_18 (actual : Nat) : check_47ce0af61449_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_47ce0af61449_18 4, check_47ce0af61449_18 5, check_47ce0af61449_18 6) = (false, true, true) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十一条　电梯使用单位应当履行下列安全管理义务：
（一）依法设置电梯安全管理机构或者配备安全管理人员；
（二）建立并落实岗位责任、隐患治理、应急救援等电梯安全管理制度，建立并长期保存完整、真实的电梯安全技术档案；
（三）在电梯轿厢内显著位置张贴有效的特种设备使用标志、定期检验标志、安全使用说明、安全注意事项、安全警示标志、应急救援电话等，消防电梯应当设置消防电梯标识；
（四）委托具有相应资质的单位按照规定时限对电梯进行维护保养和现场监督，配合做好现场安全工作，并将确认资料纳入电梯安全技术档案；
（五）定期组织应急救援演练，确保电梯运行监测装置和紧急报警装置正常使用，保持电梯应急救援通道畅通；
（六）电梯出现故障或者发生异常情况时，立即停用电梯，设置停用标志，组织全面检查，消除事故隐患，直至电梯恢复正常使用；
（七）保持电梯厅门、轿厢内干净整洁，保持电梯机房、井道、底坑干燥、无渗漏水，确保符合电梯安全运行的温度、湿度、照度、噪声等环境要求；
（八）对于易造成电梯损坏的装修材料、装修垃圾及家具电器等物品的运载，采取有效的安全防护措施或者安排人员进行现场管理；
（九）对电梯使用情况进行日常巡查，引导和监督乘客正确使用电梯，发现非正常使用电梯的，及时予以劝阻；
（十）按照规定保管和使用电梯机房钥匙、电梯层门钥匙以及安全提示牌；
（十一）确保电梯报警装置有效使用和电梯运行期间有值班人员在岗；
（十二）保持电梯视频监控系统正常运行，监控数据保存不少于三十日，并依法保护个人隐私；
（十三）法律、法规规定的其他义务。
数量下限 · 「不少于三十日」
-/
def check_47ce0af61449_21 := floorMet 30
theorem rule_47ce0af61449_21 (actual : Nat) : check_47ce0af61449_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_47ce0af61449_21 29, check_47ce0af61449_21 30, check_47ce0af61449_21 31) = (false, true, true) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第三十一条　电梯维护保养单位应当对其维护保养的电梯安全性能负责，履行下列义务：
（一）使用具有相应资格的维护保养作业人员，设立二十四小时值班电话并保持畅通。
（二）定期对电梯进行清洁、润滑、调整、更换易损配件和检查等日常维护保养，并经电梯使用单位负责人或者电梯安全管理人员签字确认。
（三）建立日常维护保养档案，真实记录维护保养和故障处置情况，档案的保存期限不得少于四年。
（四）在维护保养期间，采取围档、警示等安全防护措施，保证施工安全。
（五）更换的电梯零部件、安全保护装置应当符合安全技术规范和标准要求，具有产品质量合格证明、型式试验证明，不得使用国家明令淘汰或者报废电梯的零部件。
（六）发现电梯超过定期检验期限、不符合安全技术规范或者存在事故隐患的，应当立即通知电梯使用单位停止使用，并提出书面整改意见；存在严重事故隐患的，应当向特种设备安全监督管理部门报告。
（七）不得采用更改软件程序、设置使用密码等方式，影响电梯安全运行或者维护保养。
（八）法律、法规规定的其他义务。
数量下限 · 「不得少于四年」
-/
def check_47ce0af61449_31 := floorMet 4
theorem rule_47ce0af61449_31 (actual : Nat) : check_47ce0af61449_31 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_47ce0af61449_31 3, check_47ce0af61449_31 4, check_47ce0af61449_31 5) = (false, true, true) := by decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三十三条　违反本条例规定，畜禽养殖场（小区）未建设无害化处理和综合利用设施或者建设的设施不合格，也未委托其他生产经营者对畜禽养殖废弃物进行无害化处理和综合利用，或者建设的无害化处理和综合利用设施未正常运行的，由生态环境部门责令停止生产或者使用，可以处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_7429da386683_33 := ceilingMet 10000000
theorem rule_7429da386683_33 (actual : Nat) : check_7429da386683_33 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_7429da386683_33 9999999, check_7429da386683_33 10000000, check_7429da386683_33 10000001) = (true, true, false) := by decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三十五条　违反本条例规定，对畜禽养殖废弃物用作肥料，超出土地消纳能力，造成环境污染的，由生态环境部门责令改正，可以对畜禽养殖场（小区）处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_7429da386683_35 := ceilingMet 10000000
theorem rule_7429da386683_35 (actual : Nat) : check_7429da386683_35 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_7429da386683_35 9999999, check_7429da386683_35 10000000, check_7429da386683_35 10000001) = (true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第二十三条　二次供水设施应当符合国家、省二次供水设施卫生规范和工程技术规范。
二次供水设施管理者应当每半年至少一次对二次供水设施进行清洗、消毒，保证二次供水水质符合国家生活饮用水卫生标准。
数量下限 · 「至少一次」
-/
def check_10e8fa9cbdc0_23 := floorMet 1
theorem rule_10e8fa9cbdc0_23 (actual : Nat) : check_10e8fa9cbdc0_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_10e8fa9cbdc0_23 0, check_10e8fa9cbdc0_23 1, check_10e8fa9cbdc0_23 2) = (false, true, true) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文
第三条　本条例所称黄海湿地，是指本市海岸线以东常年或者季节性积水地带、水域和低潮时水深不超过六米的海域，包括泥质海滩、潮上草滩沼泽、潮间盐水沼泽、入海河流河口水域、浅海水域和重点保护野生动物栖息地、重点保护野生植物原生地等自然湿地、人工湿地，以及江苏盐城湿地珍禽国家级自然保护区、江苏大丰麋鹿国家级自然保护区、东台条子泥湿地公园等重点保护区域。
本条例所称黄海湿地资源是指黄海湿地以及依附其栖息、生存、繁衍的野生生物资源。
数量上限 · 「不超过六米」
-/
def check_621d53efe274_3 := ceilingMet 6
theorem rule_621d53efe274_3 (actual : Nat) : check_621d53efe274_3 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_621d53efe274_3 5, check_621d53efe274_3 6, check_621d53efe274_3 7) = (true, true, false) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文
第二十七条　建设项目确需临时占用黄海湿地的，应当依照土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等有关法律、法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用黄海湿地的审批部门应当对用地单位或者个人恢复湿地的情况进行监督。
因抢险救灾、防洪、疫情防控等突发事件需要临时占用湿地的，依照有关法律、法规的规定执行。
数量上限 · 「不得超过二年」
-/
def check_621d53efe274_27 := ceilingMet 2
theorem rule_621d53efe274_27 (actual : Nat) : check_621d53efe274_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_621d53efe274_27 1, check_621d53efe274_27 2, check_621d53efe274_27 3) = (true, true, false) := by decide

end LocalLaw.Supplement
