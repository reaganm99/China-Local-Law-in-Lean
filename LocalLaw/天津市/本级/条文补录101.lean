import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第十七条　法律、法规、规章规定应当对申请登记的相关内容进行公告的，不动产登记机构应当在登记事项记载于不动产登记簿前进行公告。公告应当在不动产登记机构门户网站以及不动产所在地等场所发布，公告期限不少于十五个工作日。公告期满无异议或者异议不成立的，不动产登记机构应当及时记载于不动产登记簿。
数量下限 · 「不少于十五个工作日」
-/
def check_33d26e8efb13_17 := floorMet 15
theorem rule_33d26e8efb13_17 (actual : Nat) : check_33d26e8efb13_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_33d26e8efb13_17 14, check_33d26e8efb13_17 15, check_33d26e8efb13_17 16) = (false, true, true) := by decide

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文
第十条　专业技术人员和管理人员脱产、半脱产接受继续教育的时间，每人每年累计不得少于十二天；具有高级专业技术职称和从事高新技术工作的专业技术人员脱产、半脱产接受继续教育的时间，每人每年累计不得少于十八天。接受继续教育的时间，可以集中使用，也可以分散使用。
专业技术人员和管理人员脱产、半脱产接受继续教育期间，工资福利待遇不变。单位与个人另有约定的除外。
鼓励企业、事业单位增加安排专业技术人员和管理人员接受继续教育的时间。倡导专业技术人员和管理人员在完成本单位安排的继续教育任务之外，利用业余时间参加继续教育。
数量下限 · 「不得少于十二天」
-/
def check_3045d1dfb912_10 := floorMet 12
theorem rule_3045d1dfb912_10 (actual : Nat) : check_3045d1dfb912_10 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_3045d1dfb912_10 11, check_3045d1dfb912_10 12, check_3045d1dfb912_10 13) = (false, true, true) := by decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文
第十六条　以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少二名中医医师推荐，经市中医药主管部门按照国家有关规定组织实践技能和效果考核合格后，即可取得中医（专长）医师资格。
中医（专长）医师应当按照注册的执业范围执业。市和区中医药主管部门应当加强对中医（专长）医师执业行为的监督检查。
数量下限 · 「至少二名」
-/
def check_fe8bfe3d2452_16 := floorMet 2
theorem rule_fe8bfe3d2452_16 (actual : Nat) : check_fe8bfe3d2452_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fe8bfe3d2452_16 1, check_fe8bfe3d2452_16 2, check_fe8bfe3d2452_16 3) = (false, true, true) := by decide

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文
第二十五条　义务栽植的树木、花草所有者或者管护者，不履行管护义务造成树木、花草损坏、损失的，由义务植树主管部门责令补植，并可处以损失价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_89eb8488d368_25 := scaledBand 3 5
theorem rule_89eb8488d368_25 (base paid : Nat) :
    check_89eb8488d368_25 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_89eb8488d368_25 101 302, check_89eb8488d368_25 101 303, check_89eb8488d368_25 101 505, check_89eb8488d368_25 101 506, check_89eb8488d368_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文
第五条　乡、民族乡、镇人民代表大会每届任期五年。每届第一次会议在本届人民代表大会代表选举完成后的两个月内召开，会期不少于两天。
数量下限 · 「不少于两天」
-/
def check_97138df545c7_5 := floorMet 2
theorem rule_97138df545c7_5 (actual : Nat) : check_97138df545c7_5 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_97138df545c7_5 1, check_97138df545c7_5 2, check_97138df545c7_5 3) = (false, true, true) := by decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文
第六条　乡、民族乡、镇人民代表大会会议一般每年举行两次，会期不少于一天。会议召开的日期由乡、民族乡、镇的人民代表大会主席团决定，并予以公布。遇有特殊情况，乡、民族乡、镇的人民代表大会主席团可以决定适当提前或者推迟召开会议。
乡、民族乡、镇的人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
数量下限 · 「不少于一天」
-/
def check_97138df545c7_6 := floorMet 1
theorem rule_97138df545c7_6 (actual : Nat) : check_97138df545c7_6 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_97138df545c7_6 0, check_97138df545c7_6 1, check_97138df545c7_6 2) = (false, true, true) := by decide

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文
第二十五条　获得《独生子女父母光荣证》的夫妻，继续享受独生子女父母奖励费至独生子女年满十四周岁止。城镇居民，有工作单位的，由夫妻双方就业单位各负担百分之五十，无工作单位的，由市和区人民政府按照一定的比例分担；农村居民，由其所在街道办事处或者乡、镇人民政府兑现。
年满周岁 · 「年满十四周岁」
-/
def check_a0fc0b3c2f55_25 := floorMet 14
theorem rule_a0fc0b3c2f55_25 (actual : Nat) : check_a0fc0b3c2f55_25 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_a0fc0b3c2f55_25 13, check_a0fc0b3c2f55_25 14, check_a0fc0b3c2f55_25 15) = (false, true, true) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文
第二十二条　承办单位应当自大会秘书处或者代表工作机构交办之日起三个月内答复代表；涉及面广、处理难度大，确实不能在三个月内答复的，应当向代表工作机构书面报告，说明情况，经代表工作机构同意，可以延长办理期限，但最长不超过六个月。延长办理期限的，代表工作机构应当及时告知提出建议、批评和意见的代表。
代表建议、批评和意见时效性强、需要及时办理的，承办单位应当及时办理并答复代表。
数量上限 · 「不超过六个月」
-/
def check_6d1388a5ca37_22 := ceilingMet 6
theorem rule_6d1388a5ca37_22 (actual : Nat) : check_6d1388a5ca37_22 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_6d1388a5ca37_22 5, check_6d1388a5ca37_22 6, check_6d1388a5ca37_22 7) = (true, true, false) := by decide

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文
第九条　代表联名提出议案，领衔代表应当向附议代表提供议案文本或者采取其他适当方式，使附议代表了解议案内容。附议代表应当在审阅议案文本并同意后，签名附议。有条件集体讨论的，附议代表应当参加领衔代表组织的集体讨论，取得一致意见后，签名附议。
代表团提出议案，应当经过代表团全体会议讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
过半数 · 「过半数」
-/
def check_8b7fb74b7800_9 := moreThanHalf
theorem rule_8b7fb74b7800_9 (total yes : Nat) :
    check_8b7fb74b7800_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8b7fb74b7800_9 6 3, check_8b7fb74b7800_9 6 4, check_8b7fb74b7800_9 5 3, check_8b7fb74b7800_9 5 6, check_8b7fb74b7800_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文
第十六条　法律、法规或者相关法律制度实施主管机关应当按照执法检查方案要求，对照法律、法规或者相关法律制度规定的职责，认真组织自查，并在规定期限内提交自查报告。自查时间一般不少于一个月。
自查报告应当包括宣传和实施法律、法规或者相关法律制度的情况，执法中存在的问题及原因分析、改进措施等内容。
数量下限 · 「不少于一个月」
-/
def check_9b878f7b56ad_16 := floorMet 1
theorem rule_9b878f7b56ad_16 (actual : Nat) : check_9b878f7b56ad_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9b878f7b56ad_16 0, check_9b878f7b56ad_16 1, check_9b878f7b56ad_16 2) = (false, true, true) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_afc2181346ad_8 := fractionMin 2 3
theorem rule_afc2181346ad_8 (total part : Nat) :
    check_afc2181346ad_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_afc2181346ad_8 3 1, check_afc2181346ad_8 3 2, check_afc2181346ad_8 3 3, check_afc2181346ad_8 0 0, check_afc2181346ad_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文
第四十七条　市人民代表大会换届选举市级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_afc2181346ad_47 := floorMet 2
theorem rule_afc2181346ad_47 (actual : Nat) : check_afc2181346ad_47 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_afc2181346ad_47 1, check_afc2181346ad_47 2, check_afc2181346ad_47 3) = (false, true, true) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文
第六十九条　大会全体会议表决议案和各项决议草案、决定草案，由全体代表的过半数通过。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_afc2181346ad_69 := moreThanHalf
theorem rule_afc2181346ad_69 (total yes : Nat) :
    check_afc2181346ad_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_afc2181346ad_69 6 3, check_afc2181346ad_69 6 4, check_afc2181346ad_69 5 3, check_afc2181346ad_69 5 6, check_afc2181346ad_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文
第九条　协商双方的协商代表人数一般应当对等，每方三人至七人，不得相互兼任。协商代表的任期一般不少于一年。
数量下限 · 「不少于一年」
-/
def check_47fa301e08d2_9 := floorMet 1
theorem rule_47fa301e08d2_9 (actual : Nat) : check_47fa301e08d2_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_47fa301e08d2_9 0, check_47fa301e08d2_9 1, check_47fa301e08d2_9 2) = (false, true, true) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第十四条　供电企业对基建工地、农田水利、市政建设等临时性用电，提供临时电源。临时用电人应当与供电企业签订临时供用电协议。
基建工地临时用电期限一般不超过一年，农田水利、市政建设等其他临时用电期限一般不超过六个月。因特殊情况确需延期用电的，临时用电人应当在协议履行期限届满十日前向供电企业办理延期手续。未办理延期手续的，供电企业在临时供用电协议期满后终止供电。
数量上限 · 「不超过一年」
-/
def check_1932c9dd51bc_14 := ceilingMet 1
theorem rule_1932c9dd51bc_14 (actual : Nat) : check_1932c9dd51bc_14 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_1932c9dd51bc_14 0, check_1932c9dd51bc_14 1, check_1932c9dd51bc_14 2) = (true, true, false) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第十六条　供电企业应当保证连续稳定地向用户供电，不得随意中止供电。
供电企业制定供电设施检修计划前应当与重要用户沟通，并尽可能与重要用户的设备检修同步进行。
因供电设施计划检修需要中止供电的，供电企业应当提前七日通知用户或者进行公告；因供电设施临时检修需要中止供电的，供电企业应当提前二十四小时通知重要用户和进行公告；因发电系统或者供电系统发生故障需要限电、停电的，供电企业应当按照市人民政府确定的事故序位进行限电或者停电；因不可抗力或者紧急避险需要立即停电的，供电企业可以中止供电，但事后应当报市电力行政主管部门备案，并向停电用户说明情况。
引起供电中止的原因消除后，供电企业应当及时恢复供电。
提前量 · 「提前七日」
-/
def check_1932c9dd51bc_16 := leadDifference 7
theorem rule_1932c9dd51bc_16 (actual : Nat) : check_1932c9dd51bc_16 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_1932c9dd51bc_16 6, check_1932c9dd51bc_16 7, check_1932c9dd51bc_16 8) = (-1, 0, 1) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第十九条　供电企业应当按照国家有关规定对用户的用电情况进行检查，用户应当配合检查，并提供方便。进行用电检查时，检查人员不得少于二人，并应当向用户出示用电检查证件。用电检查结束后，检查人员应当将用电检查结果书面告知用户。
检查人员违规操作给用户造成损失的，供电企业应当承担赔偿责任。
数量下限 · 「不得少于二人」
-/
def check_1932c9dd51bc_19 := floorMet 2
theorem rule_1932c9dd51bc_19 (actual : Nat) : check_1932c9dd51bc_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1932c9dd51bc_19 1, check_1932c9dd51bc_19 2, check_1932c9dd51bc_19 3) = (false, true, true) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第四十七条　单位和个人违反本条例第四十一条规定用电的，由电力管理部门责令停止违法行为，并处应交电费一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_1932c9dd51bc_47 := scaledBand 1 5
theorem rule_1932c9dd51bc_47 (base paid : Nat) :
    check_1932c9dd51bc_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1932c9dd51bc_47 101 100, check_1932c9dd51bc_47 101 101, check_1932c9dd51bc_47 101 505, check_1932c9dd51bc_47 101 506, check_1932c9dd51bc_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文
