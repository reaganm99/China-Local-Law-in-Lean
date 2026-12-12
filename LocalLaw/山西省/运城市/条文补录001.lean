import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文
第六十三条　法规表决通过后，市人民代表大会常务委员会应当在三十日内报省人民代表大会常务委员会批准。法规报请批准时，应当同时提交报请批准的书面报告、法规文本及其说明。
日数余量 · 「三十日内」
-/
def check_5da7cfe53458_63 := remaining .day 30
theorem rule_5da7cfe53458_63 (used : Nat) :
    (∃ r : Int, check_5da7cfe53458_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5da7cfe53458_63 .day 29, check_5da7cfe53458_63 .day 30, check_5da7cfe53458_63 .day 31, check_5da7cfe53458_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文
第六十七条　法规有下列情形之一的，由市人民代表大会常务委员会解释：
（一）需要进一步明确具体含义的；
（二）实施后出现新的情况，需要明确适用依据的。
任一情形 · 「法规有下列情形之一的，由市人民代表大会常务委员会解释：」
-/
def check_5da7cfe53458_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5da7cfe53458_67 (x1 x2 : Bool) :
    check_5da7cfe53458_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5da7cfe53458_67]
example : (check_5da7cfe53458_67 false false, check_5da7cfe53458_67 false true, check_5da7cfe53458_67 true false) =
    (false, true, true) := by decide

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_20af533136c1_32 := reached 20220101
theorem rule_20af533136c1_32 (d : Nat) (h : check_20af533136c1_32 d) (later : Nat) (le : d ≤ later) :
    check_20af533136c1_32 later := reached_later h le
example : ¬ check_20af533136c1_32 20211231 ∧ check_20af533136c1_32 20220101 := by
  unfold check_20af533136c1_32 reached
  decide

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文
第十二条　在关圣文化建筑群保护范围内，禁止下列行为：
（一）随意丢弃果皮、纸屑等垃圾；
（二）擅自翻拓关圣文化建筑群石刻，拍摄彩塑、壁画等；
（三）在规定地点以外燃香焚表；
（四）擅自移动、破坏关圣文化建筑群保护标志；
（五）涂污、刻划、损坏文物、景观和保护设施。
禁止行为 · 「在关圣文化建筑群保护范围内，禁止下列行为：」
-/
def check_4be78726363f_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4be78726363f_12 (x1 x2 x3 x4 x5 : Bool) :
    check_4be78726363f_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4be78726363f_12, and_assoc]
example : (check_4be78726363f_12 false false false false false, check_4be78726363f_12 false false false false true, check_4be78726363f_12 true false false false false) =
    (false, true, true) := by decide

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文
第十四条　违反本条例第九条的规定，擅自在关圣文化建筑群保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由市文物行政主管部门责令改正；造成文物损坏尚能修复的，处五万元以上三十万元以下的罚款；造成文物损坏不能修复的，处三十万元以上五十万以下的罚款，依法承担民事责任。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_4be78726363f_14 := inBand 5000000 30000000
theorem rule_4be78726363f_14 (fen : Nat) :
    check_4be78726363f_14 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_4be78726363f_14 4999999, check_4be78726363f_14 5000000, check_4be78726363f_14 30000000, check_4be78726363f_14 30000001) =
    (false, true, true, false) := by decide

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文
第十九条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a5a2842ebe55_19 := reached 20230501
theorem rule_a5a2842ebe55_19 (d : Nat) (h : check_a5a2842ebe55_19 d) (later : Nat) (le : d ≤ later) :
    check_a5a2842ebe55_19 later := reached_later h le
