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

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第四十五条　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当在30日内发布公告予以公布，地方性法规文本以及草案的说明、审议结果报告等，应当及时在临沧市人民代表大会常务委员会公报和临沧市人民代表大会常务委员会网站、市级主要媒体上刊载，以临沧市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_fa6f03e0910b_45 := remaining .day 30
theorem rule_fa6f03e0910b_45 (used : Nat) :
    (∃ r : Int, check_fa6f03e0910b_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fa6f03e0910b_45 .day 29, check_fa6f03e0910b_45 .day 30, check_fa6f03e0910b_45 .day 31, check_fa6f03e0910b_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第四十六条　常务委员会应当在地方性法规公布后15日内将公告、地方性法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_fa6f03e0910b_46 := remaining .day 15
theorem rule_fa6f03e0910b_46 (used : Nat) :
    (∃ r : Int, check_fa6f03e0910b_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fa6f03e0910b_46 .day 14, check_fa6f03e0910b_46 .day 15, check_fa6f03e0910b_46 .day 16, check_fa6f03e0910b_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第十七条　南汀河流域依法划定珍稀生物保护区范围。市、县区人民政府及其有关部门应当加强流域珍稀特有鱼类保护，定期对本行政区域内渔业资源进行普查、监测、评估。渔业主管部门应当在南汀河流域鱼类及其他水生动物重要洄游通道划定禁渔区或者划段设置常年禁渔区，并设立禁渔标志。
在南汀河保护管理范围内的水域禁止下列行为：
（一）从事捕捞、扎巢捕杀亲体和其他危害渔业资源的活动；
（二）实施炸鱼、毒鱼、电鱼等破坏渔业资源的捕捞行为；
（三）在南汀河干流和珍稀特有鱼类洄游的一级支流进行水电开发、拦河闸坝等影响河流自然流淌的工程建设活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在南汀河保护管理范围内的水域禁止下列行为：」
-/
def check_48c4a5102875_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_48c4a5102875_17 (x1 x2 x3 x4 : Bool) :
    check_48c4a5102875_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_48c4a5102875_17, and_assoc]
example : (check_48c4a5102875_17 false false false false, check_48c4a5102875_17 false false false true, check_48c4a5102875_17 true false false false) =
    (false, true, true) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第三十五条　南汀河河道管理范围内禁止下列行为：
（一）建设阻碍行洪的建筑物和构筑物；
（二）堆放、倾倒、填埋矿渣、石渣、泥土、垃圾等废弃物；
（三）侵占、损毁河道堤防、护岸等水工程以及各类测量、监测等附属设施，擅自搭建临时建筑物和其他设施；
（四）擅自填堵、覆盖、缩窄、硬化河道，围河造田，填河造地，改变河道流向；
（五）擅自钻探、开采地下资源；
（六）擅自砍伐护堤护岸林木；
（七）在已征收征用的河道内种植农作物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「南汀河河道管理范围内禁止下列行为：」
-/
def check_48c4a5102875_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_48c4a5102875_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_48c4a5102875_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_48c4a5102875_35, and_assoc]
example : (check_48c4a5102875_35 false false false false false false false false, check_48c4a5102875_35 false false false false false false false true, check_48c4a5102875_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第三十八条　河道采砂实行许可制度。任何单位和个人在南汀河河道管理范围内从事采砂活动，应当向县区水行政部门申请办理河道采砂许可证，并依法缴纳河道采砂相关税收和费用。法律法规有其他规定的，从其规定。
办理河道采砂许可证应当具备下列条件：
（一）符合批准的河道采砂规划；
（二）作业方式符合要求；
（三）采砂设备符合规定要求；
（四）符合年度采砂控制总量要求。
全部条件 · 「办理河道采砂许可证应当具备下列条件：」
-/
def check_48c4a5102875_38 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_48c4a5102875_38 (x1 x2 x3 x4 : Bool) :
    check_48c4a5102875_38 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_48c4a5102875_38, and_assoc]
example : (check_48c4a5102875_38 true true true true, check_48c4a5102875_38 true true true false, check_48c4a5102875_38 false true true true) =
    (true, false, false) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十一条　在南汀河河道管理范围内采砂应当按照采砂规划、计划和采砂许可要求作业，并禁止下列行为：
