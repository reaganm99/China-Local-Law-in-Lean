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

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文
第二十七条　生态林范围内禁止下列行为：
（一）无证采伐、移植林木；
（二）擅自开矿、采石、挖砂、取土、采种；
（三）擅自设置户外广告设施；
（四）砍柴、放牧；
（五）焚纸、烧香、燃放烟花爆竹、焚烧秸秆、烧荒或者野炊；
（六）狩猎、乱挖滥采野生植物；
（七）排放污水、倾倒废弃物；
（八）使用剧毒和高残留农药；
（九）毁坏森林防火设施、管护配套设施；
（十）其他毁坏林地和林木的行为。
禁止行为 · 「生态林范围内禁止下列行为：」
-/
def check_ffd240a1b87f_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ffd240a1b87f_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ffd240a1b87f_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ffd240a1b87f_27, and_assoc]
example : (check_ffd240a1b87f_27 false false false false false false false false false false, check_ffd240a1b87f_27 false false false false false false false false false true, check_ffd240a1b87f_27 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文
第三十六条　违反本条例规定，有下列行为之一的，由市或者县（市）、区林业行政主管部门责令限期恢复原状或者赔偿损失，并处以五百元以上二千元以下罚款：
（一）违反第二十六条第二款规定的；
（二）有第二十七条第九项行为的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市或者县（市）、区林业行政主管部门责令限期恢复原状或者赔偿损失，并处以五百元以上二千元以下罚款：」
-/
def check_ffd240a1b87f_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ffd240a1b87f_36 (x1 x2 : Bool) :
    check_ffd240a1b87f_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ffd240a1b87f_36]
example : (check_ffd240a1b87f_36 false false, check_ffd240a1b87f_36 false true, check_ffd240a1b87f_36 true false) =
    (false, true, true) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文
第三十八条　违反本条例规定，有下列行为之一的，由市或者县（市）、区林业行政主管部门责令限期恢复原状，并按照占用林地面积每平方米三十元处以罚款：
（一）违反第二十八条第一款规定，非法占用生态林林地的；
（二）违反第二十九条第一款规定的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市或者县（市）、区林业行政主管部门责令限期恢复原状，并按照占用林地面积每平方米三十元处以罚款：」
-/
def check_ffd240a1b87f_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ffd240a1b87f_38 (x1 x2 : Bool) :
    check_ffd240a1b87f_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ffd240a1b87f_38]
example : (check_ffd240a1b87f_38 false false, check_ffd240a1b87f_38 false true, check_ffd240a1b87f_38 true false) =
    (false, true, true) := by decide

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文
第四十条　有下列行为之一的，由市、县（市）、区矿产资源主管部门进行处罚：
（一）违反本条例规定，擅自改变开采方案、开采设计进行施工，责令限期改正，处以五千元以上一万元以下罚款；
（二）违反本条例第三十四条规定，收购无证采矿者的矿产品的，没收违法所得，并处违法所得百分之十以上百分之三十以下罚款。
任一情形 · 「有下列行为之一的，由市、县（市）、区矿产资源主管部门进行处罚：」
-/
def check_6360480652f7_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6360480652f7_40 (x1 x2 : Bool) :
    check_6360480652f7_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6360480652f7_40]
example : (check_6360480652f7_40 false false, check_6360480652f7_40 false true, check_6360480652f7_40 true false) =
    (false, true, true) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第二十五条　禁止下列扰乱社会急救医疗秩序的行为：