example : ¬ check_a5a2842ebe55_19 20230430 ∧ check_a5a2842ebe55_19 20230501 := by
  unfold check_a5a2842ebe55_19 reached
  decide

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文
第十三条　国家湿地公园内禁止下列行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥捕滥采野生动植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等不符合主体功能定位的建设项目和开发行为；
（六）擅自引进和放生外来物种；
（七）修建坟墓；
（八）其他破坏国家湿地公园的行为。
禁止行为 · 「国家湿地公园内禁止下列行为：」
-/
def check_e4ea228da7ef_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e4ea228da7ef_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e4ea228da7ef_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e4ea228da7ef_13, and_assoc]
example : (check_e4ea228da7ef_13 false false false false false false false false, check_e4ea228da7ef_13 false false false false false false false true, check_e4ea228da7ef_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文
第二十二条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_e4ea228da7ef_22 := reached 20230901
theorem rule_e4ea228da7ef_22 (d : Nat) (h : check_e4ea228da7ef_22 d) (later : Nat) (le : d ≤ later) :
    check_e4ea228da7ef_22 later := reached_later h le
example : ¬ check_e4ea228da7ef_22 20230831 ∧ check_e4ea228da7ef_22 20230901 := by
  unfold check_e4ea228da7ef_22 reached
  decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第七条　建筑垃圾的运输、消纳和利用单位，应当向有管理权限的行政审批服务管理或者环境卫生主管部门提出申请，获得城市建筑垃圾处理相关核准后，方可处理。
行政审批服务管理或者环境卫生主管部门应当在接到申请后的二十日内作出是否核准的决定。予以核准的，颁发核准文件；不予核准的，应当告知申请人，并说明理由。
城市建筑垃圾处理相关核准的具体条件按照国家有关规定执行。
日数余量 · 「二十日内」
-/
def check_0896c1ab7523_7 := remaining .day 20
theorem rule_0896c1ab7523_7 (used : Nat) :
    (∃ r : Int, check_0896c1ab7523_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_0896c1ab7523_7 .day 19, check_0896c1ab7523_7 .day 20, check_0896c1ab7523_7 .day 21, check_0896c1ab7523_7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_0896c1ab7523_32 := reached 20220101
theorem rule_0896c1ab7523_32 (d : Nat) (h : check_0896c1ab7523_32 d) (later : Nat) (le : d ≤ later) :
    check_0896c1ab7523_32 later := reached_later h le
example : ¬ check_0896c1ab7523_32 20211231 ∧ check_0896c1ab7523_32 20220101 := by
  unfold check_0896c1ab7523_32 reached
  decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二十四条　违反本条例第八条、第九条规定，有下列行为之一的，由生态环境主管部门责令限期拆除，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款：
（一）新建、扩建燃用高污染燃料的设施的；
（二）禁燃区内已建成的燃用高污染燃料的设施，未在规定的期限内改用清洁能源的；
（三）在本市行政区域内的城市建成区和县人民政府所在地的镇建成区内新建燃煤锅炉或者在其他区域内新建三十五蒸吨以下的燃煤锅炉的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d04c33921bfa_24 := inBand 2000000 5000000
theorem rule_d04c33921bfa_24 (fen : Nat) :
    check_d04c33921bfa_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d04c33921bfa_24 1999999, check_d04c33921bfa_24 2000000, check_d04c33921bfa_24 5000000, check_d04c33921bfa_24 5000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二十五条　违反本条例第十条规定，排污单位对不经过排气筒集中排放的大气污染物未采取必要的污染防治措施的，由生态环境主管部门责令限期改正，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d04c33921bfa_25 := inBand 2000000 5000000
theorem rule_d04c33921bfa_25 (fen : Nat) :
    check_d04c33921bfa_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d04c33921bfa_25 1999999, check_d04c33921bfa_25 2000000, check_d04c33921bfa_25 5000000, check_d04c33921bfa_25 5000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二十六条　违反本条例第十一条规定，向大气排放含挥发性有机物废气的企业事业单位和其他生产经营者，未按照国家有关规定，采取有效降低挥发性有机物浓度的技术和工艺，安装、使用废气收集净化装置，确保排放达到标准要求的，由生态环境主管部门责令限期改正，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d04c33921bfa_26 := inBand 2000000 5000000
theorem rule_d04c33921bfa_26 (fen : Nat) :
    check_d04c33921bfa_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d04c33921bfa_26 1999999, check_d04c33921bfa_26 2000000, check_d04c33921bfa_26 5000000, check_d04c33921bfa_26 5000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二十七条　违反本条例第十二条规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）焚烧废弃物的企业未安装在线监测设备，与生态环境主管部门的监测网络联网，并保持正常运行的；
（二）焚烧废弃物的企业未向社会公开污染因子和排放浓度等信息的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d04c33921bfa_27 := inBand 2000000 5000000
theorem rule_d04c33921bfa_27 (fen : Nat) :
    check_d04c33921bfa_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d04c33921bfa_27 1999999, check_d04c33921bfa_27 2000000, check_d04c33921bfa_27 5000000, check_d04c33921bfa_27 5000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二十八条　违反本条例第十四条规定，机动车排放检测单位在检测过程中弄虚作假，有下列行为之一的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，由负责资质认定的部门取消其检验资格：
（一）采取替车检测的；
（二）减少或者稀释检测仪器对被测气体的摄入量的；
（三）改变被检车辆正常运行状态的；
（四）篡改检测限值、被检车辆参数、大气环境参数、检测结果的；
（五）其他人为干扰正常检测过程致使检测结果失真的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_d04c33921bfa_28 := inBand 10000000 50000000
theorem rule_d04c33921bfa_28 (fen : Nat) :
    check_d04c33921bfa_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d04c33921bfa_28 9999999, check_d04c33921bfa_28 10000000, check_d04c33921bfa_28 50000000, check_d04c33921bfa_28 50000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第三十二条　违反本条例第二十条规定，在禁止区域内从事砂、石、黏土开采和加工等易产生扬尘污染活动的，由生态环境主管部门或者其他负有监督管理职责的部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d04c33921bfa_32 := inBand 1000000 10000000
theorem rule_d04c33921bfa_32 (fen : Nat) :
    check_d04c33921bfa_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d04c33921bfa_32 999999, check_d04c33921bfa_32 1000000, check_d04c33921bfa_32 10000000, check_d04c33921bfa_32 10000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第三十四条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_d04c33921bfa_34 := reached 20200301
theorem rule_d04c33921bfa_34 (d : Nat) (h : check_d04c33921bfa_34 d) (later : Nat) (le : d ≤ later) :
    check_d04c33921bfa_34 later := reached_later h le
example : ¬ check_d04c33921bfa_34 20200229 ∧ check_d04c33921bfa_34 20200301 := by
  unfold check_d04c33921bfa_34 reached
  decide

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文
第二十八条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_f236c8fc8fb0_28 := reached 20251101
theorem rule_f236c8fc8fb0_28 (d : Nat) (h : check_f236c8fc8fb0_28 d) (later : Nat) (le : d ≤ later) :
    check_f236c8fc8fb0_28 later := reached_later h le
example : ¬ check_f236c8fc8fb0_28 20251031 ∧ check_f236c8fc8fb0_28 20251101 := by
  unfold check_f236c8fc8fb0_28 reached
  decide

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文
第二十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_731e89f3927c_28 := reached 20210101
theorem rule_731e89f3927c_28 (d : Nat) (h : check_731e89f3927c_28 d) (later : Nat) (le : d ≤ later) :
    check_731e89f3927c_28 later := reached_later h le
example : ¬ check_731e89f3927c_28 20201231 ∧ check_731e89f3927c_28 20210101 := by
  unfold check_731e89f3927c_28 reached
  decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第二十三条　违反本条例规定，擅自施划、毁损、撤除临时停车泊位和标志标线的，由公安机关交通管理部门责令限期恢复原状，并处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_91f42dcfaf89_23 := inBand 20000 200000
theorem rule_91f42dcfaf89_23 (fen : Nat) :
    check_91f42dcfaf89_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_91f42dcfaf89_23 19999, check_91f42dcfaf89_23 20000, check_91f42dcfaf89_23 200000, check_91f42dcfaf89_23 200001) =
    (false, true, true, false) := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第二十四条　违反本条例规定，任何单位和个人擅自在道路上设置固定或者可移动障碍物的，由公安机关交通管理部门责令停止违法行为，限期恢复原状，可以处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_91f42dcfaf89_24 := inBand 50000 100000
theorem rule_91f42dcfaf89_24 (fen : Nat) :
    check_91f42dcfaf89_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_91f42dcfaf89_24 49999, check_91f42dcfaf89_24 50000, check_91f42dcfaf89_24 100000, check_91f42dcfaf89_24 100001) =
    (false, true, true, false) := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第二十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_91f42dcfaf89_26 := reached 20220101