（一）无证采砂或者在禁采区、禁采期采砂；
（二）伪造、倒卖、涂改、出租、出借或者以其他形式非法使用河道采砂许可证；
（三）采砂设备的安置影响行洪安全，采砂作业对河堤、护堤造成损坏。
禁止行为 · 「在南汀河河道管理范围内采砂应当按照采砂规划、计划和采砂许可要求作业，并禁止下列行为：」
-/
def check_48c4a5102875_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_48c4a5102875_41 (x1 x2 x3 : Bool) :
    check_48c4a5102875_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_48c4a5102875_41, and_assoc]
example : (check_48c4a5102875_41 false false false, check_48c4a5102875_41 false false true, check_48c4a5102875_41 true false false) =
    (false, true, true) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十三条　违反本条例第二十八条规定的，按下列规定处罚：
违反第一项、第二项、第三项、第四项规定的，由林业和草原行政部门依据有关法律法规规定处罚。
违反第五项规定的，由自然资源规划行政部门依据有关法律法规规定处罚。
违反第六项规定，属于自采自用的，由自然资源规划行政部门给予警告，责令停止违法行为，情节严重的处以1000元以上5000元以下罚款；属于经营性行为的，责令停止违法行为，没收采得的矿产品和违法所得，可以并处以2万元以上10万元以下罚款。造成植被破坏的，责令限期恢复。
违反第七项规定的，由水行政部门给予警告，责令停止违法行为，情节严重的处以2万元以上10万元以下罚款。
违反第八项、第九项、第十项规定的，由生态环境行政部门责令停止违法行为，限期采取补救措施，并分别依据有关法律法规规定处罚。
违反第十一项规定的，由农业农村行政部门责令改正，对个人处以2000元以上1万元以下罚款，对单位处以5万元以上10万元以下罚款。
违反第十二项规定的，由农业农村行政部门依据有关法律法规规定处罚。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_48c4a5102875_43 := inBand 100000 500000
theorem rule_48c4a5102875_43 (fen : Nat) :
    check_48c4a5102875_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_48c4a5102875_43 99999, check_48c4a5102875_43 100000, check_48c4a5102875_43 500000, check_48c4a5102875_43 500001) =
    (false, true, true, false) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十四条　违反本条例第三十二条规定，从南汀河流域河
道取用水造成河流下泄流量不足多年平均流量10%的，由水行政部门责令其改正，并处以单次5万元以上10万元以下罚款；造成河流干涸的，处以单次10万元以上50万元以下罚款。
不按规定建设、改造下泄流量设施，由水行政部门责令限期整改，并处以2万元以上10万元以下罚款。
违反本条例第三十三条规定，未按要求安装和维护下泄流量监控设备系统的，由水行政部门责令限期整改，并处以2万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_48c4a5102875_44 := inBand 5000000 10000000
theorem rule_48c4a5102875_44 (fen : Nat) :
    check_48c4a5102875_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_48c4a5102875_44 4999999, check_48c4a5102875_44 5000000, check_48c4a5102875_44 10000000, check_48c4a5102875_44 10000001) =
    (false, true, true, false) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十五条　违反本条例第三十五条规定的，按下列规定予以处罚：
违反第一项规定的，由水行政部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人承担，并处以1万元以上5万元以下罚款。
违反第二项、第七项规定的，由水行政部门责令停止违法行为，限期清除阻碍或者采取其他补救措施，处以1万元以上5万元以下罚款。
违反第三项、第四项规定的，由水行政部门责令停止违法行为，限期恢复原状，造成损失的予以赔偿，并处以1万元以上5万元以下罚款。
违反第五项规定的，由水行政部门责令停止违法行为，没收违法所得，可以并处以2万元以上10万元以下罚款。
违反第六项规定的，由水行政部门责令限期在原地或者异地补种砍伐株数1倍以上5倍以下的林木，并处以砍伐林木价值5倍以上10倍以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_48c4a5102875_45 := inBand 2000000 10000000
theorem rule_48c4a5102875_45 (fen : Nat) :
    check_48c4a5102875_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_48c4a5102875_45 1999999, check_48c4a5102875_45 2000000, check_48c4a5102875_45 10000000, check_48c4a5102875_45 10000001) =
    (false, true, true, false) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十六条　违反本条例第四十条第一项规定的，由水行政部门责令限期整改，逾期未整改或者整改不符合要求的，处以1000元以上5000元以下罚款。
