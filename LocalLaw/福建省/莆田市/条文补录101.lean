import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文
第六条　市、县教育主管部门应当会同本级城乡规划和国土资源主管部门，组织编制中小学校、幼儿园布局专项规划，经本级人民政府批准后，报同级人民代表大会常务委员会备案。
市、县教育主管部门应当会同本级城乡规划和国土资源主管部门，至少每三年组织一次对布局专项规划实施情况进行评估，提出评估报告。评估报告作为修订布局专项规划的主要依据。
任何单位和个人不得擅自变更布局专项规划。因公共利益需要和评估结果确需变更和修订的，应当采取座谈会、论证会或者听证会等方式听取公众和专家意见，并将变更和修订的依据、规划文本的主要内容以及图纸等向社会公示，公示时间不得少于三十日，按照原审批程序报请批准、备案后向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_cd641ea89486_6 := floorMet 30
theorem rule_cd641ea89486_6 (actual : Nat) : check_cd641ea89486_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_cd641ea89486_6 29, check_cd641ea89486_6 30, check_cd641ea89486_6 31) = (false, true, true) := by decide

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文
第十条　规划预留的中小学校、幼儿园建设用地，城乡规划主管部门和国土资源主管部门应当核定建设用地位置和界线，任何单位和个人不得擅自改变用途，不得侵占其界线范围内的土地。
因省以上重点工程、城市基础设施建设确需改变的，由城乡规划主管部门、国土资源主管部门会同教育主管部门按规定调整，并安排不少于原中小学校、幼儿园建设用地有效面积的土地予以调整，调整的土地位置应当符合国家和省规定的服务半径、选址等要求，并依法报批。
确需临时使用中小学校、幼儿园规划用地的，应当征得教育主管部门同意，并依法办理有关手续。中小学校、幼儿园需要用地时，建设单位或者个人应当自行拆除临时建设并清理场地，无偿退还临时用地。临时使用中小学校、幼儿园规划用地一般不得超过两年。
数量上限 · 「不得超过两年」
-/
def check_cd641ea89486_10 := ceilingMet 2
theorem rule_cd641ea89486_10 (actual : Nat) : check_cd641ea89486_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_cd641ea89486_10 1, check_cd641ea89486_10 2, check_cd641ea89486_10 3) = (true, true, false) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
交付市人民代表大会全体会议表决未获通过的法规案，提案人可以按照本条例规定的程序重新提出，由主席团决定是否列入会议议程，提请市人民代表大会会议审议。
过半数 · 「过半数」
-/
def check_2653133ec44d_27 := moreThanHalf
theorem rule_2653133ec44d_27 (total yes : Nat) :
    check_2653133ec44d_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2653133ec44d_27 6 3, check_2653133ec44d_27 6 4, check_2653133ec44d_27 5 3, check_2653133ec44d_27 5 6, check_2653133ec44d_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文
第三十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
交付常务委员会全体会议表决未获得通过的法规案，提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主任会议决定是否列入会议议程。
过半数 · 「过半数」
-/
def check_2653133ec44d_38 := moreThanHalf
theorem rule_2653133ec44d_38 (total yes : Nat) :
    check_2653133ec44d_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2653133ec44d_38 6 3, check_2653133ec44d_38 6 4, check_2653133ec44d_38 5 3, check_2653133ec44d_38 5 6, check_2653133ec44d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文
第十五条　市、区人民政府应当建立城市内河常态化清淤和应急清淤机制，定期组织水行政、住房和城乡建设、生态环境、城市管理、农业农村等主管部门，对城市内河进行清淤疏浚，清淤频率每五年不少于一次，保持水体通畅；遇到暴雨、洪水等紧急情况，应当实时对城市内河进行清淤疏浚。
清淤底泥应当按照有关规定妥善处置，防止造成二次污染。
数量下限 · 「不少于一次」
-/
def check_af721c0a1854_15 := floorMet 1
theorem rule_af721c0a1854_15 (actual : Nat) : check_af721c0a1854_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_af721c0a1854_15 0, check_af721c0a1854_15 1, check_af721c0a1854_15 2) = (false, true, true) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文
第九条　各类建设项目应当合理安排附属绿地，附属绿地面积占建设项目用地面积的比例应当符合下列标准：
（一）新建区居住类建设项目不低于百分之三十；
（二）新建区主干道不低于百分之二十；
（三）新建区公共管理与服务设施类建设项目不低于百分之三十五；
（四）旧城改造区和新建区其他类建设项目由市人民政府按照不低于国家和省有关标准确定具体比例。
历史文化街区、名镇、名村、传统村落和文物保护单位、历史建筑、传统风貌建筑保护范围内的规划建设活动，不得减少原有的绿地面积。
比例下限 · 「不低于百分之二十」
-/
def check_11ff289ebeb2_9 := fractionMin 20 100
theorem rule_11ff289ebeb2_9 (total part : Nat) :
    check_11ff289ebeb2_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_11ff289ebeb2_9 100 19, check_11ff289ebeb2_9 100 20, check_11ff289ebeb2_9 100 21, check_11ff289ebeb2_9 0 0, check_11ff289ebeb2_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文
第二条　本市行政区域内的山体规划、保护、利用、监督管理等活动，适用本条例。
本条例所称的山体是指主峰与谷底之间相对高度不低于三十米的自然山脉、山地、丘陵。
本条例所称的山体保护是指对山体的自然资源、人文景观、生态环境实施保护。
数量下限 · 「不低于三十米」
-/
def check_d4e72af1d765_2 := floorMet 30
theorem rule_d4e72af1d765_2 (actual : Nat) : check_d4e72af1d765_2 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d4e72af1d765_2 29, check_d4e72af1d765_2 30, check_d4e72af1d765_2 31) = (false, true, true) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第二十八条　违反本条例第九条第一款规定，采砂船舶（机具）擅自在湄洲岛海域内滞留或者停靠的，责令改正，并处三万元罚款。
在湄洲岛海域内开采海砂或者在沙滩采砂的，责令停止违法行为，没收违法所得，并处十万元罚款；构成犯罪的，依法追究刑事责任。
违反本条例第九条第三款规定，擅自在海底管道保护区内抛锚或者从事其他破坏通道安全的海上作业的，责令改正，停止海上作业，并处一万元以下罚款；造成海底管道及附属保护设施损害的，应当依法承担赔偿责任。
罚款上限 · 「一万元以下罚款」
-/
def check_684a47b083b5_28 := ceilingMet 1000000
theorem rule_684a47b083b5_28 (actual : Nat) : check_684a47b083b5_28 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_684a47b083b5_28 999999, check_684a47b083b5_28 1000000, check_684a47b083b5_28 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
