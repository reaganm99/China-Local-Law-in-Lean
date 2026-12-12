import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文
第三十七条　人力资源社会保障行政部门依法对经营性人力资源服务机构实施监督检查，可以采取下列措施：
（一）进入被检查单位进行现场检查；
（二）询问有关人员，查阅服务台账等服务信息档案；
（三）要求被检查单位提供与检查事项相关的文件资料并作出解释和说明；
（四）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；
（五）法律法规规定的其他措施。
人力资源社会保障行政部门实施监督检查时，监督检查人员不得少于两人，应当出示执法证件，并对被检查单位的商业秘密予以保密。
对人力资源社会保障行政部门依法进行的监督检查，被检查单位应当配合，如实提供相关资料和信息，不得隐瞒、拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_be873c80843f_37 := floorMet 2
theorem rule_be873c80843f_37 (actual : Nat) : check_be873c80843f_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_be873c80843f_37 1, check_be873c80843f_37 2, check_be873c80843f_37 3) = (false, true, true) := by decide

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文
第十五条　专项工作评议应当形成书面评议意见，由常务委员会主任会议研究后，提请常务委员会会议审议。评议意见送交被评议单位。被评议单位接到评议意见后，在三个月向常务委员会报告整改情况，重大、疑难的问题至迟不超过六个月。
自治区人民代表大会常务委员会可以组织检查被评议单位整改落实情况，对整改不力的，经自治区人民代表大会常务委员会主任会议决定，责成其加大整改力度。
数量上限 · 「不超过六个月」
-/
def check_015693da6be6_15 := ceilingMet 6
theorem rule_015693da6be6_15 (actual : Nat) : check_015693da6be6_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_015693da6be6_15 5, check_015693da6be6_15 6, check_015693da6be6_15 7) = (true, true, false) := by decide

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文
第十七条　自治区人大常委会表决人事任免案前，常委会组成人员对拟任免人员意见分歧较大的，由主任会议提出建议，经自治区人大常委会过半数委员同意，可以暂不付表决。对暂不付表决的人事任免案，代表人事选举工作委员会应当向提请人说明情况。提请人可以撤回该人事任免案。如提请人认为应当交付表决的，可以就有关情况向主任会议作出说明，由主任会议决定是否交付表决。
自治区人大常委会表决人事任免案前，提请人要求撤回的，应当提出书面报告并说明理由，经自治区人大常委会主任会议同意，并向自治区人大常委会报告，对该人事任免案的审议即行终止。
过半数 · 「过半数」
-/
def check_6075cdd2f89f_17 := moreThanHalf
theorem rule_6075cdd2f89f_17 (total yes : Nat) :
    check_6075cdd2f89f_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6075cdd2f89f_17 6 3, check_6075cdd2f89f_17 6 4, check_6075cdd2f89f_17 5 3, check_6075cdd2f89f_17 5 6, check_6075cdd2f89f_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文
第十八条　自治区人大常委会对自治区国家机关工作人员的人事任免，由自治区人大常委会全体会议表决。表决采用举手表决、无记名投票或者按表决器的方式进行，以全体组成人员的过半数通过。
自治区人大常委会对自治区国家机关工作人员任免、决定任免、批准任免、撤职、撤换、接受或者批准辞职、推选或者决定代理人选，补选全国人民代表大会出缺的代表和罢免个别代表，采用逐人表决或者分项表决的方式进行。通过代表资格审查委员会组成人员和特定问题调查委员会组成人员时，采取对每一项人选合并表决的方式进行。同一职务同时有任命和免职两项表决时，先进行免职项的表决，再进行任命项的表决。表决时，可以表示赞成，可以表示反对，也可以弃权。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_6075cdd2f89f_18 := moreThanHalf
theorem rule_6075cdd2f89f_18 (total yes : Nat) :
    check_6075cdd2f89f_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6075cdd2f89f_18 6 3, check_6075cdd2f89f_18 6 4, check_6075cdd2f89f_18 5 3, check_6075cdd2f89f_18 5 6, check_6075cdd2f89f_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文
第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会会议由常务委员会主任召集并主持，主任可以委托副主任召集并主持会议。
常务委员会举行会议时，常务委员会组成人员应当按时出席会议。因病或者其他特殊原因不能出席会议的，应当通过常务委员会办事机构向主任或者主持工作的副主任书面请假。
常务委员会组成人员出席、缺席会议情况，由会议主持人向常务委员会全体会议通报。
常务委员会组成人员应当勤勉尽责，认真审议各项议案和报告，严格遵守会议纪律。
过半数 · 「过半数」
-/
def check_fa0928595963_6 := moreThanHalf
theorem rule_fa0928595963_6 (total yes : Nat) :
    check_fa0928595963_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0928595963_6 6 3, check_fa0928595963_6 6 4, check_fa0928595963_6 5 3, check_fa0928595963_6 5 6, check_fa0928595963_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文
第三十九条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_fa0928595963_39 := moreThanHalf
theorem rule_fa0928595963_39 (total yes : Nat) :
    check_fa0928595963_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0928595963_39 6 3, check_fa0928595963_39 6 4, check_fa0928595963_39 5 3, check_fa0928595963_39 5 6, check_fa0928595963_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第四条　自治区人民代表大会会议每年至少举行一次，一般于第一季度举行。会议召开的日期由自治区人民代表大会常务委员会决定并予以公布。
遇有特殊情况，自治区人民代表大会常务委员会可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会或者其授权的主任会议，可以另行决定，并予以公布。
自治区人民代表大会常务委员会认为必要，或者经五分之一以上代表提议，可以临时召集自治区人民代表大会会议。
自治区人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_e0f536742ce6_4 := fractionMin 1 5
theorem rule_e0f536742ce6_4 (total part : Nat) :
    check_e0f536742ce6_4 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_e0f536742ce6_4 5 0, check_e0f536742ce6_4 5 1, check_e0f536742ce6_4 5 2, check_e0f536742ce6_4 0 0, check_e0f536742ce6_4 5 6) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第十二条　主席团的职责：
（一）主持自治区人民代表大会会议；
（二）向会议提出议案和各项决议草案；
（三）组织审议列入会议议程的议案和有关报告；
（四）依法提出本级国家机关领导人员的人选；
（五）主持会议选举，提出选举办法草案；
（六）决定通过专门委员会组成人员人选的办法；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_e0f536742ce6_12 := moreThanHalf
theorem rule_e0f536742ce6_12 (total yes : Nat) :
    check_e0f536742ce6_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0f536742ce6_12 6 3, check_e0f536742ce6_12 6 4, check_e0f536742ce6_12 5 3, check_e0f536742ce6_12 5 6, check_e0f536742ce6_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第十五条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案、罢免案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e0f536742ce6_15 := moreThanHalf
theorem rule_e0f536742ce6_15 (total yes : Nat) :
    check_e0f536742ce6_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0f536742ce6_15 6 3, check_e0f536742ce6_15 6 4, check_e0f536742ce6_15 5 3, check_e0f536742ce6_15 5 6, check_e0f536742ce6_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第三十条　向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向自治区人民代表大会常务委员会提出，经自治区人民代表大会常务委员会会议依照有关程序审议后，决定提请自治区人民代表大会审议。
自治区人民代表大会常务委员会对准备提请自治区人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_e0f536742ce6_30 := floorMet 30
theorem rule_e0f536742ce6_30 (actual : Nat) : check_e0f536742ce6_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e0f536742ce6_30 29, check_e0f536742ce6_30 30, check_e0f536742ce6_30 31) = (false, true, true) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第三十五条　自治区人民代表大会代表向自治区人民代表大会提出的对各方面工作的建议、批评和意见，由自治区人民代表大会常务委员会办事机构交由有关机关和组织研究办理，并负责在交办之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的，可以提出意见，由自治区人民代表大会常务委员会办事机构交由有关机关和组织或者其上级机关和组织再作研究办理，并负责答复。
数量上限 · 「不超过六个月」
-/
def check_e0f536742ce6_35 := ceilingMet 6
theorem rule_e0f536742ce6_35 (actual : Nat) : check_e0f536742ce6_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e0f536742ce6_35 5, check_e0f536742ce6_35 6, check_e0f536742ce6_35 7) = (true, true, false) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文
第五十八条　自治区人民代表大会全体会议表决议案，由全体代表的过半数通过。表决结果由大会执行主席当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
会议表决议案采用无记名按表决器方式。如表决器系统在使用中发生故障，采用举手方式或者其他方式。
过半数 · 「过半数」
-/
def check_e0f536742ce6_58 := moreThanHalf
theorem rule_e0f536742ce6_58 (total yes : Nat) :
    check_e0f536742ce6_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0f536742ce6_58 6 3, check_e0f536742ce6_58 6 4, check_e0f536742ce6_58 5 3, check_e0f536742ce6_58 5 6, check_e0f536742ce6_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第二十二条　人民调解员应当具备下列条件：