违反本条例第四十条第二项规定的，由水行政部门责令停止违法行为，没收违法所得，并处以5000元以上2万元以下罚款；情节严重的，处以2万元以上10万元以下罚款。
违反本条例第四十一条第一项规定的，由水行政部门责令停止违法行为，没收违法所得，并处以5万元以上15万元以下罚款；持有采砂许可证但在禁采区、禁采期从事河道采砂并且情节严重的，依法吊销河道采砂许可证。
违反本条例第四十一条第二项规定的，由水行政部门责令停止违法行为，没收违法所得，并处以3万元以上15万元以下罚款。
违反本条例第四十一条第三项规定的，由水行政部门责令停止违法行为、赔偿损失、限期整改，逾期未整改或者整改不符合要求的，处以2万元以上10万元以下罚款；情节严重的，依法吊销河道采砂许可证。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_48c4a5102875_46 := inBand 100000 500000
theorem rule_48c4a5102875_46 (fen : Nat) :
    check_48c4a5102875_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_48c4a5102875_46 99999, check_48c4a5102875_46 100000, check_48c4a5102875_46 500000, check_48c4a5102875_46 500001) =
    (false, true, true, false) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第五十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_48c4a5102875_50 := reached 20210101
theorem rule_48c4a5102875_50 (d : Nat) (h : check_48c4a5102875_50 d) (later : Nat) (le : d ≤ later) :
    check_48c4a5102875_50 later := reached_later h le
example : ¬ check_48c4a5102875_50 20201231 ∧ check_48c4a5102875_50 20210101 := by
  unfold check_48c4a5102875_50 reached
  decide

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文
第十五条　在本市行政区域内禁止下列行为：
（一）非法采伐、移植、运输古茶树；
（二）伐树采摘古茶树树叶、花果等；
（三）对古茶树进行挖根、剥皮；
（四）对古茶树进行台刈；
（五）使用危害古茶树生长和茶叶品质的农药、化肥、生长调节剂；
（六）在古茶树保护园区倾倒、堆放生活垃圾和其他废弃物；
（七）擅自移动、破坏和伪造古茶树保护标识；
（八）其他危害古茶树的行为。
禁止行为 · 「在本市行政区域内禁止下列行为：」
-/
def check_b9e8f28ef4ae_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b9e8f28ef4ae_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b9e8f28ef4ae_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b9e8f28ef4ae_15, and_assoc]
example : (check_b9e8f28ef4ae_15 false false false false false false false false, check_b9e8f28ef4ae_15 false false false false false false false true, check_b9e8f28ef4ae_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文
第二十一条　违反本条例规定的，分别由市、县（区）林业行政部门、茶叶管理机构责令停止违法行为，并按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十五条第一项、第二项规定之一的，没收采伐工具、实物、违法所得，并处每株6000元以上3万元以下罚款；
（二）违反本条例第十五条第三项、第四项规定之一的，处500元以上2000元以下罚款；情节严重的，处2000元以上1万元以下罚款；
（三）违反本条例第十五条第五项、第六项规定之一的，责令限期改正；情节严重的，处200元以上1000元以下罚款；
（四）违反本条例第十五条第七项规定的，责令限期恢复改正，并处每个标识100元以上500元以下罚款。
罚款区间 · 「6000元以上3万元以下罚款」
-/
def check_b9e8f28ef4ae_21 := inBand 600000 3000000
theorem rule_b9e8f28ef4ae_21 (fen : Nat) :
    check_b9e8f28ef4ae_21 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (check_b9e8f28ef4ae_21 599999, check_b9e8f28ef4ae_21 600000, check_b9e8f28ef4ae_21 3000000, check_b9e8f28ef4ae_21 3000001) =
    (false, true, true, false) := by decide

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文
第二十四条　违反本条例第十六条第五项规定的，分别由市、县（区）林业行政部门、茶叶管理机构责令停止违法行为，并处以200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_b9e8f28ef4ae_24 := inBand 20000 100000
theorem rule_b9e8f28ef4ae_24 (fen : Nat) :
    check_b9e8f28ef4ae_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b9e8f28ef4ae_24 19999, check_b9e8f28ef4ae_24 20000, check_b9e8f28ef4ae_24 100000, check_b9e8f28ef4ae_24 100001) =
    (false, true, true, false) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第二十九条　城市道路、公共场所、公共水域及岸线管理范围禁止下列行为：