第二十一条　利用财政资金设立的研究开发机构、高等院校转移其持有的科技成果，应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定价格。通过协议定价的，应当在本单位公示科技成果名称、拟交易价格。公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_6fa23c517bf7_21 := floorMet 15
theorem rule_6fa23c517bf7_21 (actual : Nat) : check_6fa23c517bf7_21 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_6fa23c517bf7_21 14, check_6fa23c517bf7_21 15, check_6fa23c517bf7_21 16) = (false, true, true) := by decide

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文
第十九条　教育部门应当会同体育主管部门和学校、家庭等共同引导学生树立正确健康观，培养学生掌握一项以上适合其自身条件的运动技能，帮助学生通过体育锻炼增强体质、健全人格，促进学生的全面发展。
学校应当按照国家有关规定开齐开足体育课，确保体育课时不被占用。学校应当在体育课教学时，组织病残等特殊体质学生参加适合其特点的体育活动。
学校应当将在校内开展的学生课外体育活动纳入教学计划，与体育课教学内容相衔接，保障学生在校期间每天参加不少于一小时的体育锻炼。学校应当每学年至少举办一次全校性的体育运动会。
数量下限 · 「不少于一小时」
-/
def check_ccea61a72eec_19 := floorMet 1
theorem rule_ccea61a72eec_19 (actual : Nat) : check_ccea61a72eec_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ccea61a72eec_19 0, check_ccea61a72eec_19 1, check_ccea61a72eec_19 2) = (false, true, true) := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第二十条　违反本条例第十条规定的，由公交治安管理部门责令改正；拒不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_3e00f0a7cfa9_20 := ceilingMet 50000
theorem rule_3e00f0a7cfa9_20 (actual : Nat) : check_3e00f0a7cfa9_20 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_3e00f0a7cfa9_20 49999, check_3e00f0a7cfa9_20 50000, check_3e00f0a7cfa9_20 50001) = (true, true, false) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第十四条　公共电信基础设施的运营者在已建成的居民住宅小区建设电信线路或者设置小型天线、移动通信基站等公共电信基础设施，应当将下列事项事先以公示方式通知建筑物所有权人、使用人，并按照国家规定支付相关费用：
（一）符合市有关部门同意的公共电信基础设施建设计划；
（二）采用的设备及安全标准；
（三）符合建筑物安全要求的施工方案；
（四）施工时间、设备安装位置。
公共电信基础设施的运营者在居民住宅小区公示时间不得少于十天，并应当对居民提出的意见作出合理回复。
数量下限 · 「不得少于十天」
-/
def check_ee90328799ee_14 := floorMet 10
theorem rule_ee90328799ee_14 (actual : Nat) : check_ee90328799ee_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_ee90328799ee_14 9, check_ee90328799ee_14 10, check_ee90328799ee_14 11) = (false, true, true) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二十三条　任何单位和个人从事施工、生产、种植树木等活动，不得危及公共电信基础设施的安全。
从事施工活动可能危及公共电信基础设施安全或者影响通信畅通的，应当提前三个工作日书面告知市电信管理部门和相关公共电信基础设施的运营者，并采取必要的安全防护措施。
造成公共电信基础设施损坏的，有关单位或者个人应当承担公共电信基础设施修复费用。
提前量 · 「提前三个工作日」
-/
def check_ee90328799ee_23 := leadDifference 3
theorem rule_ee90328799ee_23 (actual : Nat) : check_ee90328799ee_23 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_ee90328799ee_23 2, check_ee90328799ee_23 3, check_ee90328799ee_23 4) = (-1, 0, 1) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文
第五十五条　违反本条例第二十九条规定，从事危及公路、公路桥梁、公路隧道、公路渡口安全活动的，由公路管理部门责令停止违法行为、恢复原状、限期修复，可处三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「三万元以下罚款」
-/
def check_14204e7dde11_55 := ceilingMet 3000000
theorem rule_14204e7dde11_55 (actual : Nat) : check_14204e7dde11_55 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_14204e7dde11_55 2999999, check_14204e7dde11_55 3000000, check_14204e7dde11_55 3000001) = (true, true, false) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文
第五十九条　本条例所称公路是指按照公路规划建设经公路管理部门验收认定，主要供机动车行驶的公共道路，包括公路的路基、路面、桥梁、涵洞、隧道。
公路用地是指公路两侧边沟（坡顶截水沟）和边沟（坡顶截水沟）以外不少于一米的区域，公路两侧无边沟（坡顶截水沟）的，为公路缘石外不少于五米的区域，有征地界线的，从其界线；已征收的公路建设用地；为修建、养护公路建于公路沿线的有关设施用地。
公路附属设施是指为保护、养护公路和保障公路畅通所设置的公路防护、排水、养护、管理、服务、交通安全、渡运、监控、通信、收费等设施、设备以及专用建筑物、构筑物等。
专用公路是指专供或者主要供厂矿、油田、农场、林区、旅游区、军事要地等内部联络的公路。
数量下限 · 「不少于一米」
-/
def check_14204e7dde11_59 := floorMet 1
theorem rule_14204e7dde11_59 (actual : Nat) : check_14204e7dde11_59 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_14204e7dde11_59 0, check_14204e7dde11_59 1, check_14204e7dde11_59 2) = (false, true, true) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第二十条　农业机械销售者应当执行进货检查验收制度，查验产品合格证明。对依法实行工业产品生产许可证管理、依法必须进行认证的农业机械，还应当验明相应的证明文件或者标志。
农业机械销售者应当按照有关规定，建立销售记录制度，如实记录农业机械产品名称、规格、生产批号、供货者名称及联系方式、销售日期、销售流向等内容。销售记录保存期限不得少于三年。
农业机械销售者应当向购买者说明农业机械操作方法和安全注意事项，并依法开具销售发票。
数量下限 · 「不得少于三年」
-/
def check_140d55b85f46_20 := floorMet 3
theorem rule_140d55b85f46_20 (actual : Nat) : check_140d55b85f46_20 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_140d55b85f46_20 2, check_140d55b85f46_20 3, check_140d55b85f46_20 4) = (false, true, true) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第五十一条　农业生产经营组织及负有安全管理职责的人员未履行安全管理职责的，由所在地的区农业机械化主管部门责令限期改正；逾期未改正的，给予警告，可以并处两千元以下罚款。
罚款上限 · 「两千元以下罚款」
-/
def check_140d55b85f46_51 := ceilingMet 200000
theorem rule_140d55b85f46_51 (actual : Nat) : check_140d55b85f46_51 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_140d55b85f46_51 199999, check_140d55b85f46_51 200000, check_140d55b85f46_51 200001) = (true, true, false) := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第二十四条　违反本条例第十条第三款、第四款规定，不依法签订集体资产经营合同或者使用合同的，或者利用职权压价发包和低价出租集体资产的，由乡、镇人民政府责令改正；拒不改正的，由农村集体资产管理工作行政主管部门对直接责任人员处以5000元以下罚款；造成集体资产损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5000元以下罚款」
-/
def check_3983896a840e_24 := ceilingMet 500000
theorem rule_3983896a840e_24 (actual : Nat) : check_3983896a840e_24 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_3983896a840e_24 499999, check_3983896a840e_24 500000, check_3983896a840e_24 500001) = (true, true, false) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文
第十五条　区和乡、民族乡、镇人民代表大会代表名额，按照下列规定确定：
（一）区的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；
（二）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名。
聚居的少数民族多的民族乡，经市人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_6c08b68ed8d9_15 := ceilingMet 450
theorem rule_6c08b68ed8d9_15 (actual : Nat) : check_6c08b68ed8d9_15 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_6c08b68ed8d9_15 449, check_6c08b68ed8d9_15 450, check_6c08b68ed8d9_15 451) = (true, true, false) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文
第四十七条　选民应当到投票场所投票。因患有疾病等原因不便到场投票的，可以在流动票箱投票。
选民在选举期间外出的，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_6c08b68ed8d9_47 := ceilingMet 3
theorem rule_6c08b68ed8d9_47 (actual : Nat) : check_6c08b68ed8d9_47 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6c08b68ed8d9_47 2, check_6c08b68ed8d9_47 3, check_6c08b68ed8d9_47 4) = (true, true, false) := by decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文
第十五条　发生医疗纠纷后，医疗机构应当按照下列规定处置：
(一)启动医疗纠纷处置预案，及时组织医院专家会诊，将会诊意见告知患者或者其家属，并按照规定报卫生行政部门，不得隐瞒、缓报、谎报；
(二)在医患双方当事人共同在场的情况下，按照规定封存和启封现场实物及病历或者病历复制件；
(三)告知患者或者其家属有关医疗纠纷处置的方法和程序，答复患者或者其家属的咨询和疑问；
(四)患者在医疗机构内死亡的，医疗机构应当立即通知患者家属，尸体应当在二小时内移送殡仪馆或者太平间；
(五)医患双方当事人不能确定死因或者对死因有异议的，按照规定进行尸检；
(六)索赔金额一万元以下的，由医疗机构与患者或者其家属在医疗机构设立的专门接待场所协商解决。患者家属来院人数在五人以上的，应当推举代表进行协商，代表人数不得超过五名；
(七)处置完毕后，按照规定向卫生行政部门提交医疗纠纷处置报告，如实反映医疗纠纷的发生经过及处置情况。
数量上限 · 「不得超过五名」
-/
def check_d66391822e46_15 := ceilingMet 5
theorem rule_d66391822e46_15 (actual : Nat) : check_d66391822e46_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d66391822e46_15 4, check_d66391822e46_15 5, check_d66391822e46_15 6) = (true, true, false) := by decide

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文
第二十八条　在历史文化名镇、名村、街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施以及按照保护规划进行风貌恢复建设的除外。
在历史文化名镇、名村、街区核心保护范围内，拆除不可移动文物、历史建筑等保护性建筑以外的建筑物、构筑物或者其他设施的，应当经规划资源部门会同同级文化和旅游部门批准。
审批本条第一款、第二款规定的建设活动，审批机关应当组织专家论证，并将审批事项依法予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不得少于二十日。利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于二十日」
-/
def check_cb0a147a2168_28 := floorMet 20
theorem rule_cb0a147a2168_28 (actual : Nat) : check_cb0a147a2168_28 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_cb0a147a2168_28 19, check_cb0a147a2168_28 20, check_cb0a147a2168_28 21) = (false, true, true) := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第三十九条　违反本条例第十六条第二款规定，擅自设置、移动或者涂抹、改动、损毁历史风貌建筑和历史风貌建筑区保护标志的，由房地产行政管理部门责令限期改正、恢复原状；并可处以二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_69180cb24895_39 := ceilingMet 20000
theorem rule_69180cb24895_39 (actual : Nat) : check_69180cb24895_39 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_69180cb24895_39 19999, check_69180cb24895_39 20000, check_69180cb24895_39 20001) = (true, true, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第三十一条　建设项目施工和地质勘查需要临时使用国有土地或者农民集体所有的土地的，由规划资源部门批准。
临时用地的使用人应当根据土地权属，依法签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费。
临时用地期限一般不超过二年；建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。
在临时用地上不得修建永久性建筑物。临时用地的使用人应当按照临时用地合同约定的用途使用土地。临时用地使用期满，临时用地的使用人应当自期满之日起一年内完成土地复垦，使其达到可供利用状态，其中占用耕地的应当恢复种植条件。
数量上限 · 「不超过二年」
-/
def check_a4b35057b5bb_31 := ceilingMet 2
theorem rule_a4b35057b5bb_31 (actual : Nat) : check_a4b35057b5bb_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a4b35057b5bb_31 1, check_a4b35057b5bb_31 2, check_a4b35057b5bb_31 3) = (true, true, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第三十八条　需要征收土地的，区人民政府应当发布土地征收预公告，并开展拟征收土地现状调查和社会稳定风险评估。土地征收预公告应当采用有利于社会公众知晓的方式，在拟征收土地所在的乡镇和村、村民小组范围内发布，预公告时间不少于十个工作日。土地征收预公告应当包括征收土地范围、征收目的、开展拟征收土地现状调查的安排等内容。
自土地征收预公告发布之日起，任何单位和个人不得在拟征收土地范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
土地现状调查应当查明土地的位置、权属、地类、面积，以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况。
区人民政府组织开展社会稳定风险评估，应当围绕土地征收的合法性、合理性以及征地补偿安置措施的可行性，对征收土地的社会稳定风险状况进行综合研判，确定风险点并明确风险等级，提出风险防范措施和处置预案。社会稳定风险评估应当有被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加，评估结果是申请土地征收的重要依据。
数量下限 · 「不少于十个工作日」
-/
def check_a4b35057b5bb_38 := floorMet 10
theorem rule_a4b35057b5bb_38 (actual : Nat) : check_a4b35057b5bb_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a4b35057b5bb_38 9, check_a4b35057b5bb_38 10, check_a4b35057b5bb_38 11) = (false, true, true) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十一条　占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件的，或者因开发土地造成土地荒漠化、盐渍化的，由规划资源部门、农业农村部门等按照职责责令限期改正或者治理，可以并处耕地开垦费五倍以上十倍以下的罚款；破坏优质耕地的，从重处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_a4b35057b5bb_71 := scaledBand 5 10
theorem rule_a4b35057b5bb_71 (base paid : Nat) :
    check_a4b35057b5bb_71 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_a4b35057b5bb_71 101 504, check_a4b35057b5bb_71 101 505, check_a4b35057b5bb_71 101 1010, check_a4b35057b5bb_71 101 1011, check_a4b35057b5bb_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十二条　非法占用永久基本农田发展林果业或者挖塘养鱼的，由规划资源部门责令限期改正；逾期不改正的，按占用面积处耕地开垦费二倍以上五倍以下的罚款；破坏种植条件的，按照本条例第七十一条的规定处罚。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_a4b35057b5bb_72 := scaledBand 2 5
theorem rule_a4b35057b5bb_72 (base paid : Nat) :
    check_a4b35057b5bb_72 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_a4b35057b5bb_72 101 201, check_a4b35057b5bb_72 101 202, check_a4b35057b5bb_72 101 505, check_a4b35057b5bb_72 101 506, check_a4b35057b5bb_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十三条　在临时使用的土地上修建永久性建筑物的，由规划资源部门责令限期拆除，按占用面积处土地复垦费五倍以上十倍以下的罚款；逾期不拆除的，由作出行政决定的机关依法申请人民法院强制执行。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_a4b35057b5bb_73 := scaledBand 5 10
theorem rule_a4b35057b5bb_73 (base paid : Nat) :
    check_a4b35057b5bb_73 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_a4b35057b5bb_73 101 504, check_a4b35057b5bb_73 101 505, check_a4b35057b5bb_73 101 1010, check_a4b35057b5bb_73 101 1011, check_a4b35057b5bb_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第二十条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团提出的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2f5eb3d9452c_20 := moreThanHalf
theorem rule_2f5eb3d9452c_20 (total yes : Nat) :
    check_2f5eb3d9452c_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2f5eb3d9452c_20 6 3, check_2f5eb3d9452c_20 6 4, check_2f5eb3d9452c_20 5 3, check_2f5eb3d9452c_20 5 6, check_2f5eb3d9452c_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第三十四条　列入常务委员会会议议程的地方性法规案，按照有关规定将地方性法规草案及说明通过天津市人大常委会网站向社会公示征求意见，公示时间一般不少于三十日。经主任会议同意，还可以将地方性法规草案通过《天津日报》等媒体向社会公示征求意见，公示时间一般不少于十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_2f5eb3d9452c_34 := floorMet 30
theorem rule_2f5eb3d9452c_34 (actual : Nat) : check_2f5eb3d9452c_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2f5eb3d9452c_34 29, check_2f5eb3d9452c_34 30, check_2f5eb3d9452c_34 31) = (false, true, true) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第三十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会会议审议意见和各方面提出的意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_2f5eb3d9452c_39 := moreThanHalf
theorem rule_2f5eb3d9452c_39 (total yes : Nat) :
    check_2f5eb3d9452c_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2f5eb3d9452c_39 6 3, check_2f5eb3d9452c_39 6 4, check_2f5eb3d9452c_39 5 3, check_2f5eb3d9452c_39 5 6, check_2f5eb3d9452c_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第四十七条　地方性法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告，予以公布。