（一）拥护中国共产党和中国特色社会主义制度，维护祖国统一和民族团结；
（二）遵守宪法法律，遵守社会公德；
（三）具有一定群众基础和调解能力，熟悉社情民意，善于做群众工作；
（四）年满十八周岁且具有完全民事行为能力；
（五）公道正派、廉洁自律，热心人民调解工作；
（六）具有一定文化水平、熟悉相关法律和政策。
行业性、专业性人民调解委员会的调解员应当具有相关行业、专业知识或者工作经验。
人民调解员履行职责，应当坚持原则，爱岗敬业，热情服务，诚实守信，举止文明，廉洁自律，注重学习，不断提高法律道德素养和调解技能水平。
年满周岁 · 「年满十八周岁」
-/
def check_396b79cd5006_22 := floorMet 18
theorem rule_396b79cd5006_22 (actual : Nat) : check_396b79cd5006_22 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_396b79cd5006_22 17, check_396b79cd5006_22 18, check_396b79cd5006_22 19) = (false, true, true) := by decide

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文
第二十九条　县级以上人民政府有关部门应当落实国家有关中小企业政府采购的优惠政策。
政府采购向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上，其中预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇。
政府采购部门应当在政府采购监督管理部门指定的媒体上及时向社会公开发布采购信息，实现采购预算、采购过程、采购结果全过程信息公开，为中小企业公平参与政府采购提供指导和服务。
比例下限 · 「不低于百分之六十」
-/
def check_f0133d5db50e_29 := fractionMin 60 100
theorem rule_f0133d5db50e_29 (total part : Nat) :
    check_f0133d5db50e_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_f0133d5db50e_29 100 59, check_f0133d5db50e_29 100 60, check_f0133d5db50e_29 100 61, check_f0133d5db50e_29 0 0, check_f0133d5db50e_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第十条　规划和新建村镇、开发区、居民区、厂矿、学校、集市贸易场所等建筑群，其外缘与公路用地界外最小间距一般：国道不少于35米，省道不少于25米，县道、专用公路不少于15米，乡道、村道不少于10米。公路两侧建筑应当避免对应进行，防止造成公路街道化，影响公路的运行安全与畅通。
数量下限 · 「不少于35米」
-/
def check_e82a8b2dd0b1_10 := floorMet 35
theorem rule_e82a8b2dd0b1_10 (actual : Nat) : check_e82a8b2dd0b1_10 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_e82a8b2dd0b1_10 34, check_e82a8b2dd0b1_10 35, check_e82a8b2dd0b1_10 36) = (false, true, true) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第二十五条　维修、改建、整治公路造成交通阻断的，施工单位应当在施工路段设置明显标志；需要绕行的，应当在绕行路口设置标志；没有绕行路线的，应当按照公路建设规范修建便道并负责维护，保证车辆和行人安全通行，不得在绕行路段设卡收费。确需中断交通的，除紧急情况外，施工单位应当报有关部门批准，并提前5日向社会公告，公路工程完工或分段工程完工后，应当及时恢复通行。
提前量 · 「提前5日」
-/
def check_e82a8b2dd0b1_25 := leadDifference 5
theorem rule_e82a8b2dd0b1_25 (actual : Nat) : check_e82a8b2dd0b1_25 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_e82a8b2dd0b1_25 4, check_e82a8b2dd0b1_25 5, check_e82a8b2dd0b1_25 6) = (-1, 0, 1) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第五十九条　违反本条例第十八条第一款规定，从业单位无资质或越级承揽工程的，由交通主管部门责令其停止违法行为。对勘察、设计、监理单位处合同约定的勘察、设计、监理酬金1倍以上2倍以下的罚款；对施工单位处工程合同价款2%以上4%以下的罚款。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_e82a8b2dd0b1_59 := scaledBand 1 2
theorem rule_e82a8b2dd0b1_59 (base paid : Nat) :
    check_e82a8b2dd0b1_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e82a8b2dd0b1_59 101 100, check_e82a8b2dd0b1_59 101 101, check_e82a8b2dd0b1_59 101 202, check_e82a8b2dd0b1_59 101 203, check_e82a8b2dd0b1_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文
第二十六条　动物饲养场、隔离场所和动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合法律规定的动物防疫条件，取得动物防疫条件合格证。
病死动物和病害动物产品无害化处理场所应当建立并严格执行设施设备运行管理制度、清洗消毒制度、人员防护制度、生物安全制度、安全生产和应急处理制度。
从事动物饲养、屠宰、经营、隔离以及病死动物和病害动物产品收集、无害化处理的单位和个人，应当建立台账，记录病死动物和病害动物产品的来源、种类、数量（重量）、运输车辆、交接人员和交接时间、处置方式、处理产物销售情况等信息。无害化处理场所应当安装视频监控设备，对病死动物和病害动物产品进（出）场、交接、处理和处理产物存放等进行全程监控。相关台账记录保存期不少于二年，相关监控影像资料保存期不少于三十天。
数量下限 · 「不少于二年」
-/
def check_9996afb87eda_26 := floorMet 2
theorem rule_9996afb87eda_26 (actual : Nat) : check_9996afb87eda_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9996afb87eda_26 1, check_9996afb87eda_26 2, check_9996afb87eda_26 3) = (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第四十五条　违反本条例规定，未经依法登记从事司法鉴定业务的，自治区人民政府司法行政部门、地（市）行署（人民政府）司法行政部门应当责令其停止违法活动，没收违法所得，并处以违法所得一倍以上三倍以下的罚款，但是罚款总额不得超过三万元。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_81acc089d611_45 := scaledBand 1 3
theorem rule_81acc089d611_45 (base paid : Nat) :
    check_81acc089d611_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_81acc089d611_45 101 100, check_81acc089d611_45 101 101, check_81acc089d611_45 101 303, check_81acc089d611_45 101 304, check_81acc089d611_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文
第十二条　各级人民代表大会常务委员会应当组织常委会组成
人员或本级人大代表就本条例规定的监督内容进行视察，代表也可以持视察证就近进行视察，有关单位应认真接待并提供必要的资料和情况，对视察中提出的建议、批评和意见，接受视察单位应当认真研究处理，并负责答复。
参加视察人员应向常委会提出视察报告或汇报视察情况，对视察中提出的建议、批评和意见由人大常委会办事机构转交有关单位办理，办理时限一般不超过三个月，情况复杂、涉及面广的问题，应在六个月内办结，办理结果应及时答复视察人，并向人大常委会报告。
数量上限 · 「不超过三个月」
-/
def check_89497bbd3ef3_12 := ceilingMet 3
theorem rule_89497bbd3ef3_12 (actual : Nat) : check_89497bbd3ef3_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_89497bbd3ef3_12 2, check_89497bbd3ef3_12 3, check_89497bbd3ef3_12 4) = (true, true, false) := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文
第二十三条　生产经营单位开展生产安全事故隐患排查治理，应当明确责任主体、频次、要求和事故隐患处理措施。一般事故隐患应当立即组织整改。重大事故隐患应当制定治理方案，明确治理目标、采取的方法和措施、经费和物资的落实、负责治理的机构和人员、治理的时限和要求、安全防范措施，并立即组织实施。
事故隐患治理过程中，应当采取相应的安全防范措施，防止事故发生。事故隐患排除前和排除过程中无法保证安全的，应当从隐患区域内撤出人员，及时疏散周边可能危及的其他人员，并设置警戒标志。
事故隐患排查治理情况应当通过文字、图像等方式如实记录，并通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报。其中，重大事故隐患排查治理情况应当及时向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告。事故隐患排查治理情况记录保存期限不得少于三年。
重大事故隐患治理结束后，生产经营单位应当对治理情况进行评估，并将评估情况向负有安全生产监督管理职责的部门报告。
数量下限 · 「不得少于三年」
-/
def check_c565314c7ae0_23 := floorMet 3
theorem rule_c565314c7ae0_23 (actual : Nat) : check_c565314c7ae0_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c565314c7ae0_23 2, check_c565314c7ae0_23 3, check_c565314c7ae0_23 4) = (false, true, true) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第十八条　宗教院校应当建立健全管理制度和运行机制，规范教育管理，提高办学质量。
西藏佛学院及其分院学制不得少于两年，学员经考试考核合格，由西藏佛学院授予禅然巴、智然巴学衔。
数量下限 · 「不得少于两年」
-/
def check_72b689561d53_18 := floorMet 2
theorem rule_72b689561d53_18 (actual : Nat) : check_72b689561d53_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_72b689561d53_18 1, check_72b689561d53_18 2, check_72b689561d53_18 3) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文
第四十五条　违反本办法第十八条第一款规定的，由县级以上人民防空主管部门对当事人给予警告，并责令其限期修建，可以并处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_06ea8b6e57bf_45 := ceilingMet 10000000
theorem rule_06ea8b6e57bf_45 (actual : Nat) : check_06ea8b6e57bf_45 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_06ea8b6e57bf_45 9999999, check_06ea8b6e57bf_45 10000000, check_06ea8b6e57bf_45 10000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文
第四十七条　违反本办法规定，在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得二倍以上五倍以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_62a7c8aac3fc_47 := scaledBand 2 5
theorem rule_62a7c8aac3fc_47 (base paid : Nat) :
    check_62a7c8aac3fc_47 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_62a7c8aac3fc_47 101 201, check_62a7c8aac3fc_47 101 202, check_62a7c8aac3fc_47 101 505, check_62a7c8aac3fc_47 101 506, check_62a7c8aac3fc_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文
第四十八条　违反本办法规定，以唆使窃取、利诱胁迫等手段侵占他人的科技成果，侵犯他人合法权益的，依法承担民事赔偿责任，可以处以违法所得二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_62a7c8aac3fc_48 := scaledBand 2 5
theorem rule_62a7c8aac3fc_48 (base paid : Nat) :
    check_62a7c8aac3fc_48 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_62a7c8aac3fc_48 101 201, check_62a7c8aac3fc_48 101 202, check_62a7c8aac3fc_48 101 505, check_62a7c8aac3fc_48 101 506, check_62a7c8aac3fc_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第四条　自治区内年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_758e72528b0c_4 := floorMet 18
