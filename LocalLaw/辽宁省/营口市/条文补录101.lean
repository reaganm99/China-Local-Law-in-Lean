import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文
第三十七条　地方性法规草案经各代表团和有关的专门委员会审议后，由法制委员会根据各代表团和有关的专门委员会的审议意见进行修改，提出地方性法规草案表决稿。
地方性法规草案表决稿经主席团审议通过后，提请市人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0bcc604ae9f4_37 := moreThanHalf
theorem rule_0bcc604ae9f4_37 (total yes : Nat) :
    check_0bcc604ae9f4_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0bcc604ae9f4_37 6 3, check_0bcc604ae9f4_37 6 4, check_0bcc604ae9f4_37 5 3, check_0bcc604ae9f4_37 5 6, check_0bcc604ae9f4_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文
第五十四条　列入常务委员会会议议程的地方性法规案，应当将地方性法规草案及其说明等通过新闻媒体、网络等媒介向社会公布，征求意见，但是经主任会议决定不予公布的除外。向社会公布征求意见的时间不少于十五日。征求意见的情况应当向社会通报。
数量下限 · 「不少于十五日」
-/
def check_0bcc604ae9f4_54 := floorMet 15
theorem rule_0bcc604ae9f4_54 (actual : Nat) : check_0bcc604ae9f4_54 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_0bcc604ae9f4_54 14, check_0bcc604ae9f4_54 15, check_0bcc604ae9f4_54 16) = (false, true, true) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文
第五十八条　地方性法规草案或者草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
过半数 · 「过半数」
-/
def check_0bcc604ae9f4_58 := moreThanHalf
theorem rule_0bcc604ae9f4_58 (total yes : Nat) :
    check_0bcc604ae9f4_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0bcc604ae9f4_58 6 3, check_0bcc604ae9f4_58 6 4, check_0bcc604ae9f4_58 5 3, check_0bcc604ae9f4_58 5 6, check_0bcc604ae9f4_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文
第六十七条　地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过后，报请辽宁省人民代表大会常务委员会批准。
过半数 · 「过半数」
-/
def check_0bcc604ae9f4_67 := moreThanHalf
theorem rule_0bcc604ae9f4_67 (total yes : Nat) :
    check_0bcc604ae9f4_67 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0bcc604ae9f4_67 6 3, check_0bcc604ae9f4_67 6 4, check_0bcc604ae9f4_67 5 3, check_0bcc604ae9f4_67 5 6, check_0bcc604ae9f4_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第四十六条　用户应当按照水表计量的用水量按时交纳水费，城市供水单位应当按期查验水表，收取水费。