过半数 · 「过半数」
-/
def check_2f5eb3d9452c_47 := moreThanHalf
theorem rule_2f5eb3d9452c_47 (total yes : Nat) :
    check_2f5eb3d9452c_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2f5eb3d9452c_47 6 3, check_2f5eb3d9452c_47 6 4, check_2f5eb3d9452c_47 5 3, check_2f5eb3d9452c_47 5 6, check_2f5eb3d9452c_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第二十四条　市地方金融监督管理部门根据监管工作需要，经其负责人批准，可以采取下列方式对地方金融组织的业务活动及其风险状况进行现场检查：
（一）进入地方金融组织进行检查；
（二）询问地方金融组织的有关人员，要求其对有关检查事项如实说明；
（三）检查地方金融组织相关计算机信息管理系统；
（四）查阅、复制与检查事项有关的文件、资料，对可能被转移、隐匿或者损毁的文件、资料、电子设备予以登记保存。
现场检查人员不得少于两人，并应当出示合法证件和检查通知书。地方金融组织应当配合市地方金融监督管理部门进行检查，不得拒绝、阻碍依法实施的监督检查。
数量下限 · 「不得少于两人」
-/
def check_c6df7d35eabf_24 := floorMet 2
theorem rule_c6df7d35eabf_24 (actual : Nat) : check_c6df7d35eabf_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c6df7d35eabf_24 1, check_c6df7d35eabf_24 2, check_c6df7d35eabf_24 3) = (false, true, true) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第六十一条　建设单位或者个人临时使用土地，应当向城乡规划主管部门申请，取得建设用地规划许可证。
临时用地的使用期限不得超过两年。确需延长使用期限的，应当按照原审批程序办理延期审批手续，延长使用期限不得超过一年。因城市建设需要终止临时用地时，建设单位或者个人应当无条件腾迁。
禁止在批准临时使用的土地上建设永久性的建筑物、构筑物和其他设施。
数量上限 · 「不得超过两年」
-/
def check_c2f1437f4504_61 := ceilingMet 2
theorem rule_c2f1437f4504_61 (actual : Nat) : check_c2f1437f4504_61 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c2f1437f4504_61 1, check_c2f1437f4504_61 2, check_c2f1437f4504_61 3) = (true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第六十二条　建设临时建筑物、构筑物、道路、桥梁、管线和其他工程设施的，建设单位或者个人应当持批准文件、图纸等有关材料，向城乡规划主管部门申请办理建设工程规划许可证。
临时建筑物、构筑物、道路、桥梁、管线和其他工程设施的使用期限不得超过两年，期满后由建设单位或者个人拆除。确需延长使用期限的，应当按照原审批程序办理延期审批手续，延长使用期限不得超过一年。
临时建筑物、构筑物不得改变使用性质。
临时建筑物、构筑物、道路、桥梁、管线和其他工程设施因城市建设需要拆除时，建设单位或者个人应当无条件拆除。
数量上限 · 「不得超过两年」
-/
def check_c2f1437f4504_62 := ceilingMet 2
theorem rule_c2f1437f4504_62 (actual : Nat) : check_c2f1437f4504_62 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c2f1437f4504_62 1, check_c2f1437f4504_62 2, check_c2f1437f4504_62 3) = (true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第六十三条　建设单位或者个人应当自核发选址意见书、规划条件、建设用地规划许可证之日起一年内，办理其他相关建设审批手续。逾期未办理或者未经原审批部门同意延期的，原批准文件失效。
建设单位或者个人应当自核发建设工程规划许可证、乡村建设规划许可证之日起一年内进行施工。逾期未施工或者未经原审批部门同意延期的，原批准文件失效。
建设单位或者个人申请延期的，应当在批准文件失效前十五日内向原审批部门提出。
城乡规划主管部门批准延期的次数不得超过两次。
数量上限 · 「不得超过两次」
-/
def check_c2f1437f4504_63 := ceilingMet 2
theorem rule_c2f1437f4504_63 (actual : Nat) : check_c2f1437f4504_63 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c2f1437f4504_63 1, check_c2f1437f4504_63 2, check_c2f1437f4504_63 3) = (true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第七十七条　违法建设的建设单位或者个人无法确定的，城乡规划主管部门应当在公共媒体和违法建设所在地发布公告，公告期不得少于十日。公告期满不接受处理的，由城乡规划主管部门报经同级人民政府批准后，强制拆除。
数量下限 · 「不得少于十日」
-/
def check_c2f1437f4504_77 := floorMet 10
theorem rule_c2f1437f4504_77 (actual : Nat) : check_c2f1437f4504_77 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c2f1437f4504_77 9, check_c2f1437f4504_77 10, check_c2f1437f4504_77 11) = (false, true, true) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第二十六条　临时占用城市道路的单位和个人，应当按照批准的位置、面积、期限和用途占用。确需移动位置、扩大面积、延长时间和改变占路用途的，应当办理变更手续。
临时占用城市道路的期限不得超过三个月。期满后需要继续占用的，应当按照规定办理延期审批手续，延期的占路费累进收取。
临时占用城市道路不得损坏道路设施，占用期满后，应当恢复城市道路的原状；造成道路设施损坏的，由城市道路管理部门根据损坏面积与程度，责令予以赔偿。
数量上限 · 「不得超过三个月」
-/
def check_8bb03f697d33_26 := ceilingMet 3
theorem rule_8bb03f697d33_26 (actual : Nat) : check_8bb03f697d33_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8bb03f697d33_26 2, check_8bb03f697d33_26 3, check_8bb03f697d33_26 4) = (true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第三十三条　道路挖掘后的沟槽回填工作，由挖掘道路的施工单位负责。施工单位应当按照城市道路管理部门规定的土质和方法分层夯实，并符合土基密实度和沟槽回填标高等技术标准。
路面结构修复工作，由城市道路管理部门负责。修复时限最长不得超过三个月，但冬季除外。
数量上限 · 「最长不得超过三个月」
-/
def check_8bb03f697d33_33 := ceilingMet 3
theorem rule_8bb03f697d33_33 (actual : Nat) : check_8bb03f697d33_33 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8bb03f697d33_33 2, check_8bb03f697d33_33 3, check_8bb03f697d33_33 4) = (true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十条　违反本条例规定，城镇污水处理设施维护运营单位未按照国家有关规定检测进出水水质的，或者未报送污水处理水质和水量、主要污染物削减量等信息和生产运营成本等信息的，由城镇排水主管部门责令改正，可以处五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_4973dc53ebc4_60 := ceilingMet 5000000
theorem rule_4973dc53ebc4_60 (actual : Nat) : check_4973dc53ebc4_60 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_4973dc53ebc4_60 4999999, check_4973dc53ebc4_60 5000000, check_4973dc53ebc4_60 5000001) = (true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十三条　违反本条例规定，排水单位或者个人不缴纳污水处理费的，由城镇排水主管部门责令限期缴纳，逾期拒不缴纳的，处应缴纳污水处理费数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_4973dc53ebc4_63 := scaledBand 1 3
theorem rule_4973dc53ebc4_63 (base paid : Nat) :
    check_4973dc53ebc4_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4973dc53ebc4_63 101 100, check_4973dc53ebc4_63 101 101, check_4973dc53ebc4_63 101 303, check_4973dc53ebc4_63 101 304, check_4973dc53ebc4_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文
第三十二条　破坏或者擅自改变基本农田保护区保护标志的，由市或者区、县土地行政主管部门责令恢复原状，并可处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_b05ff8383ac8_32 := ceilingMet 100000
theorem rule_b05ff8383ac8_32 (actual : Nat) : check_b05ff8383ac8_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_b05ff8383ac8_32 99999, check_b05ff8383ac8_32 100000, check_b05ff8383ac8_32 100001) = (true, true, false) := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第十六条　参加职工基本医疗保险的用人单位职工自缴费当月起、参加职工基本医疗保险的灵活就业人员自连续缴费满六个月起享受职工基本医疗保险待遇。中断缴费的，中止享受职工基本医疗保险待遇，中断期间的基本医疗保险费可以补缴。补缴和中断期间发生医疗费用报销的具体办法，由市医疗保障行政部门会同市有关部门制定。
参加职工基本医疗保险人员达到法定退休年龄时，累计缴费年限男不少于二十五年、女不少于二十年，且实际缴费年限不少于五年的，退休后不再缴纳职工基本医疗保险费，继续享受职工基本医疗保险待遇。不足上述年限的，可以按照规定一次性补足所差年限的基本医疗保险费后，享受职工基本医疗保险待遇。
职工跨统筹地区就业的，其基本医疗保险关系随本人转移，缴费年限累计计算。
数量下限 · 「不少于二十五年」
-/
def check_83ad3ddb4c04_16 := floorMet 25
theorem rule_83ad3ddb4c04_16 (actual : Nat) : check_83ad3ddb4c04_16 actual = true ↔ 25 - actual = 0 :=
  floor_gap 25 actual
example : (check_83ad3ddb4c04_16 24, check_83ad3ddb4c04_16 25, check_83ad3ddb4c04_16 26) = (false, true, true) := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第二十六条　基本医疗保险基金银行存款实行统一计息办法。对存入收入户和支出户的活期存款实行优惠利率，按照不低于三个月整存整取定期存款基准利率计息。对存入财政专户的存款，利率比照同期居民储蓄存款利率管理。
数量下限 · 「不低于三个月」
-/
def check_83ad3ddb4c04_26 := floorMet 3
theorem rule_83ad3ddb4c04_26 (actual : Nat) : check_83ad3ddb4c04_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_83ad3ddb4c04_26 2, check_83ad3ddb4c04_26 3, check_83ad3ddb4c04_26 4) = (false, true, true) := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第四十八条　定点医药机构骗取基本医疗保险基金支出，有下列情形之一的，由医疗保障行政部门责令退回骗取的医疗保险金，处骗取金额三倍以上五倍以下的罚款；由医疗保障经办机构按照协议追究责任，情节严重的，可以解除与其签订的服务协议；对有执业资格的直接负责的主管人员和其他直接责任人员，由授予其执业资格的有关主管部门依法吊销其执业资格：
（一）虚构医药服务或者伪造、变造就诊记录、票据的；
（二）办理冒名就医、虚假住院的；
（三）伪造、变造相关证明办理门诊特定疾病登记的；
（四）申报非定点医药机构或者暂停服务协议医药机构发生的费用的；
（五）冒用、敛存他人医疗保障有效凭证骗取基本医疗保险基金，或者冒用基本医疗保险服务医师、药师名义申报医疗费用的；
（六）违反法律、法规和国家有关规定骗取基本医疗保险基金支出的其他情形。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_83ad3ddb4c04_48 := scaledBand 3 5
theorem rule_83ad3ddb4c04_48 (base paid : Nat) :
    check_83ad3ddb4c04_48 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_83ad3ddb4c04_48 101 302, check_83ad3ddb4c04_48 101 303, check_83ad3ddb4c04_48 101 505, check_83ad3ddb4c04_48 101 506, check_83ad3ddb4c04_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第九条　因不可抗力等法定事由导致用人单位缴纳失业保险费有困难需要缓缴的，经市人力资源和社会保障行政部门核实后可以缓缴，缓缴期限不得超过六个月。缓缴期内免交滞纳金。
因不可抗力等法定事由导致用人单位缴纳失业保险费有困难需要减免的，经市人力资源和社会保障行政部门核实后可以减免，减免期限最长不超过十二个月。
用人单位经批准的缓缴、减免期间，不影响其职工享有失业保险待遇。
数量上限 · 「不得超过六个月」
-/
def check_e62550966361_9 := ceilingMet 6
theorem rule_e62550966361_9 (actual : Nat) : check_e62550966361_9 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e62550966361_9 5, check_e62550966361_9 6, check_e62550966361_9 7) = (true, true, false) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第十九条　失业人员领取失业保险金的期限，根据其失业前用人单位和本人累计缴纳失业保险费的时间计算：
(一)失业前累计缴费满一年不满三年的，领取失业保险金的期限最长为六个月；
(二)失业前累计缴费满三年不满五年的，领取失业保险金的期限最长为十二个月；
(三)失业前累计缴费满五年不满十年的，领取失业保险金的期限最长为十八个月；
(四)失业前累计缴费十年以上的，领取失业保险金的期限最长为二十四个月。
失业人员领取失业保险金期间重新就业后再次失业的，缴费时间重新计算，领取失业保险金的期限可以与前次失业应当领取而尚未领取失业保险金的期限合并计算，最长为二十四个月。
已参加失业保险的职工，在实行失业保险制度前参加工作的年限，及实行失业保险制度后至实行个人缴纳失业保险费制度前，其所在单位缴纳失业保险费的年限，经市人力资源和社会保障行政部门审核，视同缴纳失业保险费的年限。
数量上限 · 「最长为六个月」
-/
def check_e62550966361_19 := ceilingMet 6
theorem rule_e62550966361_19 (actual : Nat) : check_e62550966361_19 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e62550966361_19 5, check_e62550966361_19 6, check_e62550966361_19 7) = (true, true, false) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第二十四条　用人单位未按时足额缴纳失业保险费的，由社会保险经办机构责令限期缴纳，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由人力资源和社会保障行政部门处欠缴数额一倍以上三倍以下的罚款。
用人单位未按时足额代缴的，由社会保险经办机构责令限期缴纳，并自欠缴之日起，按日加收万分之五的滞纳金。用人单位不得要求职工承担滞纳金。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e62550966361_24 := scaledBand 1 3
theorem rule_e62550966361_24 (base paid : Nat) :
    check_e62550966361_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e62550966361_24 101 100, check_e62550966361_24 101 101, check_e62550966361_24 101 303, check_e62550966361_24 101 304, check_e62550966361_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第二十六条　以欺诈、伪造证明材料或者其他手段，骗取失业保险待遇或者使用失业保险基金支付的各项促进就业补贴的，由人力资源和社会保障行政部门责令退回骗取的失业保险金或者补贴，处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_e62550966361_26 := scaledBand 2 5
theorem rule_e62550966361_26 (base paid : Nat) :
    check_e62550966361_26 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e62550966361_26 101 201, check_e62550966361_26 101 202, check_e62550966361_26 101 505, check_e62550966361_26 101 506, check_e62550966361_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第十四条　宗教活动场所的筹备设立期，由批准机关根据申请建设规模确定，寺观教堂一般不超过五年，其他固定宗教活动处所一般不超过二年。
