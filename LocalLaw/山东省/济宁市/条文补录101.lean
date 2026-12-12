import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第二十一条　携带重点管理区外的犬只临时进入重点管理区的，应当按照本条例第十四条第（二）（四）（五）项规定的条件，向公安机关申请临时养犬登记，连续逗留不得超过六十日。
违反前款规定的，由公安机关责令限期改正，并按每只处一千元罚款；逾期不改正的，没收犬只。
数量上限 · 「不得超过六十日」
-/
def check_1d38b14489e8_21 := ceilingMet 60
theorem rule_1d38b14489e8_21 (actual : Nat) : check_1d38b14489e8_21 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_1d38b14489e8_21 59, check_1d38b14489e8_21 60, check_1d38b14489e8_21 61) = (true, true, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第二十六条　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：
（一）机关办公、医疗保健、教育培训、金融机构等场所；
（二）图书馆、博物馆、体育场馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院、会展中心等场所；
（三）饭店、宾馆、超市等场所；
（四）除出租车以外的公共交通工具，候车（机、船）室；
（五）设有犬只禁入标识的城市公园、广场等场所。
前款规定场所的经营管理者，应当设置禁止携犬进入的明显标识。其他场所的经营管理者，可以禁止携犬进入。
盲人携带导盲犬和肢体重度残疾人携带辅助犬不受第一款、第二款的限制。
违反第一款第（一）（二）（三）（四）项规定的，由场所的经营管理者劝阻；不听劝阻的，由公安机关责令改正；拒不改正的，由公安机关按每只处二百元罚款。违反第一款第（五）项规定的，由场所的经营管理者劝阻；不听劝阻的，由城市管理部门责令改正；拒不改正的，由城市管理部门处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_1d38b14489e8_26 := ceilingMet 20000
theorem rule_1d38b14489e8_26 (actual : Nat) : check_1d38b14489e8_26 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1d38b14489e8_26 19999, check_1d38b14489e8_26 20000, check_1d38b14489e8_26 20001) = (true, true, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第二十七条　在重点管理区养犬人携犬出户，应当遵守下列规定：
（一）为犬只佩带犬牌；
（二）由完全民事行为能力人束不长于一点五米的犬绳（链）牵领；
（三）主动避让他人；
（四）即时清除犬粪。
违反前款第（一）项规定的，由公安机关责令改正，处五十元罚款；违反前款第（二）项规定的，由公安机关责令改正，处二百元罚款；违反前款第（四）项规定的，由城市管理部门责令改正，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_1d38b14489e8_27 := ceilingMet 20000
theorem rule_1d38b14489e8_27 (actual : Nat) : check_1d38b14489e8_27 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1d38b14489e8_27 19999, check_1d38b14489e8_27 20000, check_1d38b14489e8_27 20001) = (true, true, false) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文
第二十条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0d01e7fd8e81_20 := moreThanHalf
theorem rule_0d01e7fd8e81_20 (total yes : Nat) :
    check_0d01e7fd8e81_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0d01e7fd8e81_20 6 3, check_0d01e7fd8e81_20 6 4, check_0d01e7fd8e81_20 5 3, check_0d01e7fd8e81_20 5 6, check_0d01e7fd8e81_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文
第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_0d01e7fd8e81_34 := floorMet 30
theorem rule_0d01e7fd8e81_34 (actual : Nat) : check_0d01e7fd8e81_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0d01e7fd8e81_34 29, check_0d01e7fd8e81_34 30, check_0d01e7fd8e81_34 31) = (false, true, true) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文
第三十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_0d01e7fd8e81_38 := moreThanHalf
theorem rule_0d01e7fd8e81_38 (total yes : Nat) :
    check_0d01e7fd8e81_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0d01e7fd8e81_38 6 3, check_0d01e7fd8e81_38 6 4, check_0d01e7fd8e81_38 5 3, check_0d01e7fd8e81_38 5 6, check_0d01e7fd8e81_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文
第四十六条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0d01e7fd8e81_46 := moreThanHalf
theorem rule_0d01e7fd8e81_46 (total yes : Nat) :
    check_0d01e7fd8e81_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0d01e7fd8e81_46 6 3, check_0d01e7fd8e81_46 6 4, check_0d01e7fd8e81_46 5 3, check_0d01e7fd8e81_46 5 6, check_0d01e7fd8e81_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第十条　市城市规划区内的新建居住区，绿地率不得低于百分之三十五；在旧城改造区的，绿地率可以适当降低，但降幅不得超过五个百分点。
