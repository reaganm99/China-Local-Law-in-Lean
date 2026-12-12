import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文
第三十七条　制定与市场主体生产经营活动密切相关的政策措施，应当进行合法性审查和公平竞争审查，充分听取市场主体、行业协会商会等的意见建议，并按照规定向社会公开征求意见。
相关政策措施应当保持连续性和稳定性，因形势变化或者公共利益需要调整的，应当设置不少于三十日的适应期，为市场主体预留必要的适应调整时间，法律、法规另有规定的除外。
数量下限 · 「不少于三十日」
-/
def check_23826127f011_37 := floorMet 30
theorem rule_23826127f011_37 (actual : Nat) : check_23826127f011_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_23826127f011_37 29, check_23826127f011_37 30, check_23826127f011_37 31) = (false, true, true) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第二十条　公共体育场地设施应当全年向公众开放，开放时间应当与工作时间、学习时间适当错开，并在公休日、法定节假日和学校寒暑假期间延长开放时间。公共体育场地设施因维修、保养、训练、赛事等原因，不能向社会开放或者需要调整开放时间的，应当提前七日向社会公告，涉及天气、安全等紧急情况的除外。
提前量 · 「提前七日」
-/
def check_0bd4a23a317b_20 := leadDifference 7
theorem rule_0bd4a23a317b_20 (actual : Nat) : check_0bd4a23a317b_20 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_0bd4a23a317b_20 6, check_0bd4a23a317b_20 7, check_0bd4a23a317b_20 8) = (-1, 0, 1) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第三十一条　教育、体育主管部门应当组织校园特色体育项目展示活动，组织开展市、县、校三级青少年体育竞赛。
教育部门应当引导学生开展健康有益的体育活动，培养学生体育锻炼兴趣，熟练掌握不少于两项运动技能，促进学生养成终身受益的锻炼习惯。
学校每学年至少举办一次全校性的运动会。应当按照规定开设体育课，不得占用或者变相占用体育课。应当组织开展大课间体育活动，利用课后服务时段开展多种形式的体育运动。中小学生每天综合体育活动时间不低于两小时。义务教育阶段学校每天开设一节体育课，并逐步丰富体育课程内容。
幼儿园应当开展适合幼儿特点的体育活动，增强幼儿身体素质。
学校应当按照国家规定办理校方责任保险，完善校内体育运动意外伤害事故风险防控机制，增强防控风险能力。
数量下限 · 「不低于两小时」
-/
def check_0bd4a23a317b_31 := floorMet 2
theorem rule_0bd4a23a317b_31 (actual : Nat) : check_0bd4a23a317b_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bd4a23a317b_31 1, check_0bd4a23a317b_31 2, check_0bd4a23a317b_31 3) = (false, true, true) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第五十四条　违反本条例规定，公共体育场地设施管理维护责任单位擅自改变场地设施用途的，由体育主管部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，可以处一万元以下的罚款；对负有责任的领导人员和直接责任人员，属于国家工作人员的，依法给予处分。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_0bd4a23a317b_54 := scaledBand 2 5
theorem rule_0bd4a23a317b_54 (base paid : Nat) :
    check_0bd4a23a317b_54 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_0bd4a23a317b_54 101 201, check_0bd4a23a317b_54 101 202, check_0bd4a23a317b_54 101 505, check_0bd4a23a317b_54 101 506, check_0bd4a23a317b_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十九条　在重点管理区，不得放任犬只自行出户，携犬出户应当遵守下列规定:
