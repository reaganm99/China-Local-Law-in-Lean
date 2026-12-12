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

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文
第四十六条　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
市人民代表大会常务委员会应当在通过之日起十五日内将报请批准的地方性法规议案报送省人民代表大会常务委员会，并附地方性法规的文本、说明和有关资料。
省人民代表大会常务委员会会议审议本市报请批准的地方性法规时，市人民代表大会常务委员会应当派员参加，听取意见，回答询问。
日数余量 · 「十五日内」
-/
def check_9f0735402250_46 := remaining .day 15
theorem rule_9f0735402250_46 (used : Nat) :
    (∃ r : Int, check_9f0735402250_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9f0735402250_46 .day 14, check_9f0735402250_46 .day 15, check_9f0735402250_46 .day 16, check_9f0735402250_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文
第五十六条　市人民政府制定的政府规章应当自公布后的三十日内分别报送省、市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、行政法规、地方性法规、规章等制定依据。
日数余量 · 「三十日内」
-/
def check_9f0735402250_56 := remaining .day 30
theorem rule_9f0735402250_56 (used : Nat) :
    (∃ r : Int, check_9f0735402250_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9f0735402250_56 .day 29, check_9f0735402250_56 .day 30, check_9f0735402250_56 .day 31, check_9f0735402250_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文
第二十四条　禁止下列影响城市环境卫生的行为：
（一）随地吐痰、吐口香糖，乱扔果皮、纸屑、烟蒂、饮料瓶、塑料袋等废弃物，随地便溺；
（二）在非指定地点倾倒垃圾、污水、粪便等废弃物或者将废弃物扫入、排入城市排水沟、地下管道；
（三）在住宅区内从事产生废气、废水、废渣的经营活动，影响居民正常生活；
（四）从车辆或者建（构）筑物内向外抛掷杂物、废弃物；
（五）占用道路、桥梁、人行天桥、地下通道、广场等公共场所设摊经营、拍卖或者兜售物品；
（六）在非指定时间、指定区域燃放烟花爆竹；
（七）在主要街道和重点区域抛撒冥纸、焚烧祭品；
（八）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响城市环境卫生的行为：」
-/
def check_f6dbdcda5567_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f6dbdcda5567_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f6dbdcda5567_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f6dbdcda5567_24, and_assoc]
example : (check_f6dbdcda5567_24 false false false false false false false false, check_f6dbdcda5567_24 false false false false false false false true, check_f6dbdcda5567_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文
第四十三条　违反本条例城市市容管理规定的，由城市市容和环境卫生主管部门按照下列规定予以处理：
（一）违反本条例第十一条第三项规定，擅自在城市建（构）筑物外立面开设门窗、变更门窗形式或者位置，不涉及变动房屋承重结构的，责令限期改正，可以并处一千元以上一万元以下罚款；
（二）违反本条例第十一条第四项、第五项规定，在城市建（构）筑物违反民用建筑设计等规定设置油烟排放管道或者在城市干道建（构）筑物临街外立面、顶部违反民用建筑设计等规定安装外置式防护栏（网）、遮阳（雨）蓬等设施的，责令停止违法行为，限期改造或者拆除；逾期未改造或者拆除的，依法强制拆除，并处五百元以上二千元以下罚款；
（三）违反本条例第十二条第二款、第三款规定，设置单位未按照城市道路管理和城市容貌标准设置相关设施的，或者设施出现污渍、腐蚀、陈旧、破损，设置单位未及时清洗、修复、拆除或者更换的，责令限期改正，可以并处五百元以上二千元以下罚款；
（四）违反本条例第十二条第四款规定，检查井盖、沟盖板有破损、移位、丢失或者其他安全隐患，所有权人或者管理人未立即设置警示标识，采取更换、正位、补缺等措施，排除安全隐患的，责令改正，处一千元以上五千元以下罚款；造成严重后果的，处五千元以上二万元以下罚款；
（五）违反本条例第十三条规定，擅自在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可以对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；
（六）违反本条例第十五条第一款规定，擅自在道路路缘设置接坡，在人行道和公共场地上设置地锁、地桩、水泥墩、停车位的，责令恢复原状；拒不恢复的，没收设施设备和违法所得，并对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款；
（七）违反本条例第十五条第三款规定，在停车泊位或者停靠在泊位的车辆上从事加工、销售等影响城市市容和环境卫生的生产经营活动的，责令改正；拒不改正的，对个人可以处五十元以上五百元以下罚款，对单位可以处五百元以上二千元以下罚款；
（八）违反本条例第十七条规定，临街商业性场所的经营者占道经营或者超出门窗、外墙摆放影响市容市貌的物品的，责令改正，并可以对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；
（九）违反本条例第二十条规定，户外广告设置违反标准和规范的，责令限期改正，可以并处五百元以上二千元以下罚款；
（十）违反本条例第二十二条规定，未经批准擅自设置大型户外广告的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f6dbdcda5567_43 := inBand 100000 1000000
theorem rule_f6dbdcda5567_43 (fen : Nat) :
    check_f6dbdcda5567_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f6dbdcda5567_43 99999, check_f6dbdcda5567_43 100000, check_f6dbdcda5567_43 1000000, check_f6dbdcda5567_43 1000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文
第四十四条　违反本条例城市环境卫生管理规定的，由城市市容和环境卫生主管部门按照下列规定予以处理：
（一）违反本条例第二十九条第二款规定，未在指定地点分类投放生活垃圾的，责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款；
（二）违反本条例第三十三条第二款规定，未按照规定地点投放废旧家具、大型包装等大件垃圾的，责令限期改正，对个人处五十元以上二百元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f6dbdcda5567_44 := inBand 5000000 50000000
theorem rule_f6dbdcda5567_44 (fen : Nat) :
    check_f6dbdcda5567_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f6dbdcda5567_44 4999999, check_f6dbdcda5567_44 5000000, check_f6dbdcda5567_44 50000000, check_f6dbdcda5567_44 50000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第十六条　城市绿化工程和建设项目的附属绿化工程竣工后，建设单位应当组织设计、施工、监理等单位和绿化主管部门、有关质量和安全监督机构进行竣工验收。验收合格后方可交付使用。
政府全部出资或者投资占比百分之三十以上的城市绿化工程和建设项目的附属绿化工程竣工验收合格后十五日内，建设单位应当将竣工验收资料报送城市绿化主管部门。
公园、居住区绿化工程竣工验收合格后，建设单位应当在建设项目的大门入口处等显著位置公示绿地平面图。
日数余量 · 「十五日内」
-/
def check_7d6264079e64_16 := remaining .day 15
theorem rule_7d6264079e64_16 (used : Nat) :
    (∃ r : Int, check_7d6264079e64_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7d6264079e64_16 .day 14, check_7d6264079e64_16 .day 15, check_7d6264079e64_16 .day 16, check_7d6264079e64_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十五条　有下列情形之一的，有关单位和个人可以采取砍伐、移植树木，或者临时占用城市绿地等措施消除险情，但应当在事后三个工作日内补办相关手续：
（一）因不可抗力造成树木倾倒并危及管线、交通设施、建（构）筑物安全的；
（二）因抢险救灾、突发事件处置等紧急情况的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，有关单位和个人可以采取砍伐、移植树木，或者临时占用城市绿地等措施消除险情，但应当在事后三个工作日内补办相关手续：」
-/
def check_7d6264079e64_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7d6264079e64_25 (x1 x2 x3 : Bool) :
    check_7d6264079e64_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7d6264079e64_25, and_assoc]
example : (check_7d6264079e64_25 false false false, check_7d6264079e64_25 false false true, check_7d6264079e64_25 true false false) =
    (false, true, true) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十六条　禁止下列损坏城市绿地和绿化设施的行为：
（一）擅自采摘花果枝叶的；
（二）依树搭建或者在树木及绿化设施上拴挂、钉钉、刻划、晾晒衣物、涂抹、粘贴宣传品的；
（三）堆放物品、倾倒生活垃圾、祭祀、焚烧物品的；
（四）掘取树根、剥取树皮，倾倒热水、油污、酸碱性物质等妨害植物正常生长的；
（五）停放车辆、烧烤、露营，饲养、敞放家禽家畜等毁损绿地的；
（六）擅自种植农作物的；
（七）偷盗树木花草的；
（八）擅自设置营业摊点、广告设施的；
（九）擅自弃土、乱倒乱堆建筑垃圾的；
（十）未经许可搭建、修建房屋、围墙、围栏等建（构）筑物的；
（十一）损毁绿化设施的；
（十二）其他损坏城市绿地和绿化设施的。
禁止行为 · 「禁止下列损坏城市绿地和绿化设施的行为：」
-/
def check_7d6264079e64_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_7d6264079e64_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_7d6264079e64_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_7d6264079e64_26, and_assoc]
example : (check_7d6264079e64_26 false false false false false false false false false false false false, check_7d6264079e64_26 false false false false false false false false false false false true, check_7d6264079e64_26 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十七条　违反本条例第十一条规定，建设项目竣工后未达到相应绿地率标准的，由城市绿化主管部门责令限期改正；逾期不改正的，按照不足绿地面积数处每平方米一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7d6264079e64_27 := inBand 1000000 5000000
theorem rule_7d6264079e64_27 (fen : Nat) :
    check_7d6264079e64_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7d6264079e64_27 999999, check_7d6264079e64_27 1000000, check_7d6264079e64_27 5000000, check_7d6264079e64_27 5000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第三十二条　违反本条例第二十六条规定，损坏城市绿地及绿化设施的，由城市绿化主管部门责令改正，给予警告；造成损失的，责令赔偿损失。拒不改正的，按照下列规定给予处罚：
（一）违反第一项至三项规定的，处二十元以上五十元以下罚款；
（二）违反第四项至六项规定的，处五十元以上三百元以下罚款；
（三）违反第七项、第八项规定的，处三百元以上八百元以下罚款；
（四）违反第九项至十一项规定的，处赔偿金额的一倍以上二倍以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_7d6264079e64_32 := inBand 2000 5000
theorem rule_7d6264079e64_32 (fen : Nat) :
    check_7d6264079e64_32 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_7d6264079e64_32 1999, check_7d6264079e64_32 2000, check_7d6264079e64_32 5000, check_7d6264079e64_32 5001) =
    (false, true, true, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第三十六条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_7d6264079e64_36 := reached 20180301
theorem rule_7d6264079e64_36 (d : Nat) (h : check_7d6264079e64_36 d) (later : Nat) (le : d ≤ later) :
    check_7d6264079e64_36 later := reached_later h le
example : ¬ check_7d6264079e64_36 20180228 ∧ check_7d6264079e64_36 20180301 := by
  unfold check_7d6264079e64_36 reached
  decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文
第七十条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_bfeb50896226_70 := reached 20231101
theorem rule_bfeb50896226_70 (d : Nat) (h : check_bfeb50896226_70 d) (later : Nat) (le : d ≤ later) :
    check_bfeb50896226_70 later := reached_later h le
example : ¬ check_bfeb50896226_70 20231031 ∧ check_bfeb50896226_70 20231101 := by
  unfold check_bfeb50896226_70 reached
  decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文
第三十三条　森林草原防火期内，在森林防火区和草原禁止下列野外用火行为：
（一）吸烟、烧纸、烧香、烧蜂、烧荒、烤火、野炊、使用火把照明、焚烧垃圾、燃放烟花爆竹和孔明灯等；
（二）使用烟熏、火攻、电击等方式驱虫驱兽；
（三）携带火种、易燃易爆物品以及其他可能引起森林草原火灾的物品；
（四）擅自实施烧除、炼山造林、勘察、开采矿藏和建设工程的野外用火；
（五）擅自进行烧灰积肥、烧秸秆、烧炭等野外农事用火；
（六）其他易引发森林草原火灾的行为。
禁止行为 · 「森林草原防火期内，在森林防火区和草原禁止下列野外用火行为：」
-/
def check_c23d817f35af_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c23d817f35af_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c23d817f35af_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c23d817f35af_33, and_assoc]
example : (check_c23d817f35af_33 false false false false false false, check_c23d817f35af_33 false false false false false true, check_c23d817f35af_33 true false false false false false) =
    (false, true, true) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文
第四十六条　违反本条例第十五条规定，未履行森林防火责任的，由市、县（区）人民政府林业和草原行政主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款；未履行草原防火责任的，由市、县（区）人民政府林业和草原行政主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c23d817f35af_46 := inBand 1000000 5000000
theorem rule_c23d817f35af_46 (fen : Nat) :
    check_c23d817f35af_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c23d817f35af_46 999999, check_c23d817f35af_46 1000000, check_c23d817f35af_46 5000000, check_c23d817f35af_46 5000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文
第四十七条　违反本条例第二十二条规定，破坏和侵占森林草原防灭火设施设备的，由市、县（区）人民政府林业和草原行政主管部门责令停止违法行为，对个人处五百元以上两千元以下罚款，对单位处一万元以上三万元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_c23d817f35af_47 := inBand 50000 200000
theorem rule_c23d817f35af_47 (fen : Nat) :
    check_c23d817f35af_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c23d817f35af_47 49999, check_c23d817f35af_47 50000, check_c23d817f35af_47 200000, check_c23d817f35af_47 200001) =
    (false, true, true, false) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文