（一）冒用急救医疗中心（站）的名称或者"120"急救标志；
（二）擅自喷涂、安装、使用急救医疗车辆专用的或者与其相类似的标志图案、警报器或者标志灯具；
（三）恶意拨打"120"社会急救医疗特服电话；
（四）阻碍执行急救医疗任务的急救医疗车辆通行；
（五）非法扣留、损毁急救医疗车辆及急救医疗设备；
（六）阻碍急救人员施救；
（七）侮辱殴打急救人员；
（八）其他扰乱社会急救医疗秩序的行为。
禁止行为 · 「禁止下列扰乱社会急救医疗秩序的行为：」
-/
def check_1fed1a9eb02e_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1fed1a9eb02e_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1fed1a9eb02e_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1fed1a9eb02e_25, and_assoc]
example : (check_1fed1a9eb02e_25 false false false false false false false false, check_1fed1a9eb02e_25 false false false false false false false true, check_1fed1a9eb02e_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第三十六条　急救医疗中心（站）有下列行为之一的，由市、县（市、区）卫生行政部门给予警告；造成严重后果的，处以五千元以上三万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未执行二十四小时应诊制度的；
（二）配备的急救人员不符合规定的；
（三）不服从指挥调度或者拒绝、推诿、拖延救治急、危、重伤病员的；
（四）未在规定时间内派出急救医疗车辆和急救人员的；
（五）未按照规定办理交接手续的；
（六）擅自动用"120"急救车辆执行非"120"急救任务的；
（七）其他违反本条例规定的行为。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1fed1a9eb02e_36 := inBand 500000 3000000
theorem rule_1fed1a9eb02e_36 (fen : Nat) :
    check_1fed1a9eb02e_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1fed1a9eb02e_36 499999, check_1fed1a9eb02e_36 500000, check_1fed1a9eb02e_36 3000000, check_1fed1a9eb02e_36 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第三十七条　急救人员有下列情形之一的，由卫生行政部门或者有关部门依照《中华人民共和国执业医师法》、国务院《护士条例》和《突发公共卫生事件应急条例》等法律、法规规定予以处罚：
（一）未采取紧急救护措施，延误抢救时机造成严重后果的；
（二）未按照医疗技术操作规范和护理技术操作规范实施救治，造成伤病员身体损害或者其他严重后果的；
（三）在突发公共事件等紧急情况下，不服从紧急医疗救援机构统一调度指挥的；
（四）其他违反本条例规定的情形。
任一情形 · 「急救人员有下列情形之一的，由卫生行政部门或者有关部门依照《中华人民共和国执业医师法》、国务院《护士条例》和《突发公共卫生事件应急条例》等法律、法规规定予以处罚：」
-/
def check_1fed1a9eb02e_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1fed1a9eb02e_37 (x1 x2 x3 x4 : Bool) :
    check_1fed1a9eb02e_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1fed1a9eb02e_37, and_assoc]
example : (check_1fed1a9eb02e_37 false false false false, check_1fed1a9eb02e_37 false false false true, check_1fed1a9eb02e_37 true false false false) =
    (false, true, true) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文
第四十条　违反本条例规定，有下列行为之一的，由市、县（市、区）水行政主管部门责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款：
（一）计划用水单位未经核定用水指标擅自用水的；
（二）使用自来水进行水产养殖和农业灌溉的；
（三）使用国家强制报废的用水设备、器具的；
（四）取用地热水、矿泉水未与自来水分设管道供水的；
（五）经营洗浴、洗车场（点）、游泳、水上娱乐项目的单位和个人，未按规定安装使用节水设施、器具或者未按有关规定建立循环用水系统的；
（六）单位对居民生活用水实行包费制的；
（七）供水、用水单位因管理不善造成严重水浪费的；
（八）计划用水单位擅自停止使用节水设施的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_93431f97273a_40 := inBand 500000 5000000
theorem rule_93431f97273a_40 (fen : Nat) :
    check_93431f97273a_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_93431f97273a_40 499999, check_93431f97273a_40 500000, check_93431f97273a_40 5000000, check_93431f97273a_40 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文
第四十一条　违反本条例规定，有下列行为之一的，由市、县（市、区）水行政主管部门责令限期改正；逾期不改正的，限制其用水量，并可处以两千元以上二万元以下罚款：
（一）冷冻机及其他制冷设备的冷却水，未经循环使用而直接排放的；
（二）计划用水单位未按规定进行水平衡测试的。
罚款区间 · 「两千元以上二万元以下罚款」
-/
def check_93431f97273a_41 := inBand 200000 2000000
theorem rule_93431f97273a_41 (fen : Nat) :
    check_93431f97273a_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_93431f97273a_41 199999, check_93431f97273a_41 200000, check_93431f97273a_41 2000000, check_93431f97273a_41 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文
第四十四条　违反本条例规定，建设工程未按规定配套建设节约用水设施，或配套建设的节约用水设施未达到国家规定要求，擅自投入使用的，由市、县（市、区）水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
违反本条例规定，未配套建设中水设施的，由市、县（市、区）水行政主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_93431f97273a_44 := inBand 5000000 10000000
theorem rule_93431f97273a_44 (fen : Nat) :
    check_93431f97273a_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_93431f97273a_44 4999999, check_93431f97273a_44 5000000, check_93431f97273a_44 10000000, check_93431f97273a_44 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文
