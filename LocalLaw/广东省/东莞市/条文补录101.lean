import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第十九条　同一建筑物内出租房间在二十间以上或者床位在三十张以上的，出租人还应当遵守以下规定：
（一）配备专职管理人员，制定管理制度，定期开展治安与消防安全自查；
（二）安装符合技防标准的出租屋门禁系统并确保正常运行；
（三）在出入口、主要通道等公共区域安装使用视频监控设备，留存监控录像资料时长不得低于三十日，且留存期间不得删改或者非法挪作他用；
（四）在出租屋的显眼位置悬挂和张贴出租屋治安与消防安全管理的有关规定，并在出租屋内摆放相关的宣传教育资料。
以小时、天数为租期的出租房屋管理按照国家和省有关规定执行。
数量下限 · 「不得低于三十日」
-/
def check_571dfc43995f_19 := floorMet 30
theorem rule_571dfc43995f_19 (actual : Nat) : check_571dfc43995f_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_571dfc43995f_19 29, check_571dfc43995f_19 30, check_571dfc43995f_19 31) = (false, true, true) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文
第三十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_77da23ff9927_37 := moreThanHalf
theorem rule_77da23ff9927_37 (total yes : Nat) :
    check_77da23ff9927_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77da23ff9927_37 6 3, check_77da23ff9927_37 6 4, check_77da23ff9927_37 5 3, check_77da23ff9927_37 5 6, check_77da23ff9927_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文
第五十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_77da23ff9927_58 := moreThanHalf
theorem rule_77da23ff9927_58 (total yes : Nat) :
    check_77da23ff9927_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77da23ff9927_58 6 3, check_77da23ff9927_58 6 4, check_77da23ff9927_58 5 3, check_77da23ff9927_58 5 6, check_77da23ff9927_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文
第六十九条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_77da23ff9927_69 := moreThanHalf
theorem rule_77da23ff9927_69 (total yes : Nat) :
    check_77da23ff9927_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77da23ff9927_69 6 3, check_77da23ff9927_69 6 4, check_77da23ff9927_69 5 3, check_77da23ff9927_69 5 6, check_77da23ff9927_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文
第十四条　拆除新建类城中村改造项目启动改造前，镇人民政府应当开展改造意愿征询工作，经改造项目范围内农村集体经济组织三分之二以上具有完全民事行为能力的成员参加成员大会且成员大会表决同意后启动改造。
比例下限 · 「三分之二以上」
-/
def check_6f9e7ad19338_14 := fractionMin 2 3
theorem rule_6f9e7ad19338_14 (total part : Nat) :
    check_6f9e7ad19338_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_6f9e7ad19338_14 3 1, check_6f9e7ad19338_14 3 2, check_6f9e7ad19338_14 3 3, check_6f9e7ad19338_14 0 0, check_6f9e7ad19338_14 3 4) =
    (false, true, true, false, false) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文
