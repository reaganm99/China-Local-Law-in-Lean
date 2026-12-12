import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c7b1e84ae1de_16 := moreThanHalf
theorem rule_c7b1e84ae1de_16 (total yes : Nat) :
    check_c7b1e84ae1de_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c7b1e84ae1de_16 6 3, check_c7b1e84ae1de_16 6 4, check_c7b1e84ae1de_16 5 3, check_c7b1e84ae1de_16 5 6, check_c7b1e84ae1de_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第二十八条　在市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过《娄底日报》、娄底人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_c7b1e84ae1de_28 := floorMet 30
theorem rule_c7b1e84ae1de_28 (actual : Nat) : check_c7b1e84ae1de_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c7b1e84ae1de_28 29, check_c7b1e84ae1de_28 30, check_c7b1e84ae1de_28 31) = (false, true, true) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第三十二条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_c7b1e84ae1de_32 := moreThanHalf
theorem rule_c7b1e84ae1de_32 (total yes : Nat) :
    check_c7b1e84ae1de_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c7b1e84ae1de_32 6 3, check_c7b1e84ae1de_32 6 4, check_c7b1e84ae1de_32 5 3, check_c7b1e84ae1de_32 5 6, check_c7b1e84ae1de_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第二十六条　违反本条例第十四条第二款规定，盗伐林木的，由娄星区人民政府林业部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。
滥伐林木的，由娄星区人民政府林业部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_4f09f67f024d_26 := scaledBand 5 10
theorem rule_4f09f67f024d_26 (base paid : Nat) :
    check_4f09f67f024d_26 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_4f09f67f024d_26 101 504, check_4f09f67f024d_26 101 505, check_4f09f67f024d_26 101 1010, check_4f09f67f024d_26 101 1011, check_4f09f67f024d_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文
第十条　乡镇人民政府、村民委员会应当保持乡村道路畅通。
架设电力、通信等线路应当符合村庄规划和安全、整齐、美观的要求。对存在安全隐患、有碍观瞻的线路，运营单位应当及时整治。
在农村发布户外广告，应当遵守有关发布地点和内容的规定。对脱色、破损、陈旧等有碍观瞻和影响安全的户外广告，广告发布者应当及时维修、翻新或者拆除。违反规定发布且广告主、广告发布者不明的户外广告，乡镇人民政府、村民委员会应当组织处理。
农业生产生活用具不得在户外随意堆放。违反规定随意堆放，破坏村容村貌的，由乡镇人民政府责令改正，拒不改正的，处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_27f368b6d440_10 := ceilingMet 20000
theorem rule_27f368b6d440_10 (actual : Nat) : check_27f368b6d440_10 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_27f368b6d440_10 19999, check_27f368b6d440_10 20000, check_27f368b6d440_10 20001) = (true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十二条　违反本条例第二十八条第一款规定，在孙水河河道管理范围或者白马水库管理范围内建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的，由孙水河流域县级以上人民政府水行政主管部门责令纠正违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_eda45f650239_42 := ceilingMet 5000000
theorem rule_eda45f650239_42 (actual : Nat) : check_eda45f650239_42 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_eda45f650239_42 4999999, check_eda45f650239_42 5000000, check_eda45f650239_42 5000001) = (true, true, false) := by decide

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文
第九条　设置大型户外广告，应当办理行政许可手续，设置许可申请由城市管理部门统一受理，按照有关法律、法规的规定办理。
设置大型户外广告，设置人应当向城市管理部门提交下列材料：
（一）设置申请表；
（二）营业执照或者其他主体资格证明文件；
（三）户外广告载体权属证明、载体的所有权人或者管理人同意设置的书面证明；
（四）设置现场的现状图、设计图以及能体现周边景观的彩色效果图；
（五）建造或者制作说明、安全评估报告、安全措施方案；
（六）法律、法规规定的其他材料。
大型户外广告设置许可期限不得超过五年，有效期届满需要继续设置的，设置人应当于期限届满前三十日内向原许可的城市管理部门提出延期申请。临时性大型户外广告设置许可期限最长不得超过一年。
数量上限 · 「不得超过五年」
-/
def check_e8a57e1c866d_9 := ceilingMet 5
theorem rule_e8a57e1c866d_9 (actual : Nat) : check_e8a57e1c866d_9 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e8a57e1c866d_9 4, check_e8a57e1c866d_9 5, check_e8a57e1c866d_9 6) = (true, true, false) := by decide

end LocalLaw.Supplement
