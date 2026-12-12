import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《阜新市互联网租赁自行车投放停放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
原文
第六条　经营者在停车泊位以外区域投放停放互联网租赁自行车的，由市、县住房城乡建设主管部门责令限期改正，情节严重的，可以处以二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_7913bbd32ba7_6 := ceilingMet 2000000
theorem rule_7913bbd32ba7_6 (actual : Nat) : check_7913bbd32ba7_6 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_7913bbd32ba7_6 1999999, check_7913bbd32ba7_6 2000000, check_7913bbd32ba7_6 2000001) = (true, true, false) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d7aad9c26b2b_35 := moreThanHalf
theorem rule_d7aad9c26b2b_35 (total yes : Nat) :
    check_d7aad9c26b2b_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7aad9c26b2b_35 6 3, check_d7aad9c26b2b_35 6 4, check_d7aad9c26b2b_35 5 3, check_d7aad9c26b2b_35 5 6, check_d7aad9c26b2b_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_d7aad9c26b2b_53 := floorMet 15
theorem rule_d7aad9c26b2b_53 (actual : Nat) : check_d7aad9c26b2b_53 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d7aad9c26b2b_53 14, check_d7aad9c26b2b_53 15, check_d7aad9c26b2b_53 16) = (false, true, true) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第五十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿。由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_d7aad9c26b2b_57 := moreThanHalf
theorem rule_d7aad9c26b2b_57 (total yes : Nat) :
    check_d7aad9c26b2b_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7aad9c26b2b_57 6 3, check_d7aad9c26b2b_57 6 4, check_d7aad9c26b2b_57 5 3, check_d7aad9c26b2b_57 5 6, check_d7aad9c26b2b_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第六十三条　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_d7aad9c26b2b_63 := moreThanHalf
theorem rule_d7aad9c26b2b_63 (total yes : Nat) :
    check_d7aad9c26b2b_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7aad9c26b2b_63 6 3, check_d7aad9c26b2b_63 6 4, check_d7aad9c26b2b_63 5 3, check_d7aad9c26b2b_63 5 6, check_d7aad9c26b2b_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第十一条　任何单位和个人不得实施下列有碍市容的行为：
（一）擅自占用街道两侧和公共场地摆摊设点、店外经营、堆放物品的；
（二）临街从事维修、加工等经营活动，未保持作业场所整洁的；
（三）擅自对临街建筑物改建、扩建的；
（四）在房顶搭棚、设架的；
（五）临街的建筑物顶部、外立面、阳台、窗外，吊挂、晾晒或者堆放物品的；
（六）其他有碍市容的行为。
违反前款第一项、第三项规定的，由市容环卫主管部门责令停止违法行为，限期拆除违法设施，或者采取其他补救措施。对非经营性行为，处一百元以上一千元以下罚款；对经营性行为且有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对经营性行为而无违法所得的，处一百元以上一千元以下罚款。违反前款第二项、第五项规定的，由市容环卫主管部门责令改正；对非经营性行为的，处五十元以上一千元以下罚款；对经营性行为的，处五百元以上五千元以下罚款。违反前款第四项规定的，由市容环卫主管部门责令改正，限期拆除违法设施；对非经营性行为的，处五十元以上一千元以下罚款；对经营性行为的，处五百元以上五千元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7e4537d1923e_11 := scaledBand 1 3
theorem rule_7e4537d1923e_11 (base paid : Nat) :
    check_7e4537d1923e_11 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7e4537d1923e_11 101 100, check_7e4537d1923e_11 101 101, check_7e4537d1923e_11 101 303, check_7e4537d1923e_11 101 304, check_7e4537d1923e_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第十二条　市、县人民政府应当组织有关部门加强户外广告和招牌的监督管理，编制户外广告、招牌专项规划，并严格实施。
设置大型户外广告、招牌应当经市容环卫主管部门同意后，按照有关规定办理审批手续。
设置户外广告、招牌应当符合城市容貌标准，保证安全、牢固，并保持其外形整洁、美观。
户外广告、招牌的日常维护与保养由其设置人负责，对陈旧、破损的应当及时更新或者更换，对存在安全隐患的应当立即修复或者拆除。
违反第二款、第四款规定的，由市容环卫主管部门责令停止违法行为，限期拆除违法设施。对非经营性行为，处一百元以上一千元以下罚款；对经营性行为且有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对经营性行为而无违法所得的，处一百元以上一千元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7e4537d1923e_12 := scaledBand 1 3
theorem rule_7e4537d1923e_12 (base paid : Nat) :
    check_7e4537d1923e_12 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7e4537d1923e_12 101 100, check_7e4537d1923e_12 101 101, check_7e4537d1923e_12 101 303, check_7e4537d1923e_12 101 304, check_7e4537d1923e_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文
第十五条　违反本条例规定，在高污染燃料禁燃区内，销售煤炭及其制品等高污染燃料的，由市、县市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_272fcc10bcc2_15 := scaledBand 1 5
theorem rule_272fcc10bcc2_15 (base paid : Nat) :
    check_272fcc10bcc2_15 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_272fcc10bcc2_15 101 100, check_272fcc10bcc2_15 101 101, check_272fcc10bcc2_15 101 505, check_272fcc10bcc2_15 101 506, check_272fcc10bcc2_15 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