第十六条　市人民政府组织镇人民政府对城中村改造项目范围内的土地、房屋以及其他地上附着物和青苗等进行权属调查，调查结果应当由土地和房屋所有权人、使用权人予以确认。
个别土地和房屋所有权人、使用权人因客观原因无法确认或者拒不确认的，镇人民政府应当在调查结果中注明原因，对调查结果采取见证、公证等方式留存记录。
调查结果应当在属地镇和村、社区、村民小组、居民小组范围内公示，时间不少于十个工作日。公示期间有异议的，应当及时核查处理。
土地和房屋的权属认定应当依照《中华人民共和国民法典》的规定处理。
数量下限 · 「不少于十个工作日」
-/
def check_6f9e7ad19338_16 := floorMet 10
theorem rule_6f9e7ad19338_16 (actual : Nat) : check_6f9e7ad19338_16 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6f9e7ad19338_16 9, check_6f9e7ad19338_16 10, check_6f9e7ad19338_16 11) = (false, true, true) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文
第十八条　城中村改造补偿安置可以采取实物补偿、货币补偿等方式。
市人民政府应当制定全市统一的补偿安置指引。镇人民政府应当按照全市统一的补偿安置指引以及改造项目实际情况确定补偿方案，并将补偿方案在拟改造土地所属的镇、村、社区、村民小组、居民小组范围内公示至少三十日。
农村集体经济组织及其成员、村民委员会、居民委员会和利害关系人对公布的补偿方案提出异议的，镇人民政府应当认真研究论证，并以适当方式及时反馈处理意见。过半数被征地的农村集体经济组织成员对补偿方案有异议或者镇人民政府认为确有必要的，应当组织召开听证会。听证会的具体程序和后续方案的调整、公布依照法律、法规有关规定执行。
补偿安置一律按照经公布的补偿方案标准执行，任何单位和个人不得擅自提高、降低或者另行补偿。
数量下限 · 「至少三十日」
-/
def check_6f9e7ad19338_18 := floorMet 30
theorem rule_6f9e7ad19338_18 (actual : Nat) : check_6f9e7ad19338_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6f9e7ad19338_18 29, check_6f9e7ad19338_18 30, check_6f9e7ad19338_18 31) = (false, true, true) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第十七条　城市管理综合执法部门在执法活动中应当严格遵守法律、法规、规章的规定，在查处违法行为时，应当全面、客观、公正地进行调查、取证。在调查或者进行检查时，不得少于两名具有行政执法资格的人员，并向当事人或者相关人员出示行政执法证件。
城市管理综合执法人员从事城市管理综合执法活动，应当统一着装、统一标志标识，做到着装整齐、用语规范、举止文明。
数量下限 · 「不得少于两名」
-/
def check_ddb2befdfc25_17 := floorMet 2
theorem rule_ddb2befdfc25_17 (actual : Nat) : check_ddb2befdfc25_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ddb2befdfc25_17 1, check_ddb2befdfc25_17 2, check_ddb2befdfc25_17 3) = (false, true, true) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十七条　对违法广告设施，经调查无法确定设置人的，城市管理综合执法部门和交通运输部门应当在公共媒体以及户外广告设施所在地发布公告，要求设置人在规定期限内接受处理，公告期限不少于十日。设置人未在规定期限内接受处理的，城市管理综合执法部门和交通运输部门应当在公共媒体以及户外广告所在地发布公告，督促设置人限期拆除，公告期限不少于三十日，在公告限定期限内未提出异议或者未自行拆除的，城市管理综合执法部门和交通运输部门可以在办理证据保存手续后予以拆除。
数量下限 · 「不少于十日」
-/
def check_4e484efeb2e1_47 := floorMet 10
theorem rule_4e484efeb2e1_47 (actual : Nat) : check_4e484efeb2e1_47 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_4e484efeb2e1_47 9, check_4e484efeb2e1_47 10, check_4e484efeb2e1_47 11) = (false, true, true) := by decide

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文
第十四条　排放挥发性有机物的企业事业单位和其他生产经营者，应当按照国家和省的有关规定和技术规范在污染物排放口上规范设置监测孔和工作平台，按照排污许可证规定和有关标准、技术规范开展自行监测，建立管理台账，并保存原始监测记录，如实向社会公开污染物排放信息。原始监测记录应当真实、准确、全面，保存时限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_f323c20a92b8_14 := floorMet 5
theorem rule_f323c20a92b8_14 (actual : Nat) : check_f323c20a92b8_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f323c20a92b8_14 4, check_f323c20a92b8_14 5, check_f323c20a92b8_14 6) = (false, true, true) := by decide

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文
第十五条　实行排污许可重点管理的排放挥发性有机物的企业事业单位和其他生产经营者，应当依法安装、使用、维护污染物排放自动监测设备，开展自动监测和监控，并与生态环境部门的监控设备联网，保证自动监测设备正常运行。保存原始监测记录，保存时限不得少于五年。
实行排污许可重点管理的排放挥发性有机物的企业事业单位和其他生产经营者，发现污染物排放自动监测设备传输数据异常，应当及时报告市生态环境部门，并进行检查、修复。市生态环境部门发现污染物排放自动监测设备传输数据异常，应当及时进行调查。
市生态环境部门应当加强对实行排污许可重点管理的排放挥发性有机物的企业事业单位和其他生产经营者的监督性监测，并强化对其自行监测工作的监管。
数量下限 · 「不得少于五年」
-/
def check_f323c20a92b8_15 := floorMet 5
theorem rule_f323c20a92b8_15 (actual : Nat) : check_f323c20a92b8_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f323c20a92b8_15 4, check_f323c20a92b8_15 5, check_f323c20a92b8_15 6) = (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第十六条　业主大会会议组织者应当于会议召开前，将会议意向议题的具体内容向全体业主公示并征求业主和村（居）民委员会意见，并根据业主和村（居）民委员会的意见对议题的具体内容进行修改完善，公示时间不得少于七日。
业主大会会议组织者应当于会议召开十五日前将会议时间、地点、议题和议程在物业管理区域的显著位置公告，并书面通知全体业主。
业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见等形式。
数量下限 · 「不得少于七日」
-/
def check_0c0536d35958_16 := floorMet 7
theorem rule_0c0536d35958_16 (actual : Nat) : check_0c0536d35958_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_0c0536d35958_16 6, check_0c0536d35958_16 7, check_0c0536d35958_16 8) = (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第十八条　投票时业主大会会议组织者应当邀请不少于三名业主担任监票人、计票人，并可以邀请第三方参与监票。无业主担任监票人、计票人的，由村（居）民委员会指定。业主委员会委员和候补委员、业主委员会委员候选人及其近亲属不得担任监票人、计票人。表决结果应当及时向业主公布。镇人民政府（街道办事处）、村（居）民委员会应当加强指导监督。
业主大会会议组织者未按照前款规定统计并公布表决结果的，由镇人民政府（街道办事处）督促改正。拒不改正的，村（居）民委员会应当组织统计并公布统计结果。
数量下限 · 「不少于三名」
-/
def check_0c0536d35958_18 := floorMet 3
theorem rule_0c0536d35958_18 (actual : Nat) : check_0c0536d35958_18 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_0c0536d35958_18 2, check_0c0536d35958_18 3, check_0c0536d35958_18 4) = (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十一条　业主委员会不执行业主大会决定，或者侵害业主合法权益，经镇人民政府（街道办事处）责令限期改正，逾期不改造成严重后果的，镇人民政府（街道办事处）可以向业主大会提议终止业主委员会全体委员职务；涉嫌违法的，移送有关部门依法处理。
业主委员会实行任期制，每届任期不超过五年，可以连选连任，任期届满的，业主委员会自动解散。
镇人民政府（街道办事处）应当在业主委员会任期届满三个月前指导成立换届改选小组，由换届改选小组组织召开业主大会会议选举产生新一届业主委员会。换届改选小组参照筹备组的人员构成组建，并按照筹备组相关规定开展工作。
数量上限 · 「不超过五年」
-/
def check_0c0536d35958_31 := ceilingMet 5
theorem rule_0c0536d35958_31 (actual : Nat) : check_0c0536d35958_31 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_0c0536d35958_31 4, check_0c0536d35958_31 5, check_0c0536d35958_31 6) = (true, true, false) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第五十六条　发生危及房屋使用和人身财产安全的紧急情形，需要立即对房屋共有部分进行维修和更新、改造的，物业服务人应当及时采取应急措施，物业服务人、业主委员会或者物业管理委员会应当按照有关应急维修程序的规定使用住宅专项维修资金。
未成立业主委员会或者物业管理委员会、未聘请物业服务人或者业主委员会、物业服务人未按照前款规定开展各项工作的，应当由村（居）民委员会按照有关规定组织实施。
紧急维修工程竣工验收后，组织维修的单位应当将使用维修资金总额及业主分摊情况在住宅小区内的显著位置和有关部门网站公示，公示时间应当不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_0c0536d35958_56 := floorMet 15
theorem rule_0c0536d35958_56 (actual : Nat) : check_0c0536d35958_56 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_0c0536d35958_56 14, check_0c0536d35958_56 15, check_0c0536d35958_56 16) = (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第五十八条　建设单位或者物业服务人违反本条例第十二条第三款规定，未向筹备组报送资料的，由市住房城乡建设部门责令限期改正；逾期不改正的，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_0c0536d35958_58 := ceilingMet 5000000
theorem rule_0c0536d35958_58 (actual : Nat) : check_0c0536d35958_58 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_0c0536d35958_58 4999999, check_0c0536d35958_58 5000000, check_0c0536d35958_58 5000001) = (true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十八条　驾驶电动自行车上道路行驶，应当符合下列要求：
（一）驾驶人年满十六周岁，没有妨碍安全驾驶的身体缺陷和疾病；
（二）携带行驶证和悬挂号牌；
（三）驾驶人和乘坐人员佩戴安全头盔；
（四）市区道路上不得载人，但安装有固定安全座椅的，可以附载一名身高一点二米以下儿童；其他道路上载人不得超过一人；
（五）载物高度从地面起不得超过一点五米，宽度左右各不得超出车把零点一五米，长度前端不得超出车轮，后端不得超出车身零点三米，并采取加固措施，防止运载物遗洒散落、飘散；
（六）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_005da758baf8_28 := floorMet 16
theorem rule_005da758baf8_28 (actual : Nat) : check_005da758baf8_28 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_005da758baf8_28 15, check_005da758baf8_28 16, check_005da758baf8_28 17) = (false, true, true) := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文
第十条　市文化主管部门、镇人民政府（街道办事处）应当将拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
数量下限 · 「不得少于二十日」
-/
def check_3dc571c50201_10 := floorMet 20
theorem rule_3dc571c50201_10 (actual : Nat) : check_3dc571c50201_10 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_3dc571c50201_10 19, check_3dc571c50201_10 20, check_3dc571c50201_10 21) = (false, true, true) := by decide

end LocalLaw.Supplement