第五十条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_c23d817f35af_50 := reached 20201201
theorem rule_c23d817f35af_50 (d : Nat) (h : check_c23d817f35af_50 d) (later : Nat) (le : d ≤ later) :
    check_c23d817f35af_50 later := reached_later h le
example : ¬ check_c23d817f35af_50 20201130 ∧ check_c23d817f35af_50 20201201 := by
  unfold check_c23d817f35af_50 reached
  decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十一条　违反本规定第十二条、第十三条规定，未造成危害后果的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处一万元以上二万元以下罚款。
造成管线及相关设施设备损坏，未导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处二万元以上五万元以下罚款，造成损失的依法赔偿。
造成管线及相关设施设备损坏，导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处五万元以上十万元以下罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_db7acd05272a_21 := inBand 1000000 2000000
theorem rule_db7acd05272a_21 (fen : Nat) :
    check_db7acd05272a_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_db7acd05272a_21 999999, check_db7acd05272a_21 1000000, check_db7acd05272a_21 2000000, check_db7acd05272a_21 2000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十三条　违反本规定第十五条第一款规定，故意损毁观音岩引水工程管线及相关设施设备，未造成危害后果的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处一万元以上二万元以下罚款。
造成管线及相关设施设备损坏，未导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处二万元以上三万元以下罚款，造成损失的依法赔偿。
造成管线及相关设施设备损坏，导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处三万元以上五万元以下罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_db7acd05272a_23 := inBand 1000000 2000000
theorem rule_db7acd05272a_23 (fen : Nat) :
    check_db7acd05272a_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_db7acd05272a_23 999999, check_db7acd05272a_23 1000000, check_db7acd05272a_23 2000000, check_db7acd05272a_23 2000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十四条　违反本规定第十五条第二款规定，擅自操作观音岩引水工程设备，未造成危害后果的，由市、观音岩引水工程沿线县（区）水行政主管部门处二千元以上三千元以下罚款。