未按期交纳水费的用户，由城市供水单位向其发出水费催交通知。用户在接到水费催交通知后在合同约定日期内，无正当理由仍未交纳水费的，城市供水单位提前四十八小时通知后，可以按照合同约定对其停止供水。
用户交纳水费和违约金后，城市供水单位应当在二十四小时内恢复供水。
提前量 · 「提前四十八小时」
-/
def check_32a51c9df1f8_46 := leadDifference 48
theorem rule_32a51c9df1f8_46 (actual : Nat) : check_32a51c9df1f8_46 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_32a51c9df1f8_46 47, check_32a51c9df1f8_46 48, check_32a51c9df1f8_46 49) = (-1, 0, 1) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十三条　凡不符合城市容貌标准、环境卫生标准的建筑物、构筑物或者户外广告等设施，由城市市容和环境卫生执法部门责令有关单位和个人限期改造或者拆除；无法确定其所有人和管理人的，城市市容和环境卫生执法部门应当在公共媒体以及建筑物、构筑物或者设施的所在地发布公告，督促所有权人或者管理人改正违法行为，公告期不少于15日；逾期未改造或者未拆除的，经市、县（市）区人民政府批准，由城市市容和环境卫生执法部门组织强制拆除。
数量下限 · 「不少于15日」
-/
def check_b26aa68bdaf5_13 := floorMet 15
theorem rule_b26aa68bdaf5_13 (actual : Nat) : check_b26aa68bdaf5_13 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b26aa68bdaf5_13 14, check_b26aa68bdaf5_13 15, check_b26aa68bdaf5_13 16) = (false, true, true) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第三十二条　家政服务机构违反本条例第十一条第一项至第三项规定的，由市场监督管理部门责令限期改正；逾期不改正的，处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_fe5edb0236a4_32 := ceilingMet 3000000
theorem rule_fe5edb0236a4_32 (actual : Nat) : check_fe5edb0236a4_32 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_fe5edb0236a4_32 2999999, check_fe5edb0236a4_32 3000000, check_fe5edb0236a4_32 3000001) = (true, true, false) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第十七条　物业管理委员会由业主代表以及辖区街道办事处、乡（镇）人民政府、公安派出所、居（村）民委员会、建设单位代表组成，每届任期不超过三年，人数为七至十三人的单数，其中业主成员不少于百分之五十，由街道办事处或者乡（镇）人民政府在业主中推荐产生。物业管理委员会主任由街道办事处或者乡（镇）人民政府在物业管理委员会成员中指定。
物业管理委员会成员名单应当在物业管理区域内显著位置进行不少于七日的公示。
数量上限 · 「不超过三年」
-/
def check_c3e7ee6c0924_17 := ceilingMet 3
theorem rule_c3e7ee6c0924_17 (actual : Nat) : check_c3e7ee6c0924_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_c3e7ee6c0924_17 2, check_c3e7ee6c0924_17 3, check_c3e7ee6c0924_17 4) = (true, true, false) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第二十六条　物业服务收费应当遵循合理、公开、质价相符的原则。住宅小区前期物业服务收费实行政府指导价，其他物业服务收费实行市场调节价。根据物业服务合同的约定，物业服务费可预收，但预收期限最长不得超过一年。
廉租房、公租房管理部门应当与廉租房、公租房的承租人约定物业服务费的交纳，并告知业主委员会和物业服务人。
物业服务收费管理办法由市发展改革行政主管部门会同市物业行政主管部门依法制定。
数量上限 · 「最长不得超过一年」
-/
def check_c3e7ee6c0924_26 := ceilingMet 1
theorem rule_c3e7ee6c0924_26 (actual : Nat) : check_c3e7ee6c0924_26 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c3e7ee6c0924_26 0, check_c3e7ee6c0924_26 1, check_c3e7ee6c0924_26 2) = (true, true, false) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文
第十三条　辽河老街历史文化街区保护规划报送审批前，编制机关应当向社会公示保护规划草案，公示期不少于30日，采取论证会等方式征求有关部门、专家、利害关系人和社会公众的意见，必要时可以举行听证。保护规划草案涉及房屋征收、土地征用的，应当举行听证。保护规划报送审批文件中应当附意见采纳情况及理由。举行听证的，还应当附听证笔录。
保护规划经依法批准后不得擅自修改，确需修改的，编制机关应当按照规定的权限和程序修改。
数量下限 · 「不少于30日」
-/
def check_02d0249ae2b0_13 := floorMet 30
theorem rule_02d0249ae2b0_13 (actual : Nat) : check_02d0249ae2b0_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_02d0249ae2b0_13 29, check_02d0249ae2b0_13 30, check_02d0249ae2b0_13 31) = (false, true, true) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文
第十七条　在辽河老街历史文化街区核心保护范围内，除新建、扩建必要的基础设施和公共服务设施外，不得进行新建、扩建活动。
新建、扩建必要的基础设施和公共服务设施的，市行政审批主管部门在作出相关许可前，应当征求市文物主管部门的书面意见，并组织专家论证，将审批事项予以公示，征求公众意见，告知利害关系人有要求举行听证的权利，公示时间不得少于20日。利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于20日」
-/
def check_02d0249ae2b0_17 := floorMet 20
theorem rule_02d0249ae2b0_17 (actual : Nat) : check_02d0249ae2b0_17 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_02d0249ae2b0_17 19, check_02d0249ae2b0_17 20, check_02d0249ae2b0_17 21) = (false, true, true) := by decide

end LocalLaw.Supplement