theorem rule_758e72528b0c_4 (actual : Nat) : check_758e72528b0c_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_758e72528b0c_4 17, check_758e72528b0c_4 18, check_758e72528b0c_4 19) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第二十三条　选民登记按照选区进行。
凡有选举权和被选举权的公民，均应当进行选民登记，经登记确认的选民资格长期有效。每次选举前对上次选民登记以后年满十八周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记。对选民经登记后迁出原选区的，列入新迁入选区的选民名单；对死亡的和依照法律被剥夺政治权利的人，从选民名单上除名。
精神病患者不能行使选举权利的，经选举委员会确认，不列入选民名单。间歇性精神病患者，应予选民登记，病发时不参加选举。
年满周岁 · 「年满十八周岁」
-/
def check_758e72528b0c_23 := floorMet 18
theorem rule_758e72528b0c_23 (actual : Nat) : check_758e72528b0c_23 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_758e72528b0c_23 17, check_758e72528b0c_23 18, check_758e72528b0c_23 19) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第二十九条　从选民登记截止到选举日期间，选民如果有迁入、迁出、死亡等变动，应予补登或者除名，因特殊情况，推迟选举日期，在推迟选举期间如果有公民年满十八周岁的，应当依法予以选民登记。
年满周岁 · 「年满十八周岁」
-/
def check_758e72528b0c_29 := floorMet 18
theorem rule_758e72528b0c_29 (actual : Nat) : check_758e72528b0c_29 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_758e72528b0c_29 17, check_758e72528b0c_29 18, check_758e72528b0c_29 19) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第三十四条　由选民直接选举人民代表大会代表的，代表候选人由各选区选民和政党、人民团体提名推荐。选举委员会汇总后，将代表候选人名单及代表候选人的基本情况，在选举日的十五日之前公布，并交各该选区的选民小组讨论、协商，根据较多选民的意见确定正式代表候选人名单。对正式代表候选人不能形成一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。预选的具体办法由本级选举委员会制定并实施。
正式代表候选人名单及代表候选人的基本情况应当在选举日的七日之前公布。
县级以上的各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两日。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论，根据较多数代表的意见确定正式代表候选人名单。
数量下限 · 「不得少于两日」
-/
def check_758e72528b0c_34 := floorMet 2
theorem rule_758e72528b0c_34 (actual : Nat) : check_758e72528b0c_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_758e72528b0c_34 1, check_758e72528b0c_34 2, check_758e72528b0c_34 3) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第四十六条　选民是文盲、残疾或者其它原因不能写选票的，可以委托他人代写，代写人应当按照选民本人意愿填写。
选民不能参加投票的，经选举委员会同意，可以书面或者口头委托其他选民代为投票。每一选民接受的委托不得超过三人,并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_758e72528b0c_46 := ceilingMet 3
theorem rule_758e72528b0c_46 (actual : Nat) : check_758e72528b0c_46 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_758e72528b0c_46 2, check_758e72528b0c_46 3, check_758e72528b0c_46 4) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第六十四条　补选市辖区、县、乡、民族乡、镇人民代表大会的代表，一个选区经补选代表后，该选区代表名额不得超过三名。
数量上限 · 「不得超过三名」
-/
def check_758e72528b0c_64 := ceilingMet 3
theorem rule_758e72528b0c_64 (actual : Nat) : check_758e72528b0c_64 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_758e72528b0c_64 2, check_758e72528b0c_64 3, check_758e72528b0c_64 4) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文
第十六条　人大常委会组成人员对专项工作报告的审议意见由人大有关专门委员会、常委会有关工作机构或者办事机构整理，由常委会办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。必要时，可以召开审议意见交办会。
人民政府、监察委员会、人民法院或者人民检察院应当自收到审议意见之日起三个月内，至迟不超过六个月，将审议意见研究处理情况由其办事机构送交本级人大有关专门委员会或者常委会有关工作机构征求意见后，书面报告常委会。审议意见研究处理情况报告应当主要说明研究处理的过程、内容、问题落实情况以及其他需要说明的问题。
常委会认为必要时，可以对专项工作报告作出决议；人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内将执行决议的情况向本级人大常委会报告。
数量上限 · 「不超过六个月」
-/
def check_f88e84215aea_16 := ceilingMet 6
theorem rule_f88e84215aea_16 (actual : Nat) : check_f88e84215aea_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f88e84215aea_16 5, check_f88e84215aea_16 6, check_f88e84215aea_16 7) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文
第四十一条　专题询问中提出的意见，人大有关专门委员会或者常委会有关工作机构应当及时整理，经主任会议决定后，由常委会办事机构交由有关国家机关研究处理。有关国家机关应当自收到审议意见之日起三个月内，至迟不超过六个月，将研究处理情况由其办事机构送交本级人大有关专门委员会或者常委会有关工作机构征求意见后，书面报告人大常委会。必要时，主任会议可以决定将研究处理情况报告提请常委会审议。
数量上限 · 「不超过六个月」
-/
def check_f88e84215aea_41 := ceilingMet 6
theorem rule_f88e84215aea_41 (actual : Nat) : check_f88e84215aea_41 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f88e84215aea_41 5, check_f88e84215aea_41 6, check_f88e84215aea_41 7) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第三十三条　因公共利益需要，确需征收农民集体所有土地的，县级以上人民政府应当在政府门户网站和拟征收土地所在的乡镇和村、村民小组范围内发布征收土地预公告，预公告内容包括征收范围、征收目的、开展土地现状调查安排等，预公告时间不少于十个工作日。
自征收土地预公告发布之日起，任何单位和个人不得在拟征地范围内抢栽抢种抢建；抢栽抢种抢建的，对抢栽抢种抢建部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_b0e19c782bc7_33 := floorMet 10
theorem rule_b0e19c782bc7_33 (actual : Nat) : check_b0e19c782bc7_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b0e19c782bc7_33 9, check_b0e19c782bc7_33 10, check_b0e19c782bc7_33 11) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第四十五条　农村村民因地质灾害避让搬迁、水利水电工程移民搬迁、土地整治、危房改造等确需使用本村以外的农民集体所有土地建造住宅的，经安置所在地的农村集体经济组织有表决权的全体成员或者全体成员代表三分之二以上同意，可以依法申请使用安置所在地村的宅基地，但应当退出原宅基地并办理注销登记。
比例下限 · 「三分之二以上」
-/
def check_b0e19c782bc7_45 := fractionMin 2 3
theorem rule_b0e19c782bc7_45 (total part : Nat) :
    check_b0e19c782bc7_45 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b0e19c782bc7_45 3 1, check_b0e19c782bc7_45 3 2, check_b0e19c782bc7_45 3 3, check_b0e19c782bc7_45 0 0, check_b0e19c782bc7_45 3 4) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文
第十一条　居民委员会成员由本居住地区的居民直接选举产生。选举时，必须有全体选民过半数同意，方可当选。
过半数 · 「过半数」
-/
def check_67c994c5df06_11 := moreThanHalf
theorem rule_67c994c5df06_11 (total yes : Nat) :
    check_67c994c5df06_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_67c994c5df06_11 6 3, check_67c994c5df06_11 6 4, check_67c994c5df06_11 5 3, check_67c994c5df06_11 5 6, check_67c994c5df06_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文
第十四条　年满18周岁的本居住地区居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、受教育程度、财产状况都有选举权和被选举权，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满18周岁」
-/
def check_67c994c5df06_14 := floorMet 18
theorem rule_67c994c5df06_14 (actual : Nat) : check_67c994c5df06_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_67c994c5df06_14 17, check_67c994c5df06_14 18, check_67c994c5df06_14 19) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第七十二条　违反本办法规定，未经许可，擅自经营劳务派遣业务的，由人力资源和社会保障行政部门责令停止违法行为，没收违法所得，并处违法所得1倍以上5倍以下的罚款；没有违法所得的，可以处5万元以下的罚款。
劳务派遣单位、用工单位违反本办法有关劳务派遣规定的，由人力资源和社会保障行政部门责令限期改正；逾期不改正的，以每人5000元以上1万元以下的标准处以罚款，对劳务派遣单位，吊销其劳务派遣业务经营许可证。用工单位给被派遣劳动者造成损害的，劳务派遣单位与用工单位承担连带赔偿责任。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_c2c340bb3ca0_72 := scaledBand 1 5
theorem rule_c2c340bb3ca0_72 (base paid : Nat) :
    check_c2c340bb3ca0_72 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c2c340bb3ca0_72 101 100, check_c2c340bb3ca0_72 101 101, check_c2c340bb3ca0_72 101 505, check_c2c340bb3ca0_72 101 506, check_c2c340bb3ca0_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文
