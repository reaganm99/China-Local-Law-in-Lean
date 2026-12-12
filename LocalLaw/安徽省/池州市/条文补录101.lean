import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1f3ec6511c3a_13 := moreThanHalf
theorem rule_1f3ec6511c3a_13 (total yes : Nat) :
    check_1f3ec6511c3a_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1f3ec6511c3a_13 6 3, check_1f3ec6511c3a_13 6 4, check_1f3ec6511c3a_13 5 3, check_1f3ec6511c3a_13 5 6, check_1f3ec6511c3a_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第十六条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_1f3ec6511c3a_16 := moreThanHalf
theorem rule_1f3ec6511c3a_16 (total yes : Nat) :
    check_1f3ec6511c3a_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1f3ec6511c3a_16 6 3, check_1f3ec6511c3a_16 6 4, check_1f3ec6511c3a_16 5 3, check_1f3ec6511c3a_16 5 6, check_1f3ec6511c3a_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第二十六条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_1f3ec6511c3a_26 := moreThanHalf
theorem rule_1f3ec6511c3a_26 (total yes : Nat) :
    check_1f3ec6511c3a_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1f3ec6511c3a_26 6 3, check_1f3ec6511c3a_26 6 4, check_1f3ec6511c3a_26 5 3, check_1f3ec6511c3a_26 5 6, check_1f3ec6511c3a_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文
第二十一条　市和县、区人民政府应当建立健全重大经济决策主动向市场主体问计求策以及市场主体参与涉企政策制定协商、听证的机制，畅通政商信息交流快捷渠道。
制定与市场主体生产经营活动密切相关的规章、行政规范性文件，应当广泛征求市场主体、行业协会商会等方面的意见，并建立健全意见采纳反馈机制。向社会公开征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_61756dabb70e_21 := floorMet 30
theorem rule_61756dabb70e_21 (actual : Nat) : check_61756dabb70e_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_61756dabb70e_21 29, check_61756dabb70e_21 30, check_61756dabb70e_21 31) = (false, true, true) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第二十一条　业主委员会任期由业主大会议事规则确定，每届任期一般不超过五年，委员可以连选连任。
业主委员会任期届满的九十日以前，应当召开业主大会会议进行业主委员会的换届选举；逾期未换届的，街道办事处、乡镇人民政府应当责令其限期组织换届选举；逾期仍未组织的，可以由居民委员会、村民委员会在街道办事处、乡镇人民政府的指导和监督下，组织换届选举。换届筹备组参照首次业主大会人员组成。
业主委员会不依法履行职责逾期不改正或者不能正常履行职责或者委员实际不足总人数半数的，业主可以依法提议召开业主大会会议重新选举，街道办事处、乡镇人民政府应当予以指导和协助。
数量上限 · 「不超过五年」
-/
def check_d5f2004d02a6_21 := ceilingMet 5
theorem rule_d5f2004d02a6_21 (actual : Nat) : check_d5f2004d02a6_21 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d5f2004d02a6_21 4, check_d5f2004d02a6_21 5, check_d5f2004d02a6_21 6) = (true, true, false) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第二十四条　物业管理委员会组织业主依法决定有关共有和共同管理权利的重大事项，推进成立业主大会、选举业主委员会。
物业管理委员会临时代替业主委员会开展工作，存续期限一般不超过三年。业主委员会选举产生后，物业管理委员会按照规定办理移交手续后解散。
数量上限 · 「不超过三年」
-/
def check_d5f2004d02a6_24 := ceilingMet 3
theorem rule_d5f2004d02a6_24 (actual : Nat) : check_d5f2004d02a6_24 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d5f2004d02a6_24 2, check_d5f2004d02a6_24 3, check_d5f2004d02a6_24 4) = (true, true, false) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第四十三条　物业服务企业已经按照约定和有关规定提供服务的，业主不得以未接受或者无需接受有关物业服务为由拒绝支付物业服务费。
业主违反约定逾期不支付物业服务费的，物业服务企业可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务企业可以提起诉讼或者申请仲裁。
物业服务企业不得采取停止供电、供水、供热、供燃气等方式催缴物业服务费。
业主与物业服务企业未约定预收物业服务费期限的，预收期限不得超过六个月。双方另有约定的除外，但是约定的期限不得超过物业服务合同期限。
数量上限 · 「不得超过六个月」
-/
def check_d5f2004d02a6_43 := ceilingMet 6
theorem rule_d5f2004d02a6_43 (actual : Nat) : check_d5f2004d02a6_43 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d5f2004d02a6_43 5, check_d5f2004d02a6_43 6, check_d5f2004d02a6_43 7) = (true, true, false) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第九条　住宅电梯土建工程应当符合建设工程质量要求，并达到电梯机房隔热通风防尘、底坑防潮防水等安全技术规范的标准。有防水要求的土建工程，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
建设单位应当组织设计、施工、监理、电梯安装等单位对住宅电梯土建工程排水、渗水等情况进行现场查验，查验合格后方可安装电梯。
建设单位应当按照国家有关规范对电梯安装工程质量组织验收，实现井道、轿厢内移动通信信号全覆盖，配备温度调节装置、故障监测系统以及符合规定的公共安全视频监控设施。
数量下限 · 「不得少于五年」
-/
def check_2f5904455293_9 := floorMet 5
theorem rule_2f5904455293_9 (actual : Nat) : check_2f5904455293_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_2f5904455293_9 4, check_2f5904455293_9 5, check_2f5904455293_9 6) = (false, true, true) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第十一条　在本市范围内使用的住宅电梯，制造单位或者销售单位承担主要部件和安全保护装置质量保修责任的期限，自安装监督检验合格之日起不得少于五年。在质量保修期限内，出现质量问题的，制造单位应当负责免费修理或者更换。
数量下限 · 「不得少于五年」
-/
def check_2f5904455293_11 := floorMet 5
theorem rule_2f5904455293_11 (actual : Nat) : check_2f5904455293_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_2f5904455293_11 4, check_2f5904455293_11 5, check_2f5904455293_11 6) = (false, true, true) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第四十条　违反本条例第三十二条规定，在重点管理区内从事犬类经营性养殖活动的，由公安部门予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款 。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_97f30cab418c_40 := scaledBand 3 5
theorem rule_97f30cab418c_40 (base paid : Nat) :
    check_97f30cab418c_40 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_97f30cab418c_40 101 302, check_97f30cab418c_40 101 303, check_97f30cab418c_40 101 505, check_97f30cab418c_40 101 506, check_97f30cab418c_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文
