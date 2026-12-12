import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_76a43f957cc2_27 := moreThanHalf
theorem rule_76a43f957cc2_27 (total yes : Nat) :
    check_76a43f957cc2_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_76a43f957cc2_27 6 3, check_76a43f957cc2_27 6 4, check_76a43f957cc2_27 5 3, check_76a43f957cc2_27 5 6, check_76a43f957cc2_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第三十一条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会工作机构应当及时送交有关专门委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_76a43f957cc2_31 := leadDifference 15
theorem rule_76a43f957cc2_31 (actual : Nat) : check_76a43f957cc2_31 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_76a43f957cc2_31 14, check_76a43f957cc2_31 15, check_76a43f957cc2_31 16) = (-1, 0, 1) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第三十九条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送县级人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织、基层立法联系点和专家征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_76a43f957cc2_39 := floorMet 30
theorem rule_76a43f957cc2_39 (actual : Nat) : check_76a43f957cc2_39 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_76a43f957cc2_39 29, check_76a43f957cc2_39 30, check_76a43f957cc2_39 31) = (false, true, true) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第四十六条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_76a43f957cc2_46 := moreThanHalf
theorem rule_76a43f957cc2_46 (total yes : Nat) :
    check_76a43f957cc2_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_76a43f957cc2_46 6 3, check_76a43f957cc2_46 6 4, check_76a43f957cc2_46 5 3, check_76a43f957cc2_46 5 6, check_76a43f957cc2_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第五十六条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会工作机构应当及时将常务委员会公告和法规文本在常务委员会公报、《荆州日报》和荆州人大网上刊登。
在常务委员会公报上刊登的法规文本为标准文本。
数量下限 · 「不得少于六十日」
-/
def check_76a43f957cc2_56 := floorMet 60
theorem rule_76a43f957cc2_56 (actual : Nat) : check_76a43f957cc2_56 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_76a43f957cc2_56 59, check_76a43f957cc2_56 60, check_76a43f957cc2_56 61) = (false, true, true) := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文
第三十六条　违反本条例第六条第（三）项规定，在禁止吸烟的公共场所吸烟的，由卫生部门给予警告，责令改正，拒不改正的，处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_de46115e1705_36 := ceilingMet 5000
theorem rule_de46115e1705_36 (actual : Nat) : check_de46115e1705_36 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_de46115e1705_36 4999, check_de46115e1705_36 5000, check_de46115e1705_36 5001) = (true, true, false) := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文
第二十二条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶人年满十六周岁且无妨碍安全驾驶身体缺陷；
（二）驾驶人、乘坐人均应当佩戴安全头盔；
（三）只准搭载一名十二周岁以下的儿童；搭载学龄前儿童的，应当使用安全座椅；
（四）按照交通信号灯、交通标志标线指示通行，服从交通警察的指挥；
（五）有非机动车道的，应当在非机动车道内行驶；没有非机动车道的，应当靠车行道的右侧行驶；不得逆向行驶；
（六）遇红灯时，在非机动车道停止线或者待驶（转）区内依次等候；没有非机动车道停止线或者待驶（转）区的，在路口停止线以外依次等候；
（七）在非机动车道内行驶最高时速不得超过十五公里；在未设置非机动车道的道路上行驶最高时速不得超过二十五公里；
（八）禁止双手离把、扶身并行、浏览电子设备或者以手持方式接打电话；
（九）禁止驶入城市快速路等路段；
（十）禁止醉酒或者服用国家管制的精神药品、麻醉药品后驾驶电动自行车；
（十一）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_158a42322335_22 := floorMet 16
theorem rule_158a42322335_22 (actual : Nat) : check_158a42322335_22 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_158a42322335_22 15, check_158a42322335_22 16, check_158a42322335_22 17) = (false, true, true) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文
第十二条　长湖保护范围按照保护要求，划分为下列两个区域：
（一）保护区，包括湖堤、湖泊水体、湖盆、湖洲、湖滩、湖心岛、内外平台等。湖泊设计洪水位向外延伸不少于50米的区域划为保护区。有高于设计洪水位高度堤防的，堤防禁脚向外延伸不少于50米的区域划为保护区。
（二）控制区，是指保护区外围沿地表向外延伸不少于500米的区域。
拾桥河、太湖港河、龙会桥河、夏桥河等长湖主要入湖河道的管理范围，有堤防的，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区，两岸堤防及护堤地；无堤防的，其管理范围根据历史最高洪水位或者设计洪水位确定。
市人民政府依法划定长湖保护范围和长湖主要入湖河道管理范围，勘界立桩，向社会公布。
数量下限 · 「不少于500米」
-/
def check_da85bf6c716e_12 := floorMet 500
theorem rule_da85bf6c716e_12 (actual : Nat) : check_da85bf6c716e_12 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_da85bf6c716e_12 499, check_da85bf6c716e_12 500, check_da85bf6c716e_12 501) = (false, true, true) := by decide

end LocalLaw.Supplement