第十六条　基层工会组织的非专职委员占用生产或者工作时间参加工会会议或者从事工会工作，每月不超过三个工作日，当年内可以累计使用。基层工会组织的劳动法律监督员、劳动保护监督检查员、劳动争议调解员、协商谈判代表，经工会组织与单位协商，可以不受三个工作日的限制。
上述人员依法履行职责期间，工资照发，其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_6b3e1c481ee2_16 := ceilingMet 3
theorem rule_6b3e1c481ee2_16 (actual : Nat) : check_6b3e1c481ee2_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6b3e1c481ee2_16 2, check_6b3e1c481ee2_16 3, check_6b3e1c481ee2_16 4) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第二条　自治区行政区域内未满十八周岁公民的保护，适用本办法。
未满周岁 · 「未满十八周岁」
-/
def check_4bf38e4a815f_2 := younger 18
theorem rule_4bf38e4a815f_2 (actual : Nat) : check_4bf38e4a815f_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_4bf38e4a815f_2 17, check_4bf38e4a815f_2 18, check_4bf38e4a815f_2 19) = (true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第十四条　未成年人的父母或者其他监护人不得实施下列行为：
（一）虐待、遗弃、非法送养未成年人，或者实施家庭暴力、侮辱、诽谤、歧视等严重损害未成年人身心健康的言行；
（二）放任、教唆、胁迫、利用或者包庇未成年人实施违法犯罪行为；
（三）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）诱使、胁迫未成年人信仰宗教或者组织未成年人参加宗教活动；
（五）放任、唆使未成年人吸烟（含电子烟）、饮酒、赌博、流浪乞讨或者欺凌他人；
（六）放任或者迫使应当接受义务教育的未成年人失学、辍学、旷课；
（七）放任未成年人沉迷网络、电子游戏，接触危害或者可能影响其身心健康的图书、报刊、电影、广播电视节目、音像制品、电子出版物和网络信息等；
（八）放任未成年人夜不归宿、离家出走或者进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（九）允许或者迫使未成年人从事国家规定以外的劳动；
（十）允许、迫使未成年人与他人以夫妻名义共同生活、生育或者为未成年人订立婚约；
（十一）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十二）使未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病以及其他不适宜的人员临时照护；
（十三）使未满十六周岁的未成年人脱离监护单独生活；
（十四）以恐吓、诱骗或者收买等方式迫使、引诱未成年人参与营利性商业活动、音视频拍摄；
（十五）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
未满周岁 · 「未满八周岁」
-/
def check_4bf38e4a815f_14 := younger 8
theorem rule_4bf38e4a815f_14 (actual : Nat) : check_4bf38e4a815f_14 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_4bf38e4a815f_14 7, check_4bf38e4a815f_14 8, check_4bf38e4a815f_14 9) = (true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第四十一条　任何组织和个人不得组织、操纵、胁迫、诱骗、利用未成年人卖艺、乞讨，不得教唆、胁迫、诱骗和包庇未成年人参加黑社会性质组织或者从事违法犯罪活动，不得对未成年人实施性侵害、性骚扰。
除国家特殊规定外，禁止宗教活动场所招收未完成义务教育、未满十六周岁的未成年人为宗教教职人员。
未满周岁 · 「未满十六周岁」
-/
def check_4bf38e4a815f_41 := younger 16
theorem rule_4bf38e4a815f_41 (actual : Nat) : check_4bf38e4a815f_41 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_4bf38e4a815f_41 15, check_4bf38e4a815f_41 16, check_4bf38e4a815f_41 17) = (true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文
第十五条　年满十八周岁的村民，不分民族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：
（一）户籍在本村并且在本村居住的村民；
（二）户籍在本村，不在本村居住，本人表示参加选举的村民；
（三）户籍不在本村，在本村居住一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民。
已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
年满周岁 · 「年满十八周岁」
-/
def check_d25459ebc595_15 := floorMet 18
theorem rule_d25459ebc595_15 (actual : Nat) : check_d25459ebc595_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d25459ebc595_15 17, check_d25459ebc595_15 18, check_d25459ebc595_15 19) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文
第十九条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，所作决定应当经到会人员的过半数通过。
比例下限 · 「十分之一以上」
-/
def check_d25459ebc595_19 := fractionMin 1 10
theorem rule_d25459ebc595_19 (total part : Nat) :
    check_d25459ebc595_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_d25459ebc595_19 10 0, check_d25459ebc595_19 10 1, check_d25459ebc595_19 10 2, check_d25459ebc595_19 0 0, check_d25459ebc595_19 10 11) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文
第二十一条　村民代表会议由村民委员会召集。村民代表按每一户推选一人。村民代表会议每年至少召开两次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议由村民委员会成员和村民代表组成。村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数通过。
过半数 · 「过半数」
-/
def check_d25459ebc595_21 := moreThanHalf
theorem rule_d25459ebc595_21 (total yes : Nat) :
    check_d25459ebc595_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d25459ebc595_21 6 3, check_d25459ebc595_21 6 4, check_d25459ebc595_21 5 3, check_d25459ebc595_21 5 6, check_d25459ebc595_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文
第二十条　临时使用林地由县级以上人民政府林业草原主管部门批准。
临时使用林地期限一般不超过两年，并不得在临时使用的林地上修建永久性建筑物。
临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过两年」
-/
def check_e48b5233847f_20 := ceilingMet 2
theorem rule_e48b5233847f_20 (actual : Nat) : check_e48b5233847f_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e48b5233847f_20 1, check_e48b5233847f_20 2, check_e48b5233847f_20 3) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十三条　水土保持监督检查人员依法履行职责时，不得少于2人，应当出示自治区人民政府颁发的行政执法证件。被检查单位或者个人应当配合水土保持监督检查工作，不得拒绝或者阻碍监督检查人员依法执行公务。
数量下限 · 「不得少于2人」
-/
def check_e236ca883642_43 := floorMet 2
theorem rule_e236ca883642_43 (actual : Nat) : check_e236ca883642_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e236ca883642_43 1, check_e236ca883642_43 2, check_e236ca883642_43 3) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第六十三条　违反本办法第十五条、第三十条第二款规定的，除承担相应的民事责任外，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的,由工商行政管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上十倍以下的罚款，没有违法所得的，处以50万元以下的罚款；情节严重的，责令停业整顿。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_eb986fca3ed3_63 := scaledBand 1 10
theorem rule_eb986fca3ed3_63 (base paid : Nat) :
    check_eb986fca3ed3_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_eb986fca3ed3_63 101 100, check_eb986fca3ed3_63 101 101, check_eb986fca3ed3_63 101 1010, check_eb986fca3ed3_63 101 1011, check_eb986fca3ed3_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第二十四条　禁渔区、禁渔期的设置，由市（地）人民政府渔业行政主管部门根据本地资源情况提出申请，报市（地）人民政府审批，并报自治区人民政府渔业行政主管部门备案；跨市（地）行政水域禁渔区、禁渔期的设置，由自治区人民政府渔业行政主管部门提出申请，报自治区人民政府审批。各地渔业行政主管部门可以根据本地渔业资源状况、繁殖特性，适当调整禁渔期，但每年不得少于4个月。
禁止违反禁渔区、禁渔期的规定从事捕捞活动。禁止渔业船舶违反禁渔区、禁渔期的规定航行、停泊。
对违反前款规定的渔业船舶，任何单位和个人不得为其提供供油、供水、供冰等服务，不得代冻、转载、运输、收购、加工、销售其非法捕捞的渔获物。
数量下限 · 「不得少于4个月」
-/
def check_aa2f8c3a4e9c_24 := floorMet 4
theorem rule_aa2f8c3a4e9c_24 (actual : Nat) : check_aa2f8c3a4e9c_24 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_aa2f8c3a4e9c_24 3, check_aa2f8c3a4e9c_24 4, check_aa2f8c3a4e9c_24 5) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第三十二条　使用全民所有的水域、滩涂从事养殖生产，无正当理由使水域、滩涂荒芜满一年的，由发放养殖使用证的机关责令限期开发利用；逾期未开发利用的，吊销养殖使用证，可以并处五万元以下的罚款。
未依法取得养殖使用证擅自在全民所有的水域、滩涂从事养殖生产的，责令限期改正，补办养殖使用证或者拆除养殖设施并恢复原状；逾期不改正的，依法强制拆除、代为恢复原状，所需费用由违法者承担。
罚款上限 · 「五万元以下的罚款」
-/
def check_aa2f8c3a4e9c_32 := ceilingMet 5000000
theorem rule_aa2f8c3a4e9c_32 (actual : Nat) : check_aa2f8c3a4e9c_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_aa2f8c3a4e9c_32 4999999, check_aa2f8c3a4e9c_32 5000000, check_aa2f8c3a4e9c_32 5000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第二十八条　矿山企业必须按照下列规定对职工进行安全教育、培训：
（一）新进矿的工人，必须进行三级安全生产教育；新进矿山的井下作业职工，接受安全教育、培训的时间不得少于72小时，考试合格后，必须在有安全工作经验的职工带领下工作满4个月，然后经再次考核合格，方可独立工作；
（二）新进露天矿作业的职工，接受安全教育、培训的时间不得少于40小时，经考试合格后，方可上岗作业；
（三）采用新的生产方法、添设新的技术设备或者调换工种都必须进行培训和安全教育，经考试合格后，方可上岗作业；
（四）所有生产作业人员，每半年接受不少于20小时的在职安全教育和培训。培训期间应发工资；对每个职工每次接受安全教育、培训情况和考核结果，必须记录存档。
安全教育和培训方式，由县级以上人民政府管理矿山企业主管部门规定。
数量下限 · 「不得少于72小时」
-/
def check_6dd67b2d6b66_28 := floorMet 72
theorem rule_6dd67b2d6b66_28 (actual : Nat) : check_6dd67b2d6b66_28 actual = true ↔ 72 - actual = 0 :=
  floor_gap 72 actual
example : (check_6dd67b2d6b66_28 71, check_6dd67b2d6b66_28 72, check_6dd67b2d6b66_28 73) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第五十二条　依照《矿山安全法》第四十条规定由劳动行政主管部门处以罚款的，分别按照下列规定执行：
（一）未对职工进行安全教育、培训，分配职工上岗作业的，处40000元以下的罚款；
（二）使用不符合国家安全标准或者行业安全标准的设备、器材、防护用品和安全检测仪器的，责令其立即停止使用，并处50000元以下的罚款；
（三）未按照规定提取或者使用安全技术措施专项费用的，处50000元以下的罚款；
（四）拒绝矿山安全监督人员现场检查或者在被检查时隐瞒事故隐患，不如实反映情况的，处20000元以下的罚款；
（五）未按照规定及时、如实报告矿山事故的，处30000元以下的罚款。
罚款上限 · 「40000元以下的罚款」
-/
def check_6dd67b2d6b66_52 := ceilingMet 4000000
theorem rule_6dd67b2d6b66_52 (actual : Nat) : check_6dd67b2d6b66_52 actual = true ↔ actual - 4000000 = 0 :=
  ceiling_excess 4000000 actual
