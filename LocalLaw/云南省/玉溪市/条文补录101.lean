import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第二十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9585e9b28bbf_21 := moreThanHalf
theorem rule_9585e9b28bbf_21 (total yes : Nat) :
    check_9585e9b28bbf_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9585e9b28bbf_21 6 3, check_9585e9b28bbf_21 6 4, check_9585e9b28bbf_21 5 3, check_9585e9b28bbf_21 5 6, check_9585e9b28bbf_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第三十四条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9585e9b28bbf_34 := moreThanHalf
theorem rule_9585e9b28bbf_34 (total yes : Nat) :
    check_9585e9b28bbf_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9585e9b28bbf_34 6 3, check_9585e9b28bbf_34 6 4, check_9585e9b28bbf_34 5 3, check_9585e9b28bbf_34 5 6, check_9585e9b28bbf_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第四十七条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人民代表大会代表，县（市、区）人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_9585e9b28bbf_47 := floorMet 30
theorem rule_9585e9b28bbf_47 (actual : Nat) : check_9585e9b28bbf_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9585e9b28bbf_47 29, check_9585e9b28bbf_47 30, check_9585e9b28bbf_47 31) = (false, true, true) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第十四条　城镇道路应当种植行道树。行道树的种植，应当符合行人和车辆通行安全要求。
行道树胸径不得小于8厘米，人行道的乔木覆盖率不得低于百分之七十。
道路两侧红线外零星空地，经产权人同意由道路建设单位同步实施绿化。
比例下限 · 「不得低于百分之七十」
-/
def check_841d63c6c2e1_14 := fractionMin 70 100
theorem rule_841d63c6c2e1_14 (total part : Nat) :
    check_841d63c6c2e1_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_841d63c6c2e1_14 100 69, check_841d63c6c2e1_14 100 70, check_841d63c6c2e1_14 100 71, check_841d63c6c2e1_14 0 0, check_841d63c6c2e1_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第十五条　工程建设项目的绿地率应当符合下列要求：
（一）居住区用地不低于百分之三十五；
（二）机关团体、文化、教育科研、体育、医疗卫生、科研等公共管理与公共服务用地不低于百分之四十；
（三）宾馆、饭店用地不低于百分之四十，金融、商务办公用地不低于百分之三十五，其他商业用地不低于百分之二十五；
（四）其他工程建设项目用地按照有关规定执行。
旧城区改造项目，绿地率一般不低于上述同类规划区标准五个百分点。
工程建设项目属于兼容用地性质的，其配套绿地面积比例按照主导类别确定。
比例下限 · 「不低于百分之二十五」
-/
def check_841d63c6c2e1_15 := fractionMin 25 100
theorem rule_841d63c6c2e1_15 (total part : Nat) :
    check_841d63c6c2e1_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_841d63c6c2e1_15 100 24, check_841d63c6c2e1_15 100 25, check_841d63c6c2e1_15 100 26, check_841d63c6c2e1_15 0 0, check_841d63c6c2e1_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第三十五条　森林火灾扑灭后，火灾扑救队伍应当对火灾现场进行全面检查、清除余火，交由当地人民政府组织人员负责看守火灾现场，火场看守时间不少于48小时。经检查确认无火灾隐患后，方可撤出看守人员。
数量下限 · 「不少于48小时」
-/
def check_0fb1064fbee3_35 := floorMet 48
theorem rule_0fb1064fbee3_35 (actual : Nat) : check_0fb1064fbee3_35 actual = true ↔ 48 - actual = 0 :=
  floor_gap 48 actual
example : (check_0fb1064fbee3_35 47, check_0fb1064fbee3_35 48, check_0fb1064fbee3_35 49) = (false, true, true) := by decide

end LocalLaw.Supplement