第九条　从事巡游出租汽车、网络预约出租汽车客运经营，有下列情形之一的，由市交通运输行政主管部门扣押车辆，责令停止经营，没收违法所得,并按照以下规定给予处罚：
（一）未取得经营许可的，处一万元以上三万元以下罚款；
（二）未取得巡游出租汽车道路运输证或者网络预约出租汽车运输证的，处三千元以上一万元以下罚款；
（三）驾驶人员未取得从业资格的，处二百元以上二千元以下罚款。
任一情形 · 「从事巡游出租汽车、网络预约出租汽车客运经营，有下列情形之一的，由市交通运输行政主管部门扣押车辆，责令停止经营，没收违法所得,并按照以下规定给予处罚：」
-/
def check_655318b15074_9 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_655318b15074_9 (x1 x2 x3 : Bool) :
    check_655318b15074_9 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_655318b15074_9, and_assoc]
example : (check_655318b15074_9 false false false, check_655318b15074_9 false false true, check_655318b15074_9 true false false) =
    (false, true, true) := by decide

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文
第十一条　违反本规定第五条规定的，由市交通运输行政主管部门扣押车辆，按照下列规定处罚：
（一）擅自喷涂巡游出租汽车专用车身配色和图案标识的，责令限期改正，处二万元罚款；
（二）擅自安装巡游出租汽车专用营运标识、设施的，没收安装的专用营运标识、设施，处五千元以上一万元以下罚款；
（三）擅自喷涂巡游出租汽车专用车身配色和图案标识，并安装巡游出租汽车专用营运标识、设施的，没收假冒车辆及安装的专用营运标识、设施，可处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_655318b15074_11 := inBand 500000 1000000
theorem rule_655318b15074_11 (fen : Nat) :
    check_655318b15074_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_655318b15074_11 499999, check_655318b15074_11 500000, check_655318b15074_11 1000000, check_655318b15074_11 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文
第五十一条　违反本条例第二十九条第一款规定的，由水行政主管部门责令停止违法行为，按照下列规定予以处罚：
（一）违反第二项规定，在禁止区域游泳、垂钓的，处二百元罚款；在禁止区域野炊的，处五百元以上五千元以下罚款；
（二）违反第三项规定的，处二千元以上二万元以下罚款；
（三）违反第八项规定的，处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_630ed554cab9_51 := inBand 50000 500000
theorem rule_630ed554cab9_51 (fen : Nat) :
    check_630ed554cab9_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_630ed554cab9_51 49999, check_630ed554cab9_51 50000, check_630ed554cab9_51 500000, check_630ed554cab9_51 500001) =
    (false, true, true, false) := by decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文
第二十二条　在郑韩故城遗址保护范围内，禁止下列行为：
（一）在文物本体及其保护设施上涂污、刻划、张贴或者攀爬；
（二）在文物本体上垦荒、放牧；
（三）种植不符合遗址保护规划的树木；
（四）建窑、打井、挖塘、挖洞、挖渠、取土；
（五）建墓、立碑；
（六）焚烧、野炊；
（七）燃放烟花爆竹；
（八）倾倒、堆放垃圾和废弃物；
（九）存放易燃、易爆、腐蚀性物品；
（十）设置商业广告；
（十一）擅自采矿，排放污染物；
（十二）其他危害或者可能危害遗址安全的行为。
禁止行为 · 「在郑韩故城遗址保护范围内，禁止下列行为：」
-/
def check_bfe2488d6c84_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_bfe2488d6c84_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_bfe2488d6c84_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_bfe2488d6c84_22, and_assoc]
example : (check_bfe2488d6c84_22 false false false false false false false false false false false false, check_bfe2488d6c84_22 false false false false false false false false false false false true, check_bfe2488d6c84_22 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文
第三十七条　违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反第十一条第二款规定的，由新郑市文物行政部门责令恢复原状或者赔偿损失，可处以二百元以上二千元以下罚款；
（二）违反第二十二条第一项、第二项规定的，由新郑市文物行政部门给予警告，可并处以二百元以下罚款；造成损失的，依法予以赔偿；
（三）违反第二十二条第三项规定的，由新郑市文物行政部门责令恢复原状，给予警告；
（四）违反第二十二条第四项规定的，由新郑市文物行政部门责令恢复原状，处以二千元以上一万元以下罚款；
（五）违反第二十二条第七项规定的，由公安机关责令停止燃放，处以三百元以上五百元以下罚款；
（六）违反第二十二条第十项规定的，由新郑市有关行政部门责令停止施工并恢复原状，处以二千元以上二万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定予以处罚：」
-/
def check_bfe2488d6c84_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bfe2488d6c84_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bfe2488d6c84_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bfe2488d6c84_37, and_assoc]
example : (check_bfe2488d6c84_37 false false false false false false, check_bfe2488d6c84_37 false false false false false true, check_bfe2488d6c84_37 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第十四条　申请举行的集会、游行、示威，有下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：
（一）在交通拥挤路段的交通高峰时间内；
（二）同一时间、地点、路线已有他人申请并已获得许可的；
（三）与重要外事活动、大型文娱、体育等活动在时间、地点、路线相冲突的；
（四）其地点或者途经路线因建设施工禁止通行的；
（五）其地点或者途经路线正在发生传染病疫情的；
（六）有影响集会、游行、示威顺利进行或者严重影响交通秩序和社会秩序其他情况的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：」
-/
def check_7acf1d803c0b_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7acf1d803c0b_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7acf1d803c0b_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7acf1d803c0b_14, and_assoc]
example : (check_7acf1d803c0b_14 false false false false false false, check_7acf1d803c0b_14 false false false false false true, check_7acf1d803c0b_14 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第十五条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_7acf1d803c0b_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7acf1d803c0b_15 (x1 x2 x3 x4 : Bool) :
    check_7acf1d803c0b_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7acf1d803c0b_15, and_assoc]