（一）随地吐痰、便溺，随意丢弃果皮、纸屑、烟蒂、瓶（罐）、塑料袋、玻璃制品等废弃物；
（二）随意倾倒生活垃圾、污水、粪便；
（三）随意泼洒餐厨垃圾等油腻物；
（四）擅自设置排污口，向水域及岸线管理范围排放不符合规定的废水、污水、污泥、废油、粪便，倾倒垃圾，抛弃动物尸体或者其他废弃物；
（五）在公共场所和垃圾收集容器内焚烧树叶、木柴、垃圾或者其他废弃物；
（六）从建筑物、车辆向外抛洒物品；
（七）随意堆放建筑材料；
（八）随意倾倒建筑垃圾；
（九）其他损害城市清洁的行为。
禁止行为 · 「城市道路、公共场所、公共水域及岸线管理范围禁止下列行为：」
-/
def check_8ddda9670c42_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8ddda9670c42_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8ddda9670c42_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8ddda9670c42_29, and_assoc]
example : (check_8ddda9670c42_29 false false false false false false false false false, check_8ddda9670c42_29 false false false false false false false false true, check_8ddda9670c42_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第三十六条　乡村主要公共场所禁止下列行为：
（一）随地吐痰、便溺，随意丢弃果皮、纸屑、烟蒂、瓶（罐）、塑料袋、玻璃制品等废弃物；
（二）在临街庭院围墙外搭建厕所、畜禽围栏，堆放垃圾、杂物和粪肥；
（三）在公共场所、乡村公路倾倒垃圾、渣土，打场晒粮、晾晒物品，堆放粪肥、秸秆、杂物和其他废弃物等；
（四）在野外随意丢弃、遗留垃圾，丢弃动物尸体；
（五）在非指定地点倾倒、抛洒或者堆放建筑垃圾；
（六）其他损害乡村清洁的行为。
禁止行为 · 「乡村主要公共场所禁止下列行为：」
-/
def check_8ddda9670c42_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8ddda9670c42_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8ddda9670c42_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8ddda9670c42_36, and_assoc]
example : (check_8ddda9670c42_36 false false false false false false, check_8ddda9670c42_36 false false false false false true, check_8ddda9670c42_36 true false false false false false) =
    (false, true, true) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第三十七条　在江河、湖泊、渠道、水库、水塘及管理范围禁止下列行为：
（一）擅自设置排污口；
（二）向水域及岸线管理范围排放不符合规定的废水、污水、污泥、废油、粪便等污染物；
（三）倾倒生活垃圾、建筑垃圾，丢弃动物尸体及其他废弃物；
（四）其他损害水域清洁的行为。
禁止行为 · 「在江河、湖泊、渠道、水库、水塘及管理范围禁止下列行为：」
-/
def check_8ddda9670c42_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8ddda9670c42_37 (x1 x2 x3 x4 : Bool) :
    check_8ddda9670c42_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8ddda9670c42_37, and_assoc]
example : (check_8ddda9670c42_37 false false false false, check_8ddda9670c42_37 false false false true, check_8ddda9670c42_37 true false false false) =
    (false, true, true) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第三十八条　违反本条例第十九条第一款规定的，由城市管理综合执法机构或者其他有关执法机构责令改正，恢复原状，造成设施损坏的依法承担赔偿责任，对单位处1万元以上10万元以下罚款，对个人处300元以上3000元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_8ddda9670c42_38 := inBand 1000000 10000000
theorem rule_8ddda9670c42_38 (fen : Nat) :
    check_8ddda9670c42_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8ddda9670c42_38 999999, check_8ddda9670c42_38 1000000, check_8ddda9670c42_38 10000000, check_8ddda9670c42_38 10000001) =
    (false, true, true, false) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第三十九条　违反本条例第二十八条规定的，由城市管理综合执法机构给予以下处罚：
（一）违反第一项规定的，对行为人给予警告，责令其限期改正；拒不改正的，处1000元以上5000元以下罚款；流浪动物无人认领的，由城市管理综合执法机构及时处置；
（二）违反第二项、第三项规定的，对行为人给予警告，责令其改正；拒不改正的，处50元罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_8ddda9670c42_39 := inBand 100000 500000
theorem rule_8ddda9670c42_39 (fen : Nat) :
    check_8ddda9670c42_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8ddda9670c42_39 99999, check_8ddda9670c42_39 100000, check_8ddda9670c42_39 500000, check_8ddda9670c42_39 500001) =
    (false, true, true, false) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第四十条　违反本条例第二十九条规定的，由城市管理综合执法机构给予以下处罚：