（一）为犬只佩戴电子标识牌，小型犬只用长度不超过两米的犬绳、犬链牵引，允许饲养的大型犬只用长度不超过一点五米的犬绳、犬链牵引，并为犬只配戴嘴套。
（二）注意避让老年人、残疾人、孕妇和儿童。
（三）携犬乘坐小型出租汽车，应当征得驾驶人同意。
（四）携犬进入电梯间的，应当采取佩戴嘴套，装入犬袋（笼）或者怀抱等预防犬只伤人的措施。
（五）即时清除犬粪。
（六）法律、法规的其他规定。
数量上限 · 「不超过两米」
-/
def check_9ef7b94ca5c5_19 := ceilingMet 2
theorem rule_9ef7b94ca5c5_19 (actual : Nat) : check_9ef7b94ca5c5_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9ef7b94ca5c5_19 1, check_9ef7b94ca5c5_19 2, check_9ef7b94ca5c5_19 3) = (true, true, false) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第二十七条　从事犬只经营活动的，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得将犬只带出饲养场所;
（二）按照本条例的规定对经营的犬只进行免疫接种;
（三）开展业务时，对犬只吠叫应当采取有效措施即时制止，不得干扰他人正常工作和生活;
（四）建立病死犬只处理台账和记录，并至少保存两年;
（五）运送犬只途经重点管理区的，应当将犬只装入犬笼，停留时间不得超过二十四小时。
重点管理区内禁止开办犬类养殖场。
从事犬只诊疗活动的，应当遵守本条第一款第三项、第四项规定。
数量上限 · 「不得超过二十四小时」
-/
def check_9ef7b94ca5c5_27 := ceilingMet 24
theorem rule_9ef7b94ca5c5_27 (actual : Nat) : check_9ef7b94ca5c5_27 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_9ef7b94ca5c5_27 23, check_9ef7b94ca5c5_27 24, check_9ef7b94ca5c5_27 25) = (true, true, false) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_797c8ad1598d_29 := moreThanHalf
theorem rule_797c8ad1598d_29 (total yes : Nat) :
    check_797c8ad1598d_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797c8ad1598d_29 6 3, check_797c8ad1598d_29 6 4, check_797c8ad1598d_29 5 3, check_797c8ad1598d_29 5 6, check_797c8ad1598d_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文
第四十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_797c8ad1598d_45 := moreThanHalf
theorem rule_797c8ad1598d_45 (total yes : Nat) :
    check_797c8ad1598d_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797c8ad1598d_45 6 3, check_797c8ad1598d_45 6 4, check_797c8ad1598d_45 5 3, check_797c8ad1598d_45 5 6, check_797c8ad1598d_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文
第五十七条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本条例第五章的有关规定。
过半数 · 「过半数」
-/
def check_797c8ad1598d_57 := moreThanHalf
theorem rule_797c8ad1598d_57 (total yes : Nat) :
    check_797c8ad1598d_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797c8ad1598d_57 6 3, check_797c8ad1598d_57 6 4, check_797c8ad1598d_57 5 3, check_797c8ad1598d_57 5 6, check_797c8ad1598d_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第二十二条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位或者个人在报送有关部门批准或者核准前，应当向城乡规划主管部门依法申请核发建设项目选址意见书。
