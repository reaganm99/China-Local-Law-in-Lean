import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0230585ca992_29 := moreThanHalf
theorem rule_0230585ca992_29 (total yes : Nat) :
    check_0230585ca992_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0230585ca992_29 6 3, check_0230585ca992_29 6 4, check_0230585ca992_29 5 3, check_0230585ca992_29 5 6, check_0230585ca992_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文
第四十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0230585ca992_40 := moreThanHalf
theorem rule_0230585ca992_40 (total yes : Nat) :
    check_0230585ca992_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0230585ca992_40 6 3, check_0230585ca992_40 6 4, check_0230585ca992_40 5 3, check_0230585ca992_40 5 6, check_0230585ca992_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第十五条　鼓励依法利用自有或者享有使用权的人防工程、政府储备土地、闲置土地、闲置建筑等设置临时停车设施，并遵守下列规定：
（一）不得占用公共绿地，堵塞、封闭疏散通道、安全出口、消防车通道、无障碍通道；
（二）不得妨碍市政基础设施正常使用、影响道路通行和城市景观；
（三）依法办理相关审批手续，使用期限不超过二年，期满需继续使用的，应当重新办理审批手续。
数量上限 · 「不超过二年」
-/
def check_7678dc79ca7b_15 := ceilingMet 2
theorem rule_7678dc79ca7b_15 (actual : Nat) : check_7678dc79ca7b_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7678dc79ca7b_15 1, check_7678dc79ca7b_15 2, check_7678dc79ca7b_15 3) = (true, true, false) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第二十三条　经营性停车设施的经营者，应当在取得营业执照二十个工作日内，向县（区）人民政府城市管理主管部门备案。
经营性停车设施变更经营者或者停业的，应当在变更、停业之日起十个工作日内将有关变更、停业信息报送原备案部门。终止营业的，应当提前十五个工作日告知原备案部门，并及时向社会公布，撤除停车场标识标线。
已经投入使用的经营性停车设施，经营者应当向县（区）人民政府城市管理主管部门备案。
提前量 · 「提前十五个工作日」
-/
def check_7678dc79ca7b_23 := leadDifference 15
theorem rule_7678dc79ca7b_23 (actual : Nat) : check_7678dc79ca7b_23 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_7678dc79ca7b_23 14, check_7678dc79ca7b_23 15, check_7678dc79ca7b_23 16) = (-1, 0, 1) := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第十五条　餐厨垃圾收运和处置单位需要停业或者歇业的，应当提前六个月向县（区）城市管理主管部门报告，经同意后方可停业或歇业。
县（区）城市管理主管部门应当在餐厨垃圾收运和处置单位停业或者歇业前，落实餐厨垃圾收运和处置的保障措施。
提前量 · 「提前六个月」
-/
def check_abb49b143a3f_15 := leadDifference 6
theorem rule_abb49b143a3f_15 (actual : Nat) : check_abb49b143a3f_15 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_abb49b143a3f_15 5, check_abb49b143a3f_15 6, check_abb49b143a3f_15 7) = (-1, 0, 1) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第二十三条　任何单位和个人都不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。因建设、公共服务等需要，在道路两侧和公共场地搭建临时建筑物或者其他设施的，应当征得市容和环境卫生管理部门同意后，按照规定办理审批手续，临时建筑物或者其他设施使用期限一般不超过两年。
临时堆放物料，应当按照批准文件的要求堆放，期限届满后，应当及时清除余料和废弃物，拆除临时建筑物。
数量上限 · 「不超过两年」
-/
def check_049b5ff1637b_23 := ceilingMet 2
theorem rule_049b5ff1637b_23 (actual : Nat) : check_049b5ff1637b_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_049b5ff1637b_23 1, check_049b5ff1637b_23 2, check_049b5ff1637b_23 3) = (true, true, false) := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第十条　建设项目确需临时占用一般湿地的，依照有关法律、法规的规定办理。
临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件，并报原批准部门验收。
数量上限 · 「不得超过二年」
-/
def check_01a1ca8ec1fb_10 := ceilingMet 2
theorem rule_01a1ca8ec1fb_10 (actual : Nat) : check_01a1ca8ec1fb_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_01a1ca8ec1fb_10 1, check_01a1ca8ec1fb_10 2, check_01a1ca8ec1fb_10 3) = (true, true, false) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第十四条　建设单位承担前期物业服务责任。建设单位销售房屋前，可以依法选聘前期物业服务人，签订前期物业服务合同。
前期物业服务合同应当就前期物业服务是否收费、服务内容以及收费标准进行约定，约定的内容作为房屋买卖合同的附件或者直接纳入房屋买卖合同。
前期物业服务合同期限一般不超过两年，具体期限在前期物业服务合同中约定。期限届满前三个月，由业主共同决定是否继续使用前期物业服务人。
数量上限 · 「不超过两年」
-/
def check_e18d872fbe8c_14 := ceilingMet 2
theorem rule_e18d872fbe8c_14 (actual : Nat) : check_e18d872fbe8c_14 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e18d872fbe8c_14 1, check_e18d872fbe8c_14 2, check_e18d872fbe8c_14 3) = (true, true, false) := by decide

end LocalLaw.Supplement