（一）违反第一项规定的，对行为人给予警告，责令其立即清除；拒不清除的，处50元罚款；
（二）违反第二项、第三项、第六项规定的，责令行为人立即清除，对单位处5000元以上2万元以下罚款，对个人处200元以下罚款；
（三）违反第五项规定的，责令行为人立即改正，并处500元以上2000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_8ddda9670c42_40 := inBand 500000 2000000
theorem rule_8ddda9670c42_40 (fen : Nat) :
    check_8ddda9670c42_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8ddda9670c42_40 499999, check_8ddda9670c42_40 500000, check_8ddda9670c42_40 2000000, check_8ddda9670c42_40 2000001) =
    (false, true, true, false) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第四十一条　违反本条例第三十五条第三款规定未及时清理农业包装物、废弃物的，由村（居）民委员会批评教育，责令行为人及时清理；拒不清理的，由有关执法机构责令其改正，对单位处1万元以上10万元以下罚款，对个人处200元以上2000元以下罚款。
不能确定行为人的，由村（居）民委员会或者村民小组负责清除。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_8ddda9670c42_41 := inBand 1000000 10000000
theorem rule_8ddda9670c42_41 (fen : Nat) :
    check_8ddda9670c42_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8ddda9670c42_41 999999, check_8ddda9670c42_41 1000000, check_8ddda9670c42_41 10000000, check_8ddda9670c42_41 10000001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第十五条　城市公共绿化工程和工程建设项目的附属绿化工程竣工后，项目建设单位应当依法组织设计、施工、监理等单位进行竣工验收；质量监督机构应当按照有关规定监督工程竣工验收。
