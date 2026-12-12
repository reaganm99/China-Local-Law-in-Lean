import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a743fc9b5b9e_15 := moreThanHalf
theorem rule_a743fc9b5b9e_15 (total yes : Nat) :
    check_a743fc9b5b9e_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a743fc9b5b9e_15 6 3, check_a743fc9b5b9e_15 6 4, check_a743fc9b5b9e_15 5 3, check_a743fc9b5b9e_15 5 6, check_a743fc9b5b9e_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第二十条　列入常务委员会会议议程的法规案，一般经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应当根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_a743fc9b5b9e_20 := moreThanHalf
theorem rule_a743fc9b5b9e_20 (total yes : Nat) :
    check_a743fc9b5b9e_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a743fc9b5b9e_20 6 3, check_a743fc9b5b9e_20 6 4, check_a743fc9b5b9e_20 5 3, check_a743fc9b5b9e_20 5 6, check_a743fc9b5b9e_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_a743fc9b5b9e_29 := moreThanHalf
theorem rule_a743fc9b5b9e_29 (total yes : Nat) :
    check_a743fc9b5b9e_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a743fc9b5b9e_29 6 3, check_a743fc9b5b9e_29 6 4, check_a743fc9b5b9e_29 5 3, check_a743fc9b5b9e_29 5 6, check_a743fc9b5b9e_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第十二条　编制建设工程设计方案或者修建性详细规划，应当有利于公园功能的发挥，并符合以下要求：
（一）充分利用原有地形、地貌、水体、植被等自然、人文条件；鼓励应用绿色照明、清洁能源、再生水利用、园林垃圾资源化利用等节能环保新技术、新产品；提高雨水收集利用率，具备条件的公园应当规划建设储水池塘、下凹式绿地等；
（二）建（构）筑物的体量、体型、高度、色彩应当与公园景观、环境相协调，不得损害自然景观和人文景观，不得规划与公园功能无关的建（构）筑物和其他设施；
（三）除植物园等相关专类公园外，植物造景以乡土植物、适生植物为主，本地木本植物数量应当占木本植物总数的百分之八十以上；植物配置以乔木为主，合理确定乔木、灌木、地被比例，适当增加林下步道和休憩设施，林荫路占园路比例不低于百分之八十五，为游人营造更多绿色游憩空间；
（四）方便游人亲近自然，在符合公园设计规范的前提下，适当增加观赏步道、自行车道、亲水平台；
（五）综合公园应当按照动静分离、互不干扰的原则，划分安静休息区、运动健身区、娱乐活动区、主题游赏区等功能区，并设置游览、休憩、运动、健身、儿童游戏、科普等设施；社区公园应当设置儿童、老年人日常休憩需要的设施和不低于百分之十的体育活动场地；专类公园应当根据主题设置相应设施；游园应当注重街景效果，设置休憩设施；
（六）以游人需求为导向，结合公园的类别和主要功能，合理设置餐饮、零售、游憩等设施；根据游人容量设置停车场、公共厕所、无障碍设施等；
（七）结合公园的功能、规模，综合考虑应急避险场所和设施的设置；以防灾避险为主要功能的公园，应当按照相关标准、规范规划建设应急供水、供电、排污等必要设施；
（八）严格控制公园地下空间的商业性开发，开发利用公园地下空间应当以车辆停放、防灾避险、人民防空等设施建设为主；
（九）法律、法规规定的其他要求。
比例下限 · 「不低于百分之八十五」
-/
def check_ad63e44c3c02_12 := fractionMin 85 100
theorem rule_ad63e44c3c02_12 (total part : Nat) :
    check_ad63e44c3c02_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_ad63e44c3c02_12 100 84, check_ad63e44c3c02_12 100 85, check_ad63e44c3c02_12 100 86, check_ad63e44c3c02_12 0 0, check_ad63e44c3c02_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第三十六条　违反本条例第二十四条第一款规定，举办者未在活动结束当日清理场地、清除垃圾等废弃物的，由城市管理部门责令限期改正；逾期不改正的，个人处五十元以下罚款，单位处一千元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_ad63e44c3c02_36 := ceilingMet 5000
