import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文
第四十条　市人民政府应当在届期内组织越城区人民政府、市有关行政主管部门和专家对古城的保护利用情况进行至少一次检查与评估，检查与评估情况应当向市人民代表大会常务委员会提出专项报告。
数量下限 · 「至少一次」
-/
def check_d94837381a7b_40 := floorMet 1
theorem rule_d94837381a7b_40 (actual : Nat) : check_d94837381a7b_40 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d94837381a7b_40 0, check_d94837381a7b_40 1, check_d94837381a7b_40 2) = (false, true, true) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文
第二十条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1d643f0b43b8_20 := moreThanHalf
theorem rule_1d643f0b43b8_20 (total yes : Nat) :
    check_1d643f0b43b8_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d643f0b43b8_20 6 3, check_1d643f0b43b8_20 6 4, check_1d643f0b43b8_20 5 3, check_1d643f0b43b8_20 5 6, check_1d643f0b43b8_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文
第三十三条　地方性法规案经常务委员会会议第一次审议后，市人民代表大会常务委员会法制工作委员会应当将地方性法规草案及其说明及时发送市人民代表大会代表，各区、县（市）人民代表大会常务委员会，有关机关、组织、基层立法联系点和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明通过绍兴人大网向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经常务委员会主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_1d643f0b43b8_33 := floorMet 20
theorem rule_1d643f0b43b8_33 (actual : Nat) : check_1d643f0b43b8_33 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_1d643f0b43b8_33 19, check_1d643f0b43b8_33 20, check_1d643f0b43b8_33 21) = (false, true, true) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文
第三十八条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_1d643f0b43b8_38 := moreThanHalf
theorem rule_1d643f0b43b8_38 (total yes : Nat) :
    check_1d643f0b43b8_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d643f0b43b8_38 6 3, check_1d643f0b43b8_38 6 4, check_1d643f0b43b8_38 5 3, check_1d643f0b43b8_38 5 6, check_1d643f0b43b8_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第四十条　建设单位、运营单位应当按照有关规定配置灭火、防汛、防爆、防毒、报警、救援、疏散照明、逃生、防护监视等安全设施设备。