宗教活动场所筹备设立事项，应当在筹备设立期内完成。未在筹备设立期完成的，报经筹备设立批准机关同意可以适当延长，延长期最长不得超过二年。
数量上限 · 「不超过五年」
-/
def check_8b3b780d39d7_14 := ceilingMet 5
theorem rule_8b3b780d39d7_14 (actual : Nat) : check_8b3b780d39d7_14 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_8b3b780d39d7_14 4, check_8b3b780d39d7_14 5, check_8b3b780d39d7_14 6) = (true, true, false) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第二十六条　设立临时活动地点应当考虑宗教活动场所布局，不得妨碍周边单位、学校和居民的正常生产、学习、生活等。
临时活动地点有效期最长为三年，具备设立宗教活动场所条件后，可以依法办理宗教活动场所设立审批和登记手续；期满后仍不具备设立宗教活动场所条件且信教公民仍有举行经常性集体宗教活动需要的，应当重新申请。
数量上限 · 「最长为三年」
-/
def check_8b3b780d39d7_26 := ceilingMet 3
theorem rule_8b3b780d39d7_26 (actual : Nat) : check_8b3b780d39d7_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8b3b780d39d7_26 2, check_8b3b780d39d7_26 3, check_8b3b780d39d7_26 4) = (true, true, false) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第六十一条　违反本条例规定，未取得或者已丧失宗教教职人员资格，以宗教教职人员身份进行宗教活动或者骗取钱财等违法活动的，由宗教事务部门责令改正，有违法所得、非法财物的，没收违法所得和非法财物，并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_8b3b780d39d7_61 := ceilingMet 1000000
theorem rule_8b3b780d39d7_61 (actual : Nat) : check_8b3b780d39d7_61 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_8b3b780d39d7_61 999999, check_8b3b780d39d7_61 1000000, check_8b3b780d39d7_61 1000001) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文
第十条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，由当地乡、镇人民政府或者区、县教育行政部门批准。
年满周岁 · 「年满六周岁」
-/
def check_a5d0d9d206bc_10 := floorMet 6
theorem rule_a5d0d9d206bc_10 (actual : Nat) : check_a5d0d9d206bc_10 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_a5d0d9d206bc_10 5, check_a5d0d9d206bc_10 6, check_a5d0d9d206bc_10 7) = (false, true, true) := by decide

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文
第三十九条　学校应当科学安排学生在校期间的学习、生活，保证学生每天体育锻炼时间不少于一小时，保证学生有充足的休息时间。
学校应当建立学生健康档案，培养学生良好的卫生习惯，做好学生视力保护工作，注重学生心理健康。学校应当创造条件，设立心理咨询室，配备心理辅导人员，为学生提供心理咨询服务。
教育行政部门会同有关部门定期开展学生体质健康监测，根据监测结果指导学校采取相应措施，提高学生体质健康水平。
数量下限 · 「不少于一小时」
-/
def check_a5d0d9d206bc_39 := floorMet 1
theorem rule_a5d0d9d206bc_39 (actual : Nat) : check_a5d0d9d206bc_39 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a5d0d9d206bc_39 0, check_a5d0d9d206bc_39 1, check_a5d0d9d206bc_39 2) = (false, true, true) := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文
第三十一条　群众防空组织应当根据人民防空主管部门制定的训练大纲和训练计划组织训练；每年训练时间不少于二十小时。
集中脱产训练的费用，由人民防空主管部门给予适当补贴。
数量下限 · 「不少于二十小时」
-/
def check_c64f659481e4_31 := floorMet 20
theorem rule_c64f659481e4_31 (actual : Nat) : check_c64f659481e4_31 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c64f659481e4_31 19, check_c64f659481e4_31 20, check_c64f659481e4_31 21) = (false, true, true) := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文
第三十三条　违反本办法第十六条第（一）项、第（二）项规定，不修建或者修建少于规定面积的防空地下室的，由市或者区人民防空主管部门给予警告，责令限期修建，并可处以十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_c64f659481e4_33 := ceilingMet 10000000
theorem rule_c64f659481e4_33 (actual : Nat) : check_c64f659481e4_33 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c64f659481e4_33 9999999, check_c64f659481e4_33 10000000, check_c64f659481e4_33 10000001) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文
第三十五条　对违反本办法规定有下列行为的，由人民防空主管部门给予警告，并责令限期改正，对个人可并处一千元以下的罚款，对单位可并处三万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）不按照批准的人民防空工程防护等级标准和结构、布局建设的；
（二）修建防空地下室工程未与地面建筑同时竣工的；
（三）平时使用人民防空工程不办理备案手续的。
罚款上限 · 「一千元以下的罚款」
-/
def check_c64f659481e4_35 := ceilingMet 100000
theorem rule_c64f659481e4_35 (actual : Nat) : check_c64f659481e4_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_c64f659481e4_35 99999, check_c64f659481e4_35 100000, check_c64f659481e4_35 100001) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文
第二十五条　市和区人民代表大会代表，在本级或者下级人民代表大会常务委员会协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。
每个代表小组可以推选组长一人、副组长一至三人，负责召集和主持本组的代表活动。代表可以参加下级人民代表大会代表的代表小组活动。
代表小组应当围绕本级人民代表大会确定的年度重点工作，制定闭会期间的活动计划，每年活动不少于两次。代表因故不能参加活动的，应当请假。
数量下限 · 「不少于两次」
-/
def check_05ecc0f8c64e_25 := floorMet 2
theorem rule_05ecc0f8c64e_25 (actual : Nat) : check_05ecc0f8c64e_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_05ecc0f8c64e_25 1, check_05ecc0f8c64e_25 2, check_05ecc0f8c64e_25 3) = (false, true, true) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十三条　违反本办法第十条规定的，由监督检查部门责令停止违法行为，没收违法所得，可处以违法所得一倍以上三倍以下的罚款；无违法所得的，处以十万元以下的罚款；情节严重的，可以吊销营业执照；销售伪劣商品，构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c0eb69eaf61a_23 := scaledBand 1 3
theorem rule_c0eb69eaf61a_23 (base paid : Nat) :
    check_c0eb69eaf61a_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c0eb69eaf61a_23 101 100, check_c0eb69eaf61a_23 101 101, check_c0eb69eaf61a_23 101 303, check_c0eb69eaf61a_23 101 304, check_c0eb69eaf61a_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十五条　违反本办法第十二条规定的，由上级机关责令改正；情节严重的，由同级或者上级机关对直接责任人员给予行政处分。
被指定的经营者借此生产销售质次价高商品或者滥收费用的，监督检查部门应当没收违法所得。可处以违法所得一倍以上二倍以下的罚款；情节严重的，处以二倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c0eb69eaf61a_25 := scaledBand 1 2
theorem rule_c0eb69eaf61a_25 (base paid : Nat) :
    check_c0eb69eaf61a_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c0eb69eaf61a_25 101 100, check_c0eb69eaf61a_25 101 101, check_c0eb69eaf61a_25 101 202, check_c0eb69eaf61a_25 101 203, check_c0eb69eaf61a_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第三十二条　经营者被责令暂停销售和不得转移、隐匿、销毁与不正当竞争行为有关的财物后拒不执行的，监督检查部门可处以被销售、转移、隐匿、销毁财物价款的一倍以上二倍以下的罚款；情节严重的，处以二倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c0eb69eaf61a_32 := scaledBand 1 2
theorem rule_c0eb69eaf61a_32 (base paid : Nat) :
    check_c0eb69eaf61a_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c0eb69eaf61a_32 101 100, check_c0eb69eaf61a_32 101 101, check_c0eb69eaf61a_32 101 202, check_c0eb69eaf61a_32 101 203, check_c0eb69eaf61a_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文
第十五条　基层工会委员会每届任期三年或者五年。具体任期由会员大会或者会员代表大会在选举该工会委员会时决定，同时报告上一级工会，并书面通知所在单位。各级总工会委员会和产业工会委员会每届任期五年。
工会委员会任期届满应当及时换届。基层工会委员会有特殊情况的，经上一级工会批准，可以提前或者延期换届，延期时间一般不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_e3ecc4fc9aeb_15 := ceilingMet 6
theorem rule_e3ecc4fc9aeb_15 (actual : Nat) : check_e3ecc4fc9aeb_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e3ecc4fc9aeb_15 5, check_e3ecc4fc9aeb_15 6, check_e3ecc4fc9aeb_15 7) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文
第二十一条　企业、事业单位、社会组织处分职工时，应当提前征求工会意见。工会认为不适当的，有权提出意见。
用人单位单方面解除职工劳动合同或者聘用合同，应当提前五个工作日将理由告知工会。用人单位尚未建立工会的，应当告知上一级工会或者劳动者工作所在地的地方总工会。工会认为用人单位违反法律、法规和有关合同，要求重新研究处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。
提前量 · 「提前五个工作日」
-/
def check_e3ecc4fc9aeb_21 := leadDifference 5
theorem rule_e3ecc4fc9aeb_21 (actual : Nat) : check_e3ecc4fc9aeb_21 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_e3ecc4fc9aeb_21 4, check_e3ecc4fc9aeb_21 5, check_e3ecc4fc9aeb_21 6) = (-1, 0, 1) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文
第三十四条　基层工会的非专职委员占用生产或者工作时间参加工会会议或者组织职工活动，每月不超过三个工作日；因参加上级工会组织的业务培训或者依法从事劳动法律监督、劳动人事争议调解、集体协商等工作，经与所在单位协商一致，可以不受三个工作日限制，其工资和其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_e3ecc4fc9aeb_34 := ceilingMet 3
theorem rule_e3ecc4fc9aeb_34 (actual : Nat) : check_e3ecc4fc9aeb_34 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e3ecc4fc9aeb_34 2, check_e3ecc4fc9aeb_34 3, check_e3ecc4fc9aeb_34 4) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文
第十条　村民会议由本村十八周岁以上的村民组成。
  村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上村民代表提议，应当召集村民会议。召集村民会议，应当提前十天通知村民。
  需要提交村民会议讨论决定的事项应当公开征求村民、村民代表的意见。
提前量 · 「提前十天」
-/
def check_0cb8576f97a7_10 := leadDifference 10
theorem rule_0cb8576f97a7_10 (actual : Nat) : check_0cb8576f97a7_10 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0cb8576f97a7_10 9, check_0cb8576f97a7_10 10, check_0cb8576f97a7_10 11) = (-1, 0, 1) := by decide

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文
第十一条　召开村民会议，应当有本村过半数的村民或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
  召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
比例下限 · 「三分之二以上」
-/
def check_0cb8576f97a7_11 := fractionMin 2 3
theorem rule_0cb8576f97a7_11 (total part : Nat) :
    check_0cb8576f97a7_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0cb8576f97a7_11 3 1, check_0cb8576f97a7_11 3 2, check_0cb8576f97a7_11 3 3, check_0cb8576f97a7_11 0 0, check_0cb8576f97a7_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文
第十四条　村民代表会议由村民委员会负责召集、主持，每季度召开一次。召开村民代表会议，一般应当提前三天将会议时间、地点和议题通知村民代表。有五分之一以上村民代表提议或者遇有特殊情况的，应当及时召集村民代表会议。村民代表会议议题可以由村民委员会提出，也可以由五分之一以上村民代表联名提出。村民代表应当围绕议题广泛征求村民意见。
提前量 · 「提前三天」
-/
def check_0cb8576f97a7_14 := leadDifference 3
theorem rule_0cb8576f97a7_14 (actual : Nat) : check_0cb8576f97a7_14 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_0cb8576f97a7_14 2, check_0cb8576f97a7_14 3, check_0cb8576f97a7_14 4) = (-1, 0, 1) := by decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文
第二十二条　临时占用林地的，按照下列权限审批：
（一）临时占用公益林林地面积五公顷以上，其他林地面积二十公顷以上的，由市林业行政主管部门报国务院林业行政主管部门审批；
（二）临时占用公益林林地面积不足五公顷，其他林地面积二公顷以上不足二十公顷的，由市林业行政主管部门审批；
（三）临时占用公益林以外的其他林地面积不足二公顷的，由市林业行政主管部门或者其委托的区、县林业行政主管部门审批。
临时占用林地的期限不得超过两年，期满应当归还并恢复林业生产条件。到期不及时恢复林业生产条件的，由林业行政主管部门责令限期恢复；逾期不恢复的，由林业行政主管部门代为恢复。所需费用由责任者承担。
数量上限 · 「不得超过两年」
-/
def check_2e2c415bb730_22 := ceilingMet 2
theorem rule_2e2c415bb730_22 (actual : Nat) : check_2e2c415bb730_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2e2c415bb730_22 1, check_2e2c415bb730_22 2, check_2e2c415bb730_22 3) = (true, true, false) := by decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文
第四十四条　违反本办法规定在封山育林区内砍柴、放牧的，林业行政主管部门应当给予警告，责令其改正，拒不改正的，处二百元以下的罚款；致使森林、林木受到损坏的，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，拒不补种树木或者补种不符合国家有关规定的，由林业行政主管部门代为补种，所需费用由违法者支付。
违反本办法规定采挖或者移植林木的，由林业行政主管部门责令其停止违法行为，没收林木或者变卖所得，并处林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_2e2c415bb730_44 := scaledBand 1 5
theorem rule_2e2c415bb730_44 (base paid : Nat) :
    check_2e2c415bb730_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_2e2c415bb730_44 101 100, check_2e2c415bb730_44 101 101, check_2e2c415bb730_44 101 505, check_2e2c415bb730_44 101 506, check_2e2c415bb730_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十四条　客运公共交通线路经营权期限为八年。在线路经营权期限内，客运公共交通线路经营者不得转让或者以承包、挂靠等方式变相转让线路经营权。