居住区建设项目附属绿化工程竣工后，建设单位应当在居住区显著位置公布绿地平面图。
项目建设单位应当在城市绿化工程竣工验收合格后15日内，将绿化工程竣工验收资料分别报送自然资源规划行政主管部门和城市绿化行政主管部门备案。
日数余量 · 「15日内」
-/
def check_977cd93c1be2_15 := remaining .day 15
theorem rule_977cd93c1be2_15 (used : Nat) :
    (∃ r : Int, check_977cd93c1be2_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_977cd93c1be2_15 .day 14, check_977cd93c1be2_15 .day 15, check_977cd93c1be2_15 .day 16, check_977cd93c1be2_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第二十三条　任何单位和个人不得擅自修剪、移植或者砍伐城市公共区域的树木。
因工程建设或者养护管理需要砍伐、移植绿化树木的，城市绿化行政主管部门在审批前应当将砍伐、移植树木种类和数量等向社会公示，接受社会监督。
因抢险救灾或者处置突发事件确需砍伐树木的，有关部门应当及时告知城市绿化行政主管部门，并在险情排除或者事件处置后10个工作日内到城市绿化行政主管部门补办手续。
城市绿化树木的修剪和绿化植物的病虫害防治，应当在城市绿化行政主管部门监督指导下严格依照有关技术规范进行。
工作日数余量 · 「10个工作日内」
-/
def check_977cd93c1be2_23 := remaining .workday 10
theorem rule_977cd93c1be2_23 (used : Nat) :
    (∃ r : Int, check_977cd93c1be2_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_977cd93c1be2_23 .workday 9, check_977cd93c1be2_23 .workday 10, check_977cd93c1be2_23 .workday 11, check_977cd93c1be2_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第二十四条　禁止下列损坏城市绿化及其设施的行为：
（一）攀折花木、割草取土、放养家禽、放牧捕猎、堆放杂物及燃放烟花爆竹；
（二）开耕种植、掘取树根、剥取树皮；
（三）放置危害城市绿化的寄生植物、就树建房或者搭棚、捆绑树身、圈围树木；
（四）损毁树木、花草；
（五）损坏绿化标识、围栏和喷灌、灯光等绿化设施；
（六）其他损坏城市绿化及绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_977cd93c1be2_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_977cd93c1be2_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_977cd93c1be2_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_977cd93c1be2_24, and_assoc]
example : (check_977cd93c1be2_24 false false false false false false, check_977cd93c1be2_24 false false false false false true, check_977cd93c1be2_24 true false false false false false) =
    (false, true, true) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第二十六条　违反本条例第十条规定，工程建设项目竣工后，未达到相应绿地率标准的，由城市管理综合行政执法机构责令限期改正；逾期不改正的，按照不足绿地面积，处每平方米1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_977cd93c1be2_26 := inBand 1000000 3000000
theorem rule_977cd93c1be2_26 (fen : Nat) :
    check_977cd93c1be2_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_977cd93c1be2_26 999999, check_977cd93c1be2_26 1000000, check_977cd93c1be2_26 3000000, check_977cd93c1be2_26 3000001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第二十七条　违反本条例第十五条第二款规定，项目建设单位未按规定公示居住区绿地平面图的，由城市管理综合行政执法机构责令限期改正；逾期不改正的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_977cd93c1be2_27 := inBand 200000 1000000
theorem rule_977cd93c1be2_27 (fen : Nat) :
    check_977cd93c1be2_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_977cd93c1be2_27 199999, check_977cd93c1be2_27 200000, check_977cd93c1be2_27 1000000, check_977cd93c1be2_27 1000001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第三十一条　违反本条例第二十三条规定，擅自修剪、移植树木的，由城市管理综合行政执法机构责令停止违法行为，处100元以上1000元以下罚款；擅自砍伐树木的，按照有关法律法规的规定予以处罚；因擅自修剪、移植、砍伐树木造成损失的，依法承担赔偿责任。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_977cd93c1be2_31 := inBand 10000 100000
theorem rule_977cd93c1be2_31 (fen : Nat) :
    check_977cd93c1be2_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_977cd93c1be2_31 9999, check_977cd93c1be2_31 10000, check_977cd93c1be2_31 100000, check_977cd93c1be2_31 100001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第三十二条　违反本条例第二十四条规定的，由城市管理综合行政执法机构责令改正；造成损失的，依法承担赔偿责任，并可以按照下列规定予以处罚：
（一）违反第一项规定的，处100元以上500元以下罚款；
（二）违反第二项规定的，处500元以上1000元以下罚款；
（三）违反第三项、第四项、第五项规定的，处100元以上1000元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_977cd93c1be2_32 := inBand 10000 50000
theorem rule_977cd93c1be2_32 (fen : Nat) :
    check_977cd93c1be2_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_977cd93c1be2_32 9999, check_977cd93c1be2_32 10000, check_977cd93c1be2_32 50000, check_977cd93c1be2_32 50001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第三十三条　违反本条例第二十五条规定的，由城市管理综合行政执法机构责令改正；造成损失的，依法承担赔偿责任，并可以按照下列规定予以处罚：
（一）行驶或者停放车辆、露营、踩踏、采摘花果枝叶的，处100元以上500元以下罚款；
（二）设置商业经营服务摊点的，处500元以上1000元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_977cd93c1be2_33 := inBand 10000 50000
theorem rule_977cd93c1be2_33 (fen : Nat) :
    check_977cd93c1be2_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_977cd93c1be2_33 9999, check_977cd93c1be2_33 10000, check_977cd93c1be2_33 50000, check_977cd93c1be2_33 50001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第三十八条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_977cd93c1be2_38 := reached 20200101
theorem rule_977cd93c1be2_38 (d : Nat) (h : check_977cd93c1be2_38 d) (later : Nat) (le : d ≤ later) :
    check_977cd93c1be2_38 later := reached_later h le
example : ¬ check_977cd93c1be2_38 20191231 ∧ check_977cd93c1be2_38 20200101 := by
  unfold check_977cd93c1be2_38 reached
  decide

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文
第三十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_3a5fdf284e94_37 := reached 20251201
theorem rule_3a5fdf284e94_37 (d : Nat) (h : check_3a5fdf284e94_37 d) (later : Nat) (le : d ≤ later) :
    check_3a5fdf284e94_37 later := reached_later h le
example : ¬ check_3a5fdf284e94_37 20251130 ∧ check_3a5fdf284e94_37 20251201 := by
  unfold check_3a5fdf284e94_37 reached
  decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第十九条　任何单位和个人不得有下列行为：
（一）未经许可从事河道采砂活动；
（二）在禁采区或者禁采期进行采砂活动；
（三）伪造、变造河道采砂许可证从事河道采砂活动；
（四）买卖、出租、出借或者以其他方式转让河道采砂许可证；
（五）在河道管理范围内堆积砂石、废弃物或者拦河蓄砂等影响行洪、航运、河道安全；
（六）在河道采砂活动中危害堤防、桥梁、道路、航道、港口、码头、水工建筑物、水文监测设施、输变电线路等安全；
（七）在河道采砂活动中污染环境、破坏生态；
（八）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_6d735a5fd9fc_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6d735a5fd9fc_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6d735a5fd9fc_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6d735a5fd9fc_19, and_assoc]
example : (check_6d735a5fd9fc_19 false false false false false false false false, check_6d735a5fd9fc_19 false false false false false false false true, check_6d735a5fd9fc_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第二十一条　违反本条例第十八条第一项规定的，由县（区）人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得；未停止违法行为或者未采取补救措施的，处1万元以上5万元以下罚款。
违反本条例第十八条第二项规定的，由县（区）人民政府水行政主管部门责令限期改正；逾期不改正的，处500元以上1000元以下罚款。
违反本条例第十八条第三项规定的，由县（区）人民政府水行政主管部门责令限期改正；逾期不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_6d735a5fd9fc_21 := inBand 50000 100000
theorem rule_6d735a5fd9fc_21 (fen : Nat) :
    check_6d735a5fd9fc_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6d735a5fd9fc_21 49999, check_6d735a5fd9fc_21 50000, check_6d735a5fd9fc_21 100000, check_6d735a5fd9fc_21 100001) =
    (false, true, true, false) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第二十二条　违反本条例第十九条第一项、第二项规定的，由县（区）人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处1万以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款。