example : (check_6dd67b2d6b66_52 3999999, check_6dd67b2d6b66_52 4000000, check_6dd67b2d6b66_52 4000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第五十四条　违反本办法第十七条、第十八条、第十九条、第二十条、第二十一条、第二十二条规定的，由劳动行政主管部门处20000元以下的罚款。
罚款上限 · 「20000元以下的罚款」
-/
def check_6dd67b2d6b66_54 := ceilingMet 2000000
theorem rule_6dd67b2d6b66_54 (actual : Nat) : check_6dd67b2d6b66_54 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_6dd67b2d6b66_54 1999999, check_6dd67b2d6b66_54 2000000, check_6dd67b2d6b66_54 2000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文
第二十一条　引种其他省、自治区、直辖市育成的农作物、林木、草品种，应当与自治区的生态区域相适应，并将引种的品种和区域报自治区人民政府农业农村、林业和草原主管部门备案。
引种的农作物、草品种，引种者应当在拟引种区域开展不少于一年的适应性、抗性试验，并向自治区人民政府农业农村、林业和草原主管部门提交品种试验报告。
引种本地区没有自然分布的林木品种，引种者应当按照国家引种标准通过试验，并向自治区人民政府林业和草原主管部门提交品种试验报告。
引种者应当对品种的合法性、真实性、安全性和适应性负责。
数量下限 · 「不少于一年」
-/
def check_ff32757226c4_21 := floorMet 1
theorem rule_ff32757226c4_21 (actual : Nat) : check_ff32757226c4_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ff32757226c4_21 0, check_ff32757226c4_21 1, check_ff32757226c4_21 2) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第四十条　县级以上人民政府统计机构进行监督检查时，监督检查人员不得少于二人，并出示执法证件；未出示执法证件的，被检查单位和个人有权拒绝接受检查。
统计监督检查人员调离岗位时，应当交回有关执法证件。
数量下限 · 「不得少于二人」
-/
def check_e43192586c54_40 := floorMet 2
theorem rule_e43192586c54_40 (actual : Nat) : check_e43192586c54_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e43192586c54_40 1, check_e43192586c54_40 2, check_e43192586c54_40 3) = (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第四十五条　作为统计调查对象的国家机关、企业事业单位或者其他组织迟报统计资料，或者未按照国家有关规定设置原始记录、统计台帐的，由县级以上人民政府统计机构责令改正，给予警告。
企业事业单位或者其他组织有前款所列行为之一的，可以并处1万元以下的罚款。
个体工商户迟报统计资料的，由县级以上人民政府统计机构责令改正，给予警告。
罚款上限 · 「1万元以下的罚款」
-/
def check_e43192586c54_45 := ceilingMet 1000000
theorem rule_e43192586c54_45 (actual : Nat) : check_e43192586c54_45 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e43192586c54_45 999999, check_e43192586c54_45 1000000, check_e43192586c54_45 1000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第五十条　违反本办法第三十二条第一款规定，在草原上挖取草皮的，由县级人民政府草原行政主管部门责令其停止违法行为，限期恢复植被，没收违法所得，并处违法所得二倍以上五倍以下的罚款；没有违法所得的，可以并处草原被破坏前三年平均产值的十倍以上二十倍以下的罚款；给草原所有者或使用者造成损失的，依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_8d22e6f31869_50 := scaledBand 2 5
theorem rule_8d22e6f31869_50 (base paid : Nat) :
    check_8d22e6f31869_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_8d22e6f31869_50 101 201, check_8d22e6f31869_50 101 202, check_8d22e6f31869_50 101 505, check_8d22e6f31869_50 101 506, check_8d22e6f31869_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第五十一条　违反本办法第三十六条规定，在草原上开展经营性旅游活动，破坏草原植被的，由县级以上人民政府草原行政主管部门依据职权责令停止违法行为，限期恢复植被，没收违法所得，可以并处违法所得一倍以上二倍以下的罚款；没有违法所得的，可以并处草原被破坏前三年平均产值六倍以上十二倍以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8d22e6f31869_51 := scaledBand 1 2
theorem rule_8d22e6f31869_51 (base paid : Nat) :
    check_8d22e6f31869_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8d22e6f31869_51 101 100, check_8d22e6f31869_51 101 101, check_8d22e6f31869_51 101 202, check_8d22e6f31869_51 101 203, check_8d22e6f31869_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第五十二条　违反本办法第三十七条规定的，由县级人民政府草原行政主管部门责令停止违法行为，限期恢复植被，可以并处草原被破坏前三年平均产值三倍以上九倍以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任。
倍数罚款 · 「三倍以上九倍以下的罚款」
-/
def check_8d22e6f31869_52 := scaledBand 3 9
theorem rule_8d22e6f31869_52 (base paid : Nat) :
    check_8d22e6f31869_52 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 6 * base :=
  scaled_offset 3 9 base paid (by decide)
example : (check_8d22e6f31869_52 101 302, check_8d22e6f31869_52 101 303, check_8d22e6f31869_52 101 909, check_8d22e6f31869_52 101 910, check_8d22e6f31869_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第五十三条　未经批准或者未按照规定的时间、区域和采挖方式在草原上进行采土、采砂、采石等活动的，由县级人民政府草原行政主管部门责令停止违法行为，限期恢复植被，没收非法财物和违法所得，可以并处违法所得一倍以上二倍以下的罚款；没有违法所得的，可以并处二万元以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8d22e6f31869_53 := scaledBand 1 2
theorem rule_8d22e6f31869_53 (base paid : Nat) :
    check_8d22e6f31869_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8d22e6f31869_53 101 100, check_8d22e6f31869_53 101 101, check_8d22e6f31869_53 101 202, check_8d22e6f31869_53 101 203, check_8d22e6f31869_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文
第二十八条　为野生动物或其产品非法交易提供窝藏地点的，处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_87584af74f84_28 := ceilingMet 1000000
theorem rule_87584af74f84_28 (actual : Nat) : check_87584af74f84_28 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_87584af74f84_28 999999, check_87584af74f84_28 1000000, check_87584af74f84_28 1000001) = (true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文
第十六条　职业培训机构、用人单位在对已满十六周岁准备就业的未成年人进行职业培训时，应当将预防犯罪教育纳入培训内容。
年满周岁 · 「已满十六周岁」
-/
def check_b7d1c1323c52_16 := floorMet 16
theorem rule_b7d1c1323c52_16 (actual : Nat) : check_b7d1c1323c52_16 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b7d1c1323c52_16 15, check_b7d1c1323c52_16 16, check_b7d1c1323c52_16 17) = (false, true, true) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十九条　音像制品、图书、报刊含有本条例第二十二条禁止内容的，由出版、文化和公安部门按照各自职权，责令停业整顿，没收违法经营的音像制品和违法所得；违法所得超过1万元的，并处以违法所得5倍以上7倍以下的罚款；没有违法所得或者违法所得不足1万元的，可以并处以1万以上3万元以下的罚款；情节严重的，由原发证机关吊销许可证。
倍数罚款 · 「5倍以上7倍以下的罚款」
-/
def check_b62d991f8e76_59 := scaledBand 5 7
theorem rule_b62d991f8e76_59 (base paid : Nat) :
    check_b62d991f8e76_59 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 2 * base :=
  scaled_offset 5 7 base paid (by decide)
example : (check_b62d991f8e76_59 101 504, check_b62d991f8e76_59 101 505, check_b62d991f8e76_59 101 707, check_b62d991f8e76_59 101 708, check_b62d991f8e76_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文
第三十三条　国有文物收藏单位之间因举办展览、科学研究等需要借用馆藏文物的，应当由借出单位报主管的文物行政部门备案。借用馆藏一级文物的，应当同时报国务院文物行政部门备案，并抄报自治区人民政府文物行政部门；借用馆藏二级、三级文物的，应当同时报自治区人民政府文物行政部门备案。收藏单位属于宗教活动场所的，宗教活动场所管理机构应当同时报同级人民政府宗教事务部门备案。
非国有文物收藏单位和其他单位举办展览需借用国有文物收藏单位馆藏文物的，借出单位应当报主管的文物行政部门批准；借用国有馆藏一级文物的，应当经国务院文物行政部门批准。
文物收藏单位之间借用文物的，应当依法签订借用协议。协议应当包括借用馆藏文物藏品的名称、等级、使用方式、保护责任等内容，协议约定的期限不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_51bd77633b37_33 := ceilingMet 3
theorem rule_51bd77633b37_33 (actual : Nat) : check_51bd77633b37_33 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_51bd77633b37_33 2, check_51bd77633b37_33 3, check_51bd77633b37_33 4) = (true, true, false) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第六十七条　各级人民政府价格主管部门制定或者调整旅游景区(点)的门票价格，应当综合旅游景区（点）的类型、等级、地域等因素，举行听证会，并提前六个月向社会公布。
提前量 · 「提前六个月」
-/
def check_88912db05c36_67 := leadDifference 6
theorem rule_88912db05c36_67 (actual : Nat) : check_88912db05c36_67 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_88912db05c36_67 5, check_88912db05c36_67 6, check_88912db05c36_67 7) = (-1, 0, 1) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第七十三条　县级以上人民政府旅游主管部门和有关部门依法实施监督检查时，其监督检查人员不得少于二人，并出示执法证件；少于二人或者未出示合法证件的，被检查单位和个人有权拒绝。
监督检查人员对在监督检查过程中知悉的被检查单位的商业机密和个人信息应当依法保密。
执法人员应当公正、文明执法，不得干扰旅游经营者的正常经营活动。
数量下限 · 「不得少于二人」
-/
def check_88912db05c36_73 := floorMet 2
theorem rule_88912db05c36_73 (actual : Nat) : check_88912db05c36_73 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_88912db05c36_73 1, check_88912db05c36_73 2, check_88912db05c36_73 3) = (false, true, true) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十九条　违反本条例第六十九条规定的，由县级以上人民政府价格主管部门责令限期改正；没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_88912db05c36_89 := ceilingMet 500000
theorem rule_88912db05c36_89 (actual : Nat) : check_88912db05c36_89 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_88912db05c36_89 499999, check_88912db05c36_89 500000, check_88912db05c36_89 500001) = (true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第十三条　无线电主管部门在作出无线电频率使用许可决定时，应当综合考虑频率使用的覆盖范围、业务内容、项目周期等因素，合理确定无线电频率使用许可的期限，最长不得超过十年。
无线电频率使用许可期限届满需要继续使用的，应当在期限届满三十个工作日前，向作出许可决定的无线电主管部门提出延续申请；期限届满前拟终止使用无线电频率的，应当及时向作出许可决定的无线电主管部门办理注销手续。
因技术研发、重大活动保障等原因，临时使用无线电频率的，使用许可期限不得超过十二个月；期限届满后，使用权自行终止。
数量上限 · 「最长不得超过十年」
-/
def check_0bb85db506d1_13 := ceilingMet 10
theorem rule_0bb85db506d1_13 (actual : Nat) : check_0bb85db506d1_13 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_0bb85db506d1_13 9, check_0bb85db506d1_13 10, check_0bb85db506d1_13 11) = (true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第五十三条　违反本条例规定，为违法开展的无线电发射活动提供场所、设备、服务等便利条件的，由自治区人民政府无线电主管部门责令改正；情节严重的，可以并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_0bb85db506d1_53 := ceilingMet 2000000
theorem rule_0bb85db506d1_53 (actual : Nat) : check_0bb85db506d1_53 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0bb85db506d1_53 1999999, check_0bb85db506d1_53 2000000, check_0bb85db506d1_53 2000001) = (true, true, false) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第十条　因故不能如期在已确定的选举日进行投票选举的，由村民选举委员会提出意见，经乡、民族乡、镇村民委员会选举工作指导小组同意，可以推迟投票选举，推迟选举的时间不得超过30日。
数量上限 · 「不得超过30日」
-/
def check_86caae73d734_10 := ceilingMet 30
theorem rule_86caae73d734_10 (actual : Nat) : check_86caae73d734_10 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_86caae73d734_10 29, check_86caae73d734_10 30, check_86caae73d734_10 31) = (true, true, false) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第十一条　年满18周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。但是，依法被剥夺政治权利的人除外。
选民的年龄计算以本村选举日为准。
年满周岁 · 「年满18周岁」
-/
def check_86caae73d734_11 := floorMet 18
theorem rule_86caae73d734_11 (actual : Nat) : check_86caae73d734_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_86caae73d734_11 17, check_86caae73d734_11 18, check_86caae73d734_11 19) = (false, true, true) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第二十六条　已登记的选民在选举日不能参加投票选举的，经村民选举委员会同意，可以委托其他人代为投票。每一选民接受的委托不得超过3人。
数量上限 · 「不得超过3人」
-/
def check_86caae73d734_26 := ceilingMet 3
theorem rule_86caae73d734_26 (actual : Nat) : check_86caae73d734_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_86caae73d734_26 2, check_86caae73d734_26 3, check_86caae73d734_26 4) = (true, true, false) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第四十三条　违反本条例第十二条第二款、第十五条、第三十三条规定，有下列行为之一的，由县级以上气象主管机构责令停止违法行为，可以并处5万元以下罚款；有违法所得的，没收违法所得:
（一）未经自治区气象主管机构审查同意开展气候资源监测的；
（二）非法向社会发布气候状况公报的；
（三）非法从事气候可行性论证活动的。
罚款上限 · 「5万元以下罚款」
-/
def check_94a51d5fa0e1_43 := ceilingMet 5000000
theorem rule_94a51d5fa0e1_43 (actual : Nat) : check_94a51d5fa0e1_43 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_94a51d5fa0e1_43 4999999, check_94a51d5fa0e1_43 5000000, check_94a51d5fa0e1_43 5000001) = (true, true, false) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第四十四条　违反本条例第二十九条第二款规定，在气候资源保护范围内建设破坏气候资源的建设项目的，由县级以上气象主管机构责令改正，可以并处3万元以下罚款。
罚款上限 · 「3万元以下罚款」
-/
def check_94a51d5fa0e1_44 := ceilingMet 3000000
theorem rule_94a51d5fa0e1_44 (actual : Nat) : check_94a51d5fa0e1_44 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_94a51d5fa0e1_44 2999999, check_94a51d5fa0e1_44 3000000, check_94a51d5fa0e1_44 3000001) = (true, true, false) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第四十五条　违反本条例第三十二条、第三十三条规定，规划或者项目建设单位有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处3万元以下罚款:
（一）应当进行气候可行性论证的规划或者建设项目，未进行气候可行性论证的；
（二）委托不具备气候可行性论证能力的机构进行气候可行性论证的。
罚款上限 · 「3万元以下罚款」
-/
def check_94a51d5fa0e1_45 := ceilingMet 3000000
theorem rule_94a51d5fa0e1_45 (actual : Nat) : check_94a51d5fa0e1_45 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_94a51d5fa0e1_45 2999999, check_94a51d5fa0e1_45 3000000, check_94a51d5fa0e1_45 3000001) = (true, true, false) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第四十六条　违反本条例第三十四条、第三十五条规定，有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处3万元以下罚款；造成损失的，依法承担赔偿责任:
（一）使用的气象资料，不是气象主管机构提供或者经自治区气象主管机构审查认可的气象资料；
（二）出具虚假气候可行性论证报告的。
罚款上限 · 「3万元以下罚款」
-/
def check_94a51d5fa0e1_46 := ceilingMet 3000000
theorem rule_94a51d5fa0e1_46 (actual : Nat) : check_94a51d5fa0e1_46 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_94a51d5fa0e1_46 2999999, check_94a51d5fa0e1_46 3000000, check_94a51d5fa0e1_46 3000001) = (true, true, false) := by decide

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文
第二十九条　违反本条例规定，未按照国家有关规定汇交所获得的气象探测资料的，由县级以上气象主管机构责令限期改正，拒不改正的，给予警告，可以并处三万元以下罚款，处罚结果纳入气象信息服务单位信用信息统计系统并向社会公示。
罚款上限 · 「三万元以下罚款」
-/
def check_dab0a617fa17_29 := ceilingMet 3000000
theorem rule_dab0a617fa17_29 (actual : Nat) : check_dab0a617fa17_29 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_dab0a617fa17_29 2999999, check_dab0a617fa17_29 3000000, check_dab0a617fa17_29 3000001) = (true, true, false) := by decide

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文
第三十条　违反本条例规定，广播、电视、报纸、电信等媒体向社会传播公众气象预报、灾害性天气警报，不使用气象主管机构所属的气象台站提供的适时气象信息的，由有关气象主管机构按照权限责令改正，给予警告，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_dab0a617fa17_30 := ceilingMet 5000000
theorem rule_dab0a617fa17_30 (actual : Nat) : check_dab0a617fa17_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_dab0a617fa17_30 4999999, check_dab0a617fa17_30 5000000, check_dab0a617fa17_30 5000001) = (true, true, false) := by decide

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文
第三十一条　违反本条例规定，不具备自治区气象主管机构规定的条件实施人工影响天气作业的，或者实施人工影响天气作业使用不符合国务院气象主管机构要求的技术标准的作业设备的，由有关气象主管机构按照权限责令改正，给予警告，可以并处十万元以下的罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「十万元以下的罚款」
-/
def check_dab0a617fa17_31 := ceilingMet 10000000
theorem rule_dab0a617fa17_31 (actual : Nat) : check_dab0a617fa17_31 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_dab0a617fa17_31 9999999, check_dab0a617fa17_31 10000000, check_dab0a617fa17_31 10000001) = (true, true, false) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第三十一条　在居住地连续居住六个月以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的流动人口，可以根据本人意愿，向居住地公安机关申领居住证；未申领居住证的，按居住登记制度管理。
未满16周岁的未成年人和行动不便的老年人、残疾人等可以由其监护人、近亲属代为申领居住证。
未满周岁 · 「未满16周岁」
-/
def check_485bb695aa8b_31 := younger 16
theorem rule_485bb695aa8b_31 (actual : Nat) : check_485bb695aa8b_31 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_485bb695aa8b_31 15, check_485bb695aa8b_31 16, check_485bb695aa8b_31 17) = (true, false, false) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文
第二十条　基础测绘成果实行定期更新制度。
基础测绘成果的更新周期不超过五年。其中，城市建成区、县（区、市）人民政府所在地的镇以及周边区域更新周期不超过三年；自然灾害多发地区、经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新。
县级以上人民政府测绘地理信息主管部门应当及时收集有关行政区域界线、地名地址、交通、水系、电力、通信、植被、居民点、卫生、教育等相关现势资料和信息；有关部门和单位应当予以支持和配合。
数量上限 · 「不超过五年」
-/
def check_b60c080c7ac0_20 := ceilingMet 5
theorem rule_b60c080c7ac0_20 (actual : Nat) : check_b60c080c7ac0_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_b60c080c7ac0_20 4, check_b60c080c7ac0_20 5, check_b60c080c7ac0_20 6) = (true, true, false) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文
第六十四条　消防救援机构、公安派出所实施消防监督检查时，执法人员不得少于二人，应当出示执法证件，自觉接受社会监督。
数量下限 · 「不得少于二人」
-/
def check_a62c00e7ea04_64 := floorMet 2
theorem rule_a62c00e7ea04_64 (actual : Nat) : check_a62c00e7ea04_64 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a62c00e7ea04_64 1, check_a62c00e7ea04_64 2, check_a62c00e7ea04_64 3) = (false, true, true) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第二十七条　价格认定提出机关对价格认定结论或者复核决定有异议的，可以在收到价格认定结论或者复核决定之日起六十日内，向作出该价格认定结论或者复核决定的价格主管部门的价格认定机构的上一级价格主管部门的价格认定机构逐级提出复核。逐级提出复核次数不得超过两次。
涉案财物价格认定事项当事人对价格认定结论或者复核决定有异议的，可以在六十日内向价格认定提出机关提出复核申请，并提供相关理由和依据。
数量上限 · 「不得超过两次」
-/
def check_d7f4c34d8333_27 := ceilingMet 2
theorem rule_d7f4c34d8333_27 (actual : Nat) : check_d7f4c34d8333_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d7f4c34d8333_27 1, check_d7f4c34d8333_27 2, check_d7f4c34d8333_27 3) = (true, true, false) := by decide

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文
第十五条　建设项目确需临时占用湿地的，应当依据土地管理、水资源管理、河道管理、水库管理、草原管理、森林管理等有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_78fb7a790ec8_15 := ceilingMet 2
theorem rule_78fb7a790ec8_15 (actual : Nat) : check_78fb7a790ec8_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_78fb7a790ec8_15 1, check_78fb7a790ec8_15 2, check_78fb7a790ec8_15 3) = (true, true, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第十七条　勘查许可证的有效期最长为3年，国家有特殊规定的除外。根据需要，勘查许可证可以依法申请延长、变更或者保留探矿权。
探矿权人逾期不办理延续登记手续的，勘查许可证自行废止。因正当原因撤销或者完成勘查项目以及探矿权保留期满，勘查许可证应当予以注销。
数量上限 · 「最长为3年」
-/
def check_94352a7cabee_17 := ceilingMet 3
theorem rule_94352a7cabee_17 (actual : Nat) : check_94352a7cabee_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_94352a7cabee_17 2, check_94352a7cabee_17 3, check_94352a7cabee_17 4) = (true, true, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第五十八条　违反本条例规定，未取得勘查许可证擅自进行勘查工作、超越批准的勘查区块范围进行勘查工作的，责令停止违法行为，予以警告，情节严重的，可处10万元以下的罚款。
罚款上限 · 「10万元以下的罚款」
-/
def check_94352a7cabee_58 := ceilingMet 10000000
theorem rule_94352a7cabee_58 (actual : Nat) : check_94352a7cabee_58 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_94352a7cabee_58 9999999, check_94352a7cabee_58 10000000, check_94352a7cabee_58 10000001) = (true, true, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第六十条　违反本条例规定，擅自转让探矿权、采矿权和擅自出租采矿权的，责令改正，没收违法所得，并处以10万元以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
违反本条例规定，擅自抵押采矿权的，责令改正，没收违法所得，并处以5000元以下的罚款；情节严重的，吊销采矿许可证。
罚款上限 · 「10万元以下罚款」
-/
def check_94352a7cabee_60 := ceilingMet 10000000
theorem rule_94352a7cabee_60 (actual : Nat) : check_94352a7cabee_60 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_94352a7cabee_60 9999999, check_94352a7cabee_60 10000000, check_94352a7cabee_60 10000001) = (true, true, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第六十一条　不依照本条例规定提交年度报告和有关资料、拒绝接受检查或者弄虚作假的，责令停止违法行为，予以警告，拒不停止违法行为的，可处5万元以下罚款；情节严重的，吊销采矿许可证。
罚款上限 · 「5万元以下罚款」
-/
def check_94352a7cabee_61 := ceilingMet 5000000
theorem rule_94352a7cabee_61 (actual : Nat) : check_94352a7cabee_61 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_94352a7cabee_61 4999999, check_94352a7cabee_61 5000000, check_94352a7cabee_61 5000001) = (true, true, false) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文
第二十九条　法规草案修改稿经各代表团审议，由自治区人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿。法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_53969ad9ee78_29 := moreThanHalf
theorem rule_53969ad9ee78_29 (total yes : Nat) :
    check_53969ad9ee78_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53969ad9ee78_29 6 3, check_53969ad9ee78_29 6 4, check_53969ad9ee78_29 5 3, check_53969ad9ee78_29 5 6, check_53969ad9ee78_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文
