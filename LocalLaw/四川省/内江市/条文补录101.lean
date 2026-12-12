import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0ce8f41ab7e1_32 := moreThanHalf
theorem rule_0ce8f41ab7e1_32 (total yes : Nat) :
    check_0ce8f41ab7e1_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0ce8f41ab7e1_32 6 3, check_0ce8f41ab7e1_32 6 4, check_0ce8f41ab7e1_32 5 3, check_0ce8f41ab7e1_32 5 6, check_0ce8f41ab7e1_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文
第五十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0ce8f41ab7e1_51 := moreThanHalf
theorem rule_0ce8f41ab7e1_51 (total yes : Nat) :
    check_0ce8f41ab7e1_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0ce8f41ab7e1_51 6 3, check_0ce8f41ab7e1_51 6 4, check_0ce8f41ab7e1_51 5 3, check_0ce8f41ab7e1_51 5 6, check_0ce8f41ab7e1_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文
第十条　经营者应当遵守农贸市场管理制度，履行下列义务：
（一）履行与市场开办者签订的协议，配合市场开办者按照规定开展食用农产品检测等；
（二）经营者的营业执照和相关许可信息，应当在商位显著位置或者市场开办者指定位置公示；
（三）落实进货查验记录和溯源管理相关义务，记录和凭证保存期限不得少于六个月；
（四）经营直接入口食品及熟食制品的，应规范使用防尘、防蝇、防鼠等设施设备和洗涤、消毒等卫生器具，从业人员应当持有有效健康合格证明并按照规范着装；
（五）遵守安全生产管理规定，不得损坏消防设施、视频安防监控设备等，不得超设计荷载堆放物品、私拉乱接电线或者违规经营、储存、使用易燃易爆物品等行为，配合开展应急培训演练、安全隐患排查处置工作；
（六）服从市场分区经营安排，在指定区域从事经营活动；不违规占道、超摊（店）位界经营或者流动经营；
（七）使用合格的计量器具，不得有掺杂、掺假、以假充真、以次充好等欺诈行为；
（八）保持经营场所整洁卫生，遵守垃圾分类管理规定，不乱泼污水、乱倒垃圾，及时清理经营区域内的各类生活垃圾、建筑垃圾、积水等；
（九）法律、法规和规章规定的其他责任。
数量下限 · 「不得少于六个月」
-/
def check_28c996611771_10 := floorMet 6
theorem rule_28c996611771_10 (actual : Nat) : check_28c996611771_10 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_28c996611771_10 5, check_28c996611771_10 6, check_28c996611771_10 7) = (false, true, true) := by decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文
第七条　城市绿化用地面积占新建、改建、扩建用地总面积的规划指标为：
（一）旧城改造区、城市主干道以及城市商业区的大中型商业和服务设施不低于百分之二十；
（二）工矿区企业不低于百分之二十五；
（三）新开发建设区、大专院校、科研机构和宾馆、饭店、体育场馆大型公共建筑不低于百分之三十，其中，新开发建设区内的居住小区人均公共绿地面积不得低于一平方米；
（四）医院、疗养院不低于百分之三十五；
（五）污染严重的企业、事业单位不低于百分之四十；
（六）城市规划区内的公路、铁路、道路应当按规划和技术规范进行绿化。
除前款各项规定外，其他建设工程，地处城市建成区内的不低于百分之二十五，城市建成区以外的，不低于百分之三十。
比例下限 · 「不低于百分之三十五」
-/
def check_01d02694f337_7 := fractionMin 35 100
theorem rule_01d02694f337_7 (total part : Nat) :
    check_01d02694f337_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_01d02694f337_7 100 34, check_01d02694f337_7 100 35, check_01d02694f337_7 100 36, check_01d02694f337_7 0 0, check_01d02694f337_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文
第十四条　城市快速路、主次干道和景观路种植的行道树应当采用胸径不小于十厘米的树木，其他道路行道树应当采用胸径不小于六厘米的树木。人行道的乔木覆盖率不得低于百分之六十。
已种植的行道树不得随意变更。因特殊原因确需要变更的，按建设审批程序办理变更。
比例下限 · 「不得低于百分之六十」
-/
def check_01d02694f337_14 := fractionMin 60 100
theorem rule_01d02694f337_14 (total part : Nat) :
    check_01d02694f337_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_01d02694f337_14 100 59, check_01d02694f337_14 100 60, check_01d02694f337_14 100 61, check_01d02694f337_14 0 0, check_01d02694f337_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文
第二十六条　违反本条例第十二条第二款规定的，由市、县（市、区）人民政府文物主管部门给予警告，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_6023f0a55c06_26 := ceilingMet 50000
theorem rule_6023f0a55c06_26 (actual : Nat) : check_6023f0a55c06_26 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_6023f0a55c06_26 49999, check_6023f0a55c06_26 50000, check_6023f0a55c06_26 50001) = (true, true, false) := by decide

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文
第二十四条　无法确定违法建设当事人的，城市管理行政执法主管部门或者镇人民政府应当在市、县（市、区）人民政府网站、新闻媒体和违法建设所在地显著位置发布公告，督促当事人限期依法处理，公告期限不得少于六十日。
公告期届满，仍无法确定当事人的，应当依法拆除或者没收。
数量下限 · 「不得少于六十日」
-/
def check_ba3efecb2ba9_24 := floorMet 60
theorem rule_ba3efecb2ba9_24 (actual : Nat) : check_ba3efecb2ba9_24 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_ba3efecb2ba9_24 59, check_ba3efecb2ba9_24 60, check_ba3efecb2ba9_24 61) = (false, true, true) := by decide

end LocalLaw.Supplement