擅自操作观音岩引水工程设备，造成管线及相关设施设备损坏，未导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门处三千元以上五千元以下罚款，造成损失的依法赔偿。
擅自操作观音岩引水工程设备，造成管线及相关设施设备损坏，导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门处五千元以上一万元以下罚款，造成损失的依法赔偿。
罚款区间 · 「二千元以上三千元以下罚款」
-/
def check_db7acd05272a_24 := inBand 200000 300000
theorem rule_db7acd05272a_24 (fen : Nat) :
    check_db7acd05272a_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 100000 :=
  offset_iff 200000 300000 fen (by decide)
example : (check_db7acd05272a_24 199999, check_db7acd05272a_24 200000, check_db7acd05272a_24 300000, check_db7acd05272a_24 300001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十五条　违反本规定第十六条规定，未造成危害后果的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处一万元以上二万元以下罚款。
造成管线及相关设施设备损坏，未导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为,处二万元以上三万元以下罚款，造成损失的依法赔偿。
造成管线及相关设施设备损坏，导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为，处三万元以上五万元以下罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_db7acd05272a_25 := inBand 1000000 2000000
theorem rule_db7acd05272a_25 (fen : Nat) :
    check_db7acd05272a_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_db7acd05272a_25 999999, check_db7acd05272a_25 1000000, check_db7acd05272a_25 2000000, check_db7acd05272a_25 2000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十六条　违反本规定第十七条规定，未造成危害后果的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为、采取补救措施，处一万元以上二万元以下罚款。
造成管线及相关设施设备损坏，未导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为、采取补救措施，处二万元以上三万元以下罚款，造成损失的依法赔偿。
造成管线及相关设施设备损坏，导致停水或者其他严重影响的，由市、观音岩引水工程沿线县（区）水行政主管部门责令停止违法行为、采取补救措施，处三万元以上五万元以下罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_db7acd05272a_26 := inBand 1000000 2000000
theorem rule_db7acd05272a_26 (fen : Nat) :
    check_db7acd05272a_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_db7acd05272a_26 999999, check_db7acd05272a_26 1000000, check_db7acd05272a_26 2000000, check_db7acd05272a_26 2000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十九条　本规定自2021年9月1日起施行。
施行日 · 「本规定自2021年9月1日起施行。」
-/
def check_db7acd05272a_29 := reached 20210901
theorem rule_db7acd05272a_29 (d : Nat) (h : check_db7acd05272a_29 d) (later : Nat) (le : d ≤ later) :
    check_db7acd05272a_29 later := reached_later h le
example : ¬ check_db7acd05272a_29 20210831 ∧ check_db7acd05272a_29 20210901 := by
  unfold check_db7acd05272a_29 reached
  decide

end LocalLaw.Supplement