第三十九条　专门委员会审议法规案，应当召开全体会议，以全体组成人员过半数通过。
专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
过半数 · 「过半数」
-/
def check_53969ad9ee78_39 := moreThanHalf
theorem rule_53969ad9ee78_39 (total yes : Nat) :
    check_53969ad9ee78_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53969ad9ee78_39 6 3, check_53969ad9ee78_39 6 4, check_53969ad9ee78_39 5 3, check_53969ad9ee78_39 5 6, check_53969ad9ee78_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文
第四十八条　法规草案修改稿经常务委员会会议审议，由自治区人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿。法规草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_53969ad9ee78_48 := moreThanHalf
theorem rule_53969ad9ee78_48 (total yes : Nat) :
    check_53969ad9ee78_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53969ad9ee78_48 6 3, check_53969ad9ee78_48 6 4, check_53969ad9ee78_48 5 3, check_53969ad9ee78_48 5 6, check_53969ad9ee78_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文
第六十二条　列入常务委员会会议议程的地方性法规、自治条例、单行条例解释草案，由自治区人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出解释草案表决稿，经常务委员会组成人员过半数同意即获通过。
过半数 · 「过半数」
-/
def check_53969ad9ee78_62 := moreThanHalf
theorem rule_53969ad9ee78_62 (total yes : Nat) :
    check_53969ad9ee78_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53969ad9ee78_62 6 3, check_53969ad9ee78_62 6 4, check_53969ad9ee78_62 5 3, check_53969ad9ee78_62 5 6, check_53969ad9ee78_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文
