import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第十七条　农贸市场开办者因市场升级改造、设施维修等情形需要整体暂停经营的，应当提前三十日向社会公示，但是发生突发事件或者不可抗力的除外。
农贸市场终止经营的，农贸市场开办者应当提前三个月书面告知市场监督管理部门和场内经营者，并向社会公示。
提前量 · 「提前三十日」
-/
def check_114f15131365_17 := leadDifference 30
theorem rule_114f15131365_17 (actual : Nat) : check_114f15131365_17 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_114f15131365_17 29, check_114f15131365_17 30, check_114f15131365_17 31) = (-1, 0, 1) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第二十三条　场内经营者应当遵守下列规定：
（一）按照市场管理要求在指定的地点或者区域亮证亮照经营，但是临时销售少量自产农产品、农副产品的农民除外；
（二）履行进货查验义务，如实记录食品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存记录和相关凭证，保存期限不得少于六个月；
（三）经营直接入口食品、熟食制品的，应当规范使用防尘、防潮、防霉、防蝇、防鼠、防虫等设施设备，从业人员持有有效健康合格证明并按照食品安全要求规范着装；
（四）不得超出店（摊）范围扩摊经营、占道经营；
（五）不得擅自悬挂、张贴广告，物品堆放整齐；
（六）及时清理经营所产生的垃圾、杂物、积水等；
（七）诚信经营，实行明码标价，使用合格的计量器具；
（八）遵守合同约定和市场管理制度；
（九）法律、法规的其他规定。
数量下限 · 「不得少于六个月」
-/
def check_114f15131365_23 := floorMet 6
theorem rule_114f15131365_23 (actual : Nat) : check_114f15131365_23 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_114f15131365_23 5, check_114f15131365_23 6, check_114f15131365_23 7) = (false, true, true) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第二十六条　违反本条例第十九条规定，有下列情形之一的，由卫生健康主管部门给予警告，并处三万元以下的罚款。
（一）未按照有关要求定期进行水质常规检测的；
（二）未按规定对水池（箱）清洗消毒，或者清洗消毒后未经具有相应资质的水质检测机构检测合格投入使用的。
罚款上限 · 「三万元以下的罚款」
-/
def check_e378c312b932_26 := ceilingMet 3000000
theorem rule_e378c312b932_26 (actual : Nat) : check_e378c312b932_26 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e378c312b932_26 2999999, check_e378c312b932_26 3000000, check_e378c312b932_26 3000001) = (true, true, false) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第三十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7e25c278474b_35 := moreThanHalf
theorem rule_7e25c278474b_35 (total yes : Nat) :
    check_7e25c278474b_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e25c278474b_35 6 3, check_7e25c278474b_35 6 4, check_7e25c278474b_35 5 3, check_7e25c278474b_35 5 6, check_7e25c278474b_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第五十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员审议的意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，法制委员会应当向全体会议作法规草案修改情况的说明。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_7e25c278474b_50 := moreThanHalf
theorem rule_7e25c278474b_50 (total yes : Nat) :
    check_7e25c278474b_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e25c278474b_50 6 3, check_7e25c278474b_50 6 4, check_7e25c278474b_50 5 3, check_7e25c278474b_50 5 6, check_7e25c278474b_50 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