选址意见书有效期为一年。有效期满未取得批准或者核准文件的，建设单位或者个人应当在有效期届满三十日前向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定的期限内未取得批准或者核准文件的，建设项目选址意见书自行失效。
数量上限 · 「不得超过一年」
-/
def check_4a91a1a6dd0d_22 := ceilingMet 1
theorem rule_4a91a1a6dd0d_22 (actual : Nat) : check_4a91a1a6dd0d_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4a91a1a6dd0d_22 0, check_4a91a1a6dd0d_22 1, check_4a91a1a6dd0d_22 2) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第二十七条　建设单位或者个人在取得土地使用权权属证明前，应当向城乡规划主管部门申请核发建设用地规划许可证。
建设单位或者个人应当自建设用地规划许可证核发之日起一年内，取得建设项目土地使用权权属证明。一年内未取得土地使用权权属证明的，建设单位或者个人应当在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得土地使用权权属证明的，建设用地规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_4a91a1a6dd0d_27 := ceilingMet 1
theorem rule_4a91a1a6dd0d_27 (actual : Nat) : check_4a91a1a6dd0d_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4a91a1a6dd0d_27 0, check_4a91a1a6dd0d_27 1, check_4a91a1a6dd0d_27 2) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第二十八条　因建设活动需要临时使用土地的，应当取得市、县城乡规划主管部门核发的临时建设用地规划许可证，并依法办理临时用地批准手续。
临时用地使用期限不得超过两年。确需延期使用的，建设单位或者个人应当在使用期满三十日前向原核发机关申请延期，经批准可以延期两次，每次期限不得超过一年。
数量上限 · 「不得超过两年」
-/
def check_4a91a1a6dd0d_28 := ceilingMet 2
theorem rule_4a91a1a6dd0d_28 (actual : Nat) : check_4a91a1a6dd0d_28 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4a91a1a6dd0d_28 1, check_4a91a1a6dd0d_28 2, check_4a91a1a6dd0d_28 3) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第二十九条　在国有土地上进行各类建设项目新建、改建、扩建活动，应当按照下列规定办理建设工程规划许可证：
（一）建设单位或者个人持建设用地规划许可证、土地使用权权属证明、标明建设项目用地范围的地形图等材料，向城乡规划主管部门提出建设工程规划许可申请。
（二）城乡规划主管部门依据控制性详细规划和建设用地规划条件，提出建设工程规划设计要求。建设单位或者个人依据规划设计要求提交建设工程设计方案；除工业、仓储、物流、基础设施类建设项目和可规划建设用地面积三公顷以下的建设项目外，其他建设项目应当同时提交修建性详细规划。
（三）城乡规划主管部门审核建设工程设计方案、修建性详细规划，对符合规划设计要求的，核发建设工程规划许可证。
建设工程规划许可证应当载明建设项目位置、建设规模和使用功能等内容，并附经审定的建设工程设计方案、修建性详细规划。
建设单位或者个人应当自建设工程规划许可证核发之日起一年内，取得建筑工程施工许可证。一年内未取得建筑工程施工许可证的，建设单位或者个人应当在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得建筑工程施工许可证的，建设工程规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_4a91a1a6dd0d_29 := ceilingMet 1
theorem rule_4a91a1a6dd0d_29 (actual : Nat) : check_4a91a1a6dd0d_29 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4a91a1a6dd0d_29 0, check_4a91a1a6dd0d_29 1, check_4a91a1a6dd0d_29 2) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第三十条　严格控制临时建设。确需在国有土地上进行临时建设的，应当向市、县城乡规划主管部门申请核发临时建设工程规划许可证。临时建设影响控制性详细规划的实施以及交通、市容、安全等的，不得办理临时建设工程规划许可证。
临时建设工程使用期限不得超过两年。确需延期使用的，建设单位或者个人应当在使用期满三十日前向原核发机关申请延期，经批准可以延期两次，每次期限不得超过一年。
数量上限 · 「不得超过两年」
-/
def check_4a91a1a6dd0d_30 := ceilingMet 2
theorem rule_4a91a1a6dd0d_30 (actual : Nat) : check_4a91a1a6dd0d_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4a91a1a6dd0d_30 1, check_4a91a1a6dd0d_30 2, check_4a91a1a6dd0d_30 3) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第三十三条　在乡、村庄规划区内进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设的，建设单位或者个人应当向乡（镇）人民政府或者街道办事处提出申请，由乡（镇）人民政府或者街道办事处报市、县城乡规划主管部门核发乡村建设规划许可证。
在乡、村庄规划区内使用原有宅基地进行农村村民住宅建设的，建设单位或者个人应当向乡（镇）人民政府或者街道办事处提出申请，经审核符合条件的，由市、县城乡规划主管部门或者其委托的乡（镇）人民政府核发乡村建设规划许可证。
建设单位或者个人应当自乡村建设规划许可证核发之日起一年内，取得建设项目施工许可证。一年内未取得施工许可证的，建设单位或者个人应当在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得施工许可证的，乡村建设规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_4a91a1a6dd0d_33 := ceilingMet 1
theorem rule_4a91a1a6dd0d_33 (actual : Nat) : check_4a91a1a6dd0d_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4a91a1a6dd0d_33 0, check_4a91a1a6dd0d_33 1, check_4a91a1a6dd0d_33 2) = (true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第四十一条　城乡规划主管部门、城市管理执法部门或者乡（镇）人民政府对城乡规划的实施情况进行监督检查时，有权采取下列措施：
（一）要求有关单位和人员提供与监督事项有关的文件、资料；
（二）要求有关单位和人员就监督事项涉及的问题作出解释和说明；
（三）根据需要进入现场进行勘测；
（四）责令有关单位和人员停止违反有关城乡规划法律、法规的行为。
执法人员履行前款规定的监督检查职责，应当不少于两人并出示执法证件。被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
数量下限 · 「不少于两人」
-/
def check_4a91a1a6dd0d_41 := floorMet 2
theorem rule_4a91a1a6dd0d_41 (actual : Nat) : check_4a91a1a6dd0d_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4a91a1a6dd0d_41 1, check_4a91a1a6dd0d_41 2, check_4a91a1a6dd0d_41 3) = (false, true, true) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第四十六条　二次供水设施管理单位应当保证二次供水设施正常运行，保证水质、水压符合国家规定标准，在设施发生故障时，应当立即进行抢修。
因计划检修、清洗消毒或者工程施工等原因需停止供水时，二次供水设施管理单位应当提前二十四小时通知用户。因突发事故不能提前通知的，应当在抢修的同时通知用户。
提前量 · 「提前二十四小时」
-/
def check_b2664fadfd5f_46 := leadDifference 24
theorem rule_b2664fadfd5f_46 (actual : Nat) : check_b2664fadfd5f_46 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_b2664fadfd5f_46 23, check_b2664fadfd5f_46 24, check_b2664fadfd5f_46 25) = (-1, 0, 1) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第二十四条　城镇道路的养护、保洁单位，应当保持道路路面的完好、整洁。发现路面损坏时，应当及时组织修复；发现路面有杂物时，应当立即清理。
设置各种井盖、沟盖、雨箅等设施，应当符合国家规定的质量标准和技术规范，产权单位或者管理单位采取必要措施，保持其完好、正位。产权单位或者管理单位对城镇道路上设置的各种井盖、沟盖、雨箅等设施，每日巡查不少于一次。发现或者得知井盖、沟盖、雨箅等设施丢失、破损或者移位时，应当在半小时内设置警示标志，并在二十四小时内补装、更换或者正位；未及时补装、更换或者正位的，应当采取安全防护措施。
数量下限 · 「不少于一次」
-/
def check_3d281de1720f_24 := floorMet 1
theorem rule_3d281de1720f_24 (actual : Nat) : check_3d281de1720f_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3d281de1720f_24 0, check_3d281de1720f_24 1, check_3d281de1720f_24 2) = (false, true, true) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第二十五条　储油库、加油站、油罐车等应当配套安装油气回收装置并确保正常使用，其所有者或者经营者应当进行挥发性有机物泄漏定期检测；属于特种设备的，应当按照有关规定进行定期检测。
危化品运输车辆的所有者或者经营者应当到具有污染物处理能力的机构对常压罐体进行清洗（置换）作业并记录，不得随意排放，污染大气。清洗（置换）机构应当将废气、废水等污染物集中处理，并建立台账。清洗（置换）记录和台账保存期限不少于一年。生态环境主管部门和交通运输主管部门应当根据各自职责加强监督检查。
数量下限 · 「不少于一年」
-/
def check_68710c08cc61_25 := floorMet 1
theorem rule_68710c08cc61_25 (actual : Nat) : check_68710c08cc61_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_68710c08cc61_25 0, check_68710c08cc61_25 1, check_68710c08cc61_25 2) = (false, true, true) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域。但是，水田以及用于养殖的人工的水域和滩涂除外。
河流、湖泊、海域等的湿地保护、利用、修复以及相关管理活动，还应当适用有关法律、法规的规定。
数量上限 · 「不超过六米」
-/
def check_68bcc2768834_3 := ceilingMet 6
theorem rule_68bcc2768834_3 (actual : Nat) : check_68bcc2768834_3 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_68bcc2768834_3 5, check_68bcc2768834_3 6, check_68bcc2768834_3 7) = (true, true, false) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文
第二十七条　建设项目确需临时占用湿地的，用地单位或者个人应当按照有关法律、法规的规定办理相关手续。
临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_68bcc2768834_27 := ceilingMet 2
theorem rule_68bcc2768834_27 (actual : Nat) : check_68bcc2768834_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_68bcc2768834_27 1, check_68bcc2768834_27 2, check_68bcc2768834_27 3) = (true, true, false) := by decide

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文
第六十条　违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成柽柳林木毁坏的，由自然资源和规划部门责令停止违法行为，限期在原地或者异地补种毁坏株数二倍以上三倍以下的树木，可以处毁坏林木价值三倍以上五倍以下的罚款；造成柽柳林地毁坏的，由自然资源和规划部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用二倍以上三倍以下的罚款。在柽柳封育区内进行放牧、割草、砍柴、毁苗、采挖树兜或者其他破坏植被行为的，由自然资源和规划部门责令停止违法行为，补种毁坏株数二倍以上三倍以下的树木；造成损失的，依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_5658314f30bb_60 := scaledBand 3 5
theorem rule_5658314f30bb_60 (base paid : Nat) :
    check_5658314f30bb_60 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_5658314f30bb_60 101 302, check_5658314f30bb_60 101 303, check_5658314f30bb_60 101 505, check_5658314f30bb_60 101 506, check_5658314f30bb_60 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