违反本条例第十九条第三项、第四项规定的，由县（区）人民政府水行政主管部门收缴或者吊销河道采砂许可证，没收违法所得，并处1万元以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6d735a5fd9fc_22 := inBand 1000000 5000000
theorem rule_6d735a5fd9fc_22 (fen : Nat) :
    check_6d735a5fd9fc_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6d735a5fd9fc_22 999999, check_6d735a5fd9fc_22 1000000, check_6d735a5fd9fc_22 5000000, check_6d735a5fd9fc_22 5000001) =
    (false, true, true, false) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第二十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_6d735a5fd9fc_25 := reached 20240101
theorem rule_6d735a5fd9fc_25 (d : Nat) (h : check_6d735a5fd9fc_25 d) (later : Nat) (le : d ≤ later) :
    check_6d735a5fd9fc_25 later := reached_later h le
example : ¬ check_6d735a5fd9fc_25 20231231 ∧ check_6d735a5fd9fc_25 20240101 := by
  unfold check_6d735a5fd9fc_25 reached
  decide

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_4811a425e0f0_33 := reached 20250101
theorem rule_4811a425e0f0_33 (d : Nat) (h : check_4811a425e0f0_33 d) (later : Nat) (le : d ≤ later) :
    check_4811a425e0f0_33 later := reached_later h le
example : ¬ check_4811a425e0f0_33 20241231 ∧ check_4811a425e0f0_33 20250101 := by
  unfold check_4811a425e0f0_33 reached
  decide

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文
第五条　第三方平台提供者在本市行政区域内设立从事网络餐饮服务分支机构的，应当在设立后30个工作日内，向所在地县（区）市场监督管理部门备案。备案内容包括分支机构名称、地址、法定代表人或者负责人姓名等。
第三方平台提供者应当对入网餐饮服务提供者的法定代表人或者负责人、营业执照、食品经营许可证、健康证明、实际经营地址、上架餐品、经营有效期等进行核验、登记。
工作日数余量 · 「30个工作日内」
-/
def check_15836e2851bd_5 := remaining .workday 30
theorem rule_15836e2851bd_5 (used : Nat) :
    (∃ r : Int, check_15836e2851bd_5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_15836e2851bd_5 .workday 29, check_15836e2851bd_5 .workday 30, check_15836e2851bd_5 .workday 31, check_15836e2851bd_5 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文
第十四条　入网餐饮服务提供者未使用食品安全封签或者未使用具备封签功能的包装物对外送餐品进行封装的，由市场监督管理部门责令改正；拒不改正的，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_15836e2851bd_14 := inBand 20000 50000
theorem rule_15836e2851bd_14 (fen : Nat) :
    check_15836e2851bd_14 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_15836e2851bd_14 19999, check_15836e2851bd_14 20000, check_15836e2851bd_14 50000, check_15836e2851bd_14 50001) =
    (false, true, true, false) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第十七条　在准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建建设项目增加排污量；
（三）丢弃及掩埋动物尸体；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在准保护区内，禁止下列行为：」
-/
def check_4911e91e39dc_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4911e91e39dc_17 (x1 x2 x3 x4 : Bool) :
    check_4911e91e39dc_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4911e91e39dc_17, and_assoc]
example : (check_4911e91e39dc_17 false false false false, check_4911e91e39dc_17 false false false true, check_4911e91e39dc_17 true false false false) =
    (false, true, true) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第十九条　在一级保护区内，除遵守本条例第十八条规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、放养畜禽或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在一级保护区内，除遵守本条例第十八条规定外，还禁止下列行为：」
-/
def check_4911e91e39dc_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4911e91e39dc_19 (x1 x2 x3 : Bool) :
    check_4911e91e39dc_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4911e91e39dc_19, and_assoc]