第二十五条　违反本条例第十一条，法律、行政法规没有处罚规定的，由网信部门给予警告，情节严重的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_40f5add89353_25 := ceilingMet 500000
theorem rule_40f5add89353_25 (actual : Nat) : check_40f5add89353_25 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_40f5add89353_25 499999, check_40f5add89353_25 500000, check_40f5add89353_25 500001) = (true, true, false) := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文
第二十七条　违反本条例第十九条规定的，由公安机关给予警告；情节严重，造成恶劣影响的，处五千元以下罚款，并关闭通讯群组、论坛社区版块。
罚款上限 · 「五千元以下罚款」
-/
def check_40f5add89353_27 := ceilingMet 500000
theorem rule_40f5add89353_27 (actual : Nat) : check_40f5add89353_27 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_40f5add89353_27 499999, check_40f5add89353_27 500000, check_40f5add89353_27 500001) = (true, true, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第十一条　职工代表由职工民主选举产生，任期与职工代表大会届期一致，可以连选连任。
职工代表的选举，应有本选举单位三分之二以上职工参加方可有效，被选举人应获得全体职工过半数赞成票方可当选。
过半数 · 「过半数」
-/
def check_573444d651a1_11 := moreThanHalf
theorem rule_573444d651a1_11 (total yes : Nat) :
    check_573444d651a1_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_573444d651a1_11 6 3, check_573444d651a1_11 6 4, check_573444d651a1_11 5 3, check_573444d651a1_11 5 6, check_573444d651a1_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第十二条　职工代表中，一线职工的比例应当不低于职工代表总人数的百分之六十，中层以上管理人员不超过职工代表总人数的百分之三十，其他人员不超过百分之十。少数民族职工代表应当不低于其在本单位职工中所占的比例，女职工代表应当占本单位女职工总人数的百分之二十以上。
比例上限 · 「不超过百分之十」
-/
def check_573444d651a1_12 := fractionMax 10 100
theorem rule_573444d651a1_12 (total part : Nat) :
    check_573444d651a1_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_573444d651a1_12 100 9, check_573444d651a1_12 100 10, check_573444d651a1_12 100 11, check_573444d651a1_12 0 0, check_573444d651a1_12 100 101) =
    (true, true, false, false, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第十三条　职工代表对职工负责，职工有权监督和建议罢免本单位的职工代表。
罢免职工代表，应当由原选举单位五分之一以上的职工提出，经原选举单位全体职工过半数赞成票通过。
过半数 · 「过半数」
-/
def check_573444d651a1_13 := moreThanHalf
theorem rule_573444d651a1_13 (total yes : Nat) :
    check_573444d651a1_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_573444d651a1_13 6 3, check_573444d651a1_13 6 4, check_573444d651a1_13 5 3, check_573444d651a1_13 5 6, check_573444d651a1_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第二十八条　职工代表大会每届任期三年或者五年，每年至少召开一次会议。
职工代表大会应当有三分之二以上职工代表出席，方可召开。
职工代表大会由主席团主持会议。主席团成员中，一线职工、科技人员和中层以下管理人员应当超过半数。
职工代表大会在闭会期间遇有重大事项，经企事业单位法定代表人、工会委员会或三分之一以上职工代表提议，应当召开职工代表大会临时会议。
比例下限 · 「三分之二以上」
-/
def check_573444d651a1_28 := fractionMin 2 3
theorem rule_573444d651a1_28 (total part : Nat) :
    check_573444d651a1_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_573444d651a1_28 3 1, check_573444d651a1_28 3 2, check_573444d651a1_28 3 3, check_573444d651a1_28 0 0, check_573444d651a1_28 3 4) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第三十一条　职工代表大会审议决定重大事项和进行选举表决时，应当采取无记名投票方式，并以获得全体职工代表过半数赞成票为通过。
过半数 · 「过半数」
-/
def check_573444d651a1_31 := moreThanHalf
theorem rule_573444d651a1_31 (total yes : Nat) :
    check_573444d651a1_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_573444d651a1_31 6 3, check_573444d651a1_31 6 4, check_573444d651a1_31 5 3, check_573444d651a1_31 5 6, check_573444d651a1_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文