商业、商务、交通设施、公共设施等建设项目绿地率不得低于百分之二十。
比例下限 · 「不得低于百分之三十五」
-/
def check_ff61b9dc1ac9_10 := fractionMin 35 100
theorem rule_ff61b9dc1ac9_10 (total part : Nat) :
    check_ff61b9dc1ac9_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_ff61b9dc1ac9_10 100 34, check_ff61b9dc1ac9_10 100 35, check_ff61b9dc1ac9_10 100 36, check_ff61b9dc1ac9_10 0 0, check_ff61b9dc1ac9_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第三十一条　需要临时占用城市绿化用地的，应当经行政审批服务部门批准，并按照规定缴纳临时占用补偿费。临时占用期限一般不得超过一年；需要延长期限的，应当办理延长期限手续，延长期限最长不得超过一年。占用期满，占用单位应当清场退地、恢复原状。
临时占用城市绿化用地进行工程施工的，应当围挡作业、文明施工。
数量上限 · 「最长不得超过一年」
-/
def check_ff61b9dc1ac9_31 := ceilingMet 1
theorem rule_ff61b9dc1ac9_31 (actual : Nat) : check_ff61b9dc1ac9_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_ff61b9dc1ac9_31 0, check_ff61b9dc1ac9_31 1, check_ff61b9dc1ac9_31 2) = (true, true, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第三十二条　敷设各类管线、建设公用设施和其他设施，应当按照下列规定，避让现有树木：
（一）敷设通信电缆等管线，距离树干外缘不得少于一米；
（二）敷设排水、供水、供气、供热等管线，距离树干外缘不得少于一点五米。
确实无法避让的，建设单位、施工单位应当采取保护措施，并告知城市绿地养护管理责任人。
数量下限 · 「不得少于一米」
-/
def check_ff61b9dc1ac9_32 := floorMet 1
theorem rule_ff61b9dc1ac9_32 (actual : Nat) : check_ff61b9dc1ac9_32 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ff61b9dc1ac9_32 0, check_ff61b9dc1ac9_32 1, check_ff61b9dc1ac9_32 2) = (false, true, true) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十五条　违反本条例第三十三条规定，责令停止违法行为，情节较轻的，给予警告；情节较重的，按照以下标准处以罚款：
（一）损坏树木花草或者绿化设施的，处以被损坏物评估价值一倍以上三倍以下的罚款；
（二）未损坏树木花草或者绿化设施的，处以二百元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ff61b9dc1ac9_45 := scaledBand 1 3
theorem rule_ff61b9dc1ac9_45 (base paid : Nat) :
    check_ff61b9dc1ac9_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ff61b9dc1ac9_45 101 100, check_ff61b9dc1ac9_45 101 101, check_ff61b9dc1ac9_45 101 303, check_ff61b9dc1ac9_45 101 304, check_ff61b9dc1ac9_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十六条　违反本条例第三十四条第一款规定，擅自砍伐行道树的，责令停止违法行为，处树木评估价值五倍的罚款；擅自砍伐其他树木的，责令停止违法行为，处树木评估价值三倍以上五倍以下的罚款。
砍伐或者擅自迁移古树名木的，按照有关法律、法规予以处罚。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_ff61b9dc1ac9_46 := scaledBand 3 5
theorem rule_ff61b9dc1ac9_46 (base paid : Nat) :
    check_ff61b9dc1ac9_46 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_ff61b9dc1ac9_46 101 302, check_ff61b9dc1ac9_46 101 303, check_ff61b9dc1ac9_46 101 505, check_ff61b9dc1ac9_46 101 506, check_ff61b9dc1ac9_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十四条　在建筑物外立面安装防盗网、空调设备托架、遮阳篷（网）等附属设施，应当符合城镇容貌标准，并保持安全、整洁、完好。