线路经营权期限届满六个月前，客运公共交通线路经营者可以向交通运输行政管理部门提出延长线路经营权期限的书面申请。交通运输行政管理部门根据经营者运营服务的状况对其考核合格的，可以延长其线路经营权期限，延长期限不得超过八年。
数量上限 · 「不得超过八年」
-/
def check_1c2db3962bd1_24 := ceilingMet 8
theorem rule_1c2db3962bd1_24 (actual : Nat) : check_1c2db3962bd1_24 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_1c2db3962bd1_24 7, check_1c2db3962bd1_24 8, check_1c2db3962bd1_24 9) = (true, true, false) := by decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第十一条　各级人民政府对创业成功率高、促进就业明显的项目给予奖励，对创业成功人员，根据促进就业的成效给予资金补贴。
失业人员在领取失业保险金期间，实现自主创业或者从事个体经营的，可以一次性申领剩余期限的失业保险金，但最多不超过十二个月的标准。享受城镇最低生活保障待遇的人员，实现自主创业或者从事个体经营的，可以一次性领取十二个月的最低生活保障金。人力社保部门根据领取营业执照期限，给予资金扶持。
自主创业和从事个体经营的人员，吸纳失业人员就业的，按照吸纳人数给予一定期限的社会保险补贴。
数量上限 · 「不超过十二个月」
-/
def check_afe5a4bb5fd6_11 := ceilingMet 12
theorem rule_afe5a4bb5fd6_11 (actual : Nat) : check_afe5a4bb5fd6_11 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_afe5a4bb5fd6_11 11, check_afe5a4bb5fd6_11 12, check_afe5a4bb5fd6_11 13) = (true, true, false) := by decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第二十条　用人单位招用劳动者不得有下列行为：
（一）提供虚假招聘信息；
（二）扣押被录用人员的居民身份证、职业资格证书和其他证件；
（三）以担保或者其他名义向劳动者收取保证金、抵押金和其他财物；
（四）招用未满十六周岁的未成年人，但法律、行政法规规定可以招用的除外；
（五）招用无合法身份证件的人员；
（六）以实习名义招用高等院校、中等职业学校的在校学生，但学校按照教学要求组织的实习除外；
（七）招用无相应职业资格证书人员从事特殊工种的；
（八）以招用人员为名牟取不正当利益或者进行其他违法活动。
未满周岁 · 「未满十六周岁」
-/
def check_afe5a4bb5fd6_20 := younger 16
theorem rule_afe5a4bb5fd6_20 (actual : Nat) : check_afe5a4bb5fd6_20 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_afe5a4bb5fd6_20 15, check_afe5a4bb5fd6_20 16, check_afe5a4bb5fd6_20 17) = (true, false, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十七条　铺设、维修道路或者进行地下管线作业，应当遵守下列规定：
（一）作业现场设置明显标志和安全防围设施，挖掘的渣土堆放整齐；
（二）不得排放泥浆污染道路；
（三）及时清理现场，清除余土和废弃物，恢复路面整洁。
违反前款规定的，由城市管理部门责令限期改正，可以处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_d33e5e249ba3_37 := ceilingMet 2000000
theorem rule_d33e5e249ba3_37 (actual : Nat) : check_d33e5e249ba3_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_d33e5e249ba3_37 1999999, check_d33e5e249ba3_37 2000000, check_d33e5e249ba3_37 2000001) = (true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第十七条　施工单位的法定代表人及其他相关负责人应当对其所承包的建设项目实施现场检查，每个项目每月检查不得少于一次。
数量下限 · 「不得少于一次」
-/
def check_a0e88c5e36be_17 := floorMet 1
theorem rule_a0e88c5e36be_17 (actual : Nat) : check_a0e88c5e36be_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a0e88c5e36be_17 0, check_a0e88c5e36be_17 1, check_a0e88c5e36be_17 2) = (false, true, true) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文
第二十二条　市和区人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民名单，公示期不少于五个工作日。
对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，区人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具入伍批准书，并发给入伍通知书，通知其户籍所在地的户口登记机关。
数量下限 · 「不少于五个工作日」
-/
def check_944667664713_22 := floorMet 5
theorem rule_944667664713_22 (actual : Nat) : check_944667664713_22 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_944667664713_22 4, check_944667664713_22 5, check_944667664713_22 6) = (false, true, true) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第十一条　有下列情形之一的房地产，不得转让：
(一)房地产权属未进行登记的；
(二)房地产权属有争议的；
(三)未取得商品房销售许可证的；
(四)土地使用权被依法收回的；
(五)已作他项权登记的房地产，未经他项权人书面同意的；
(六)被司法机关或者行政机关依法查封的；
(七)法律、法规规定不得转让的其他情形。
转让共有的房地产，应当经占份额三分之二以上的按份共有人或者全体共同共有人书面同意，但共有人之间另有约定的除外。
比例下限 · 「三分之二以上」
-/
def check_fd2c5a07b0f7_11 := fractionMin 2 3
theorem rule_fd2c5a07b0f7_11 (total part : Nat) :
    check_fd2c5a07b0f7_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_fd2c5a07b0f7_11 3 1, check_fd2c5a07b0f7_11 3 2, check_fd2c5a07b0f7_11 3 3, check_fd2c5a07b0f7_11 0 0, check_fd2c5a07b0f7_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文
第十一条　教育督导责任区配备督学的数量，应当根据责任区内学校布局确定。每五所学校配备一名督学，每个责任区不少于三名督学。督学应当对其责任区内的学校进行经常性督导。
数量下限 · 「不少于三名」
-/
def check_3335d2aa1361_11 := floorMet 3
theorem rule_3335d2aa1361_11 (actual : Nat) : check_3335d2aa1361_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3335d2aa1361_11 2, check_3335d2aa1361_11 3, check_3335d2aa1361_11 4) = (false, true, true) := by decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文
第十五条　督学对责任区内学校实施经常性督导每学期不得少于两次。
数量下限 · 「不得少于两次」
-/
def check_3335d2aa1361_15 := floorMet 2
theorem rule_3335d2aa1361_15 (actual : Nat) : check_3335d2aa1361_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3335d2aa1361_15 1, check_3335d2aa1361_15 2, check_3335d2aa1361_15 3) = (false, true, true) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第十七条　未成年人的父母或者其他监护人不得使未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护。
未成年人的父母或者其他监护人不得使未满十六周岁的未成年人脱离监护单独生活。
未满周岁 · 「未满八周岁」
-/
def check_e3984df81cb9_17 := younger 8
theorem rule_e3984df81cb9_17 (actual : Nat) : check_e3984df81cb9_17 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_e3984df81cb9_17 7, check_e3984df81cb9_17 8, check_e3984df81cb9_17 9) = (true, false, false) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第四十九条　除法律规定的情形外，任何组织或者个人不得查阅、披露、干涉未成年人的个人隐私。
任何组织或者个人不得以任何形式制作、发布、传播侵害未成年人个人信息安全的信息。处理不满十四周岁未成年人个人信息的，应当依法取得未成年人的父母或者其他监护人的同意。未成年人的父母或者其他监护人应当依照有利于未成年人的原则，审慎作出决定。
新闻媒体发布、转载、传播涉及未成年人的新闻报道等信息，应当客观、审慎和适度，不得违法披露可能识别未成年人身份的信息。
未满周岁 · 「不满十四周岁」
-/
def check_e3984df81cb9_49 := younger 14
theorem rule_e3984df81cb9_49 (actual : Nat) : check_e3984df81cb9_49 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_e3984df81cb9_49 13, check_e3984df81cb9_49 14, check_e3984df81cb9_49 15) = (true, false, false) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第五十九条　网络产品和服务提供者应当严格落实用户实名制要求，禁止为未成年人提供充值、打赏等服务，不得诱导未成年人参与应援集资、投票打榜、刷量控评等网络活动。
不得为未满十六周岁的未成年人提供网络主播服务；为已满十六周岁未满十八周岁的未成年人提供网络主播服务的，应当征得其监护人同意。
以未成年人为服务对象的在线教育网络产品和服务，不得插入网络游戏链接，不得推送广告等与教学无关的信息。
未满周岁 · 「未满十六周岁」
-/
def check_e3984df81cb9_59 := younger 16
theorem rule_e3984df81cb9_59 (actual : Nat) : check_e3984df81cb9_59 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_e3984df81cb9_59 15, check_e3984df81cb9_59 16, check_e3984df81cb9_59 17) = (true, false, false) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第六十条　任何组织或者个人不得利用网络侵害未成年人个人信息。
网络个人信息处理者应当设置专门针对未满十四周岁未成年人个人信息保护规则和用户协议，并指定专人负责其个人信息保护。
信息处理者通过网络处理未成年人个人信息的，应当遵循合法、正当和必要的原则。处理不满十四周岁未成年人个人信息的，应当征得未成年人的父母或者其他监护人同意，但法律、行政法规另有规定的除外。
未成年人、父母或者其他监护人要求信息处理者更正、删除未成年人个人信息的，信息处理者应当及时采取措施予以更正、删除，但法律、行政法规另有规定的除外。
网络个人信息处理者落实未成年人个人信息安全管理责任不到位，存在较大安全风险或者发生安全事件的，由网信部门等履行个人信息保护职责的部门依据职责进行约谈，网络个人信息处理者应当及时采取措施进行整改，消除隐患。
未满周岁 · 「未满十四周岁」
-/
def check_e3984df81cb9_60 := younger 14
theorem rule_e3984df81cb9_60 (actual : Nat) : check_e3984df81cb9_60 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_e3984df81cb9_60 13, check_e3984df81cb9_60 14, check_e3984df81cb9_60 15) = (true, false, false) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第四十三条　违反本条例规定，生产、销售不符合国家和本市标准的机动车和非道路移动机械用燃料的，由市场监管部门按照职责责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2f951d25b636_43 := scaledBand 1 3
theorem rule_2f951d25b636_43 (base paid : Nat) :
    check_2f951d25b636_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2f951d25b636_43 101 100, check_2f951d25b636_43 101 101, check_2f951d25b636_43 101 303, check_2f951d25b636_43 101 304, check_2f951d25b636_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第三条　村民委员会每届任期五年，届满后应当在三个月内举行换届选举。因特殊原因不能按时换届选举的，由所在的乡、民族乡、镇人民政府报区人民政府批准，可以延期换届。延长期限不得超过三个月。