运营单位应当加强设施设备的日常检查、养护维修和更新改造，组织专业机构对城市轨道交通关键设施设备进行长期监测。城市轨道交通车站的公共区域及重点部位的视频监控系统应当与公安机关有关系统连接，视频图像信息保存期限不得少于九十日。
数量下限 · 「不得少于九十日」
-/
def check_1cd8e404c84f_40 := floorMet 90
theorem rule_1cd8e404c84f_40 (actual : Nat) : check_1cd8e404c84f_40 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_1cd8e404c84f_40 89, check_1cd8e404c84f_40 90, check_1cd8e404c84f_40 91) = (false, true, true) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第十条　化工、制药、印染、热电等实行排污许可重点管理的企业事业单位和其他生产经营者应当按照国家和省有关规定安装、使用大气污染物排放自动监测设备，并与生态环境主管部门的监控系统联网。监测数据的保存时间不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_94a8a79196ed_10 := floorMet 5
theorem rule_94a8a79196ed_10 (actual : Nat) : check_94a8a79196ed_10 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_94a8a79196ed_10 4, check_94a8a79196ed_10 5, check_94a8a79196ed_10 6) = (false, true, true) := by decide

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文
第二十六条　乡镇人民政府、街道办事处应当加强居家养老服务工作力量，确定至少一名负责养老服务工作的人员，配备与辖区内老年人口数量相适应的养老服务工作辅助人员。
数量下限 · 「至少一名」
-/
def check_289913d1a614_26 := floorMet 1
theorem rule_289913d1a614_26 (actual : Nat) : check_289913d1a614_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_289913d1a614_26 0, check_289913d1a614_26 1, check_289913d1a614_26 2) = (false, true, true) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十九条　在道路两侧以及其他公共场地设置的服务性摊点，应当按照规定的地点、范围、时限经营，并保持经营场地清洁。
违反前款规定的，责令改正，处五十元以下的罚款。
罚款上限 · 「五十元以下的罚款」
-/
def check_a1d6f6b3aecc_19 := ceilingMet 5000
theorem rule_a1d6f6b3aecc_19 (actual : Nat) : check_a1d6f6b3aecc_19 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_a1d6f6b3aecc_19 4999, check_a1d6f6b3aecc_19 5000, check_a1d6f6b3aecc_19 5001) = (true, true, false) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第十条　村庄规划由乡镇人民政府组织编制，报市、县（市）人民政府审批。市、县（市）人民政府可以委托其自然资源和规划部门审批村庄规划。
村庄规划报送审批前，乡镇人民政府应当依法将村庄规划草案在村内予以公告，并采取论证会、听证会或者其他方式征求专家、村民和有关利害关系人的意见。公告期限不少于三十日。
村庄规划草案应当经村民会议或者村民代表会议依照法定程序讨论通过后报送审批。
乡镇人民政府在报送审批时，应当附具村民会议或者村民代表大会讨论意见、通过的决议，以及意见征求采纳情况和理由。
街道办事处管辖的位于城镇开发边界外的村庄，由街道办事处按照本条例规定组织编制村庄规划。
数量下限 · 「不少于三十日」
-/
def check_bdb1d17e94fa_10 := floorMet 30
theorem rule_bdb1d17e94fa_10 (actual : Nat) : check_bdb1d17e94fa_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bdb1d17e94fa_10 29, check_bdb1d17e94fa_10 30, check_bdb1d17e94fa_10 31) = (false, true, true) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十五条　违反本条例第十三条第四款规定，个人在饮用水水源一级保护区烧烤、洗澡、使用洗涤剂洗涤或者有其他可能污染水域的行为，由生态环境行政主管部门责令停止违法行为，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_28af1bb4ab61_35 := ceilingMet 50000
theorem rule_28af1bb4ab61_35 (actual : Nat) : check_28af1bb4ab61_35 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_28af1bb4ab61_35 49999, check_28af1bb4ab61_35 50000, check_28af1bb4ab61_35 50001) = (true, true, false) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十八条　违反本条例第二十五条第二款规定，未按照规定建设等效替代工程或者功能补救工程的，由水行政主管部门责令限期改正；逾期不改正的，处等效替代工程或者功能补救工程的造价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_28af1bb4ab61_38 := scaledBand 1 2
theorem rule_28af1bb4ab61_38 (base paid : Nat) :
    check_28af1bb4ab61_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_28af1bb4ab61_38 101 100, check_28af1bb4ab61_38 101 101, check_28af1bb4ab61_38 101 202, check_28af1bb4ab61_38 101 203, check_28af1bb4ab61_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第九条　按照本条例有关规定必须向全体业主公布、公示、公告的事项，业主大会筹备组、业主大会、业主委员会、物业服务人或者建设单位应当根据职责和规定在物业管理区域内显著位置、物业管理电子信息平台和业主互联网群组等予以发布。公布、公示、公告时间不得少于五个工作日。
数量下限 · 「不得少于五个工作日」
-/
def check_c234ef54cf3c_9 := floorMet 5
theorem rule_c234ef54cf3c_9 (actual : Nat) : check_c234ef54cf3c_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c234ef54cf3c_9 4, check_c234ef54cf3c_9 5, check_c234ef54cf3c_9 6) = (false, true, true) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第三十五条　物业服务合同期限届满前九十日，业主委员会应当组织召开业主大会会议对物业服务人的续聘、另聘作出决定。决定续聘的，业主委员会应当在合同期限届满前与原物业服务人重新签订物业服务合同；决定另聘的，按照本条例第三十一条的规定进行，并提前六十日书面通知原物业服务人，合同另有约定的除外。
物业服务人决定在合同期限届满后不再提供物业服务的，应当在合同期限届满前九十日书面通知业主委员会，同时告知物业所在地县（市、区）住房和城乡建设行政主管部门、街道办事处、乡镇人民政府和居（村）民委员会。合同对通知期限另有约定的，从其约定。
提前量 · 「提前六十日」
-/
def check_c234ef54cf3c_35 := leadDifference 60
theorem rule_c234ef54cf3c_35 (actual : Nat) : check_c234ef54cf3c_35 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_c234ef54cf3c_35 59, check_c234ef54cf3c_35 60, check_c234ef54cf3c_35 61) = (-1, 0, 1) := by decide

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文
第三十条　违反本条例第十四条第一项规定，在地理标志产品绍兴酒酿制中添加工业酶制剂的，由市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；有违法所得的，并处没收违法所得。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_6d4f9e0783da_30 := scaledBand 1 3
theorem rule_6d4f9e0783da_30 (base paid : Nat) :
    check_6d4f9e0783da_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6d4f9e0783da_30 101 100, check_6d4f9e0783da_30 101 101, check_6d4f9e0783da_30 101 303, check_6d4f9e0783da_30 101 304, check_6d4f9e0783da_30 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