theorem rule_91f42dcfaf89_26 (d : Nat) (h : check_91f42dcfaf89_26 d) (later : Nat) (le : d ≤ later) :
    check_91f42dcfaf89_26 later := reached_later h le
example : ¬ check_91f42dcfaf89_26 20211231 ∧ check_91f42dcfaf89_26 20220101 := by
  unfold check_91f42dcfaf89_26 reached
  decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文
第三十四条　违反本条例十九条第二款规定，围垦河道、擅自占用开发河道滩地的，由流域内县（市、区）人民政府水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9e1b5bf1216a_34 := inBand 1000000 5000000
theorem rule_9e1b5bf1216a_34 (fen : Nat) :
    check_9e1b5bf1216a_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9e1b5bf1216a_34 999999, check_9e1b5bf1216a_34 1000000, check_9e1b5bf1216a_34 5000000, check_9e1b5bf1216a_34 5000001) =
    (false, true, true, false) := by decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文
第三十五条　违反本条例第二十条第二款规定，围垦、填埋涑水河流域内湿地的，由流域内县（市、区）人民政府林业行政主管部门责令停止违法行为，限期恢复原状，并处每平方米50元至100元的罚款；擅自排放涑水河流域内湿地水资源或者堵截湿地水系与外围水系的，由流域内县（市、区）人民政府林业行政主管部门责令停止违法行为，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9e1b5bf1216a_35 := inBand 1000000 5000000
theorem rule_9e1b5bf1216a_35 (fen : Nat) :
    check_9e1b5bf1216a_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9e1b5bf1216a_35 999999, check_9e1b5bf1216a_35 1000000, check_9e1b5bf1216a_35 5000000, check_9e1b5bf1216a_35 5000001) =
    (false, true, true, false) := by decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文