村民委员会成员可以连选连任。
数量上限 · 「不得超过三个月」
-/
def check_86e101a0c174_3 := ceilingMet 3
theorem rule_86e101a0c174_3 (actual : Nat) : check_86e101a0c174_3 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_86e101a0c174_3 2, check_86e101a0c174_3 3, check_86e101a0c174_3 4) = (true, true, false) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第十三条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_86e101a0c174_13 := floorMet 18
theorem rule_86e101a0c174_13 (actual : Nat) : check_86e101a0c174_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_86e101a0c174_13 17, check_86e101a0c174_13 18, check_86e101a0c174_13 19) = (false, true, true) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第二十九条　选民在选举期间因外出或者其他特殊原因不能直接投票的，经村民选举委员会确认，可以在选举日以前书面委托除正式候选人、竞选人之外的本村有选举权的近亲属代为投票。每一选民接受委托投票不得超过三人，并应当按照委托人的意愿投票。村民选举委员会应当公布委托人和受委托人的名单。
数量上限 · 「不得超过三人」
-/
def check_86e101a0c174_29 := ceilingMet 3
theorem rule_86e101a0c174_29 (actual : Nat) : check_86e101a0c174_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_86e101a0c174_29 2, check_86e101a0c174_29 3, check_86e101a0c174_29 4) = (true, true, false) := by decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文
第十九条　对暂不具备制定地方标准条件又需要统一技术要求的，市有关行政主管部门、区人民政府根据经济社会发展的需要，可以参照地方标准的制定程序，制定地方标准化指导性技术文件。地方标准化指导性技术文件应当报市标准化行政主管部门备案。
地方标准化指导性技术文件的有效期最长不超过三年。对具备制定地方标准条件的，应当及时制定地方标准。
数量上限 · 「不超过三年」
-/
def check_59b6e4cc1dc8_19 := ceilingMet 3
theorem rule_59b6e4cc1dc8_19 (actual : Nat) : check_59b6e4cc1dc8_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_59b6e4cc1dc8_19 2, check_59b6e4cc1dc8_19 3, check_59b6e4cc1dc8_19 4) = (true, true, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十五条　违反本条例规定，不按规定出售墓穴或者骨灰存放格位的，由市殡葬事业管理机构、区民政部门或者市场监督管理部门责令改正，没收违法所得，并可以处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_64835e543afa_35 := scaledBand 1 3
theorem rule_64835e543afa_35 (base paid : Nat) :
    check_64835e543afa_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_64835e543afa_35 101 100, check_64835e543afa_35 101 101, check_64835e543afa_35 101 303, check_64835e543afa_35 101 304, check_64835e543afa_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十六条　违反本条例规定，私自修建墓地的，由市殡葬事业管理机构、区民政部门会同土地管理部门责令私自修建墓地者将坟墓清除，恢复原貌，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_64835e543afa_36 := scaledBand 1 3
theorem rule_64835e543afa_36 (base paid : Nat) :
    check_64835e543afa_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_64835e543afa_36 101 100, check_64835e543afa_36 101 101, check_64835e543afa_36 101 303, check_64835e543afa_36 101 304, check_64835e543afa_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十八条　违反本条例规定，制造、销售用于丧葬活动的迷信用品的，由市殡葬事业管理机构、区民政部门会同市场监督管理部门予以没收，并可以处制造、销售金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_64835e543afa_38 := scaledBand 1 3
theorem rule_64835e543afa_38 (base paid : Nat) :
    check_64835e543afa_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_64835e543afa_38 101 100, check_64835e543afa_38 101 101, check_64835e543afa_38 101 303, check_64835e543afa_38 101 304, check_64835e543afa_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文
第十七条　民办学校决策机构，经三分之二以上成员讨论通过，有权推选其负责人、解除其负责人职务，选聘、解聘其成员。
比例下限 · 「三分之二以上」
-/
def check_34d0618c519f_17 := fractionMin 2 3
theorem rule_34d0618c519f_17 (total part : Nat) :
    check_34d0618c519f_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_34d0618c519f_17 3 1, check_34d0618c519f_17 3 2, check_34d0618c519f_17 3 3, check_34d0618c519f_17 0 0, check_34d0618c519f_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文
第三十九条　违反本条例规定，项目建设单位应当依法进行气候可行性论证而未论证的，由市和区气象主管机构按照权限责令改正，给予警告，可以并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_b1d0296d60e2_39 := ceilingMet 3000000
theorem rule_b1d0296d60e2_39 (actual : Nat) : check_b1d0296d60e2_39 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b1d0296d60e2_39 2999999, check_b1d0296d60e2_39 3000000, check_b1d0296d60e2_39 3000001) = (true, true, false) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第九条　公众气象预报、灾害性天气警报和天气实况公报实行统一发布制度。
市和区、县气象主管机构所属气象台站应当按照其职责，按时发布公众气象预报、及时发布灾害性天气警报并根据天气变化情况及时补充或者订正，适时发布天气实况公报。其他任何组织或者个人不得向社会发布公众气象预报、灾害性天气警报和天气实况公报。
非法向社会发布公众气象预报、灾害性天气警报的，气象主管机构应当给予警告，责令改正；拒不改正的，可以处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_791c271d9640_9 := ceilingMet 5000000
theorem rule_791c271d9640_9 (actual : Nat) : check_791c271d9640_9 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_791c271d9640_9 4999999, check_791c271d9640_9 5000000, check_791c271d9640_9 5000001) = (true, true, false) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第十二条　各类媒体向社会传播气象预报和灾害性天气警报，应当使用当地气象主管机构所属气象台站提供的适时气象信息，并标明气象台站名称和发布时间。
违反规定，不使用气象主管机构所属气象台站提供的适时气象信息的，气象主管机构应当给予警告，责令改正；拒不改正的，处五万元以下罚款；给他人造成损失的，依法承担赔偿责任。
违反规定，不标明气象台站名称和发布时间的，气象主管机构应当给予警告，责令改正。
罚款上限 · 「五万元以下罚款」
-/
def check_791c271d9640_12 := ceilingMet 5000000
theorem rule_791c271d9640_12 (actual : Nat) : check_791c271d9640_12 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_791c271d9640_12 4999999, check_791c271d9640_12 5000000, check_791c271d9640_12 5000001) = (true, true, false) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第十五条　从事人工影响天气作业的单位，应当具备下列条件：
（一）作业设备符合国家规定的标准和要求；
（二）从事人工影响天气作业的人员应当经市气象主管机构组织的专业培训，并考核合格；
（三）有健全的安全管理制度；
（四）符合国家和本市规定的其他条件。
不具备上述条件擅自实施人工影响天气作业的，气象主管机构应当给予警告，责令改正，可以处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_791c271d9640_15 := ceilingMet 10000000
theorem rule_791c271d9640_15 (actual : Nat) : check_791c271d9640_15 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_791c271d9640_15 9999999, check_791c271d9640_15 10000000, check_791c271d9640_15 10000001) = (true, true, false) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第二十一条　安装雷电灾害防护装置，应当符合国家规定的使用要求，并根据有关规定实行定期检测制度。
雷电灾害防护装置安装及投入使用后，装置的所有人或者使用人应当委托具备相应检测资质的单位进行检测，并将检测结果报气象主管机构备案。
违反规定拒不检测或者经检测不合格的，气象主管机构应当给予警告，责令改正，可以处一万元以下的罚款；使用未经检测的雷电灾害防护装置给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_791c271d9640_21 := ceilingMet 1000000
theorem rule_791c271d9640_21 (actual : Nat) : check_791c271d9640_21 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_791c271d9640_21 999999, check_791c271d9640_21 1000000, check_791c271d9640_21 1000001) = (true, true, false) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第三十九条　受援人以欺骗或者其他不正当手段获得法律援助的，法律援助机构应当依法作出终止法律援助的决定；由司法行政部门责令其支付已实施法律援助的费用，并处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_8a4910fa2c92_39 := ceilingMet 300000
theorem rule_8a4910fa2c92_39 (actual : Nat) : check_8a4910fa2c92_39 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_8a4910fa2c92_39 299999, check_8a4910fa2c92_39 300000, check_8a4910fa2c92_39 300001) = (true, true, false) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文
第十五条　基础测绘成果实行定期更新制度，更新周期应当与本市经济社会发展相适应，最长不超过五年。
地理信息公共服务平台、全市航空影像图更新周期不超过一年；全市1︰2000、1︰10000比例尺地图、数字化产品等基础测绘成果，更新周期不超过二年。
经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新。
数量上限 · 「不超过五年」
-/
def check_fdd73ddfb5d6_15 := ceilingMet 5
theorem rule_fdd73ddfb5d6_15 (actual : Nat) : check_fdd73ddfb5d6_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_fdd73ddfb5d6_15 4, check_fdd73ddfb5d6_15 5, check_fdd73ddfb5d6_15 6) = (true, true, false) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第三十五条　违反本条例第二十条规定，擅自将免缴、减缴海域使用金的使用海域项目用于经营性活动或者用于批准以外的其他经营性活动且未改变海域用途的，由海洋行政主管部门责令停止违法活动，没收违法所得，并处以该海域面积应缴纳海域使用金一倍以上二倍以下的罚款；拒不改正的，处以该海域面积应缴纳海域使用金三倍以上五倍以下的罚款，由原批准用海的人民政府收回其海域使用权。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8d1b01266d62_35 := scaledBand 1 2
theorem rule_8d1b01266d62_35 (base paid : Nat) :
    check_8d1b01266d62_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8d1b01266d62_35 101 100, check_8d1b01266d62_35 101 101, check_8d1b01266d62_35 101 202, check_8d1b01266d62_35 101 203, check_8d1b01266d62_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十四条　经营者违反本条例第十三条规定，消费者要求退还货款或者服务费用的，经营者应当退还；拒不退还的，由市场监督管理部门或者有关行政管理部门责令退还，并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_25aa9dd86caf_54 := ceilingMet 1000000
theorem rule_25aa9dd86caf_54 (actual : Nat) : check_25aa9dd86caf_54 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_25aa9dd86caf_54 999999, check_25aa9dd86caf_54 1000000, check_25aa9dd86caf_54 1000001) = (true, true, false) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第十二条　机关、团体、企业、事业等单位应当坚持安全自查、隐患自除、责任自负，履行下列消防安全职责：
（一）明确各级、各岗位消防安全责任人及其职责，制定本单位的消防安全制度、消防安全操作规程、灭火和应急疏散预案，定期组织开展灭火和应急疏散演练。
（二）保证防火检查巡查、消防设施器材维护保养、建筑消防设施检测、火灾隐患整改、专职或者志愿消防队和微型消防站建设等消防工作所需资金的投入。生产经营单位安全费用应当保证适当比例用于消防工作。
（三）按照国家标准、行业标准配备消防设施、器材，设置消防安全标志，定期检验维修，对建筑消防设施每年至少进行一次全面检测，确保完好有效，并将完整准确的检测记录存档备查。
（四）保障疏散通道、安全出口、消防车通道畅通，保证防火防烟分区、防火间距符合消防技术标准，保证建筑构件、建筑材料和室内装修装饰材料等符合消防技术标准。不得占用、堵塞、封闭消防车登高操作场地，人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
（五）定期开展防火巡查、检查，及时消除火灾隐患。设有消防控制室的，应当实行二十四小时值班制度，每班值班人员不少于二人，并持证上岗。
（六）依法建立单位专职消防队，根据需要建立志愿消防队、微型消防站，定期组织训练演练，加强消防装备配备和灭火药剂储备，建立与国家综合性消防救援队联勤联动机制，提高扑救初起火灾能力。
（七）消防法律、法规、规章以及政策文件规定的其他职责。
有固定生产经营场所且面积达到一定标准的个体工商户，履行前款规定的单位消防安全职责，依法承担相应的法律责任。具体标准由市消防救援机构制定，并向社会公布。
数量下限 · 「不少于二人」
-/
def check_cc42897975d9_12 := floorMet 2
theorem rule_cc42897975d9_12 (actual : Nat) : check_cc42897975d9_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cc42897975d9_12 1, check_cc42897975d9_12 2, check_cc42897975d9_12 3) = (false, true, true) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第三十六条　擅自捕捞、收购重点保护对象和有重要经济价值的水生动物苗种、怀卵亲体的，没收其苗种、怀卵亲体及违法所得，并可处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_d30e0f7c973c_36 := ceilingMet 3000000
theorem rule_d30e0f7c973c_36 (actual : Nat) : check_d30e0f7c973c_36 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_d30e0f7c973c_36 2999999, check_d30e0f7c973c_36 3000000, check_d30e0f7c973c_36 3000001) = (true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第三十七条　在鱼、虾、蟹、贝的重要产区直接引水、用水，未采取避开幼苗密集区、密集期或者未设置网栅等保护措施的，责令停止违法行为，并可处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_d30e0f7c973c_37 := ceilingMet 1000000
theorem rule_d30e0f7c973c_37 (actual : Nat) : check_d30e0f7c973c_37 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_d30e0f7c973c_37 999999, check_d30e0f7c973c_37 1000000, check_d30e0f7c973c_37 1000001) = (true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十条　养殖生产者使用含有毒有害物质的饵料、饲料或者违反国家规定使用渔用药物的，责令改正，并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_d30e0f7c973c_40 := ceilingMet 3000000
theorem rule_d30e0f7c973c_40 (actual : Nat) : check_d30e0f7c973c_40 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_d30e0f7c973c_40 2999999, check_d30e0f7c973c_40 3000000, check_d30e0f7c973c_40 3000001) = (true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十三条　使用未经渔业船舶检验机构检验的渔业船舶和船用产品的或者使用经检验不合格渔业船舶和船用产品的，责令改正，并可处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_d30e0f7c973c_43 := ceilingMet 2000000
theorem rule_d30e0f7c973c_43 (actual : Nat) : check_d30e0f7c973c_43 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_d30e0f7c973c_43 1999999, check_d30e0f7c973c_43 2000000, check_d30e0f7c973c_43 2000001) = (true, true, false) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
河流、湖泊、海域等的湿地保护、利用及相关管理活动还应当适用水资源管理、防洪、水污染防治、海洋环境保护、渔业管理、海域使用管理等有关法律法规的规定。
数量上限 · 「不超过六米」
-/
def check_39ebd596ca3b_2 := ceilingMet 6
theorem rule_39ebd596ca3b_2 (actual : Nat) : check_39ebd596ca3b_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_39ebd596ca3b_2 5, check_39ebd596ca3b_2 6, check_39ebd596ca3b_2 7) = (true, true, false) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第十九条　建设项目确需临时占用湿地的，应当依据有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对用地单位或者个人恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_39ebd596ca3b_19 := ceilingMet 2
theorem rule_39ebd596ca3b_19 (actual : Nat) : check_39ebd596ca3b_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_39ebd596ca3b_19 1, check_39ebd596ca3b_19 2, check_39ebd596ca3b_19 3) = (true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第二十三条　管道燃气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前七十二小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
燃气经营企业停业、歇业的，应当事先对其供气范围内燃气用户的正常用气作出妥善安排，并在九十个工作日前向市公用事业管理部门报告，经批准方可停业、歇业。
提前量 · 「提前七十二小时」
-/
def check_df29656f29ec_23 := leadDifference 72
theorem rule_df29656f29ec_23 (actual : Nat) : check_df29656f29ec_23 actual = 0 ↔ actual = 72 :=
  lead_exact 72 actual
example : (check_df29656f29ec_23 71, check_df29656f29ec_23 72, check_df29656f29ec_23 73) = (-1, 0, 1) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第十六条　同一个物业管理区域内业主人数不足一百人的，全体业主组成业主大会；业主人数在一百人以上的，可以按照业主总数的一定比例推选业主代表，组成业主代表会，代表业主履行业主大会职责。业主代表会的代表组成，不得少于三十五人。
业主代表在行使所代表业主的表决权前，应当事先书面征求其所代表的业主意见，并在业主代表会会议上如实反映所代表业主的意见。
业主代表以幢、门、楼层等为单位，由业主推选，并在推选后以书面形式在物业管理区域内公告。
数量下限 · 「不得少于三十五人」
-/
def check_d020bc3e5b24_16 := floorMet 35
theorem rule_d020bc3e5b24_16 (actual : Nat) : check_d020bc3e5b24_16 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_d020bc3e5b24_16 34, check_d020bc3e5b24_16 35, check_d020bc3e5b24_16 36) = (false, true, true) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十八条　业主委员会召开会议应当有超过半数成员出席，作出的决定必须经全体成员半数以上同意。
比例下限 · 「半数以上」
-/
def check_d020bc3e5b24_28 := fractionMin 1 2
theorem rule_d020bc3e5b24_28 (total part : Nat) :
    check_d020bc3e5b24_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_d020bc3e5b24_28 2 0, check_d020bc3e5b24_28 2 1, check_d020bc3e5b24_28 2 2, check_d020bc3e5b24_28 0 0, check_d020bc3e5b24_28 2 3) =
    (false, true, true, false, false) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第五十八条　物业服务期限届满前，业主委员会应当组织召开业主大会，决定续聘或者另聘物业服务企业，并将决定书面通知物业服务企业。业主大会决定续聘且物业服务企业接受的，业主委员会与物业服务企业应当在合同期限届满前续订物业服务合同。
