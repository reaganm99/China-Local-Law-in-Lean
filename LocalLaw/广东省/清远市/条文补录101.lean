import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第四十二条　物业服务合同一方要求提前终止物业服务合同的，应当提前三个月书面通知对方，并以书面形式告知县级人民政府房地产行政主管部门、街道办事处、乡镇人民政府、居民委员会、村民委员会，同时在物业管理区域显著位置和信息化系统公示三十日以上。
提前量 · 「提前三个月」
-/
def check_5f4a28452e50_42 := leadDifference 3
theorem rule_5f4a28452e50_42 (actual : Nat) : check_5f4a28452e50_42 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_5f4a28452e50_42 2, check_5f4a28452e50_42 3, check_5f4a28452e50_42 4) = (-1, 0, 1) := by decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文
第三十一条　市、英德市人民政府农业农村主管部门应当加强对茶树栽培、种植过程中使用农药、肥料等农业投入品使用的指导和监督管理。
茶园经营者应当严格执行农业投入品使用安全间隔期的规定，不得超范围、超剂量使用农业投入品。禁止在茶叶生产经营过程中使用国家禁止使用的农业投入品以及其他有毒有害物质，保障茶叶质量安全。
茶园经营者应当建立农药、肥料等农业投入品使用记录，如实记录茶园使用农药、肥料的相关信息。记录的保存期限不得少于二年。禁止伪造、篡改相关记录。
数量下限 · 「不得少于二年」
-/
def check_91177504fb57_31 := floorMet 2
theorem rule_91177504fb57_31 (actual : Nat) : check_91177504fb57_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_91177504fb57_31 1, check_91177504fb57_31 2, check_91177504fb57_31 3) = (false, true, true) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第三十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_90a8829823c6_37 := moreThanHalf
theorem rule_90a8829823c6_37 (total yes : Nat) :
    check_90a8829823c6_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90a8829823c6_37 6 3, check_90a8829823c6_37 6 4, check_90a8829823c6_37 5 3, check_90a8829823c6_37 5 6, check_90a8829823c6_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第五十条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_90a8829823c6_50 := moreThanHalf
theorem rule_90a8829823c6_50 (total yes : Nat) :
    check_90a8829823c6_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90a8829823c6_50 6 3, check_90a8829823c6_50 6 4, check_90a8829823c6_50 5 3, check_90a8829823c6_50 5 6, check_90a8829823c6_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第五十一条　常务委员会会议审议修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议报告或者常务委员会有关工作机构的审查报告，由会议对修改地方性法规的决定草案、废止地方性法规的决定草案进行审议。法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_90a8829823c6_51 := moreThanHalf
theorem rule_90a8829823c6_51 (total yes : Nat) :
    check_90a8829823c6_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90a8829823c6_51 6 3, check_90a8829823c6_51 6 4, check_90a8829823c6_51 5 3, check_90a8829823c6_51 5 6, check_90a8829823c6_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第七十条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构作法规解释说明。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_90a8829823c6_70 := moreThanHalf
theorem rule_90a8829823c6_70 (total yes : Nat) :
    check_90a8829823c6_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90a8829823c6_70 6 3, check_90a8829823c6_70 6 4, check_90a8829823c6_70 5 3, check_90a8829823c6_70 5 6, check_90a8829823c6_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第十八条　单位设置建筑垃圾消纳场，应当向所在地的县（市、区）人民政府建筑垃圾主管部门申请办理建筑垃圾处置核准。符合条件的，县（市、区）人民政府建筑垃圾主管部门应当及时核准，并报市人民政府建筑垃圾主管部门备案；不符合条件的，应当书面告知理由。