第三十七条　违反本条例第二十七条规定，超过水污染物排放标准或者超过重点水污染物排放总量指标排放水污染物的，由市人民政府和流域内县（市、区）人民政府环境保护行政主管部门按照权限责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_9e1b5bf1216a_37 := inBand 10000000 100000000
theorem rule_9e1b5bf1216a_37 (fen : Nat) :
    check_9e1b5bf1216a_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9e1b5bf1216a_37 9999999, check_9e1b5bf1216a_37 10000000, check_9e1b5bf1216a_37 100000000, check_9e1b5bf1216a_37 100000001) =
    (false, true, true, false) := by decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文
第三十九条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_9e1b5bf1216a_39 := reached 20190201
theorem rule_9e1b5bf1216a_39 (d : Nat) (h : check_9e1b5bf1216a_39 d) (later : Nat) (le : d ≤ later) :
    check_9e1b5bf1216a_39 later := reached_later h le
example : ¬ check_9e1b5bf1216a_39 20190131 ∧ check_9e1b5bf1216a_39 20190201 := by
  unfold check_9e1b5bf1216a_39 reached
  decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第十三条　申请电动自行车登记的，应当自购车之日起三十日内向公安机关交通管理部门申请登记，现场交验车辆，并提交下列材料：
（一）登记申请表；
（二）所有人身份证明；
（三）购车凭证；
（四）车辆整车出厂合格证明。
对申请登记的电动自行车，公安机关交通管理部门应当对车辆进行查验。对符合前款规定条件的，应当当场办理登记，并发放号牌；对不符合前款规定条件的，应当向申请人一次性说明不予登记的理由。
日数余量 · 「自购车之日起三十日内」
-/
def check_d2a646298fb4_13 := remaining .day 30
theorem rule_d2a646298fb4_13 (used : Nat) :
    (∃ r : Int, check_d2a646298fb4_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d2a646298fb4_13 .day 29, check_d2a646298fb4_13 .day 30, check_d2a646298fb4_13 .day 31, check_d2a646298fb4_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第十四条　已登记的电动自行车所有权发生转移的，当事人应当自车辆交付之日起三十日内向公安机关交通管理部门申请办理转移登记。
已登记的电动自行车发生灭失、不再使用或者因质量原因退车等情形的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请办理注销登记。
日数余量 · 「自车辆交付之日起三十日内」
-/
def check_d2a646298fb4_14 := remaining .day 30
theorem rule_d2a646298fb4_14 (used : Nat) :
    (∃ r : Int, check_d2a646298fb4_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d2a646298fb4_14 .day 29, check_d2a646298fb4_14 .day 30, check_d2a646298fb4_14 .day 31, check_d2a646298fb4_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第二十八条　电动自行车及其蓄电池充电时应当确保安全。
禁止下列充电行为：
（一）在禁止停放区域充电；
（二）在非集中充电的室内场所充电；
（三）违反安全用电要求乱拉电线充电；
（四）使用老化、破损的蓄电池、充电器、插座充电；
（五）圈占、遮挡消火栓或者占用防火间距充电；
（六）其他影响安全的充电行为。
禁止行为 · 「禁止下列充电行为：」
-/
def check_d2a646298fb4_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d2a646298fb4_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d2a646298fb4_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d2a646298fb4_28, and_assoc]
example : (check_d2a646298fb4_28 false false false false false false, check_d2a646298fb4_28 false false false false false true, check_d2a646298fb4_28 true false false false false false) =
    (false, true, true) := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第四十条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_d2a646298fb4_40 := reached 20241101
theorem rule_d2a646298fb4_40 (d : Nat) (h : check_d2a646298fb4_40 d) (later : Nat) (le : d ≤ later) :
    check_d2a646298fb4_40 later := reached_later h le
example : ¬ check_d2a646298fb4_40 20241031 ∧ check_d2a646298fb4_40 20241101 := by
  unfold check_d2a646298fb4_40 reached
  decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第二十三条　电梯停用的，电梯使用单位应当采取有效安全措施。
电梯拟停用时间超过一年的，电梯使用单位应当自停用之日起三十日内书面告知电梯所在地县（市、区）人民政府特种设备安全监督管理部门。重新启用的，电梯使用单位应当按照国家和省有关规定进行检验，检验合格后方可启用，并书面告知电梯所在地县（市、区）人民政府特种设备安全监督管理部门。
日数余量 · 「自停用之日起三十日内」
-/
def check_06d3b005f081_23 := remaining .day 30
theorem rule_06d3b005f081_23 (used : Nat) :
    (∃ r : Int, check_06d3b005f081_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_06d3b005f081_23 .day 29, check_06d3b005f081_23 .day 30, check_06d3b005f081_23 .day 31, check_06d3b005f081_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第三十一条　电梯维护保养单位发现有下列情形之一的，应当向电梯使用单位提出停用电梯的书面意见，配合电梯使用单位采取有效安全措施，并向电梯所在地县（市、区）人民政府特种设备安全监督管理部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在严重事故隐患或者已经报停、报废电梯的；
（三）违规进行电梯更新、改造、修理的；
（四）其他严重影响电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当向电梯使用单位提出停用电梯的书面意见，配合电梯使用单位采取有效安全措施，并向电梯所在地县（市、区）人民政府特种设备安全监督管理部门报告：」
-/
def check_06d3b005f081_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_06d3b005f081_31 (x1 x2 x3 x4 : Bool) :
    check_06d3b005f081_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_06d3b005f081_31, and_assoc]
example : (check_06d3b005f081_31 false false false false, check_06d3b005f081_31 false false false true, check_06d3b005f081_31 true false false false) =
    (false, true, true) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第三十二条　在本市行政区域内从事电梯维护保养业务，应当在本市设置固定办公场所，配备相应作业人员。
电梯维护保养单位应当在本市首份维护保养合同签订之日起三十日内，将单位名称、主要负责人、资质范围、固定办公场所、作业人员、质量保证体系、应急救援电话和维护保养电梯相关信息书面告知电梯所在地县（市、区）人民政府特种设备安全监督管理部门。相关信息发生变更的，应当自变更之日起三十日内，书面告知电梯所在地县（市、区）人民政府特种设备安全监督管理部门。
日数余量 · 「自变更之日起三十日内」
-/
def check_06d3b005f081_32 := remaining .day 30
theorem rule_06d3b005f081_32 (used : Nat) :
    (∃ r : Int, check_06d3b005f081_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_06d3b005f081_32 .day 29, check_06d3b005f081_32 .day 30, check_06d3b005f081_32 .day 31, check_06d3b005f081_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第四十六条　违反本条例规定，电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上十万元以下罚款：
（一）未按照规定办理使用登记的；
（二）未在电梯轿厢内显著位置张贴有效的特种设备使用标志、定期检验标志的；
（三）未在电梯安全检验合格有效期届满前一个月向电梯检验、检测机构提出定期检验申请的；
（四）未制定电梯事故应急专项预案的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_06d3b005f081_46 := inBand 1000000 10000000
theorem rule_06d3b005f081_46 (fen : Nat) :
    check_06d3b005f081_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06d3b005f081_46 999999, check_06d3b005f081_46 1000000, check_06d3b005f081_46 10000000, check_06d3b005f081_46 10000001) =
    (false, true, true, false) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第四十七条　违反本条例规定，电梯使用单位未设置电梯安全管理机构或者配备满足需要的电梯安全管理人员的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用电梯或者停产停业整顿，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_06d3b005f081_47 := inBand 2000000 10000000
theorem rule_06d3b005f081_47 (fen : Nat) :
    check_06d3b005f081_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_06d3b005f081_47 1999999, check_06d3b005f081_47 2000000, check_06d3b005f081_47 10000000, check_06d3b005f081_47 10000001) =
    (false, true, true, false) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第四十八条　违反本条例规定，电梯使用单位未对电梯安全管理人员定期开展安全教育和技能培训的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用电梯或者停产停业整顿，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_06d3b005f081_48 := inBand 1000000 5000000