example : (check_7acf1d803c0b_15 false false false false, check_7acf1d803c0b_15 false false false true, check_7acf1d803c0b_15 true false false false) =
    (false, true, true) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第二十三条　游行队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权决定改变游行队伍的行进路线，并及时通知游行的负责人：
（一）发生重大交通事故造成交通阻塞尚未排除的；
（二）发生火灾事故的；
（三）发生重大治安、刑事案件，正在勘查现场、设卡堵截、追捕案犯的；
（四）其他不可预料的情况。
任一情形 · 「游行队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权决定改变游行队伍的行进路线，并及时通知游行的负责人：」
-/
def check_7acf1d803c0b_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7acf1d803c0b_23 (x1 x2 x3 x4 : Bool) :
    check_7acf1d803c0b_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7acf1d803c0b_23, and_assoc]
example : (check_7acf1d803c0b_23 false false false false, check_7acf1d803c0b_23 false false false true, check_7acf1d803c0b_23 true false false false) =
    (false, true, true) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第二十八条　参加集会、游行、示威的人员必须遵守国家法律、法规，不得有下列行为：
（一）进行犯罪活动或者煽动他人犯罪；
（二）投掷危及人身安全的物品；
（三）携带武器、管制刀具和爆炸物；
（四）拦截车辆，设置路障，破坏交通工具和交通设施；
（五）发表、呼喊、散发与许可内容不相符的演说、口号、传单和举持与许可内容不相符的旗帜、横幅、标语牌；
（六）沿途刻画、涂写或张贴标语；
（七）侵占或者损毁园林、绿地及其他公共设施和公私财物；
（八）诽谤、侮辱他人或者造谣滋事；
（九）聚众冲击党政军领导机关和司法机关，干扰其公务活动、外事活动和审判活动。
禁止行为 · 「参加集会、游行、示威的人员必须遵守国家法律、法规，不得有下列行为：」
-/
def check_7acf1d803c0b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7acf1d803c0b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7acf1d803c0b_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7acf1d803c0b_28, and_assoc]
example : (check_7acf1d803c0b_28 false false false false false false false false false, check_7acf1d803c0b_28 false false false false false false false false true, check_7acf1d803c0b_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文
第二十条　网格长（员）和其他参与网格化服务管理的工作人员在履职过程中不得有下列行为：
（一）泄露国家秘密、商业秘密、工作秘密、个人隐私以及其他不宜公开的信息；
（二）利用工作之便谋取私利；
（三）在工作中弄虚作假、推诿塞责，瞒报、迟报、谎报网格事件；
（四）态度蛮横、行为粗暴或者故意刁难服务对象；
（五）其他违反网格化服务管理规定的行为。
禁止行为 · 「网格长（员）和其他参与网格化服务管理的工作人员在履职过程中不得有下列行为：」
-/
def check_a143e5bd4fff_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a143e5bd4fff_20 (x1 x2 x3 x4 x5 : Bool) :
    check_a143e5bd4fff_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a143e5bd4fff_20, and_assoc]
example : (check_a143e5bd4fff_20 false false false false false, check_a143e5bd4fff_20 false false false false true, check_a143e5bd4fff_20 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文
第四十四条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_a143e5bd4fff_44 := reached 20260601
theorem rule_a143e5bd4fff_44 (d : Nat) (h : check_a143e5bd4fff_44 d) (later : Nat) (le : d ≤ later) :
    check_a143e5bd4fff_44 later := reached_later h le
example : ¬ check_a143e5bd4fff_44 20260531 ∧ check_a143e5bd4fff_44 20260601 := by
  unfold check_a143e5bd4fff_44 reached
  decide

end LocalLaw.Supplement