第十七条　供水单位应当保证供水设施的正常运转，保持不间断供水，无正当理由不得随意停水或者降压供水。
因工程施工、设备检修和工程维护等原因确需临时停止供水的，供水单位应当提前二十四小时将停水时间、预计恢复供水时间和注意事项等告知用水户，并向所在地水行政主管部门备案。
因旱涝等自然灾害或者公共卫生等突发事件不能正常供水的，供水单位应当立即报告所在地水行政主管部门和乡镇人民政府、街道办事处，及时告知用水户，并采取应急供水措施保障用水户基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_6ff258f3d1be_17 := leadDifference 24
theorem rule_6ff258f3d1be_17 (actual : Nat) : check_6ff258f3d1be_17 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_6ff258f3d1be_17 23, check_6ff258f3d1be_17 24, check_6ff258f3d1be_17 25) = (-1, 0, 1) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第二十条　农村村民住房建设一般不超过三层，房屋檐口高度不超过十米，每户建筑面积不超过三百平方米。
农村村民建设住房属于限额以上工程的，住房建设应当符合工程建设强制性标准，其质量安全管理按照国家规定执行。
数量上限 · 「不超过十米」
-/
def check_ae117bee136b_20 := ceilingMet 10
theorem rule_ae117bee136b_20 (actual : Nat) : check_ae117bee136b_20 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_ae117bee136b_20 9, check_ae117bee136b_20 10, check_ae117bee136b_20 11) = (true, true, false) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第二十三条　经批准建房的村民，自申请批准之日起，应当在一年内开工建设。需要延期的，应当在期限届满三十日前向发证机关提出延期申请，延长期限不得超过六个月。逾期未申请或者申请未获批准的，农村宅基地批准书和乡村建设规划许可证自行失效。
数量上限 · 「不得超过六个月」
-/
def check_ae117bee136b_23 := ceilingMet 6
theorem rule_ae117bee136b_23 (actual : Nat) : check_ae117bee136b_23 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ae117bee136b_23 5, check_ae117bee136b_23 6, check_ae117bee136b_23 7) = (true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第二十条　河道采砂许可证的有效期限不得超过一年。
市或者县、区人民政府水行政主管部门应当将颁发河道采砂许可证的情况即时公告。
数量上限 · 「不得超过一年」
-/
def check_5d04df693b27_20 := ceilingMet 1
theorem rule_5d04df693b27_20 (actual : Nat) : check_5d04df693b27_20 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_5d04df693b27_20 0, check_5d04df693b27_20 1, check_5d04df693b27_20 2) = (true, true, false) := by decide

end LocalLaw.Supplement
