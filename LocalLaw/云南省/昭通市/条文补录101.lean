import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请市人民代表大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c0867edde735_25 := moreThanHalf
theorem rule_c0867edde735_25 (total yes : Nat) :
    check_c0867edde735_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c0867edde735_25 6 3, check_c0867edde735_25 6 4, check_c0867edde735_25 5 3, check_c0867edde735_25 5 6, check_c0867edde735_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第三十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c0867edde735_39 := moreThanHalf
theorem rule_c0867edde735_39 (total yes : Nat) :
    check_c0867edde735_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c0867edde735_39 6 3, check_c0867edde735_39 6 4, check_c0867edde735_39 5 3, check_c0867edde735_39 5 6, check_c0867edde735_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第五十二条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人民代表大会代表，县级人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过昭通人大网或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_c0867edde735_52 := floorMet 30
theorem rule_c0867edde735_52 (actual : Nat) : check_c0867edde735_52 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c0867edde735_52 29, check_c0867edde735_52 30, check_c0867edde735_52 31) = (false, true, true) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第五十八条　地方性法规应当明确规定施行日期。涉及公民、法人和其他组织重要权益或者需要做必要的实施准备工作的，从公布到施行的时间一般不少于30日。
数量下限 · 「不少于30日」
-/
def check_c0867edde735_58 := floorMet 30
theorem rule_c0867edde735_58 (actual : Nat) : check_c0867edde735_58 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c0867edde735_58 29, check_c0867edde735_58 30, check_c0867edde735_58 31) = (false, true, true) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第十一条　建设工程施工现场应当遵守下列规定：
（一）设置连续、封闭、高度不低于2米的围挡，实行封闭式施工；
（二）物料、机具和废弃物等有序堆放在建设工地内；
（三）采取湿式拆除作业，对裸露场地和集中堆放的土方、散料，采取覆盖、固化或者拦挡等措施；
（四）对出入口道路进行硬化处理，配备冲洗设施，保持出入口道路、运输车辆清洁；
（五）配置污水处理设施，对施工产生的废水、泥浆进行处理；
（六）竣工后及时清理、平整场地，及时修复因施工损坏的周边环境。
数量下限 · 「不低于2米」
-/
def check_7e1e9b627027_11 := floorMet 2
theorem rule_7e1e9b627027_11 (actual : Nat) : check_7e1e9b627027_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7e1e9b627027_11 1, check_7e1e9b627027_11 2, check_7e1e9b627027_11 3) = (false, true, true) := by decide

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文
第十二条　房屋建筑、建（构）筑物装修、市政基础设施建设等施工现场，施工单位应当采取下列扬尘污染防治措施：
（一）施工工地周围设置连续、封闭的硬质围挡，一般围挡高度不得低于1.8米（其中：城市主干道、繁华区域围挡高度不得低于2.5米，其他城市规划区围挡高度不得低于2米），并安装喷雾降尘装置；
（二）工程外立面应当使用密目式安全网，封闭围护；
（三）开挖土石方时要采取分区、分段、择时等方式作业，同时采取洒水、喷淋等措施，已完成的作业面应当及时覆盖；
（四）出入口、场内主要道路和生活区、材料加工区、物料堆放区等应当作相应的硬化、铺装、绿化、覆盖、密闭处理，并采取洒水、喷淋、冲洗、吸尘、及时清扫等措施；
（五）工程渣土、建筑垃圾、装修垃圾等应当及时清运，禁止高空抛撒，外运时车辆应当采取密闭或者覆盖措施；
（六）出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离施工场地；
（七）城市道路路面切割、破碎等作业时，应当采取洒水、喷淋等措施。
数量下限 · 「不得低于2米」
-/
def check_fa9499f38c15_12 := floorMet 2
theorem rule_fa9499f38c15_12 (actual : Nat) : check_fa9499f38c15_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fa9499f38c15_12 1, check_fa9499f38c15_12 2, check_fa9499f38c15_12 3) = (false, true, true) := by decide

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文
第十四条　园林绿化施工单位应当采取下列扬尘污染防治措施：
（一）绿化作业土壤不得随意倾倒路面，栽种土、弃土应当及时清运，不能及时清运的，应当采取覆盖、洒水、喷淋等措施；
（二）栽植行道树，所挖树穴在48小时内不能栽植的，对树穴和栽种土应当遮盖；
（三）城市道路绿化带、行道树下的裸露泥地应当采取绿化或者透水铺装等措施；
（四）3000平方米以上的成片绿化建设作业，在绿化用地周围设置不低于2米的硬质密闭围挡。出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离施工场地。
数量下限 · 「不低于2米」
-/
def check_fa9499f38c15_14 := floorMet 2
theorem rule_fa9499f38c15_14 (actual : Nat) : check_fa9499f38c15_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fa9499f38c15_14 1, check_fa9499f38c15_14 2, check_fa9499f38c15_14 3) = (false, true, true) := by decide

end LocalLaw.Supplement