example : (check_4911e91e39dc_19 false false false, check_4911e91e39dc_19 false false true, check_4911e91e39dc_19 true false false) =
    (false, true, true) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第二十八条　违反本条例第十八条规定的，按照下列规定予以处罚：
（一）违反第三项规定的，由生态环境主管部门责令改正，没收违法所得，处10万元以上100万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭；
（二）违反第四项规定的，由生态环境主管部门责令停止违法行为，处10万元以上50万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（三）违反第五项规定的，由农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处5万元以上10万元以下罚款；农药使用者为个人的，处1万元以下罚款；
（四）违反第六项规定的，由民政主管部门责令限期改正。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_4911e91e39dc_28 := inBand 10000000 100000000
theorem rule_4911e91e39dc_28 (fen : Nat) :
    check_4911e91e39dc_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4911e91e39dc_28 9999999, check_4911e91e39dc_28 10000000, check_4911e91e39dc_28 100000000, check_4911e91e39dc_28 100000001) =
    (false, true, true, false) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第三十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_4911e91e39dc_31 := reached 20210101
theorem rule_4911e91e39dc_31 (d : Nat) (h : check_4911e91e39dc_31 d) (later : Nat) (le : d ≤ later) :
    check_4911e91e39dc_31 later := reached_later h le
example : ¬ check_4911e91e39dc_31 20201231 ∧ check_4911e91e39dc_31 20210101 := by
  unfold check_4911e91e39dc_31 reached
  decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第十七条　风貌协调区内禁止下列行为：
（一）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（二）擅自进行爆破、取土、挖沙、采石、钻探、围填水面等；
（三）占用或者破坏保护规划确定保护的园林、绿地、水面、道路、街巷等；
（四）破坏原有建筑风格、景观、视廊、环境的整体性；
（五）设置、喷绘、张贴损坏或者影响风貌的标牌、广告、招贴等；
（六）擅自设置、移动、涂改或者损毁保护标志；
（七）擅自拆除、占用、迁移、封闭公共设施或者依附公共设施搭建构筑物；
（八）升放孔明灯；
（九）其他有损古镇保护的行为。
禁止行为 · 「风貌协调区内禁止下列行为：」
-/
def check_eee20221e20c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_eee20221e20c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_eee20221e20c_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_eee20221e20c_17, and_assoc]
example : (check_eee20221e20c_17 false false false false false false false false false, check_eee20221e20c_17 false false false false false false false false true, check_eee20221e20c_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第十八条　建设控制区内除本条例第十七条禁止的行为外，还禁止下列行为：
（一）损毁或者擅自迁移、拆除历史建筑，擅自拆除传统风貌建筑；
（二）擅自拆卸、转让历史建筑构件；
（三）擅自对历史建筑、传统风貌建筑进行外部修缮装饰、添加设施以及改变建筑结构或者使用性质；
（四）在历史建筑上刻划、涂污。
禁止行为 · 「建设控制区内除本条例第十七条禁止的行为外，还禁止下列行为：」
-/
def check_eee20221e20c_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eee20221e20c_18 (x1 x2 x3 x4 : Bool) :
    check_eee20221e20c_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eee20221e20c_18, and_assoc]
example : (check_eee20221e20c_18 false false false false, check_eee20221e20c_18 false false false true, check_eee20221e20c_18 true false false false) =
    (false, true, true) := by decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第二十条　违反本条例第十八条第二项规定的，由鲁史镇综合行政执法机构责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取补救措施的，由有能力的单位代为采取其他补救措施，所需费用由违法者承担，可以处1万元以上5万元以下罚款；情节严重的，处10万元以上50万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_eee20221e20c_20 := inBand 1000000 5000000
theorem rule_eee20221e20c_20 (fen : Nat) :
    check_eee20221e20c_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eee20221e20c_20 999999, check_eee20221e20c_20 1000000, check_eee20221e20c_20 5000000, check_eee20221e20c_20 5000001) =
    (false, true, true, false) := by decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第二十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_eee20221e20c_25 := reached 20230101
theorem rule_eee20221e20c_25 (d : Nat) (h : check_eee20221e20c_25 d) (later : Nat) (le : d ≤ later) :
    check_eee20221e20c_25 later := reached_later h le
example : ¬ check_eee20221e20c_25 20221231 ∧ check_eee20221e20c_25 20230101 := by
  unfold check_eee20221e20c_25 reached
  decide

end LocalLaw.Supplement