第四十七条　违反本条例第十八条第一款规定，未按照规定凭处方销售处方药的，由县级以上人民政府药品监督管理部门给予警告，责令限期改正；逾期不改正的，处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_bcd8c72adc58_47 := ceilingMet 100000
theorem rule_bcd8c72adc58_47 (actual : Nat) : check_bcd8c72adc58_47 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_bcd8c72adc58_47 99999, check_bcd8c72adc58_47 100000, check_bcd8c72adc58_47 100001) = (true, true, false) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文
第四十九条　违反本条例第二十六条规定，医疗机构未建立药品不良反应和药品损害事件监测管理制度的，由县级以上人民政府卫生健康主管部门责令限期改正，逾期不改正的，给予警告，并处三万元以下罚款；对负有责任的主管人员和其他直接责任人员，依法给予处分。
罚款上限 · 「三万元以下罚款」
-/
def check_bcd8c72adc58_49 := ceilingMet 3000000
theorem rule_bcd8c72adc58_49 (actual : Nat) : check_bcd8c72adc58_49 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_bcd8c72adc58_49 2999999, check_bcd8c72adc58_49 3000000, check_bcd8c72adc58_49 3000001) = (true, true, false) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文
第五十条　违反本条例第二十七条第一款规定，医疗机构将药品购销、使用情况作为医务人员或者部门、科室绩效考核依据的，由县级以上人民政府卫生健康主管部门责令限期改正，给予警告，并可根据情节轻重处三万元以下罚款；对负有责任的主管人员和其他直接责任人员，依法给予处分。
违反本条例第二十七条第二款规定，医疗机构以邮售、互联网交易等方式直接向公众销售处方药的，由县级以上人民政府药品监督管理部门给予警告，责令限期改正；并处销售药品货值金额二倍以下的罚款，但最高不超过三万元。
罚款上限 · 「三万元以下罚款」
-/
def check_bcd8c72adc58_50 := ceilingMet 3000000
theorem rule_bcd8c72adc58_50 (actual : Nat) : check_bcd8c72adc58_50 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_bcd8c72adc58_50 2999999, check_bcd8c72adc58_50 3000000, check_bcd8c72adc58_50 3000001) = (true, true, false) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第二十七条　行政执法监督人员开展现场行政执法监督时，不得少于两人，应当主动出示行政执法监督证件，并对监督行为进行文字或者音像记录。
数量下限 · 「不得少于两人」
-/
def check_d6e4d08b4c84_27 := floorMet 2
theorem rule_d6e4d08b4c84_27 (actual : Nat) : check_d6e4d08b4c84_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d6e4d08b4c84_27 1, check_d6e4d08b4c84_27 2, check_d6e4d08b4c84_27 3) = (false, true, true) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第十条　财政部门实施监督应当组成检查组，检查组成员不得少于2人。
数量下限 · 「不得少于2人」
-/
def check_0ca0e597db78_10 := floorMet 2
theorem rule_0ca0e597db78_10 (actual : Nat) : check_0ca0e597db78_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0ca0e597db78_10 1, check_0ca0e597db78_10 2, check_0ca0e597db78_10 3) = (false, true, true) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第三十六条　对道路进行维修、养护等作业的，应当遵守下列规定：
（一）在批准的路段和时间内施工作业，白天在距离作业区来车方向不少于五十米、夜间在不少于一百米的地点设置反光的危险警告标志或者施工标志，采取防护措施；
（二）因施工作业需中断、占用道路的，施工作业单位于中断、占用道路五日前向社会公告；
（三）作业人员穿戴反光服饰。
施工作业单位应当于施工作业完毕后立即清除道路上的障碍物，消除安全隐患，经道路主管部门和公安机关交通管理部门验收合格、符合通行要求后，方可恢复通行。
对未中断交通的施工作业道路，公安机关交通管理部门应当加强安全监督检查。发生交通阻塞时，及时做好分流、疏导，维护道路交通秩序。
数量下限 · 「不少于五十米」
-/
def check_cd73cbb174f5_36 := floorMet 50
theorem rule_cd73cbb174f5_36 (actual : Nat) : check_cd73cbb174f5_36 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_cd73cbb174f5_36 49, check_cd73cbb174f5_36 50, check_cd73cbb174f5_36 51) = (false, true, true) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第三十八条　机动车、非机动车、行人应当各行其道。
没有划分机动车道、非机动车道、人行横道的道路，机动车在道路中间通行，非机动车、行人应当靠道路右侧通行；路面宽度七米以上的，从道路右侧有效路面边缘算起，行人应当在路面宽度不超过一米的范围内通行，自行车、电动自行车在路面宽度不超过一点五米的范围内通行，其他非机动车应当在路面宽度不超过两米的范围内通行。路面通行宽度不足时，机动车应当避让非机动车或者行人。
数量上限 · 「不超过一米」
-/
def check_cd73cbb174f5_38 := ceilingMet 1
theorem rule_cd73cbb174f5_38 (actual : Nat) : check_cd73cbb174f5_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cd73cbb174f5_38 0, check_cd73cbb174f5_38 1, check_cd73cbb174f5_38 2) = (true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第四十六条　自行车、电动自行车在城市道路上只准搭乘一名十二周岁以下的儿童。搭乘学龄前儿童应当使用安全座椅。
不满十二周岁的未成年人不得驾驶自行车上道行驶、不满十六周岁的未成年人不得驾驶电动自行车上道行驶。
十二周岁以上的未成年人驾驶自行车、十六周岁以上的未成年人驾驶电动自行车上道行驶，不得搭乘人员。
未满周岁 · 「不满十二周岁」
-/
def check_cd73cbb174f5_46 := younger 12
theorem rule_cd73cbb174f5_46 (actual : Nat) : check_cd73cbb174f5_46 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_cd73cbb174f5_46 11, check_cd73cbb174f5_46 12, check_cd73cbb174f5_46 13) = (true, false, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第五十三条　机动车与非机动车驾驶人、行人之间发生道路交通事故造成人身伤亡、财产损失的，由保险公司在机动车第三者责任强制保险责任的限额范围内予以赔偿；不足部分按照下列规定承担赔偿责任：
（一）非机动车、行人负事故全部责任的，机动车一方承担不超过百分之十；
（二）非机动车、行人负事故主要责任的，机动车一方承担百分之二十；
（三）非机动车、行人负事故同等责任的，机动车一方承担百分之六十；
（四）非机动车、行人负事故次要责任的，机动车一方承担百分之八十。
比例上限 · 「不超过百分之十」
-/
def check_cd73cbb174f5_53 := fractionMax 10 100
theorem rule_cd73cbb174f5_53 (total part : Nat) :
    check_cd73cbb174f5_53 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_cd73cbb174f5_53 100 9, check_cd73cbb174f5_53 100 10, check_cd73cbb174f5_53 100 11, check_cd73cbb174f5_53 0 0, check_cd73cbb174f5_53 100 101) =
    (true, true, false, false, false) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第二十一条　邮政企业寄递邮件，应当符合国务院邮政管理部门规定的寄递时限和服务规范，禁止积压。
乡（镇）人民政府所在地邮政营业网点每周营业时间应当不少于5天，投递邮件每周至少5次。
数量下限 · 「不少于5天」
-/
def check_0d2d1d5d9e34_21 := floorMet 5
theorem rule_0d2d1d5d9e34_21 (actual : Nat) : check_0d2d1d5d9e34_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_0d2d1d5d9e34_21 4, check_0d2d1d5d9e34_21 5, check_0d2d1d5d9e34_21 6) = (false, true, true) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第五十四条　邮政管理机构进行监督检查时，监督检查人员不得少于二人，并应当出示执法证件。
邮政管理机构依法行使监督检查职责时，可以要求邮政企业和快递企业报告有关经营情况。被检查的邮政企业和快递企业应当予以配合，如实提供情况和有关资料，不得拒绝、拖延、阻拦，不得隐匿、销毁、转移原始资料。
数量下限 · 「不得少于二人」
-/
def check_0d2d1d5d9e34_54 := floorMet 2
theorem rule_0d2d1d5d9e34_54 (actual : Nat) : check_0d2d1d5d9e34_54 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0d2d1d5d9e34_54 1, check_0d2d1d5d9e34_54 2, check_0d2d1d5d9e34_54 3) = (false, true, true) := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文
第五十八条　违反本条例第二十九条第(一)、(二)项规定的，由邮电通信主管部门或其授权的邮电部门责令停止非法活动，没收违法所得和非法财物，可并处以1500元以下的罚款。
违反本条例第二十九条第(三)、(四)、(五)、(六)、(七)项规定的，由邮电通信主管部门或其授权的邮电部门给予警告，并由责任单位或者个人，赔偿经济损失，没收非法财物和违法所得，可并处以非法所得二至三倍的罚款；构成犯罪的，由司法机关追究刑事责任。
罚款上限 · 「1500元以下的罚款」
-/
def check_c351da1cef2c_58 := ceilingMet 150000
theorem rule_c351da1cef2c_58 (actual : Nat) : check_c351da1cef2c_58 actual = true ↔ actual - 150000 = 0 :=
  ceiling_excess 150000 actual
example : (check_c351da1cef2c_58 149999, check_c351da1cef2c_58 150000, check_c351da1cef2c_58 150001) = (true, true, false) := by decide

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文
第二十四条　违反本条例规定，擅自向社会发布雷电灾害预报、警报、预警信号的，由县级以上气象主管机构责令改正，给予警告，可以并处5万元以下的罚款；构成违反治安管理行为的，依法给予处罚。
罚款上限 · 「5万元以下的罚款」
-/
def check_67c3ed3cee5e_24 := ceilingMet 5000000
theorem rule_67c3ed3cee5e_24 (actual : Nat) : check_67c3ed3cee5e_24 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_67c3ed3cee5e_24 4999999, check_67c3ed3cee5e_24 5000000, check_67c3ed3cee5e_24 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