theorem rule_ad63e44c3c02_36 (actual : Nat) : check_ad63e44c3c02_36 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_ad63e44c3c02_36 4999, check_ad63e44c3c02_36 5000, check_ad63e44c3c02_36 5001) = (true, true, false) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第十四条　农村垃圾转运站的选址应当符合下列要求：
（一）符合乡（镇）总体规划、环境卫生专业规划以及国家有关标准的规定和要求；
（二）按照区域统筹、乡（镇）统筹的原则合理布局；
（三）交通便利，易于安排垃圾收集和运输路线；进出垃圾转运站的道路满足垃圾收运车辆通行要求；
（四）有可靠的电力供应、供水水源和污水排放收集或者处理系统；
（五）转运站污染排放点与医院、学校、居住区等周边敏感区（点）的卫生防护间距不低于五十米；如果受条件限制无法满足，应当采取必要的隔离、防护措施。
数量下限 · 「不低于五十米」
-/
def check_224267fe70b0_14 := floorMet 50
theorem rule_224267fe70b0_14 (actual : Nat) : check_224267fe70b0_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_224267fe70b0_14 49, check_224267fe70b0_14 50, check_224267fe70b0_14 51) = (false, true, true) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第三十一条　违反本条例第二十一条规定，农村垃圾清扫、投放责任人不按规定清扫、投放责任区内的垃圾的，由县（区）人民政府确定的农村垃圾治理主管部门责令限期改正，逾期不能改正的，对单位处五百元以下罚款，对个人处二百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_224267fe70b0_31 := ceilingMet 50000
theorem rule_224267fe70b0_31 (actual : Nat) : check_224267fe70b0_31 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_224267fe70b0_31 49999, check_224267fe70b0_31 50000, check_224267fe70b0_31 50001) = (true, true, false) := by decide

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文
第二十七条　违反本条例第十六条规定，餐饮经营者设置最低消费额，或者以包间费、开瓶费等方式变相设置最低消费额的，由市、县（区）人民政府市场监管部门责令改正，可以处以五千元以下罚款；有违法所得的，可以处以违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a359bb679691_27 := scaledBand 1 3
theorem rule_a359bb679691_27 (base paid : Nat) :
    check_a359bb679691_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a359bb679691_27 101 100, check_a359bb679691_27 101 101, check_a359bb679691_27 101 303, check_a359bb679691_27 101 304, check_a359bb679691_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第十二条　建设项目应当按照规划安排绿化用地。建设项目绿地率应达到下列标准：
（一）新建居住区不低于百分之四十。
（二）城镇道路绿地率按下列标准执行：园林景观道路绿地率不低于百分之四十；道路红线宽度大于五十米，绿地率不低于百分之三十；道路红线宽度四十至五十米，绿地率不低于百分之二十五；道路红线宽度小于四十米，绿地率不低于百分之二十。
（三）机关团体、文化娱乐、教育体育、卫生、科研院所等单位一般不低于百分之三十五。
（四）商业、金融、交通枢纽、市政公用设施等单位，一般不低于百分之二十。
（五）产生有毒有害气体及污染的工厂，铁路、高速公路、河道两侧及水工程周围应当按照国家规定配套建设防护林带。
（六）开发区内工业建设项目绿地率为百分之十至百分之十五，有大气、噪声等污染的厂矿企业单位应达到百分之十五至百分之二十。
属于旧城区改造的，绿地率一般不低于前款规定标准五个百分点。
比例下限 · 「不低于百分之二十五」
-/
def check_1f22c159645e_12 := fractionMin 25 100
theorem rule_1f22c159645e_12 (total part : Nat) :
    check_1f22c159645e_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_1f22c159645e_12 100 24, check_1f22c159645e_12 100 25, check_1f22c159645e_12 100 26, check_1f22c159645e_12 0 0, check_1f22c159645e_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第十四条　城镇道路应当栽植行道树。行道树应当选择当地适宜的树种，主干道行道树胸径不得小于十二厘米，其他道路行道树胸径不得小于八厘米。人行道的乔木覆盖率不得低于百分之七十。
行道树栽植应当符合行车视线、行车净空和行人通行的要求。
道路两侧红线外零星空地，由道路建设单位同步实施绿化。
城镇高压电线下适宜绿化的空地，应当按照规范要求实施绿化。
比例下限 · 「不得低于百分之七十」
-/
def check_1f22c159645e_14 := fractionMin 70 100
theorem rule_1f22c159645e_14 (total part : Nat) :
    check_1f22c159645e_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_1f22c159645e_14 100 69, check_1f22c159645e_14 100 70, check_1f22c159645e_14 100 71, check_1f22c159645e_14 0 0, check_1f22c159645e_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第十五条　绿化工程项目，乔木和灌木的覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之五十。
比例下限 · 「不得低于百分之五十」
-/
def check_1f22c159645e_15 := fractionMin 50 100
theorem rule_1f22c159645e_15 (total part : Nat) :
    check_1f22c159645e_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_1f22c159645e_15 100 49, check_1f22c159645e_15 100 50, check_1f22c159645e_15 100 51, check_1f22c159645e_15 0 0, check_1f22c159645e_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第三十六条　违反本条例第二十三条第五项规定，在集中式饮用水水源保护区和准保护区内破坏水源涵养林、水土保持林以及与水源保护相关的植被的，由市、县（区）人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木和植被价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_3287b0b949c7_36 := scaledBand 1 5
theorem rule_3287b0b949c7_36 (base paid : Nat) :
    check_3287b0b949c7_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_3287b0b949c7_36 101 100, check_3287b0b949c7_36 101 101, check_3287b0b949c7_36 101 505, check_3287b0b949c7_36 101 506, check_3287b0b949c7_36 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