物业服务期限届满前，物业服务企业不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。物业服务企业应当书面告知街道办事处或者乡镇人民政府以及物业所在地的区物业管理行政主管部门后，在物业管理区域内公告。
物业服务期限届满后，业主大会没有依法作出续聘或者另聘物业服务企业决定，物业服务企业按照原合同继续提供物业服务的，原合同继续有效，但是服务期限为不定期。在原合同继续有效期间，任何一方可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_d020bc3e5b24_58 := leadDifference 60
theorem rule_d020bc3e5b24_58 (actual : Nat) : check_d020bc3e5b24_58 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_d020bc3e5b24_58 59, check_d020bc3e5b24_58 60, check_d020bc3e5b24_58 61) = (-1, 0, 1) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第十八条　特种设备销售单位应当遵守下列规定：
（一）销售的特种设备应当符合安全技术规范及标准，并提供完整的相关技术资料和文件；
（二）建立特种设备检查验收和销售记录制度，记录保存时间不得少于特种设备的使用期限，无使用期限的不得少于十年；
（三）销售已办理使用登记的特种设备还应当提供使用登记证书、完整的安全技术档案和检验、检测合格证明等文件。
数量下限 · 「不得少于十年」
-/
def check_d171608ee244_18 := floorMet 10
theorem rule_d171608ee244_18 (actual : Nat) : check_d171608ee244_18 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d171608ee244_18 9, check_d171608ee244_18 10, check_d171608ee244_18 11) = (false, true, true) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第五十八条　从事收集、贮存、利用、处置危险废物经营活动的单位贮存危险废物，应当采取符合国家环境保护标准的防护措施，并不得超过一年；确需延长期限的，应当报经原批准经营许可证的生态环境主管部门批准；法律、行政法规另有规定的除外。
产生危险废物的单位应当按照有关规定贮存、利用、处置危险废物，贮存危险废物不得超过六个月。确需延长期限的，应当报经所在地的区生态环境主管部门批准；法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_bff3b40f8659_58 := ceilingMet 1
theorem rule_bff3b40f8659_58 (actual : Nat) : check_bff3b40f8659_58 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bff3b40f8659_58 0, check_bff3b40f8659_58 1, check_bff3b40f8659_58 2) = (true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第二十九条　畜禽和畜禽产品销售者，从事销售活动应当查验供货者的动物检疫合格证明、质量安全检测合格证明和其他相关标志、标识，并建立经营台账。经营台账应当记载每批畜禽和畜禽产品的种类、数量、保质期、生产者、接收单位、承运人及检疫证明编号等内容。
经营台账应当真实，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_51f6bbf57ecc_29 := floorMet 2
theorem rule_51f6bbf57ecc_29 (actual : Nat) : check_51f6bbf57ecc_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_51f6bbf57ecc_29 1, check_51f6bbf57ecc_29 2, check_51f6bbf57ecc_29 3) = (false, true, true) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第四十三条　违反本条例第二十九条规定，畜禽和畜禽产品销售者未按规定建立经营台账的，由畜牧兽医行政主管部门责令改正；逾期不改正的，处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_51f6bbf57ecc_43 := ceilingMet 200000
theorem rule_51f6bbf57ecc_43 (actual : Nat) : check_51f6bbf57ecc_43 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_51f6bbf57ecc_43 199999, check_51f6bbf57ecc_43 200000, check_51f6bbf57ecc_43 200001) = (true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第四十五条　擅自销售、转移依法已被查封的畜禽和畜禽产品的，由畜牧兽医行政主管部门责令改正，并处货值金额五倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_51f6bbf57ecc_45 := scaledBand 5 10
theorem rule_51f6bbf57ecc_45 (base paid : Nat) :
    check_51f6bbf57ecc_45 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_51f6bbf57ecc_45 101 504, check_51f6bbf57ecc_45 101 505, check_51f6bbf57ecc_45 101 1010, check_51f6bbf57ecc_45 101 1011, check_51f6bbf57ecc_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第二十一条　采矿范围划定后，保留期为一年。保留期从采矿范围划定之日起计算。地质矿产主管部门在保留期内对该区域不受理新的采矿权申请。
采矿权申请人非因本人原因在采矿范围保留期内不能完成采矿登记前期工作的，可以在期满前三十日内，向地质矿产主管部门申请延长保留期。延长时间不得超过一年。
采矿权申请人逾期未办理采矿许可登记的，采矿范围不再予以保留。
数量上限 · 「不得超过一年」
-/
def check_f9fb3963a707_21 := ceilingMet 1
theorem rule_f9fb3963a707_21 (actual : Nat) : check_f9fb3963a707_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f9fb3963a707_21 0, check_f9fb3963a707_21 1, check_f9fb3963a707_21 2) = (true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第二十四条　采矿许可证有效期按采矿建设规模确定，大型的不超过三十年，中型的不超过二十年，小型的不超过十年，零星分散的和只能用作普通建筑材料的不超过三年。需要延长采矿许可证有效期的，应当在有效期届满前三十日内申请办理延期手续。
数量上限 · 「不超过三十年」
-/
def check_f9fb3963a707_24 := ceilingMet 30
theorem rule_f9fb3963a707_24 (actual : Nat) : check_f9fb3963a707_24 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_f9fb3963a707_24 29, check_f9fb3963a707_24 30, check_f9fb3963a707_24 31) = (true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第三十三条　违反本条例第十条第一款规定，未取得勘查许可证或者超越许可证批准的勘查区块范围进行勘查活动的，由地质矿产主管部门责令停止违法行为，并可处以十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_f9fb3963a707_33 := ceilingMet 10000000
theorem rule_f9fb3963a707_33 (actual : Nat) : check_f9fb3963a707_33 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f9fb3963a707_33 9999999, check_f9fb3963a707_33 10000000, check_f9fb3963a707_33 10000001) = (true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第三十四条　违反本条例第十二条规定，不汇交矿产资源勘查报告和勘查资料的，由地质矿产主管部门责令改正；拒不改正的，处以五万元以下罚款；情节严重的，由原发证机关吊销勘查许可证。
罚款上限 · 「五万元以下罚款」
-/
def check_f9fb3963a707_34 := ceilingMet 5000000
theorem rule_f9fb3963a707_34 (actual : Nat) : check_f9fb3963a707_34 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f9fb3963a707_34 4999999, check_f9fb3963a707_34 5000000, check_f9fb3963a707_34 5000001) = (true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第三十五条　违反本条例第十八条规定，村民以生活自用为名采挖砂、石、粘土出售的，或者超越区地质矿产主管部门指定的范围采挖砂、石、粘土的，由区地质矿产主管部门责令停止违法行为，没收违法开采的矿产品和违法所得，并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_f9fb3963a707_35 := ceilingMet 2000000
theorem rule_f9fb3963a707_35 (actual : Nat) : check_f9fb3963a707_35 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f9fb3963a707_35 1999999, check_f9fb3963a707_35 2000000, check_f9fb3963a707_35 2000001) = (true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第三十七条　违反本条例第二十六条第三款规定，采取破坏性开采方法开采矿产资源的，或者任意丢弃矿产资源的，由地质矿产主管部门处以十万元以下一万元以上罚款，并可由原发证机关吊销采矿许可证；构成犯罪的，依法追究刑事责任。
违反本条例第二十六条第四款规定，不如实报告矿产资源开发利用情况，拒绝接受监督检查或者弄虚作假的，由地质矿产主管部门责令改正；拒不改正的，处以五万元以下罚款，情节严重的，由原发证机关吊销采矿许可证。
罚款上限 · 「五万元以下罚款」
-/
def check_f9fb3963a707_37 := ceilingMet 5000000
theorem rule_f9fb3963a707_37 (actual : Nat) : check_f9fb3963a707_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f9fb3963a707_37 4999999, check_f9fb3963a707_37 5000000, check_f9fb3963a707_37 5000001) = (true, true, false) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十五条　违反本条例规定，生产单位超过单位产品能耗限额标准用能的，由节能主管部门责令限期治理；情节严重，经限期治理逾期不治理或者没有达到治理要求的，可以由节能主管部门提出意见，报请本级人民政府按照国务院规定的权限依法责令停业整顿或者关闭。
生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由市场监管部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，依法吊销营业执照。
使用国家或者本市明令淘汰的用能设备或者生产工艺的，由节能主管部门依照有关法律、法规的规定予以处理。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_c4127df071bb_75 := scaledBand 1 5
theorem rule_c4127df071bb_75 (base paid : Nat) :
    check_c4127df071bb_75 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c4127df071bb_75 101 100, check_c4127df071bb_75 101 101, check_c4127df071bb_75 101 505, check_c4127df071bb_75 101 506, check_c4127df071bb_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文
第四十九条　从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，应当按照规定建立粮食经营台账，并向所在地的区粮食和储备部门报送粮食购进、储存、销售等基本数据和有关情况。粮食经营者报送的基本数据和有关情况涉及商业秘密的，粮食和储备部门负有保密义务。
粮食经营者应当妥善保管粮食经营台账，保证资料的连续性。粮食经营台账的保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_23a30bbbffe6_49 := floorMet 3
theorem rule_23a30bbbffe6_49 (actual : Nat) : check_23a30bbbffe6_49 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_23a30bbbffe6_49 2, check_23a30bbbffe6_49 3, check_23a30bbbffe6_49 4) = (false, true, true) := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文
第十四条　市红色资源保护与传承工作联席会议组织有关领域专家按照认定标准和程序，对有关部门和机构提交的拟列入红色资源名录的建议名单进行评审，拟定本市红色资源建议名单。建议名单应当向社会公示，征求公众意见，公示时间不得少于二十日。
市红色资源保护与传承工作联席会议综合专家评审意见和公示结果，提出红色资源建议名录，由市人民政府核定后公布。
数量下限 · 「不得少于二十日」
-/
def check_73ae437a02ae_14 := floorMet 20
theorem rule_73ae437a02ae_14 (actual : Nat) : check_73ae437a02ae_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_73ae437a02ae_14 19, check_73ae437a02ae_14 20, check_73ae437a02ae_14 21) = (false, true, true) := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文
第四十二条　违反本条例规定，擅自设置、移动、涂改、损毁红色资源保护标志、纪念标志的，由有管理职责的部门依法给予警告，责令限期改正；逾期不改正的，处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_73ae437a02ae_42 := ceilingMet 20000
theorem rule_73ae437a02ae_42 (actual : Nat) : check_73ae437a02ae_42 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_73ae437a02ae_42 19999, check_73ae437a02ae_42 20000, check_73ae437a02ae_42 20001) = (true, true, false) := by decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文
第三十条　单位和个人利用统计调查损害社会公共利益或者进行欺诈活动的，由市或者区、县统计行政管理部门责令改正，没收违法所得，并可处以违法所得一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
单位和个人利用统计调查窃取国家秘密或者违反保密规定泄露国家秘密的，依照有关法律、法规的规定处罚。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_4f213ae6c14b_30 := scaledBand 1 3
theorem rule_4f213ae6c14b_30 (base paid : Nat) :
    check_4f213ae6c14b_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4f213ae6c14b_30 101 100, check_4f213ae6c14b_30 101 101, check_4f213ae6c14b_30 101 303, check_4f213ae6c14b_30 101 304, check_4f213ae6c14b_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第十八条　各类建设项目的绿地率（绿地面积占用地总面积的比例）应当达到下列标准：
（一）新建居住区绿地率，中环线以内不得低于百分之三十五，中环线以外不得低于百分之四十。其中，用于建设公园绿地的绿地面积，不得低于用地总面积的百分之十。
（二）新建、改建、扩建城市道路的，绿地率应当符合国家和本市规定的标准。其中，外环线内侧包括辅道用地绿带不小于五十米，外环线外侧包括辅道用地绿带为五百米。
（三）新建疗养院、学校、医院、体育设施、公共文化设施、机关等公共设施的绿地率不得低于百分之三十五，工业、仓储区附属绿地的绿地率不得低于百分之二十。
（四）新建供水厂、污水处理厂和垃圾处理厂的绿地率不得低于百分之四十五。
（五）城市河流、湖泊等水体周围的绿地率和新建铁路、公路的绿化带宽度应当符合城市绿地系统规划和有关技术标准。
（六）城市生产绿地的面积不得低于城市建成区总面积的百分之二。
（七）商业服务业设施集中建设的地区，应当统一规划、建设集中绿地。
在历史文化街区进行建设活动，不得减少原有的绿地面积。
比例下限 · 「不得低于百分之二十」
-/
def check_99faa2112e8c_18 := fractionMin 20 100
theorem rule_99faa2112e8c_18 (total part : Nat) :
    check_99faa2112e8c_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_99faa2112e8c_18 100 19, check_99faa2112e8c_18 100 20, check_99faa2112e8c_18 100 21, check_99faa2112e8c_18 0 0, check_99faa2112e8c_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第三十九条　因特殊原因确需临时占用城市绿化用地的，占用面积二百平方米以下的，须经区城市管理主管部门同意，报市城市管理主管部门备案；占用面积超过二百平方米的，由区城市管理主管部门报市城市管理主管部门同意。
临时占用城市绿化用地的时间不得超过一年。因特殊原因需延期的，应当在期满二十日前申请延期，延长期限一般不超过一年。临时占用期满，占用单位应当负责在三个月内恢复。
数量上限 · 「不得超过一年」
-/
def check_99faa2112e8c_39 := ceilingMet 1
theorem rule_99faa2112e8c_39 (actual : Nat) : check_99faa2112e8c_39 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_99faa2112e8c_39 0, check_99faa2112e8c_39 1, check_99faa2112e8c_39 2) = (true, true, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第四十条　已建成的公园绿地的主要树种和绿化景观不得随意变更。因特殊原因确需变更的，应当按原建设审批程序办理变更。其中，变更面积超过五千平方米的，城市管理主管部门应当组织专家对是否确需变更及变更方案进行论证，并将论证结果向社会公布，听取公众的意见。听取公众意见的时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_99faa2112e8c_40 := floorMet 15
theorem rule_99faa2112e8c_40 (actual : Nat) : check_99faa2112e8c_40 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_99faa2112e8c_40 14, check_99faa2112e8c_40 15, check_99faa2112e8c_40 16) = (false, true, true) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第六十条　违反本条例第四十一条规定，未事先告知城市管理主管部门迁移城市树木并报送城市树木迁移方案，或者未按照城市树木迁移方案进行迁移的，责令限期改正，并处以树木基准价值三倍以上五倍以下的罚款；未经批准擅自砍伐城市树木的，责令限期补植，并处以树木基准价值五倍以上十倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_99faa2112e8c_60 := scaledBand 3 5
theorem rule_99faa2112e8c_60 (base paid : Nat) :
    check_99faa2112e8c_60 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_99faa2112e8c_60 101 302, check_99faa2112e8c_60 101 303, check_99faa2112e8c_60 101 505, check_99faa2112e8c_60 101 506, check_99faa2112e8c_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第六十一条　违反本条例第四十三条规定，迁移城市树木未成活，且未补植相同品种和规格的树木的，责令限期补植；拒不补植的，处以树木基准价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_99faa2112e8c_61 := scaledBand 5 10