theorem rule_06d3b005f081_48 (fen : Nat) :
    check_06d3b005f081_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_06d3b005f081_48 999999, check_06d3b005f081_48 1000000, check_06d3b005f081_48 5000000, check_06d3b005f081_48 5000001) =
    (false, true, true, false) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第四十九条　违反本条例规定，维护保养单位有下列情形之一的，由特种设备安全监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）未按照法律、法规、安全技术规范、相关标准和合同的约定进行维护保养的；
（二）维护保养现场未采取设置警示标志、围挡等安全防护措施的；
（三）未经电梯使用单位同意，转包、分包维护保养业务或者以授权、委托、挂靠等方式变相转包、分包的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_06d3b005f081_49 := inBand 1000000 10000000
theorem rule_06d3b005f081_49 (fen : Nat) :
    check_06d3b005f081_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06d3b005f081_49 999999, check_06d3b005f081_49 1000000, check_06d3b005f081_49 10000000, check_06d3b005f081_49 10000001) =
    (false, true, true, false) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第五十条　违反本条例规定，除不可抗力外，电梯维护保养单位未及时抵达现场实施救援的，由特种设备安全监督管理部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_06d3b005f081_50 := inBand 1000000 10000000
theorem rule_06d3b005f081_50 (fen : Nat) :
    check_06d3b005f081_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06d3b005f081_50 999999, check_06d3b005f081_50 1000000, check_06d3b005f081_50 10000000, check_06d3b005f081_50 10000001) =
    (false, true, true, false) := by decide

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文
第十二条　盐湖保护范围内禁止下列行为：
（一）砍伐、放牧、狩猎、采药、开（围）垦、烧荒、开矿、采石、挖沙、取用地表水、擅自捕捞盐湖卤虫等；
（二）新建、改建、扩建排污口；
（三）向水体排放未经处理或者虽经处理但未达到排放标准的废水和污水；
（四）向水体倾倒垃圾、渣土；
（五）破坏野生动物栖息地和迁徙通道、鱼类洄游通道；
（六）滥采滥捕野生动植物；
（七）追逐驱赶、随意投食、引诱拍摄、投掷物品、制造高分贝噪音等干扰野生动物生息繁衍的；
（八）游乐、运动等水上活动和行驶的船舶等水上交通工具使用汽油、柴油等污染水体的燃料。
禁止行为 · 「盐湖保护范围内禁止下列行为：」
-/
def check_4e761cd0c6ec_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4e761cd0c6ec_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4e761cd0c6ec_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4e761cd0c6ec_12, and_assoc]
example : (check_4e761cd0c6ec_12 false false false false false false false false, check_4e761cd0c6ec_12 false false false false false false false true, check_4e761cd0c6ec_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文
第二十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_4e761cd0c6ec_26 := reached 20210101
theorem rule_4e761cd0c6ec_26 (d : Nat) (h : check_4e761cd0c6ec_26 d) (later : Nat) (le : d ≤ later) :
    check_4e761cd0c6ec_26 later := reached_later h le
example : ¬ check_4e761cd0c6ec_26 20201231 ∧ check_4e761cd0c6ec_26 20210101 := by
  unfold check_4e761cd0c6ec_26 reached
  decide

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文
第十六条　在建设工程、农业生产等活动中，任何单位或者个人在遗址保护范围和建设控制地带内发现文物或者疑似文物的，应当保护现场，立即报告永济市文物行政部门；永济市文物行政部门应当在接到报告后二十四小时内赶赴现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_66cb47dcb11d_16 := remaining .day 7
theorem rule_66cb47dcb11d_16 (used : Nat) :
    (∃ r : Int, check_66cb47dcb11d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_66cb47dcb11d_16 .day 6, check_66cb47dcb11d_16 .day 7, check_66cb47dcb11d_16 .day 8, check_66cb47dcb11d_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
