import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文
第二十二条　向三都澳海域排放陆源污染物，应当严格执行有关规定和标准。
三都澳海域和毗邻三都澳海域的陆域内实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。
三都澳海域和毗邻三都澳海域的陆域内实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录。
数量下限 · 「不得少于五年」
-/
def check_a22f20a4fa58_22 := floorMet 5
theorem rule_a22f20a4fa58_22 (actual : Nat) : check_a22f20a4fa58_22 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a22f20a4fa58_22 4, check_a22f20a4fa58_22 5, check_a22f20a4fa58_22 6) = (false, true, true) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_be098a8d2e5b_27 := moreThanHalf
theorem rule_be098a8d2e5b_27 (total yes : Nat) :
    check_be098a8d2e5b_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_be098a8d2e5b_27 6 3, check_be098a8d2e5b_27 6 4, check_be098a8d2e5b_27 5 3, check_be098a8d2e5b_27 5 6, check_be098a8d2e5b_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文
第三十七条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_be098a8d2e5b_37 := moreThanHalf
theorem rule_be098a8d2e5b_37 (total yes : Nat) :
    check_be098a8d2e5b_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_be098a8d2e5b_37 6 3, check_be098a8d2e5b_37 6 4, check_be098a8d2e5b_37 5 3, check_be098a8d2e5b_37 5 6, check_be098a8d2e5b_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文
第四十五条　专门委员会、常务委员会工作机构负责研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并报省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_be098a8d2e5b_45 := moreThanHalf
theorem rule_be098a8d2e5b_45 (total yes : Nat) :
    check_be098a8d2e5b_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_be098a8d2e5b_45 6 3, check_be098a8d2e5b_45 6 4, check_be098a8d2e5b_45 5 3, check_be098a8d2e5b_45 5 6, check_be098a8d2e5b_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第八条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，生态环境主管部门应当会同教育、公安、住房和城乡建设、城市管理、交通运输等部门对可能产生噪声影响的活动，作出时间和区域的限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_b1ed619d3fc4_8 := leadDifference 7
theorem rule_b1ed619d3fc4_8 (actual : Nat) : check_b1ed619d3fc4_8 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_b1ed619d3fc4_8 6, check_b1ed619d3fc4_8 7, check_b1ed619d3fc4_8 8) = (-1, 0, 1) := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第十四条　幼儿园布局专项规划应当纳入本行政区域控制性详细规划，作为幼儿园建设的法定依据。
幼儿园布局专项规划调整前，任何单位和个人不得擅自将规划预留的幼儿园建设用地挪作他用，不得擅自将已建成的幼儿园改作他用。
因公共利益需要、省以上重大建设工程和幼儿园布局专项规划实施情况评估结果确需变更和修订幼儿园布局专项规划的，应当将变更和修订的内容在本地主要新闻媒体向社会公示，公示时间不得少于三十日，并按照原审批程序报请批准、备案后向社会公布；确需改变幼儿园建设用地用途的，应当按照本条例第七条的规定在相近区域安排相应土地予以置换。
改变已建成的幼儿园建设用地用途的，应做到先安置后征收，安置幼儿园的用地和建筑面积不得少于征收的用地和建筑面积。
数量下限 · 「不得少于三十日」
-/
def check_aa29410bbfca_14 := floorMet 30
theorem rule_aa29410bbfca_14 (actual : Nat) : check_aa29410bbfca_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_aa29410bbfca_14 29, check_aa29410bbfca_14 30, check_aa29410bbfca_14 31) = (false, true, true) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第十八条　大型户外广告设施版面连续空置时间不得超过十日。
鼓励设置人在商业户外广告空置期间发布公益广告。
数量上限 · 「不得超过十日」
-/
def check_8469af3207e6_18 := ceilingMet 10
theorem rule_8469af3207e6_18 (actual : Nat) : check_8469af3207e6_18 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_8469af3207e6_18 9, check_8469af3207e6_18 10, check_8469af3207e6_18 11) = (true, true, false) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第十五条　在道路上驾驶电动自行车应当年满十六周岁，且没有妨碍安全驾驶的身体缺陷和疾病。未成年人驾驶电动自行车不得搭载人员。
未满十六周岁的未成年人驾驶电动自行车的，由公安机关交通管理部门责令其改正并告知其所在学校或者监护人。
成年人驾驶电动自行车只能搭载一名十六周岁以下的未成年人。
年满周岁 · 「年满十六周岁」
-/
def check_1663955cf742_15 := floorMet 16
theorem rule_1663955cf742_15 (actual : Nat) : check_1663955cf742_15 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_1663955cf742_15 15, check_1663955cf742_15 16, check_1663955cf742_15 17) = (false, true, true) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第十七条　互联网租赁电动自行车企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定：
（一）车辆投放区域按照要求设置电子围栏、蓝牙道钉等停车设施；
（二）运营信息接入政府监管平台，车辆投放和租赁等信息按照规定提供给城市管理主管部门；
（三）建立投诉处理机制，及时受理、处理车辆性能、停放秩序等方面的社会投诉举报；
（四）禁止向未满十六周岁未成年人提供车辆服务；
（五）配备必要的管理维护人员，规范车辆调度、停放、回收等管理，及时清理占用道路、绿地等公共场所的车辆；
（六）随车提供安全头盔。
未满周岁 · 「未满十六周岁」
-/
def check_1663955cf742_17 := younger 16
theorem rule_1663955cf742_17 (actual : Nat) : check_1663955cf742_17 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_1663955cf742_17 15, check_1663955cf742_17 16, check_1663955cf742_17 17) = (true, false, false) := by decide

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文
第十条　市、县（市、区）人民政府文化行政主管部门应当会同民族事务部门编制本级畲族文化保护项目名录，畲族文化保护项目名录包括畲族文物保护项目名录和畲族非物质文化遗产代表性项目名录。
拟列入畲族文化保护项目名录的项目应当经评审后予以公示，公示时间不少于二十日。公示期满后，报本级人民政府批准、公布。公布的保护项目名录应当包括项目的名称、类别、保护单位等事项。
对列入畲族非物质文化遗产代表性项目名录的，文化行政主管部门应当组织制定项目保护规划。
数量下限 · 「不少于二十日」
-/
def check_d8a11a7b0d59_10 := floorMet 20
theorem rule_d8a11a7b0d59_10 (actual : Nat) : check_d8a11a7b0d59_10 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_d8a11a7b0d59_10 19, check_d8a11a7b0d59_10 20, check_d8a11a7b0d59_10 21) = (false, true, true) := by decide

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文
第三十五条　违反本条例第二十条规定，在流域内水库从事投饵式网箱养殖以及可能造成水域污染的其他养殖，由县级以上人民政府渔业主管部门责令限期拆除养殖设施，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_7d4f54d272e5_35 := ceilingMet 1000000
theorem rule_7d4f54d272e5_35 (actual : Nat) : check_7d4f54d272e5_35 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_7d4f54d272e5_35 999999, check_7d4f54d272e5_35 1000000, check_7d4f54d272e5_35 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