theorem rule_99faa2112e8c_61 (base paid : Nat) :
    check_99faa2112e8c_61 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_99faa2112e8c_61 101 504, check_99faa2112e8c_61 101 505, check_99faa2112e8c_61 101 1010, check_99faa2112e8c_61 101 1011, check_99faa2112e8c_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文
第二十四条　违反本规定，在绿色生态屏障一级管控区内擅自摆摊、设点经营的，由市和相关区城市管理部门责令改正；拒不改正的，没收其违法所得，并处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_61ba3e15cbbf_24 := ceilingMet 500000
theorem rule_61ba3e15cbbf_24 (actual : Nat) : check_61ba3e15cbbf_24 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_61ba3e15cbbf_24 499999, check_61ba3e15cbbf_24 500000, check_61ba3e15cbbf_24 500001) = (true, true, false) := by decide

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文
第三十九条　市和区教育部门、人力资源和社会保障部门、行业主管部门应当按照各自职责，健全完善符合职业教育特点和发展要求的职业学校教师岗位设置和职务（职称）评聘制度。
职业学校新聘任的专业课教师（含实习指导教师）应当具有一定年限的相应工作经历或者实践经验，一般不少于三年，并达到相应的技术技能水平。
职业学校可以在教职工总额中安排一定比例或者通过设置流动岗位等形式，面向社会和企业聘任经教育教学能力培训合格的经营管理人员、专业技术人员等担任专职或者兼职专业课教师。鼓励职业学校聘请高技能人才担任专职或者兼职专业课教师。
数量下限 · 「不少于三年」
-/
def check_8b2b9d4ca953_39 := floorMet 3
theorem rule_8b2b9d4ca953_39 (actual : Nat) : check_8b2b9d4ca953_39 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8b2b9d4ca953_39 2, check_8b2b9d4ca953_39 3, check_8b2b9d4ca953_39 4) = (false, true, true) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第四十四条　违反本条例规定，擅自转移、销毁、销售依法已被查封、扣押的肥料产品的，由土壤肥料管理机构责令限期改正，并处货值三倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_f226822ee1b4_44 := scaledBand 3 5
theorem rule_f226822ee1b4_44 (base paid : Nat) :
    check_f226822ee1b4_44 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_f226822ee1b4_44 101 302, check_f226822ee1b4_44 101 303, check_f226822ee1b4_44 101 505, check_f226822ee1b4_44 101 506, check_f226822ee1b4_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第四十五条　违反本条例规定，生产、经营的肥料产品存在危害农产品质量安全、侵害使用者合法权益、破坏农业生态环境的，由土壤肥料管理机构或者法律、法规规定的其它部门责令生产者、经营者召回其产品；拒不召回的，由土壤肥料管理机构或者法律、法规规定的其它部门没收其产品，并处其生产、经营产品货值三倍以上十倍以下罚款。给农业生产和使用者造成损害的，应当承担赔偿责任。
倍数罚款 · 「三倍以上十倍以下罚款」
-/
def check_f226822ee1b4_45 := scaledBand 3 10
theorem rule_f226822ee1b4_45 (base paid : Nat) :
    check_f226822ee1b4_45 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 7 * base :=
  scaled_offset 3 10 base paid (by decide)
example : (check_f226822ee1b4_45 101 302, check_f226822ee1b4_45 101 303, check_f226822ee1b4_45 101 1010, check_f226822ee1b4_45 101 1011, check_f226822ee1b4_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文
第二十三条　违反本条例第八条、第十条、第十五条、第十六条、第十七条第一款规定的，由区、县以上水行政主管部门区别情况责令停产、停业，停止违法行为，限期清除障碍，采取补救措施，并可处以十万元以下罚款；有违法所得的，没收违法所得；造成损失的，责令赔偿损失。
罚款上限 · 「十万元以下罚款」
-/
def check_0445e0254d69_23 := ceilingMet 10000000
theorem rule_0445e0254d69_23 (actual : Nat) : check_0445e0254d69_23 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_0445e0254d69_23 9999999, check_0445e0254d69_23 10000000, check_0445e0254d69_23 10000001) = (true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第十四条　计量检定机构对送检的计量器具应当及时检定，检定时间不得超过十五日；因特殊情况需要延长的，应当事先与送检单位或者个人协商确定。
数量上限 · 「不得超过十五日」
-/
def check_7a93d9ae69e7_14 := ceilingMet 15
theorem rule_7a93d9ae69e7_14 (actual : Nat) : check_7a93d9ae69e7_14 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_7a93d9ae69e7_14 14, check_7a93d9ae69e7_14 15, check_7a93d9ae69e7_14 16) = (true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第三十五条　违反本条例第八条规定的，责令改正；其中对违反第（六）项规定的，责令停止销售，可处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7a93d9ae69e7_35 := ceilingMet 100000
theorem rule_7a93d9ae69e7_35 (actual : Nat) : check_7a93d9ae69e7_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7a93d9ae69e7_35 99999, check_7a93d9ae69e7_35 100000, check_7a93d9ae69e7_35 100001) = (true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第三十六条　违反本条例第十二条规定的，责令停止违法行为，可处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7a93d9ae69e7_36 := ceilingMet 100000
theorem rule_7a93d9ae69e7_36 (actual : Nat) : check_7a93d9ae69e7_36 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7a93d9ae69e7_36 99999, check_7a93d9ae69e7_36 100000, check_7a93d9ae69e7_36 100001) = (true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第三十七条　违反本条例第十六条第一款、第二款规定的，
责令停止使用，可处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7a93d9ae69e7_37 := ceilingMet 100000
theorem rule_7a93d9ae69e7_37 (actual : Nat) : check_7a93d9ae69e7_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7a93d9ae69e7_37 99999, check_7a93d9ae69e7_37 100000, check_7a93d9ae69e7_37 100001) = (true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第三十九条　违反本条例第二十条第（一）项、第（二）项、第（三）项、第（五）项、第（六）项和第二十七条、第二十八条、第二十九条规定的，责令停止使用或者销售，没收计量器具和非法检定印、证，并可处以二千元以下罚款；有违法所得的，没收违法所得。
罚款上限 · 「二千元以下罚款」
-/
def check_7a93d9ae69e7_39 := ceilingMet 200000
theorem rule_7a93d9ae69e7_39 (actual : Nat) : check_7a93d9ae69e7_39 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_7a93d9ae69e7_39 199999, check_7a93d9ae69e7_39 200000, check_7a93d9ae69e7_39 200001) = (true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第十一条　新建轨道交通工程完工后，建设单位应当组织项目工程验收，达到设计文件及标准要求、满足轨道交通试运行条件的，进行不载客试运行，试运行时间不得少于三个月，其中按照开通运营时列车运行图连续组织行车不得少于二十日。
轨道交通运营单位应当全程参与轨道交通工程不载客试运行，熟悉工程设备和标准，察看系统运行的安全可靠性，发现存在质量问题和安全隐患的，应当督促建设单位及时处理，建设单位应当按照要求整改落实。
数量下限 · 「不得少于三个月」
-/
def check_c1d7edb43805_11 := floorMet 3
theorem rule_c1d7edb43805_11 (actual : Nat) : check_c1d7edb43805_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c1d7edb43805_11 2, check_c1d7edb43805_11 3, check_c1d7edb43805_11 4) = (false, true, true) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第四十条　机动车在道路上通行，驾驶人、乘车人应当遵守下列规定：
（一）同方向有两条以上机动车道的道路未设置限速标志、标线的，在城市道路（城市快速路除外）上的最高行驶速度不得超过每小时七十公里，在公路（高速公路除外）上的最高行驶速度不得超过每小时八十公里；
（二）进入没有交通信号灯控制的路口时，小型客车行驶速度不得超过每小时三十公里，其他机动车行驶速度不得超过每小时二十公里；
（三）机动车需借用非机动车道、人行道行驶的，行驶速度不得超过每小时二十公里；
（四）同方向有两条以上机动车道且未施划导向标志、标线的路口，机动车左转弯或者掉头时，应当在最左侧机动车道通行，右转弯时，应当在最右侧机动车道通行；
（五）机动车牵引挂车、故障车应当符合国家有关规定，不得牵引其他车辆或者物品；
（六）驾驶人不得允许未满十二周岁的未成年人乘坐副驾驶座位；
（七）等待通行信号或者前方受阻临时停车时，驾驶人不得允许乘车人上下车辆；
（八）驾驶人不得有浏览电子设备，手持接听、拨打电话等妨碍安全驾驶的行为；
（九）不得向车外抛掷物品；
（十）机动车因故障或者交通事故在车行道停车时，乘车人应当迅速离开车辆和车行道；
（十一）明知驾驶人无驾驶证、饮酒或者吸毒的，不得乘坐其驾驶的机动车；
（十二）乘坐公共汽车、交通班车应当在线路站牌候车点候乘；
（十三）乘坐货运机动车时，不得坐在车厢栏板上或者站立；
（十四）道路交通安全法律、法规的其他规定。
机动车上道路行驶时，驾驶人以及乘车人在配有安全带的座位就座时，应当规范使用安全带。驾驶人应当督促乘车人规范使用安全带。
未满周岁 · 「未满十二周岁」
-/
def check_a97898b6f428_40 := younger 12
theorem rule_a97898b6f428_40 (actual : Nat) : check_a97898b6f428_40 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_a97898b6f428_40 11, check_a97898b6f428_40 12, check_a97898b6f428_40 13) = (true, false, false) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第四十三条　非机动车在道路上通行，应当遵守下列规定：
（一）注意避让其他正常通行的车辆和行人，不得抢行、逆行。
（二）不得进入高速公路、城市快速路。
（三）驾驶自行车应当年满十二周岁；驾驶电动自行车应当年满十六周岁。
（四）不满十八周岁驾驶自行车、电动自行车的，不得载人；已满十八周岁驾驶自行车、电动自行车的，可以在固定座椅内载一名十二周岁以下的未成年人。
（五）驾驶电动自行车上道路行驶时，驾驶人以及乘车人应当规范佩戴安全头盔。
（六）确保制动器、夜间反光装置等部件性能完好。
（七）不得在非机动车上安装或者使用遮雨（阳）篷、高音喇叭、挂架等妨碍交通安全的装置。
（八）非下肢残疾的人不得驾驶残疾人机动轮椅车；驾驶残疾人机动轮椅车时，应当携带残疾证。
（九）在夜间或者有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车应当开启照明灯光。
（十）不得实施浏览电子设备，手持接听、拨打电话等妨碍道路交通安全的行为。
（十一）道路交通安全法律、法规的其他规定。
年满周岁 · 「年满十二周岁」
-/
def check_a97898b6f428_43 := floorMet 12
theorem rule_a97898b6f428_43 (actual : Nat) : check_a97898b6f428_43 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_a97898b6f428_43 11, check_a97898b6f428_43 12, check_a97898b6f428_43 13) = (false, true, true) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第六十一条　生产、销售未经国家机动车产品主管部门许可生产的机动车型的，由市场监管部门没收非法生产、销售的机动车成品及配件，可以并处非法产品价值三倍以上五倍以下罚款；有营业执照的，依法吊销营业执照，没有营业执照的，依法予以查封。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_a97898b6f428_61 := scaledBand 3 5
theorem rule_a97898b6f428_61 (base paid : Nat) :
    check_a97898b6f428_61 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_a97898b6f428_61 101 302, check_a97898b6f428_61 101 303, check_a97898b6f428_61 101 505, check_a97898b6f428_61 101 506, check_a97898b6f428_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文
第三十七条　违反本条例规定，在合法猎捕活动中，对误捕、误伤的野生动物不放生、不抢救，以及由此造成野生动物死亡且隐瞒不报的，由市或者区野生动物保护主管部门处相当于误捕、误伤野生动物价值一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_898ca07b41fa_37 := scaledBand 1 5
theorem rule_898ca07b41fa_37 (base paid : Nat) :
    check_898ca07b41fa_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_898ca07b41fa_37 101 100, check_898ca07b41fa_37 101 101, check_898ca07b41fa_37 101 505, check_898ca07b41fa_37 101 506, check_898ca07b41fa_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文
第三十五条　对实施校园欺凌构成犯罪的学生，依法追究刑事责任。因不满十六周岁不予刑事处罚的，按照《中华人民共和国刑法》第十七条规定执行。
未满周岁 · 「不满十六周岁」
-/
def check_7c815777aa26_35 := younger 16
theorem rule_7c815777aa26_35 (actual : Nat) : check_7c815777aa26_35 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_7c815777aa26_35 15, check_7c815777aa26_35 16, check_7c815777aa26_35 17) = (true, false, false) := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文
第十七条　职业培训机构、用人单位在对已满十六周岁准备就业的未成年人进行职业培训时，应当将预防犯罪教育纳入培训内容。
年满周岁 · 「已满十六周岁」
-/
def check_7748fcb17c58_17 := floorMet 16
theorem rule_7748fcb17c58_17 (actual : Nat) : check_7748fcb17c58_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_7748fcb17c58_17 15, check_7748fcb17c58_17 16, check_7748fcb17c58_17 17) = (false, true, true) := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文
第四十六条　对未成年人的社区矫正，应当与成年人分别进行。
社区矫正机构应当对接受社区矫正的未成年人进行教育、感化、挽救，履行下列职责：
（一）针对未成年人的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康发展的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）为未成年人确定矫正小组，并吸收熟悉未成年人身心特点的人员参加；
（三）对未完成义务教育的未成年人，通知并配合教育行政部门为其完成义务教育提供条件；
（四）对年满十六周岁且有就业意愿的未成年人，协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助；
（五）督促未成年人的监护人履行监护职责，承担抚养、管教等义务；
（六）采取跟踪帮教等有利于未成年人融入社会生活的必要措施。
年满周岁 · 「年满十六周岁」
-/
def check_7748fcb17c58_46 := floorMet 16
theorem rule_7748fcb17c58_46 (actual : Nat) : check_7748fcb17c58_46 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_7748fcb17c58_46 15, check_7748fcb17c58_46 16, check_7748fcb17c58_46 17) = (false, true, true) := by decide

end LocalLaw.Supplement