建筑垃圾临时消纳处置核准的有效期最长为一年。在符合环境保护、安全生产等要求的情况下，临时消纳场需要延续使用的，建设单位应当在有效期届满三十日前向所在地县（市、区）人民政府建筑垃圾主管部门提出延期申请，对符合延期要求的核准延期不超过一年。对不符合延期要求的，应当书面告知理由。
数量上限 · 「最长为一年」
-/
def check_2fe13f818a82_18 := ceilingMet 1
theorem rule_2fe13f818a82_18 (actual : Nat) : check_2fe13f818a82_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2fe13f818a82_18 0, check_2fe13f818a82_18 1, check_2fe13f818a82_18 2) = (true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十六条　在公园、绿地、花坛、道路绿化隔离带进行植树、剪枝等作业时，应当遵守下列规定：
（一）当日清除余土，及时清运枯树和残枝等杂物；
（二）花坛、绿地、树穴周边的土面应当低于边沿侧石；
（三）施肥、移种花草、松土、除草、浇水时不得污染道路。
违反规定的，责令限期改正；逾期不改正的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_e48ce5b602c7_36 := ceilingMet 100000
theorem rule_e48ce5b602c7_36 (actual : Nat) : check_e48ce5b602c7_36 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e48ce5b602c7_36 99999, check_e48ce5b602c7_36 100000, check_e48ce5b602c7_36 100001) = (true, true, false) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第二十四条　生活垃圾处理单位在约定服务期内，不得擅自停业、歇业。确需停业、歇业的，应当提前六个月书面向城市生活垃圾管理主管部门报告。
因突发事由暂停或者在许可期限内需要终止收集、运输、处理等经营活动的，应当按照签订的经营服务协议办理。城市生活垃圾管理主管部门应当立即启动应急预案，确保生活垃圾分类收集、运输、处理正常运行。
提前量 · 「提前六个月」
-/
def check_6192db53dcf2_24 := leadDifference 6
theorem rule_6192db53dcf2_24 (actual : Nat) : check_6192db53dcf2_24 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_6192db53dcf2_24 5, check_6192db53dcf2_24 6, check_6192db53dcf2_24 7) = (-1, 0, 1) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第八条　市、县（市、区）人民政府应当根据村庄规划建设用地需求，明确用地规模和管控要求，在年度土地供应计划中，统筹安排农村集体建设用地和农村村民住宅建设用地的指标。
市、县（市、区）人民政府可以在乡镇国土空间规划和村庄规划中预留不超过百分之五的建设用地机动指标，用于农村村民居住、公共设施、公益事业和农村新产业新业态发展。
比例上限 · 「不超过百分之五」
-/
def check_410b59294965_8 := fractionMax 5 100
theorem rule_410b59294965_8 (total part : Nat) :
    check_410b59294965_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_410b59294965_8 100 4, check_410b59294965_8 100 5, check_410b59294965_8 100 6, check_410b59294965_8 0 0, check_410b59294965_8 100 101) =
    (true, true, false, false, false) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第十条　村庄规划由乡镇人民政府组织编制，经村民委员会依照有关法律规定召开村民会议或者村民代表会议通过后，报请县（市、区）人民政府批准。报送批准的材料中应当附有村民委员会审议意见和村民会议或者村民代表会议通过的决议。
村庄规划编制过程中应当采取各种形式征求和听取农村村民、专家的意见。
村庄规划草案应当于报送批准前予以公告，公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_410b59294965_10 := floorMet 30
theorem rule_410b59294965_10 (actual : Nat) : check_410b59294965_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_410b59294965_10 29, check_410b59294965_10 30, check_410b59294965_10 31) = (false, true, true) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第三十二条　农村村民申请宅基地应当以户为单位，按照以下程序办理：
（一）农村村民向所在村民小组提出宅基地和建房书面申请。村民小组收到申请后，提交村民小组会议讨论，并将申请理由、拟用地位置和面积、拟建房层高和面积、是否符合"一户一宅"等情况在本小组范围内公示，公示时间不得少于五日;
（二）公示无异议或者异议不成立的，村民小组将农村村民申请、村民小组会议记录等材料交村集体经济组织或者村民委员会审查。
（三）村集体经济组织或者村民委员会审查后，将申请使用宅基地的用地申请书、建设用地审批表、户口证明材料（不含分户证明）、村民小组的书面意见，以及村集体经济组织或者村民委员会的书面审查意见等有关材料报送乡镇人民政府;
（四）乡镇人民政府在十五个工作日内进行审批，对符合规划要求的，在五个工作日内核发农村宅基地批准书和乡村建设规划许可证。
涉及占用农用地的，应当依法办理转用审批手续。
数量下限 · 「不得少于五日」
-/
def check_410b59294965_32 := floorMet 5
theorem rule_410b59294965_32 (actual : Nat) : check_410b59294965_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_410b59294965_32 4, check_410b59294965_32 5, check_410b59294965_32 6) = (false, true, true) := by decide

end LocalLaw.Supplement