违反前款规定的，责令限期改正；逾期不改正的，处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_4142b0dcd456_24 := ceilingMet 100000
theorem rule_4142b0dcd456_24 (actual : Nat) : check_4142b0dcd456_24 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_4142b0dcd456_24 99999, check_4142b0dcd456_24 100000, check_4142b0dcd456_24 100001) = (true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十八条　禁止在城镇道路两侧的树木、绿篱、护栏、线杆等处吊挂杂物或者晾晒衣物等。
违反前款规定的，责令改正，可处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_4142b0dcd456_28 := ceilingMet 20000
theorem rule_4142b0dcd456_28 (actual : Nat) : check_4142b0dcd456_28 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_4142b0dcd456_28 19999, check_4142b0dcd456_28 20000, check_4142b0dcd456_28 20001) = (true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十三条　城镇照明设施由其所有人或者管理人负责日常维护管理，所有人或者管理人应当保持设施的整洁完好、正常开闭和安全使用。城镇照明设施的图案、文字、灯光显示不全或者污浊、腐蚀、陈旧以及设施损坏的，应当及时清洗、修复、更换。
重大活动或者重要节日期间夜景亮化设施的开闭时间、区域，由城市管理部门确定。
违反本条第一款规定的，责令限期改正；逾期不改正的，处以二千元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_4142b0dcd456_43 := ceilingMet 200000
theorem rule_4142b0dcd456_43 (actual : Nat) : check_4142b0dcd456_43 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_4142b0dcd456_43 199999, check_4142b0dcd456_43 200000, check_4142b0dcd456_43 200001) = (true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十五条　公民应当维护公共场所环境卫生，禁止随地吐痰、便溺；禁止乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物。
禁止从建筑物、车辆内向外抛撒垃圾及其他废弃物。
禁止从临街门店向城镇街道清扫垃圾。
违反第一款规定的，责令改正，可处五十元罚款；违反第二款或者第三款规定的，责令改正，并处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_4142b0dcd456_45 := ceilingMet 20000
theorem rule_4142b0dcd456_45 (actual : Nat) : check_4142b0dcd456_45 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_4142b0dcd456_45 19999, check_4142b0dcd456_45 20000, check_4142b0dcd456_45 20001) = (true, true, false) := by decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文
第二十六条　违反本条例规定，销售不符合散煤质量标准的煤炭的，由市场监督管理部门责令改正，没收煤炭和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_66b0fbec1776_26 := scaledBand 1 5
theorem rule_66b0fbec1776_26 (base paid : Nat) :
    check_66b0fbec1776_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_66b0fbec1776_26 101 100, check_66b0fbec1776_26 101 101, check_66b0fbec1776_26 101 505, check_66b0fbec1776_26 101 506, check_66b0fbec1776_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文
第十七条　建设项目确需临时占用湿地的，用地单位或者个人应当按照有关法律、法规的规定办理相关手续。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
用地单位或者个人临时占用湿地，应当制定临时占用湿地恢复方案，明确湿地修复的具体措施。临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_868d250f2187_17 := ceilingMet 2
theorem rule_868d250f2187_17 (actual : Nat) : check_868d250f2187_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_868d250f2187_17 1, check_868d250f2187_17 2, check_868d250f2187_17 3) = (true, true, false) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十四条　物业管理委员会由街道办事处、乡镇人民政府负责组建；建设单位未参加的，不影响物业管理委员会的成立。
物业管理委员会由业主、社区居民委员会代表等七人以上单数组成，其中业主人数不得少于总人数的二分之一。
物业管理委员会主任由街道办事处、乡镇人民政府在社区居民委员会代表中选定，副主任在业主代表中选定。
街道办事处、乡镇人民政府应当在物业管理委员会成立前，在物业服务区域内显著位置公示物业管理委员会拟任成员基本情况，公示期不得少于七日。公示期间，业主有权向街道办事处、乡镇人民政府提出异议，街道办事处、乡镇人民政府应当对异议内容进行核实并作出答复。
物业管理委员会成立后，应当在物业服务区域内显著位置公示成员名单以及分工。
数量下限 · 「不得少于七日」
-/
def check_c8b7975faa86_34 := floorMet 7
theorem rule_c8b7975faa86_34 (actual : Nat) : check_c8b7975faa86_34 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c8b7975faa86_34 6, check_c8b7975faa86_34 7, check_c8b7975faa86_34 8) = (false, true, true) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第四十七条　物业服务区域突发失管状态时，街道办事处、乡镇人民政府应当确定应急物业服务人，保障供电、供水、垃圾清运、电梯运行等应急物业服务。
街道办事处、乡镇人民政府应当将应急服务期间的服务事项、服务标准、期限、收费标准等内容在物业服务区域内显著位置公示。应急物业服务期限不得超过一百八十日，费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当组织业主选聘新物业服务人，协调新选聘的物业服务人和应急物业服务人做好交接。
数量上限 · 「不得超过一百八十日」
-/
def check_c8b7975faa86_47 := ceilingMet 180
theorem rule_c8b7975faa86_47 (actual : Nat) : check_c8b7975faa86_47 actual = true ↔ actual - 180 = 0 :=
  ceiling_excess 180 actual
example : (check_c8b7975faa86_47 179, check_c8b7975faa86_47 180, check_c8b7975faa86_47 181) = (true, true, false) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第六条　建设单位应当对电梯土建工程承担防渗漏保修责任，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
建设单位、施工单位应当采取措施保障电梯安全，不得将电梯用于建筑材料、建筑垃圾的运载等工程建设施工作业。
数量下限 · 「不得少于五年」
-/
def check_a42c22527636_6 := floorMet 5
theorem rule_a42c22527636_6 (actual : Nat) : check_a42c22527636_6 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a42c22527636_6 4, check_a42c22527636_6 5, check_a42c22527636_6 6) = (false, true, true) := by decide

end LocalLaw.Supplement
