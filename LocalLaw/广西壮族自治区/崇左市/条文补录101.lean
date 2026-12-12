import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文
第三条　本条例所称的农村留守儿童是指居住生活在本市农村且父母双方外出务工或者一方外出务工另一方无监护能力，未满十六周岁的未成年人。
未满周岁 · 「未满十六周岁」
-/
def check_7e40c4a6a930_3 := younger 16
theorem rule_7e40c4a6a930_3 (actual : Nat) : check_7e40c4a6a930_3 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_7e40c4a6a930_3 15, check_7e40c4a6a930_3 16, check_7e40c4a6a930_3 17) = (true, false, false) := by decide

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文
第十四条　场内经营者应当遵守下列规定：
（一）在经营场所的显著位置展示营业执照、许可证件等证照，自产食用农产品销售者除外；
（二）如实记录食用农产品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存记录和相关凭证，保存期限不得少于六个月；
（三）实行明码标价、诚信经营，使用经检定合格的计量器具，消费者要求提供购物凭证的，应当予以提供；
（四）不得跨门槛、超摊位、占用公共通道或者区域经营；
（五）不得违反规定张贴、散发、喷涂广告传单，或者实施涂写、刻画、悬挂、堆放、搭盖等行为；
（六）及时清理经营所产生的垃圾、杂物、积水，保持经营场所环境卫生整洁；
（七）经营直接入口食品、熟食制品的，规范使用防尘、防潮、防霉、防蝇、防鼠、防虫等设施和洗涤、消毒等卫生器具，从业人员持有效健康证明并按照食品安全要求规范着装；
（八）从事活禽经营的，在农贸市场开办者指定的活禽区、宰杀区、售卖区存放、宰杀、加工、销售活禽；
（九）遵守消防安全管理规定，落实消防安全自查自改责任；
（十）法律、法规的其他规定。
数量下限 · 「不得少于六个月」
-/
def check_c26643a69b90_14 := floorMet 6
theorem rule_c26643a69b90_14 (actual : Nat) : check_c26643a69b90_14 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_c26643a69b90_14 5, check_c26643a69b90_14 6, check_c26643a69b90_14 7) = (false, true, true) := by decide

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文
第十九条　农贸市场因升级改造等情形需要歇业的，农贸市场开办者应当提前三十日告知场内经营者，并同时向社会公告。
农贸市场需要终止经营的，农贸市场开办者应当提前三个月书面告知所在地县级人民政府商务、市场监督管理部门和场内经营者，并同时向社会公告。
农贸市场终止经营的，县级人民政府应当依法做好农贸市场承接经营的相关工作。
提前量 · 「提前三十日」
-/
def check_c26643a69b90_19 := leadDifference 30
theorem rule_c26643a69b90_19 (actual : Nat) : check_c26643a69b90_19 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_c26643a69b90_19 29, check_c26643a69b90_19 30, check_c26643a69b90_19 31) = (-1, 0, 1) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第二十条　建筑垃圾消纳场在运营期间不得擅自关闭或者拒绝消纳建筑垃圾。
建筑垃圾消纳场容量即将达到原设计容量或者因其他原因无法继续消纳建筑垃圾的，建筑垃圾消纳场业主应当提前三个月书面告知市容环境卫生行政主管部门，由市容环境卫生行政主管部门依法办理注销手续并向社会公告。
提前量 · 「提前三个月」
-/
def check_7f7b2673f39b_20 := leadDifference 3
theorem rule_7f7b2673f39b_20 (actual : Nat) : check_7f7b2673f39b_20 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7f7b2673f39b_20 2, check_7f7b2673f39b_20 3, check_7f7b2673f39b_20 4) = (-1, 0, 1) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第三十条　违反本条例第十五条第二项规定，网箱养殖的，由县级以上人民政府渔业行政主管部门责令改正并限期拆除养殖设施，妨碍航运、行洪的，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_99fabc6ed951_30 := ceilingMet 1000000
theorem rule_99fabc6ed951_30 (actual : Nat) : check_99fabc6ed951_30 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_99fabc6ed951_30 999999, check_99fabc6ed951_30 1000000, check_99fabc6ed951_30 1000001) = (true, true, false) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第三十三条　违反本条例第十六条第二项规定，毁林开垦等破坏植被或者景观的，由县级以上人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_99fabc6ed951_33 := scaledBand 1 5
theorem rule_99fabc6ed951_33 (base paid : Nat) :
    check_99fabc6ed951_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_99fabc6ed951_33 101 100, check_99fabc6ed951_33 101 101, check_99fabc6ed951_33 101 505, check_99fabc6ed951_33 101 506, check_99fabc6ed951_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_95b01c94bf01_29 := moreThanHalf
theorem rule_95b01c94bf01_29 (total yes : Nat) :
    check_95b01c94bf01_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_95b01c94bf01_29 6 3, check_95b01c94bf01_29 6 4, check_95b01c94bf01_29 5 3, check_95b01c94bf01_29 5 6, check_95b01c94bf01_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第四十三条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员审议的意见进行修改，提出法规草案表决稿，由主任会议决定交付常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_95b01c94bf01_43 := moreThanHalf
theorem rule_95b01c94bf01_43 (total yes : Nat) :
    check_95b01c94bf01_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_95b01c94bf01_43 6 3, check_95b01c94bf01_43 6 4, check_95b01c94bf01_43 5 3, check_95b01c94bf01_43 5 6, check_95b01c94bf01_43 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
