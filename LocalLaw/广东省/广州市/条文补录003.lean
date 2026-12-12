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

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文
第六十四条　本条例自2022年6月5日起施行。
施行日 · 「本条例自2022年6月5日起施行。」
-/
def check_369481497de3_64 := reached 20220605
theorem rule_369481497de3_64 (d : Nat) (h : check_369481497de3_64 d) (later : Nat) (le : d ≤ later) :
    check_369481497de3_64 later := reached_later h le
example : ¬ check_369481497de3_64 20220604 ∧ check_369481497de3_64 20220605 := by
  unfold check_369481497de3_64 reached
  decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第五十五条　市、区人民政府有关行政管理部门、执法部门和区、镇人民政府及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十二条第一款规定，未制定生活垃圾分类指南并向社会公布的；
（二）违反本条例第十二条第二款、第十八条第一款规定，未编制低值可回收物目录或者可回收物目录、拟定推动低值可回收物资源化利用优惠政策的；
（三）违反本条例第十六条第一款规定，未制定生活垃圾分类收集容器的设置和使用指南的；
（四）违反本条例第十七条第三款规定，未将生活垃圾分类投放的要求、模式以及投放结果不符合分类标准的相关责任等内容纳入前期物业服务合同、物业服务合同示范文本的；
（五）违反本条例第十八条第二款规定，未按规定建设和运营可回收物分拣中转站和分拣中心，未建立可回收物回收利用信息平台，或者未向社会公众提供预约回收服务以及可回收物目录、交易价格、回收方式等信息的；
（六）违反本条例第二十九条第二款规定，未制定生活垃圾临时堆放点和简易填埋场关停后的综合治理方案并限期治理的；
（七）违反本条例第三十八条规定，未采取措施实行净菜上市和洁净农副产品进城，未限制商场、超市等商品零售场所向消费者提供塑料购物袋的；
（八）违反本条例第四十九条规定，未对生活垃圾的组成、性质、产量等进行常规性调查，未对生活垃圾分类情况进行定期评估，或者未对生活垃圾分类管理责任人或从事生活垃圾分类收集、运输、处置服务的单位进行监督检查的；
（九）违反本条例第五十条规定，未按照有关标准对餐厨垃圾无害化就近就地处置设施、生活垃圾集中转运和处置设施以及循环经济产业园的处置设施产生的废水、废气、废渣、噪声等污染物排放情况进行监测，或者未按规定公布监测信息的；
（十）违反本条例第五十一条规定，未制定本行政区域生活垃圾收集、运输、处置应急预案，或者未按规定启动应急预案的；
（十一）违反本条例第五十三条规定，未建立生活垃圾分类收集、运输和处置服务单位的信用档案，或者未将服务单位的违规行为和处理结果等信息纳入信用档案和环境卫生服务单位信用评价体系的；
（十二）其他违反本条例规定的行为。
任一情形 · 「市、区人民政府有关行政管理部门、执法部门和区、镇人民政府及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b0306e9adc9d_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_b0306e9adc9d_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_b0306e9adc9d_55 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_b0306e9adc9d_55, and_assoc]
example : (check_b0306e9adc9d_55 false false false false false false false false false false false false, check_b0306e9adc9d_55 false false false false false false false false false false false true, check_b0306e9adc9d_55 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第五十六条　个人违反本条例第十三条第一款或者第二款第一项、第二项、第三项、第四项规定，未按规定将生活垃圾分类投放到指定的收集点或者收集容器内的，由城市管理综合执法机关责令改正；情节严重的，处一百元以上五百元以下的罚款。
个人违反本条例第十三条第二款第五项、第六项规定，未按规定投放废弃的大件家具或者电器电子产品的，由城市管理综合执法机关责令改正；情节严重的，处一百元以上五百元以下的罚款。
产生生活垃圾的单位违反本条例第十三条第三款规定，未按规定投放生活垃圾，交付收集单位的生活垃圾不符合分类标准的，由城市管理综合执法机关责令改正；情节严重的，处五万元以上五十万元以下的罚款，并在市政府电子政务信息平台公布处罚结果。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_b0306e9adc9d_56 := inBand 5000000 50000000
theorem rule_b0306e9adc9d_56 (fen : Nat) :
    check_b0306e9adc9d_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b0306e9adc9d_56 4999999, check_b0306e9adc9d_56 5000000, check_b0306e9adc9d_56 50000000, check_b0306e9adc9d_56 50000001) =
    (false, true, true, false) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第五十七条　餐饮垃圾产生者或者集贸市场、超市管理者违反本条例第十四条规定，未落实渣水分离、油水分离、单独分类、密闭存放、粉碎脱水等要求的，由城市管理综合执法机关责令限期改正，可以处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b0306e9adc9d_57 := inBand 500000 5000000
theorem rule_b0306e9adc9d_57 (fen : Nat) :
    check_b0306e9adc9d_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b0306e9adc9d_57 499999, check_b0306e9adc9d_57 500000, check_b0306e9adc9d_57 5000000, check_b0306e9adc9d_57 5000001) =
    (false, true, true, false) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第五十八条　生活垃圾分类收集、运输单位有下列情形之一的，由城市管理综合执法机关进行处理：
（一）违反本条例第二十一条第一款规定，混合收集、运输已分类的生活垃圾的，责令限期改正，处一千元以上五千元以下的罚款；
（二）违反本条例第二十五条第二项规定，未在运输车辆上标注所运输生活垃圾的类别标识的，责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款；
（三）违反本条例第二十五条第三项规定，未按规定的时间、频次、路线和要求分类收集、运输生活垃圾的，责令限期改正，可以并处五千元以上五万元以下的罚款；在运输过程中沿途丢弃、撒漏生活垃圾，滴漏污水的，责令限期改正，处五万元以上五十万元以下的罚款，没收违法所得；
（四）违反本条例第二十五条第四项规定，未按规定在转运站密闭存放生活垃圾或者存放时间超过十二小时的，责令限期改正，可以处五千元以上五万元以下的罚款。
生活垃圾分类收集、运输单位违反本条例第二十五条第五项规定，未按照工程技术规范、操作规程处理废水、废气、废渣、噪声，污染环境的，由生态环境主管部门依照《中华人民共和国固体废物污染环境防治法》有关规定处理。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_b0306e9adc9d_58 := inBand 5000000 50000000
theorem rule_b0306e9adc9d_58 (fen : Nat) :
    check_b0306e9adc9d_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b0306e9adc9d_58 4999999, check_b0306e9adc9d_58 5000000, check_b0306e9adc9d_58 50000000, check_b0306e9adc9d_58 50000001) =
    (false, true, true, false) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第五十九条　生活垃圾分类处置单位有下列情形之一的，由城市管理综合执法机关进行处理：
（一）违反本条例第二十一条第一款规定，混合处置已分类的生活垃圾的，处一万元以上五万元以下的罚款；
（二）违反本条例第三十二条第八项规定，未建立管理台账并记录相关情况的，责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款；
（三）违反本条例第三十二条第九项规定，未经同意擅自停业、歇业的，责令限期改正，处十万元以上一百万元以下的罚款，没收违法所得。
生活垃圾分类处置单位违反本条例第三十二条第三项规定，未按规定及时处理废水、废气、废渣、噪声等，污染环境的，由生态环境主管部门依照《中华人民共和国固体废物污染环境防治法》有关规定处理。
生活垃圾分类处置单位违反本条例第三十二条第四项、第五项、第六项规定，未按规定制定环境监测计划并进行环境监测，或者未定期公开生活垃圾处置设施的运行情况的，由生态环境行政管理部门责令限期改正，处二万元以上二十万元以下的罚款，逾期不改正的，责令停产整治；未安装污染物排放在线监测系统、实时监测污染物的排放情况并公开污染排放数据的，由生态环境行政管理部门依照《中华人民共和国固体废物污染环境防治法》有关规定处理。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b0306e9adc9d_59 := inBand 1000000 5000000
theorem rule_b0306e9adc9d_59 (fen : Nat) :
    check_b0306e9adc9d_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b0306e9adc9d_59 999999, check_b0306e9adc9d_59 1000000, check_b0306e9adc9d_59 5000000, check_b0306e9adc9d_59 5000001) =
    (false, true, true, false) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第六十条　餐饮垃圾产生者或者收运处置单位违反本条例第三十五条第三款规定，未正确履行如实记载或及时报告义务的，由城市管理综合执法机关责令限期改正，可以处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b0306e9adc9d_60 := inBand 500000 5000000
theorem rule_b0306e9adc9d_60 (fen : Nat) :
    check_b0306e9adc9d_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b0306e9adc9d_60 499999, check_b0306e9adc9d_60 500000, check_b0306e9adc9d_60 5000000, check_b0306e9adc9d_60 5000001) =
    (false, true, true, false) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第六十一条　餐饮、娱乐、宾馆等服务性经营者违反本条例第四十条第一款规定，未设置可重复使用消费用品的推荐标识的，由城市管理综合执法机关责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_b0306e9adc9d_61 := inBand 100000 300000
theorem rule_b0306e9adc9d_61 (fen : Nat) :
    check_b0306e9adc9d_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b0306e9adc9d_61 99999, check_b0306e9adc9d_61 100000, check_b0306e9adc9d_61 300000, check_b0306e9adc9d_61 300001) =
    (false, true, true, false) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第三十二条　鼓励单位和个人举报或者投诉生猪屠宰和生猪产品流通过程中的违法行为。
生猪屠宰和生猪产品流通行政主管部门对有关生猪屠宰和生猪产品流通过程中违法行为的举报或者投诉，应当及时受理。署名举报或者投诉的，生猪屠宰和生猪产品流通行政主管部门应当在接到举报或者投诉之日起十日内，将查处情况告知举报人或者投诉人。
举报或者投诉的案件涉及使用暴力、威胁手段，强买强卖，举报人或者投诉人向公安部门举报或者投诉的，公安部门应当依法及时查处，并依照前款规定告知举报人或者投诉人。
负有协助实施本条例职责的其他部门接到本条规定的有关举报或者投诉的，应当接受；对于不属于本部门职能范围的事项，应当移交生猪屠宰和生猪产品流通行政主管部门或者公安部门处理。
举报或者投诉的案件查证属实的，由生猪屠宰和生猪产品流通行政主管部门或者相关部门按照有关规定给予举报人或者投诉人奖励。
日数余量 · 「十日内」
-/
def check_03f283a6cda7_32 := remaining .day 10
theorem rule_03f283a6cda7_32 (used : Nat) :
    (∃ r : Int, check_03f283a6cda7_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_03f283a6cda7_32 .day 9, check_03f283a6cda7_32 .day 10, check_03f283a6cda7_32 .day 11, check_03f283a6cda7_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第三十四条　有下列行为之一的，由生猪屠宰和生猪产品流通行政主管部门或者有关部门依照国务院《生猪屠宰管理条例》和有关法律法规的规定处罚：
（一）违反本条例第九条第一款规定，未经许可屠宰生猪的；
（二）违反本条例第九条第二款规定，为非法屠宰生猪提供屠宰场所、屠宰工具、运输工具、运输服务或者仓储设施的；
（三）违反本条例第十二条规定，屠宰厂（场）不按照国家规定的操作规程和技术要求屠宰生猪，不能保证生猪产品质量安全的；
（四）违反本条例第十九条第二款规定，屠宰厂（场）出厂（场）未经检验或者经检验不合格的生猪产品的；
（五）违反本条例第十九条第三款规定，未依法处理检验不合格的生猪产品的；
（六）违反本条例规定，伪造、转让、涂改、冒用生猪屠宰许可证、畜产品检验合格证明和标志的；
（七）违反本条例第二十二条第二款规定，经营、使用非法屠宰的、未经检验或者经检验不合格的生猪产品的；
（八）违反本条例第二十二条第二款规定，经营注水或者注入、涂抹了有毒、有害物质的生猪产品的；
（九）违反本条例第二十四条第一款规定，运输生猪产品的车辆不符合规定条件的；
（十）违反本条例第二十九条规定，对生猪、生猪产品注水或者注入、涂抹有毒、有害物质以及实施其他影响生猪产品质量安全行为的。
任一情形 · 「有下列行为之一的，由生猪屠宰和生猪产品流通行政主管部门或者有关部门依照国务院《生猪屠宰管理条例》和有关法律法规的规定处罚：」
-/
def check_03f283a6cda7_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_03f283a6cda7_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_03f283a6cda7_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_03f283a6cda7_34, and_assoc]
example : (check_03f283a6cda7_34 false false false false false false false false false false, check_03f283a6cda7_34 false false false false false false false false false true, check_03f283a6cda7_34 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第三十五条　违反本条例规定，有下列行为之一的，由动物防疫监督机构依照《中华人民共和国动物防疫法》的有关规定处罚：
（一）违反本条例第十六条第一款规定，屠宰厂（场）屠宰未经检疫或者经检疫不合格的生猪的；
（二）违反本条例第十九条第二款规定，屠宰厂（场）出厂（场）未经检疫或者经检疫不合格的生猪产品的；
（三）违反本条例第十九条第三款规定，未依法处理经检疫不合格的生猪和生猪产品的；
（四）违反本条例第二十一条规定，伪造、转让、涂改、冒用动物产品检疫合格证明的；
（五）违反本条例第二十二、二十八条规定，经营没有动物、动物产品检疫合格证明的生猪、生猪产品的；
（六）违反本条例第二十四条第三款规定，运输生猪产品没有随车携带有效的动物产品检疫合格证明的。
任一情形 · 「违反本条例规定，有下列行为之一的，由动物防疫监督机构依照《中华人民共和国动物防疫法》的有关规定处罚：」
-/
def check_03f283a6cda7_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_03f283a6cda7_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_03f283a6cda7_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_03f283a6cda7_35, and_assoc]
example : (check_03f283a6cda7_35 false false false false false false, check_03f283a6cda7_35 false false false false false true, check_03f283a6cda7_35 true false false false false false) =
    (false, true, true) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第四十五条　违反本条例第二十八条第一款规定，场外批发生猪的，由生猪屠宰和生猪产品流通行政主管部门处以五千元以上一万元以下的罚款。
生猪批发市场开办者违反第二十八条第二款第（一）、（二）项规定，允许无照批发生猪以及经营死猪、无检疫合格证明的生猪的，由生猪屠宰和生猪产品流通行政主管部门按照本条例第四十三条的规定予以处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_03f283a6cda7_45 := inBand 500000 1000000
theorem rule_03f283a6cda7_45 (fen : Nat) :
    check_03f283a6cda7_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_03f283a6cda7_45 499999, check_03f283a6cda7_45 500000, check_03f283a6cda7_45 1000000, check_03f283a6cda7_45 1000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第十一条　违反本规定第十条第一款、第二款规定，经营者非法改装、加装、拼装电动自行车的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处五千元以上五万元以下罚款。非法改装、加装、拼装电动自行车受到三次以上行政处罚，再次非法改装、加装、拼装的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处三万元以上十万元以下罚款；情节严重的，可以责令停业整顿。法律法规另有规定的，从其规定。
违反本规定第十条第一款、第二款规定，个人非法改装、加装、拼装电动自行车的，由公安机关交通管理部门责令改正，处五百元以上五千元以下罚款。
违反本规定第十条第三款规定，编发、传播非法改装、加装、拼装电动自行车信息的，由相关行政管理部门依照《中华人民共和国广告法》、《中华人民共和国电信条例》、《互联网信息服务管理办法》等法律法规和规章的规定处理。
为他人非法改装、加装、拼装电动自行车，造成人身损害或者财产损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4d4de3aad202_11 := inBand 500000 5000000
theorem rule_4d4de3aad202_11 (fen : Nat) :
    check_4d4de3aad202_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4d4de3aad202_11 499999, check_4d4de3aad202_11 500000, check_4d4de3aad202_11 5000000, check_4d4de3aad202_11 5000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第十五条　已注册登记的电动自行车有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请变更登记：
（一）电动自行车所有人变更的。
（二）更换电动机的。
（三）改变车身颜色的。
电动自行车所有人联系方式、身份证明名称或者号码变更的，应当在十个工作日内向公安机关交通管理部门备案。
工作日数余量 · 「十个工作日内」
-/
def check_4d4de3aad202_15 := remaining .workday 10
theorem rule_4d4de3aad202_15 (used : Nat) :
    (∃ r : Int, check_4d4de3aad202_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4d4de3aad202_15 .workday 9, check_4d4de3aad202_15 .workday 10, check_4d4de3aad202_15 .workday 11, check_4d4de3aad202_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第十七条　电动自行车的号牌、行驶证丢失或者损毁的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请补领、换领。
日数余量 · 「三十日内」
-/
def check_4d4de3aad202_17 := remaining .day 30
theorem rule_4d4de3aad202_17 (used : Nat) :
    (∃ r : Int, check_4d4de3aad202_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4d4de3aad202_17 .day 29, check_4d4de3aad202_17 .day 30, check_4d4de3aad202_17 .day 31, check_4d4de3aad202_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第十八条　以欺骗等不正当手段取得电动自行车登记的，由公安机关交通管理部门处二百元以下罚款，撤销登记，收缴电动自行车号牌、行驶证；未收缴的，公告作废。
以欺骗等不正当手段补领、换领电动自行车号牌、行驶证的，由公安机关交通管理部门处二百元以下罚款，收缴电动自行车号牌、行驶证；未收缴的，公告作废。
违反本规定第十三条第三款规定，投放经营未悬挂本市登记号牌的互联网租赁电动自行车的，由交通运输部门责令限期改正，有违法所得的，没收违法所得，并处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下罚款；逾期未改正的，可以没收车辆。
违反本规定第十五条规定，电动自行车所有人未按照规定办理变更登记，或者未在规定时限内办理备案的，由公安机关交通管理部门责令限期改正；逾期未改正的，处警告或者五十元罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4d4de3aad202_18 := inBand 1000000 5000000
theorem rule_4d4de3aad202_18 (fen : Nat) :
    check_4d4de3aad202_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d4de3aad202_18 999999, check_4d4de3aad202_18 1000000, check_4d4de3aad202_18 5000000, check_4d4de3aad202_18 5000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第二十二条　违反本规定第二十一条规定，驾驶非法改装、加装的电动自行车上道路行驶的，由公安机关交通管理部门责令恢复原状，对驾驶人处二百元以上五百元以下罚款；拒不恢复或者现场无法恢复原状的，公安机关交通管理部门可以扣留车辆；逾期不接受处理的，对扣留的车辆依法处理，注销登记。驾驶拼装的电动自行车上道路行驶的，由公安机关交通管理部门扣留车辆，对驾驶人处一千元罚款，依法收缴、销毁车辆。
公安机关交通管理部门应当将查处前款规定的违法行为的相关信息线索移送市场监督管理部门。市场监督管理部门应当依法调查处理，追究经营者非法改装、加装、拼装电动自行车，或者生产、销售不符合强制性国家标准电动自行车的法律责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4d4de3aad202_22 := inBand 20000 50000
theorem rule_4d4de3aad202_22 (fen : Nat) :
    check_4d4de3aad202_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4d4de3aad202_22 19999, check_4d4de3aad202_22 20000, check_4d4de3aad202_22 50000, check_4d4de3aad202_22 50001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第二十四条　违反本规定第二十三条第一款规定，驾驶电动自行车上道路行驶未按照规定悬挂本市登记的有效号牌的，公安机关交通管理部门可以扣留车辆，处警告或者五十元以上二百元以下罚款。
违反本规定第二十三条第二款规定，未保持号牌清晰、完整，实施倒挂、侧挂、破坏或者故意污损、遮挡号牌等影响号牌识别的行为，或者转让、出租、出借号牌的，由公安机关交通管理部门处警告或者五十元以上二百元以下罚款。
违反本规定第二十三条第三款规定，买卖、伪造、变造电动自行车号牌、行驶证的，由公安机关交通管理部门收缴号牌、行驶证，并处五百元以上二千元以下罚款；构成犯罪的，依法追究刑事责任。使用伪造、变造的电动自行车号牌、行驶证，或者使用其他电动自行车的号牌、行驶证的，由公安机关交通管理部门扣留车辆，处二百元以上五百元以下罚款，收缴伪造、变造的号牌、行驶证。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4d4de3aad202_24 := inBand 50000 200000
theorem rule_4d4de3aad202_24 (fen : Nat) :
    check_4d4de3aad202_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4d4de3aad202_24 49999, check_4d4de3aad202_24 50000, check_4d4de3aad202_24 200000, check_4d4de3aad202_24 200001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第二十七条　驾驶电动自行车上道路行驶，违反本规定第二十条第一款、第二十五条、第二十六条规定的，由公安机关交通管理部门依法责令改正，处警告或者五十元以上二百元以下罚款。查处超速行驶的，应当查明原因，有非法改装、加装、拼装导致超速等违法行为的，按照职责分工将信息线索移交市场监督管理等相关行政管理部门依法查处。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4d4de3aad202_27 := inBand 5000 20000
theorem rule_4d4de3aad202_27 (fen : Nat) :
    check_4d4de3aad202_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4d4de3aad202_27 4999, check_4d4de3aad202_27 5000, check_4d4de3aad202_27 20000, check_4d4de3aad202_27 20001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第四十条　物业服务人违反本规定第三十四条第二款、第三十八条第三款规定，对违反消防安全管理规定的电动自行车停放、充电行为未劝阻、制止，或者未及时报告的，由消防救援机构或者住房和城乡建设部门按照职权责令限期改正。逾期不改正，物业服务人为单位的，处五千元以上二万元以下罚款，情节严重的，处二万元以上五万元以下罚款；物业服务人为个人的，处警告或者五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4d4de3aad202_40 := inBand 500000 2000000
theorem rule_4d4de3aad202_40 (fen : Nat) :
    check_4d4de3aad202_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4d4de3aad202_40 499999, check_4d4de3aad202_40 500000, check_4d4de3aad202_40 2000000, check_4d4de3aad202_40 2000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第四十二条　违反本规定第四十一条第二款规定，驾驶用于即时配送等民生服务行业的电动自行车上道路行驶未悬挂专用号牌的，由公安机关交通管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4d4de3aad202_42 := inBand 5000 20000
theorem rule_4d4de3aad202_42 (fen : Nat) :
    check_4d4de3aad202_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4d4de3aad202_42 4999, check_4d4de3aad202_42 5000, check_4d4de3aad202_42 20000, check_4d4de3aad202_42 20001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第四十六条　即时配送企业违反本规定第四十三条、第四十四条、第四十五条规定，未履行安全管理义务的，由市场监督管理部门责令改正；拒不改正的，或者一个月内驾驶人违反道路交通安全法律法规受到行政处罚的人数超过企业驾驶人总人数的百分之十五的，处三万元以上八万元以下罚款，约谈企业相关负责人。
罚款区间 · 「三万元以上八万元以下罚款」
-/
def check_4d4de3aad202_46 := inBand 3000000 8000000
theorem rule_4d4de3aad202_46 (fen : Nat) :
    check_4d4de3aad202_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 5000000 :=
  offset_iff 3000000 8000000 fen (by decide)
example : (check_4d4de3aad202_46 2999999, check_4d4de3aad202_46 3000000, check_4d4de3aad202_46 8000000, check_4d4de3aad202_46 8000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第五十五条　本规定自2024年12月30日起施行。
施行日 · 「本规定自2024年12月30日起施行。」
-/
def check_4d4de3aad202_55 := reached 20241230
theorem rule_4d4de3aad202_55 (d : Nat) (h : check_4d4de3aad202_55 d) (later : Nat) (le : d ≤ later) :
    check_4d4de3aad202_55 later := reached_later h le
example : ¬ check_4d4de3aad202_55 20241229 ∧ check_4d4de3aad202_55 20241230 := by
  unfold check_4d4de3aad202_55 reached
  decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第十三条　白云山风景名胜区保护范围内的建设工程项目，按照下列权限和程序审批：
（一）白云山风景名胜区内的建设工程项目，建设单位应当向城市规划行政主管部门提出申请，城市规划行政主管部门应当自收到申请之日起二十日内审查并报市人民政府审批，市人民政府应当自收到申请之日起二十日内作出审批决定；
（二）外围保护地带内的建设工程项目，建设单位应当向城市规划行政主管部门提出申请，城市规划行政主管部门应当自收到申请之日起三十日内作出审批决定。
前款规定的建设工程项目，城市规划行政主管部门在审批或报送审批之前，应当经白云山风景名胜区管理机构审核，白云山风景名胜区管理机构应当自收到申请之日起五日内将审核意见书面回复城市规划行政主管部门。但白云山风景名胜区管理机构作为建设单位的除外。
白云山风景名胜区保护范围内建设工程项目的审批，法律、法规另有规定的，从其规定。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_3eb914793bf4_13 := remaining .day 30
theorem rule_3eb914793bf4_13 (used : Nat) :
    (∃ r : Int, check_3eb914793bf4_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3eb914793bf4_13 .day 29, check_3eb914793bf4_13 .day 30, check_3eb914793bf4_13 .day 31, check_3eb914793bf4_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第十五条　在白云山风景名胜区内进行建设活动的，工程项目的建设单位、施工单位应当制定污染防治和水土保持方案，并采取有效措施，保护好周围景物、水体、林草植被、野生动物资源和地形地貌。方案的制定和实施，应当接受白云山风景名胜区管理机构监督。建设工程项目竣工后，建设和施工单位应当在十日内清理施工现场、恢复原貌或原有功能。
日数余量 · 「十日内」
-/
def check_3eb914793bf4_15 := remaining .day 10
theorem rule_3eb914793bf4_15 (used : Nat) :
    (∃ r : Int, check_3eb914793bf4_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3eb914793bf4_15 .day 9, check_3eb914793bf4_15 .day 10, check_3eb914793bf4_15 .day 11, check_3eb914793bf4_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第十八条　白云山风景名胜区保护范围内的林木，不得擅自砍伐。确因更新、抚育等需要砍伐的，应当向林业和园林行政主管部门提出申请，申请书应当载明砍伐的树种、数量、地点、理由和补种方案。林业和园林行政主管部门应当自收到申请之日起二十日内作出审批决定。
林业和园林行政主管部门在作出审批决定之前，应当书面征求白云山风景名胜区管理机构的意见，白云山风景名胜区管理机构应当自收到征求意见函之日起五日内将意见书面回复林业和园林行政主管部门。但白云山风景名胜区管理机构作为申请单位的除外。
砍伐单位应当按照许可决定载明的树种、数量和地点进行砍伐，并按限期完成补种或异地造林任务。更新、抚育性的砍伐，应当按照规划进行。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_3eb914793bf4_18 := remaining .day 20
theorem rule_3eb914793bf4_18 (used : Nat) :
    (∃ r : Int, check_3eb914793bf4_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3eb914793bf4_18 .day 19, check_3eb914793bf4_18 .day 20, check_3eb914793bf4_18 .day 21, check_3eb914793bf4_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第二十七条　违反本条例，有下列行为之一的，由白云山风景名胜区管理机构按照以下规定处理：
（一）违反本条例第八条规定，损坏或擅自移动界桩或其他边界标志的，责令恢复原状，赔偿损失，可以处以五千元以上一万元以下罚款。
（二）违反本条例第十九条规定，擅自采集野生植物和野生药材物种的，依照《中华人民共和国野生植物保护条例》《野生药材资源保护管理条例》《广东省风景名胜区保护条例》有关规定处理。
（三）违反本条例第二十五条第一款规定，向水体倾倒、抛掷废弃物的，责令改正，给予警告，可以处以一百元以上一千元以下罚款。造成水污染的，依照《中华人民共和国水污染防治法》有关规定处理。
（四）违反本条例第二十五条第一款规定，个人取用地表水从事生产经营活动或单位取用地表水的，责令停止违法行为，可以处以二千元以上一万元以下罚款；个人取地表水自用的，予以劝诫，责令改正，拒不改正的，可以根据情节处以二十元以上五十元以下罚款。违反本条例第二十五条第二款规定，抽取地下水的，依照有关法律、法规的规定处理。
（五）违反本条例第二十六条第（一）项规定，损坏景观景物和公共设施的，责令停止违法行为，赔偿损失，可以根据情节处以五百元以上一千元以下罚款。
（六）违反本条例第二十六条第（二）、（三）、（四）、（五）、（七）项规定，放养或圈养除旅游观赏和资源保护需要外的禽畜的；攀、折、钉、拴树、竹，践踏、采摘花草的；吸烟、随地丢弃烟头，焚烧垃圾或者在指定地点外烧烤、焚香、生火的；随地吐痰、便溺、随意抛弃瓜果皮核、纸屑及其他生活垃圾的；在景物和设施上涂污、刻画的，责令恢复原状或者采取其他补救措施，处五十元罚款。因烧烤、焚香、生火、吸烟或随地丢弃烟头造成火灾的，依照有关法律、法规的规定处理；构成犯罪的，依法追究刑事责任。造成损害的，依法承担赔偿责任。
（七）违反本条例第二十六条第（六）项规定，捕捉、捕杀或伤害鸟和其他野生动物的，责令停止违法行为，依照《中华人民共和国野生动物保护法》有关规定处罚。
（八）违反本条例第二十六条第（八）项规定，在湖泊、水库、山塘及其他蓄水设施内游泳的，责令停止违法行为，给予警告或者可以处以五十元以上二百元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3eb914793bf4_27 := inBand 500000 1000000
theorem rule_3eb914793bf4_27 (fen : Nat) :
    check_3eb914793bf4_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3eb914793bf4_27 499999, check_3eb914793bf4_27 500000, check_3eb914793bf4_27 1000000, check_3eb914793bf4_27 1000001) =
    (false, true, true, false) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第二十八条　违反本条例，有下列行为之一的，由城市管理综合执法部门按照以下规定处理：
（一）违反本条例第九条、第十条、第十一条、第十二条规定进行违法建设或者建（构）筑物超过控制高度的，责令限期拆除并依法处理。
（二）违反本条例第十二条规定，在外围保护地带内，建设影响或破坏景观景物、污染环境、阻塞交通、破坏生态环境和危及防火安全的建设工程项目的，责令改正，可以根据情节处以一千元以上三千元以下罚款。属于违法建设的，应当依法处理。
（三）违反本条例第十五条规定，在白云山风景名胜区内，因建设工程项目对周围景物、林草植被、水体、野生动物资源和地形地貌造成破坏的，依照《风景名胜区条例》有关规定处罚。在工程竣工后十日内，没有清理施工现场、恢复原貌或原有功能的，责令改正，可以根据情节处以二千元以上五千元以下罚款。
（四）违反本条例第二十条规定，在白云山风景名胜区外围保护地带，擅自开山、采石、开矿、采砂、取土和开荒等破坏景观、植被、地形地貌活动的，责令停止违法行为，恢复原状，可以根据情节处以一千元以上三千元以下罚款。在白云山风景名胜区内有上述行为的，依照《风景名胜区条例》有关规定处罚。
（五）违反本条例第二十五条第二款规定，在白云山风景名胜区外围保护地带进行围填水体、抽取地下水等改变水资源、水环境自然状态活动的，责令停止违法行为，恢复原状，可以根据情节处以一千元以上三千元以下罚款。在白云山风景名胜区内有上述行为的，依照《风景名胜区条例》有关规定处罚。
（六）违反本条例第二十六条第（九）项规定，在白云山风景名胜区内占道经营的，责令停止违法行为，可以根据情节处以一千元以上三千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_3eb914793bf4_28 := inBand 200000 500000
theorem rule_3eb914793bf4_28 (fen : Nat) :
    check_3eb914793bf4_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3eb914793bf4_28 199999, check_3eb914793bf4_28 200000, check_3eb914793bf4_28 500000, check_3eb914793bf4_28 500001) =
    (false, true, true, false) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第二十九条　违反本条例，在白云山风景名胜区保护范围内，有下列行为之一的，由相关行政管理部门依照以下规定处罚：
（一）违反本条例第九条规定，违法占用或破坏白云山风景名胜区保护范围内的土地的，由国土资源行政主管部门依法处理。
（二）违反本条例第十八条规定，在白云山风景名胜区保护范围内擅自砍伐林木的，由林业和园林行政主管部门责令停止违法行为，赔偿损失，可以根据情节处以一千元以上三千元以下罚款。砍伐古树名木的，依照有关法律、法规的规定处理。
（三）违反本条例第二十二条规定，在白云山风景名胜区保护范围内修坟立碑的，由民政部门依法处理。
（四）违反本条例第二十四条规定，生产、生活或服务性设备排放的污染物超标的，由生态环境行政主管部门、水务行政主管部门依法处理。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_3eb914793bf4_29 := inBand 100000 300000
theorem rule_3eb914793bf4_29 (fen : Nat) :
    check_3eb914793bf4_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3eb914793bf4_29 99999, check_3eb914793bf4_29 100000, check_3eb914793bf4_29 300000, check_3eb914793bf4_29 300001) =
    (false, true, true, false) := by decide

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文
第四十一条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_ebb6bed89426_41 := reached 20250501
theorem rule_ebb6bed89426_41 (d : Nat) (h : check_ebb6bed89426_41 d) (later : Nat) (le : d ≤ later) :
    check_ebb6bed89426_41 later := reached_later h le
example : ¬ check_ebb6bed89426_41 20250430 ∧ check_ebb6bed89426_41 20250501 := by
  unfold check_ebb6bed89426_41 reached
  decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第三十七条　定点医疗机构应当按照医疗卫生和社会医疗保险的规定为参保人员提供医疗服务，并按照物价行政管理部门的有关规定收费。为参保人员提供社会医疗保险范围之外的服务，定点医疗机构应当事先征得参保人员或者其直系亲属同意。
定点医疗机构不得有下列行为：
（一）无正当理由拒绝为参保人员提供医疗服务；
（二）采取减少医疗服务数量、要求参保人员自购药品或医疗用品等违规方式，降低参保人员应当享受的社会医疗保险待遇；
（三）违反疾病诊疗常规、技术操作规程等，采取过度检查、用药、治疗等违规方式，造成医疗资源浪费和社会医疗保险基金损失；
（四）将属于社会医疗保险统筹基金支付的医疗费用转由参保人员个人支付；
（五）采取伪造病历挂床住院、虚假住院或者以欺诈、伪造证明材料等违法手段骗取社会医疗保险金；
（六）使用社会医疗保险统筹基金支付非参保人员的医疗费用，或者将社会医疗保险结算信息系统提供给非定点机构使用；
（七）将不符合出入院或者转院标准的病人安排出入院或者转院，分解住院次数或者故意延长病人住院时间，造成社会医疗保险基金损失；
（八）将应当由个人负担的医疗费用由社会医疗保险基金支付；
（九）其他损害参保人员合法权益、骗取社会医疗保险金或者造成社会医疗保险基金损失的行为。
禁止行为 · 「定点医疗机构不得有下列行为：」
-/
def check_c44b958f285e_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c44b958f285e_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c44b958f285e_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c44b958f285e_37, and_assoc]
example : (check_c44b958f285e_37 false false false false false false false false false, check_c44b958f285e_37 false false false false false false false false true, check_c44b958f285e_37 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第三十八条　定点零售药店应当按照药品监督和社会医疗保险有关规定为参保人员提供药品销售服务。
定点零售药店不得有下列行为：
（一）以欺诈、伪造证明材料或者其他手段骗取社会医疗保险金；
（二）使用参保人员个人账户资金支付日用品、食品等非医疗用品费用或套取现金；
（三）将社会医疗保险结算信息系统提供给非定点机构使用；
（四）违反社会医疗保险规定范围和标准使用社会医疗保险基金，不按外配处方的药品、剂量配药，或者更换药品；
（五）其他损害参保人员合法权益、骗取社会医疗保险金或者造成社会医疗保险基金损失的行为。
禁止行为 · 「定点零售药店不得有下列行为：」
-/
def check_c44b958f285e_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c44b958f285e_38 (x1 x2 x3 x4 x5 : Bool) :
    check_c44b958f285e_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c44b958f285e_38, and_assoc]
example : (check_c44b958f285e_38 false false false false false, check_c44b958f285e_38 false false false false true, check_c44b958f285e_38 true false false false false) =
    (false, true, true) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第五十六条　定点医疗机构有本条例第三十七条第二款第（一）（二）（三）（四）项行为之一的，由社会保险行政主管部门责令限期改正，处以五千元以上五万元以下罚款，由社会保险经办机构按照服务协议予以处理，情节严重的，解除服务协议。
定点医疗机构有本条例第三十七条第二款第（五）（六）（七）（八）项行为之一的，由社会保险行政主管部门责令限期改正，责令退回骗取的社会医疗保险金，并处以违法行为涉及金额二倍以上五倍以下罚款，由社会保险经办机构按照服务协议予以处理，情节严重的，解除服务协议，由相关行政管理部门依法吊销其直接负责的主管人员和直接责任人员的执业资格。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c44b958f285e_56 := inBand 500000 5000000
theorem rule_c44b958f285e_56 (fen : Nat) :
    check_c44b958f285e_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c44b958f285e_56 499999, check_c44b958f285e_56 500000, check_c44b958f285e_56 5000000, check_c44b958f285e_56 5000001) =
    (false, true, true, false) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第九条　社会工作服务机构不得有下列行为：
（一）虚构个案或者伪造小组、社区工作服务记录等资料；
（二）侵犯服务对象的个人隐私、商业秘密；
（三）接受未依法办理代表机构登记或者临时活动备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动；
（四）组织、举行宗教活动；
（五）违反法律、法规的其他行为。
禁止行为 · 「社会工作服务机构不得有下列行为：」
-/
def check_6b7cfa451e48_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b7cfa451e48_9 (x1 x2 x3 x4 x5 : Bool) :
    check_6b7cfa451e48_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b7cfa451e48_9, and_assoc]
example : (check_6b7cfa451e48_9 false false false false false, check_6b7cfa451e48_9 false false false false true, check_6b7cfa451e48_9 true false false false false) =
    (false, true, true) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第十六条　社会工作者应当遵守职业道德和专业行为规范，不得有下列行为：
（一）冒用他人名义或者冒用机构名义开展社会工作服务；
（二）在服务过程中向服务对象推送商业信息、销售商品或者向服务对象索取财物；
（三）虚构个案或者伪造小组、社区工作服务记录等资料；
（四）侵犯服务对象的个人隐私、商业秘密；
（五）违反法律、法规的其他行为。
禁止行为 · 「社会工作者应当遵守职业道德和专业行为规范，不得有下列行为：」
-/
def check_6b7cfa451e48_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b7cfa451e48_16 (x1 x2 x3 x4 x5 : Bool) :
    check_6b7cfa451e48_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b7cfa451e48_16, and_assoc]
example : (check_6b7cfa451e48_16 false false false false false, check_6b7cfa451e48_16 false false false false true, check_6b7cfa451e48_16 true false false false false) =
    (false, true, true) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第四十四条　社会工作服务机构违反本条例第八条第一款规定，未将法人登记证书、服务项目和收费标准、章程、年度报告等信息在其办公场所和市社会组织信息发布平台公布的，由民政部门责令改正；逾期不改正的，给予警告。
社会工作服务机构违反本条例第八条第二款规定，未在接受捐赠、资助或者签订购买服务合同之日起十五个工作日内在市社会组织信息发布平台公布相关信息，未在年度报告中披露使用捐赠、资助以及履行财政资金购买服务合同的有关情况的，由民政部门责令改正；逾期不改正的，给予警告；情节严重的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6b7cfa451e48_44 := inBand 1000000 5000000
theorem rule_6b7cfa451e48_44 (fen : Nat) :
    check_6b7cfa451e48_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6b7cfa451e48_44 999999, check_6b7cfa451e48_44 1000000, check_6b7cfa451e48_44 5000000, check_6b7cfa451e48_44 5000001) =
    (false, true, true, false) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第四十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_6b7cfa451e48_47 := reached 20190101
theorem rule_6b7cfa451e48_47 (d : Nat) (h : check_6b7cfa451e48_47 d) (later : Nat) (le : d ≤ later) :
    check_6b7cfa451e48_47 later := reached_later h le
example : ¬ check_6b7cfa451e48_47 20181231 ∧ check_6b7cfa451e48_47 20190101 := by
  unfold check_6b7cfa451e48_47 reached
  decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十四条　违反本条例第五条第一款规定，餐饮服务提供者购买、储存、加工、出售禁止食用的野生动物及其制品或者提供使用禁止食用的野生动物及其制品制作的食品的，由市场监督管理部门责令停止违法行为，没收野生动物及其制品和违法所得，野生动物及其制品价值或者货值金额不足一万元的，并处十万元以上十五万元以下罚款;价值或者货值金额一万元以上的，并处价值或者货值金额十五倍以上三十倍以下罚款;情节严重的，依法吊销许可证。
违反本条例第五条第二款规定，餐饮经营者以禁止食用的动物及其制品的名称、别称、图案制作招牌、菜谱或者相关宣传资料的，由市场监督管理、城市管理综合执法部门责令限期改正；逾期不改正的，依法强制拆除招牌、没收菜谱等相关宣传资料，并处一万元以上三万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_3a5b581ffc8d_24 := inBand 10000000 15000000
theorem rule_3a5b581ffc8d_24 (fen : Nat) :
    check_3a5b581ffc8d_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_3a5b581ffc8d_24 9999999, check_3a5b581ffc8d_24 10000000, check_3a5b581ffc8d_24 15000000, check_3a5b581ffc8d_24 15000001) =
    (false, true, true, false) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十九条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_3a5b581ffc8d_29 := reached 20200601
theorem rule_3a5b581ffc8d_29 (d : Nat) (h : check_3a5b581ffc8d_29 d) (later : Nat) (le : d ≤ later) :
    check_3a5b581ffc8d_29 later := reached_later h le
example : ¬ check_3a5b581ffc8d_29 20200531 ∧ check_3a5b581ffc8d_29 20200601 := by
  unfold check_3a5b581ffc8d_29 reached
  decide

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文
第十三条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_7daeeaac5c0a_13 := reached 20241101
theorem rule_7daeeaac5c0a_13 (d : Nat) (h : check_7daeeaac5c0a_13 d) (later : Nat) (le : d ≤ later) :
    check_7daeeaac5c0a_13 later := reached_later h le
example : ¬ check_7daeeaac5c0a_13 20241031 ∧ check_7daeeaac5c0a_13 20241101 := by
  unfold check_7daeeaac5c0a_13 reached
  decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第九条　绿化行政主管部门应当将绿化规划、建设、保护和管理等相关信息主动向社会公开，接受社会监督。
任何单位和个人都有权对破坏绿化的行为进行劝阻、投诉和举报。绿化行政主管部门应当向社会公布统一受理投诉、举报的方式和途径。
绿化行政主管部门接到投诉、举报后应当调查处理，并在受理之日起十五日内将处理情况书面答复投诉人、举报人；市政务服务便民热线接到绿化方面投诉、举报的，按照市政务服务便民热线管理相关规定办理。
日数余量 · 「十五日内」
-/
def check_68e198947cb1_9 := remaining .day 15
theorem rule_68e198947cb1_9 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68e198947cb1_9 .day 14, check_68e198947cb1_9 .day 15, check_68e198947cb1_9 .day 16, check_68e198947cb1_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第十四条　任何单位和个人不得随意变更绿化相关规划，不得擅自改变绿化用地面积、性质和用途或者破坏其地形、地貌、水体和植被。
有下列情形之一的，方可改变绿化用地性质：
（一）因国家重大建设工程、行政区划调整、省级以上人民政府制定的国土空间规划发生变更的；
（二）因本市公益性基础设施建设需要变更永久保护绿地之外的其他绿化用地性质的。
任一情形 · 「有下列情形之一的，方可改变绿化用地性质：」
-/
def check_68e198947cb1_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_68e198947cb1_14 (x1 x2 : Bool) :
    check_68e198947cb1_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_68e198947cb1_14]
example : (check_68e198947cb1_14 false false, check_68e198947cb1_14 false true, check_68e198947cb1_14 true false) =
    (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第十五条　因本条例第十四条规定的原因确需修改规划绿地性质的，规划和自然资源行政管理部门应当在征求绿化行政主管部门的意见后，按照法定的条件和程序调整国土空间详细规划。
因上述原因减少规划绿地的，规划和自然资源行政管理部门应当在调整规划的同时在该详细规划单元内增补落实同等面积、同等质量的绿地。确实无法增补的，在该绿地周边地区增补落实。
规划和自然资源行政管理部门应当在调整规划后十日内将改变结果告知绿化行政主管部门。
日数余量 · 「十日内」
-/
def check_68e198947cb1_15 := remaining .day 10
theorem rule_68e198947cb1_15 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_68e198947cb1_15 .day 9, check_68e198947cb1_15 .day 10, check_68e198947cb1_15 .day 11, check_68e198947cb1_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第二十三条　公共绿地绿化工程施工前，建设单位应当将绿化工程初步设计报送绿化行政主管部门审批。申请绿化工程初步设计审批，应当提交符合初步设计深度要求的图纸、包含工程投资概算和资金来源等内容的绿化工程设计文件。
绿化行政主管部门应当组织专家对初步设计进行评审，并将初步设计和专家评审意见向社会公示，听取公众的意见，公示时间不得少于十五日。
绿化行政主管部门应当在受理申请之日起二十日内作出是否许可的决定；不予许可的，应当书面说明理由。
日数余量 · 「二十日内」
-/
def check_68e198947cb1_23 := remaining .day 20
theorem rule_68e198947cb1_23 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_68e198947cb1_23 .day 19, check_68e198947cb1_23 .day 20, check_68e198947cb1_23 .day 21, check_68e198947cb1_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第二十五条　公共绿地绿化工程竣工后，建设单位应当组织竣工验收，验收合格后方可交付使用。公共绿地绿化工程竣工验收合格之日起十五日内，建设单位应当向审批该工程初步设计的绿化行政主管部门办理竣工验收备案手续。绿化行政主管部门发现建设单位在竣工验收过程中违反国家、省和本市有关规定的，责令停止使用，重新组织竣工验收。
建设工程配套绿化工程应当纳入建设工程竣工验收范围，建设单位应当将验收结果载于建设工程竣工验收报告，并按照有关规定报住房城乡建设等行政管理部门备案。规划和自然资源行政管理部门应当对配套绿化用地的面积和位置是否符合规划许可的内容予以核实。住房城乡建设等行政管理部门应当将相关竣工验收资料与绿化行政主管部门实现信息资源共享。
绿化工程竣工验收后，绿化行政主管部门应当加强对其使用和维护的监督管理。
日数余量 · 「十五日内」
-/
def check_68e198947cb1_25 := remaining .day 15
theorem rule_68e198947cb1_25 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68e198947cb1_25 .day 14, check_68e198947cb1_25 .day 15, check_68e198947cb1_25 .day 16, check_68e198947cb1_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十四条　申请临时占用绿地，应当提交绿地情况、占用和恢复方案、所有权人意见，建设项目还应当提供立项、工程建设许可文件等资料。
因同一工程项目临时占用绿地的，按照下列权限审批：
（一）临时占用历史名园，以及面积在七千平方米以上的其他绿地的，由市绿化行政主管部门审核后，报市人民政府审批；
（二）临时占用市管绿地、特色风貌林荫路，以及面积在一千五百平方米以上不足七千平方米的其他绿地的，报市绿化行政主管部门审批；
（三）临时占用本款第一项和第二项规定以外其他绿地的，报区绿化行政主管部门审批。
申请临时占用绿地，需报绿化行政主管部门审批的，应当自受理申请之日起十日内作出是否许可的决定；需报市人民政府审批的，应当自受理申请之日起二十日内作出是否许可的决定。不予许可的，应当书面说明理由。
因紧急抢险救灾确需临时占用绿地的，可以先行占用，但应当在险情排除后五日内补办审批手续。
日数余量 · 「自受理申请之日起十日内」
-/
def check_68e198947cb1_34 := remaining .day 10
theorem rule_68e198947cb1_34 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_68e198947cb1_34 .day 9, check_68e198947cb1_34 .day 10, check_68e198947cb1_34 .day 11, check_68e198947cb1_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十五条　经批准临时占用绿地的，建设单位应当对绿地所有权人进行补偿。
绿化行政主管部门应当定期检查临时占用绿地情况，及时纠正超期占用、挪作他用等情形，并向社会公布。
建设单位应当在临时占用绿地期满之日起十日内开展绿地恢复工作。绿化行政主管部门应当对临时占用绿地的恢复工作进行监督和指导。
日数余量 · 「十日内」
-/
def check_68e198947cb1_35 := remaining .day 10
theorem rule_68e198947cb1_35 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_68e198947cb1_35 .day 9, check_68e198947cb1_35 .day 10, check_68e198947cb1_35 .day 11, check_68e198947cb1_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十六条　任何单位和个人不得擅自迁移、砍伐树木，但生产绿地、个人自有房屋庭院内的零星树木和法律、法规另有规定的除外。古树名木和古树后续资源的迁移、砍伐适用本条例第五十一条、第五十二条的规定。
因下列原因确需迁移或者砍伐树木的，应当向绿化行政主管部门提出申请：
（一）城乡建设或者城乡基础设施维护需要；
（二）严重影响居住采光、通风和安全，或者对人身安全、交通安全、其他设施构成威胁；
（三）发现检疫性病虫害或者新传入的危险性有害生物，采取防治措施未能有效治理的；
（四）树木已经死亡的；
（五）法律、法规规定的其他情形。
绿化行政主管部门在审查迁移、砍伐树木申请时，应当进行现场查勘，能够迁移且有迁移价值的，不得批准砍伐。
因紧急抢险救灾确需迁移、砍伐树木的，可以先行迁移、砍伐，但应当在险情排除后五日内补办审批手续。
经批准迁移、砍伐树木的，应当对树木所有权人进行补偿；树木迁移后一年内未成活或者经批准砍伐树木的，应当按照国家、省和本市有关规定补植相应的树木或者采取其他补救措施。
日数余量 · 「五日内」
-/
def check_68e198947cb1_36 := remaining .day 5
theorem rule_68e198947cb1_36 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_68e198947cb1_36 .day 4, check_68e198947cb1_36 .day 5, check_68e198947cb1_36 .day 6, check_68e198947cb1_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十七条　申请迁移、砍伐树木，应当提交树木情况、实施方案、所有权人意见和当地居民意见，建设项目还应当提供立项、工程建设许可文件等资料。
因同一工程项目或者同一事由迁移、砍伐树木的，按照下列权限审批：
（一）迁移、砍伐历史名园的树木，以及二百株以上其他树木的，由市绿化行政主管部门审核后，报市人民政府审批；
（二）迁移、砍伐市管绿地、特色风貌林荫路的树木，以及二十株以上不足二百株或者胸径四十厘米以上其他树木的，报市绿化行政主管部门审批；
（三）迁移、砍伐本款第一项和第二项规定以外其他树木的，报区绿化行政主管部门审批。
申请迁移、砍伐树木，需报绿化行政主管部门审批的，应当自受理申请之日起十五日内作出是否许可的决定；需报市人民政府审批的，应当自受理申请之日起二十日内作出是否许可的决定。不予许可的，应当书面说明理由。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_68e198947cb1_37 := remaining .day 15
theorem rule_68e198947cb1_37 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68e198947cb1_37 .day 14, check_68e198947cb1_37 .day 15, check_68e198947cb1_37 .day 16, check_68e198947cb1_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第四十一条　经批准迁移行道树或者其他公共绿地的树木，应当将树木移植于附近的公共绿地或者生产绿地。申请人应当落实迁移地点，承担迁移和养护费用，采取保护措施，并于迁移完成后十五日内将迁移数量、树种、胸径、移植地点和养护管理等信息资料报送绿化行政主管部门。绿化行政主管部门应当就迁移数量、树种等情况制作树木迁移档案。
市、区人民政府应当加强用于假植的生产绿地建设。绿化行政主管部门应当监督和指导迁移树木的养护和管理，对假植于生产绿地的公共绿地树木统筹用于绿地恢复或者城乡绿化建设。
日数余量 · 「十五日内」
-/
def check_68e198947cb1_41 := remaining .day 15
theorem rule_68e198947cb1_41 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68e198947cb1_41 .day 14, check_68e198947cb1_41 .day 15, check_68e198947cb1_41 .day 16, check_68e198947cb1_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第四十三条　在绿地内，禁止下列损害绿化及其设施的行为：
（一）丢弃废弃物，倾倒、排放有毒有害物质，堆放、焚烧物料；
（二）在树木和公共设施上涂、写、刻、画或者悬挂重物；
（三）攀、折、钉、栓树木；
（四）损害树根、树干、树皮，树穴表面硬底化；
（五）擅自采摘花果枝叶，践踏绿地；
（六）损坏绿化的娱乐活动；
（七）以树承重，就树搭建；
（八）损坏树木支架、栏杆、花基、绿地供排水等绿化设施；
（九）建坟、采石取土；
（十）违反有关规定截除树木主干、去除树冠；
（十一）其他损害绿化及其设施的行为。
禁止行为 · 「在绿地内，禁止下列损害绿化及其设施的行为：」
-/
def check_68e198947cb1_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_68e198947cb1_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_68e198947cb1_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_68e198947cb1_43, and_assoc]
example : (check_68e198947cb1_43 false false false false false false false false false false false, check_68e198947cb1_43 false false false false false false false false false false true, check_68e198947cb1_43 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第五十二条　申请迁移古树后续资源或者修剪古树名木、古树后续资源，应当提交树木健康调查情况、实施方案、所有权人意见，以及建设项目立项、工程建设许可文件等资料。
迁移古树名木、古树后续资源的，市绿化行政主管部门应当组织专家对其必要性和合理性进行论证，并将专家论证意见向社会公示，听取公众的意见，公示时间不得少于十五日。
市绿化行政主管部门应当自受理申请之日起十五日内作出是否许可的决定；不予许可的，应当书面说明理由。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_68e198947cb1_52 := remaining .day 15
theorem rule_68e198947cb1_52 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68e198947cb1_52 .day 14, check_68e198947cb1_52 .day 15, check_68e198947cb1_52 .day 16, check_68e198947cb1_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第五十四条　禁止下列损害古树名木、古树后续资源及其保护设施的行为：
（一）本条例第四十三条规定的行为；
（二）在古树名木或者古树后续资源控制保护范围内堆放物料，挖坑取土，倾倒垃圾、有毒有害物质，动用明火或者排放烟气；
（三）损坏古树名木、古树后续资源的保护标志、标牌等设施；
（四）在古树名木或者古树后续资源树干上捆绑电缆、电灯等影响树木正常生长的物件；
（五）其他损害古树名木、古树后续资源或者影响古树名木、古树后续资源正常生长的行为。
禁止行为 · 「禁止下列损害古树名木、古树后续资源及其保护设施的行为：」
-/
def check_68e198947cb1_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_68e198947cb1_54 (x1 x2 x3 x4 x5 : Bool) :
    check_68e198947cb1_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_68e198947cb1_54, and_assoc]
example : (check_68e198947cb1_54 false false false false false, check_68e198947cb1_54 false false false false true, check_68e198947cb1_54 true false false false false) =
    (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第五十九条　违反本条例第二十五条规定，建设单位有下列行为之一的，按照《建设工程质量管理条例》的规定进行处理：
（一）未组织竣工验收，擅自交付使用的；
（二）验收不合格，擅自交付使用的；
（三）对不合格的建设工程按照合格工程验收的。
任一情形 · 「违反本条例第二十五条规定，建设单位有下列行为之一的，按照《建设工程质量管理条例》的规定进行处理：」
-/
def check_68e198947cb1_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_68e198947cb1_59 (x1 x2 x3 : Bool) :
    check_68e198947cb1_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_68e198947cb1_59, and_assoc]
example : (check_68e198947cb1_59 false false false, check_68e198947cb1_59 false false true, check_68e198947cb1_59 true false false) =
    (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十条　违反本条例第三十一条第一款规定，绿地保护和管理责任人未按照有关标准对绿地进行保护和管理的，责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_68e198947cb1_60 := inBand 500000 2000000
theorem rule_68e198947cb1_60 (fen : Nat) :
    check_68e198947cb1_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_68e198947cb1_60 499999, check_68e198947cb1_60 500000, check_68e198947cb1_60 2000000, check_68e198947cb1_60 2000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十一条　违反本条例第三十三条规定，未经批准临时占用绿地的或者经批准临时占用但期满后未申请延期的，责令限期改正，恢复原状，并按照临时占用的绿地面积处以每平方米三百元以上六百元以下罚款；临时占用绿地期满后擅自改变绿地性质的，按照本条例第五十六条规定予以处罚。
违反本条例第三十五条第三款规定，建设单位未在临时占用绿地期满之日起十日内开展绿地恢复工作的，责令限期改正；逾期不改正的，按照临时占用的绿地面积处以每平方米三百元以上六百元以下罚款。
日数余量 · 「十日内」
-/
def check_68e198947cb1_61 := remaining .day 10
theorem rule_68e198947cb1_61 (used : Nat) :
    (∃ r : Int, check_68e198947cb1_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_68e198947cb1_61 .day 9, check_68e198947cb1_61 .day 10, check_68e198947cb1_61 .day 11, check_68e198947cb1_61 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十二条　违反本条例第三十六条、第三十九条、第四十条、第五十一条规定的，责令停止违法行为，并按照下列规定进行处罚：
（一）擅自砍伐或者迁移树木的，处以每株二千元以上二万元以下罚款。
（二）砍伐一级古树或者名木的，处以每株一百万元以上二百万元以下罚款；砍伐二级古树的，处以每株五十万元以上一百万元以下罚款；砍伐古树后续资源的，处以每株十万元以上五十万元以下罚款。
（三）擅自迁移一级古树或者名木的，处以每株三十万元以上五十万元以下罚款；擅自迁移二级古树的，处以每株二十万元以上三十万元以下罚款；擅自迁移古树后续资源的，处以每株五万元以上二十万元以下罚款。擅自迁移古树名木、古树后续资源造成死亡的，按照砍伐古树名木、古树后续资源的规定予以处罚。
（四）擅自修剪历史名园、特色风貌林荫路的树木，或者未按照有关树木修剪技术规范修剪的，处以每株五百元以上五千元以下罚款。
（五）擅自修剪一级古树或者名木的，处以每株一万元以上二万元以下罚款；擅自修剪二级古树的，处以每株五千元以上一万五千元以下罚款；擅自修剪古树后续资源的，处以每株二千元以上一万元以下罚款。
违反本条例第三十六条第五款规定，未按照规定补植树木或者采取其他补救措施的，责令限期改正；逾期不改正的，分别按照擅自迁移、擅自砍伐树木的规定予以处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_68e198947cb1_62 := inBand 200000 2000000
theorem rule_68e198947cb1_62 (fen : Nat) :
    check_68e198947cb1_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_68e198947cb1_62 199999, check_68e198947cb1_62 200000, check_68e198947cb1_62 2000000, check_68e198947cb1_62 2000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十三条　违反本条例第四十二条第二款规定，施工单位未按照规定进行公示的，责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_68e198947cb1_63 := inBand 200000 2000000
theorem rule_68e198947cb1_63 (fen : Nat) :
    check_68e198947cb1_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_68e198947cb1_63 199999, check_68e198947cb1_63 200000, check_68e198947cb1_63 2000000, check_68e198947cb1_63 2000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十四条　违反本条例第四十二条第一款、第五十条第三款规定，建设单位、施工单位未采取避让和保护措施造成绿化损害或者树木死亡的，责令限期补植或者采取其他补救措施，并处以每株二千元以上二万元以下罚款。造成古树名木、古树后续资源损害或者死亡的，按照本条例第六十八条的规定予以处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_68e198947cb1_64 := inBand 200000 2000000
theorem rule_68e198947cb1_64 (fen : Nat) :
    check_68e198947cb1_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_68e198947cb1_64 199999, check_68e198947cb1_64 200000, check_68e198947cb1_64 2000000, check_68e198947cb1_64 2000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十五条　违反本条例第四十三条规定的，责令停止侵害、恢复原状，并按照下列规定予以处罚：
（一）违反第一、二、三、五、六、七、八、九、十一项规定的，依照《广东省城市绿化条例》有关规定处罚；
（二）违反第四项规定的，处以一百元以上五百元以下罚款；造成树木死亡，按照擅自砍伐树木的规定予以处罚；
（三）违反第十项规定的，按照擅自砍伐树木的规定予以处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_68e198947cb1_65 := inBand 10000 50000
theorem rule_68e198947cb1_65 (fen : Nat) :
    check_68e198947cb1_65 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_68e198947cb1_65 9999, check_68e198947cb1_65 10000, check_68e198947cb1_65 50000, check_68e198947cb1_65 50001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十六条　违反本条例第四十四条第二款规定，采用带有检疫性有害生物或者危险性有害生物的植物进行绿化，责令停止违法行为，限期改正，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_68e198947cb1_66 := inBand 1000000 5000000
theorem rule_68e198947cb1_66 (fen : Nat) :
    check_68e198947cb1_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_68e198947cb1_66 999999, check_68e198947cb1_66 1000000, check_68e198947cb1_66 5000000, check_68e198947cb1_66 5000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十七条　违反本条例第四十九条第二款规定，古树名木、古树后续资源保护和管理责任人未按照保护方案或者指引开展保护和管理工作的，责令限期改正。造成一级古树或者名木损害的，处以每株二万元以上四万元以下罚款；造成二级古树损害的，处以每株一万元以上三万元以下罚款；造成古树后续资源损害的，处以每株五千元以上二万元以下罚款。造成一级古树或者名木死亡的，处以每株六万元以上八万元以下罚款；造成二级古树死亡的，处以每株五万元以上七万元以下罚款；造成古树后续资源死亡的，处以每株三万元以上五万元以下罚款。
罚款区间 · 「二万元以上四万元以下罚款」
-/
def check_68e198947cb1_67 := inBand 2000000 4000000
theorem rule_68e198947cb1_67 (fen : Nat) :
    check_68e198947cb1_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 2000000 :=
  offset_iff 2000000 4000000 fen (by decide)
example : (check_68e198947cb1_67 1999999, check_68e198947cb1_67 2000000, check_68e198947cb1_67 4000000, check_68e198947cb1_67 4000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第六十八条　违反本条例第五十四条规定，损害古树名木、古树后续资源的，责令停止侵害，恢复原状，并处以罚款。损害一级古树或者名木的，处以每株三万元以上五万元以下罚款；损害二级古树的，处以每株二万元以上四万元以下罚款；损害古树后续资源的，处以每株一万元以上三万元以下罚款，并依法承担赔偿责任。损害古树名木或者古树后续资源保护设施的，责令停止侵害，恢复原状，并处以一千元以上五千元以下罚款。损害古树名木、古树后续资源造成死亡的，按照砍伐古树名木、古树后续资源的规定予以处罚。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_68e198947cb1_68 := inBand 3000000 5000000
theorem rule_68e198947cb1_68 (fen : Nat) :
    check_68e198947cb1_68 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_68e198947cb1_68 2999999, check_68e198947cb1_68 3000000, check_68e198947cb1_68 5000000, check_68e198947cb1_68 5000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第七十三条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_68e198947cb1_73 := reached 20221001
theorem rule_68e198947cb1_73 (d : Nat) (h : check_68e198947cb1_73 d) (later : Nat) (le : d ≤ later) :
    check_68e198947cb1_73 later := reached_later h le
example : ¬ check_68e198947cb1_73 20220930 ∧ check_68e198947cb1_73 20221001 := by
  unfold check_68e198947cb1_73 reached
  decide

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文
第二十一条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_3b41dc34f9c9_21 := reached 20260301
theorem rule_3b41dc34f9c9_21 (d : Nat) (h : check_3b41dc34f9c9_21 d) (later : Nat) (le : d ≤ later) :
    check_3b41dc34f9c9_21 later := reached_later h le
example : ¬ check_3b41dc34f9c9_21 20260228 ∧ check_3b41dc34f9c9_21 20260301 := by
  unfold check_3b41dc34f9c9_21 reached
  decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第六条　查处机关应当向社会公布信箱、电子邮箱和全市统一的投诉、举报电话。查处机关接到投诉举报后，应当依法做好登记、受理，并及时进行调查处理；有明确投诉、举报人的，在受理投诉、举报后十个工作日内将处理情况书面告知投诉、举报人，处理结束后七日内将处理结果书面告知投诉、举报人。
工作日数余量 · 「十个工作日内」
-/
def check_a4f4e0273283_6 := remaining .workday 10
theorem rule_a4f4e0273283_6 (used : Nat) :
    (∃ r : Int, check_a4f4e0273283_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a4f4e0273283_6 .workday 9, check_a4f4e0273283_6 .workday 10, check_a4f4e0273283_6 .workday 11, check_a4f4e0273283_6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第十七条　物业服务人违反本条例第十条规定，不履行巡查、劝阻、报告和配合义务的，由查处机关责令改正；拒不改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a4f4e0273283_17 := inBand 20000 100000
theorem rule_a4f4e0273283_17 (fen : Nat) :
    check_a4f4e0273283_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a4f4e0273283_17 19999, check_a4f4e0273283_17 20000, check_a4f4e0273283_17 100000, check_a4f4e0273283_17 100001) =
    (false, true, true, false) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第二十三条　查处机关应当书面通知当事人在强制拆除违法建筑物、构筑物前自行搬出财物。当事人拒不搬出财物的，应当对其财物进行登记、制作物品清单，并全程录音录像。
物品清单应当经当事人签名或者盖章，当场交付当事人。当事人不到场或者拒绝签名的，应当由无利害关系的见证人签名、盖章见证或者由公证机构现场公证后，由查处机关代为临时保管。当事人应当在强制拆除之日起三十日内到指定的地点领取，逾期不领取的，查处机关应当发布招领公告。当事人应当在发布招领公告之日起六十日内领取，临时保管费用和因逾期不领取造成的损失，由当事人承担，因查处机关的过错造成损失的，查处机关应当依法赔偿。
查处机关作出强制拆除决定的，应当同时告知当事人有权在强制拆除前以书面形式主张违法建设残值。当事人主张的，应当在限期内自行处置。当事人逾期未主张或者未在限期内处置完毕的，查处机关依法予以清理。符合《中华人民共和国行政强制法》相关规定的，查处机关可以代履行，或者委托没有利害关系的第三人代履行。
日数余量 · 「三十日内」
-/
def check_a4f4e0273283_23 := remaining .day 30
theorem rule_a4f4e0273283_23 (used : Nat) :
    (∃ r : Int, check_a4f4e0273283_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a4f4e0273283_23 .day 29, check_a4f4e0273283_23 .day 30, check_a4f4e0273283_23 .day 31, check_a4f4e0273283_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第二十四条　查处机关对已建成违法建设进行立案调查后，认为属于《中华人民共和国城乡规划法》规定的尚可采取改正措施消除对规划实施影响或者重大、复杂、难以定性情形的，应当书面征询规划和自然资源部门的意见。规划和自然资源部门应当出具书面规划定性意见，对有关建设行为是否应当办理规划许可、是否符合规划许可、是否可采取改正措施消除对规划实施影响等提出明确意见。
规划和自然资源部门认为查处机关提供的材料不足、难以提出规划定性意见，需要补充材料的，应当自收到材料之日起五个工作日内一次性书面告知。
规划和自然资源部门认为查处机关提供的勘验和测量数据不准确、难以进行定性的，应当协助查处机关进行现场勘验和测量。
规划和自然资源部门应当自收到征询意见后二十个工作日内书面提出包括具体理由和法律依据的规划定性意见，补充材料所用时间不计入答复期限。
工作日数余量 · 「自收到材料之日起五个工作日内」
-/
def check_a4f4e0273283_24 := remaining .workday 5
theorem rule_a4f4e0273283_24 (used : Nat) :
    (∃ r : Int, check_a4f4e0273283_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a4f4e0273283_24 .workday 4, check_a4f4e0273283_24 .workday 5, check_a4f4e0273283_24 .workday 6, check_a4f4e0273283_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第二十五条　相关部门和单位应当依法采取下列措施：
（一）建设行政管理部门对被认定为违法建设的建筑物、构筑物不得进行建设工程消防设计审查、消防验收和消防验收备案。
（二）产权登记机构对未经规划条件核实或者经核实不通过的建设工程，不得办理产权登记手续。
（三）公安、文化广电旅游、卫生健康等部门核发有关许可证时，应当依法对注册的住所和经营场所的合法性进行审核把关，查验建设工程规划条件核实意见或者不动产权属证书、登记证明，未经规划条件核实、经核实不通过或者没有不动产权属证书、登记证明的，不得核发有关许可证。
（四）房屋行政管理部门、镇人民政府和街道办事处办理房屋租赁登记备案时，应当要求租赁当事人提供不动产权属证明或者房屋合法来源资料，发现存在违法建设的，不得登记备案。
对正在依法查处的已建成违法建设，自来水、电力、燃气等公共服务单位接到查处机关书面通知后，应当依法或者依合同中止或者终止提供服务。
前两款规定的相关部门和单位在办理行政许可、验收、备案、提供服务和监督检查的过程中发现违法建设的，应当及时书面告知查处机关。查处机关应当及时依法处理，并在作出处理决定后七个工作日内将处理情况书面向提供违法建设信息的相关部门或者单位反馈。
工作日数余量 · 「七个工作日内」
-/
def check_a4f4e0273283_25 := remaining .workday 7
theorem rule_a4f4e0273283_25 (used : Nat) :
    (∃ r : Int, check_a4f4e0273283_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a4f4e0273283_25 .workday 6, check_a4f4e0273283_25 .workday 7, check_a4f4e0273283_25 .workday 8, check_a4f4e0273283_25 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第三十三条　本条例自2024年12月30日起施行。
施行日 · 「本条例自2024年12月30日起施行。」
-/
def check_a4f4e0273283_33 := reached 20241230
theorem rule_a4f4e0273283_33 (d : Nat) (h : check_a4f4e0273283_33 d) (later : Nat) (le : d ≤ later) :
    check_a4f4e0273283_33 later := reached_later h le
example : ¬ check_a4f4e0273283_33 20241229 ∧ check_a4f4e0273283_33 20241230 := by
  unfold check_a4f4e0273283_33 reached
  decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文
第十七条　邮政企业工作人员不得有下列行为：
（一）私拆、隐匿、毁弃邮件，撕揭邮票，冒领汇款；
（二）故意延误邮件传递时间；
（三）擅自中止对用户的邮政通信服务；
（四）拒绝办理应当办理的邮政业务；
（五）擅自改变邮政业务收费标准或者增加收费项目；
（六）利用职务便利谋取私利。
禁止行为 · 「邮政企业工作人员不得有下列行为：」
-/
def check_34af9452b85c_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_34af9452b85c_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_34af9452b85c_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_34af9452b85c_17, and_assoc]
example : (check_34af9452b85c_17 false false false false false false, check_34af9452b85c_17 false false false false false true, check_34af9452b85c_17 true false false false false false) =
    (false, true, true) := by decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文
第二十二条　邮政企业应设置用户监督电话、意见簿和网络投诉平台，收集对邮政服务质量的投诉信息，并应在七日内答复用户。
日数余量 · 「七日内」
-/
def check_34af9452b85c_22 := remaining .day 7
theorem rule_34af9452b85c_22 (used : Nat) :
    (∃ r : Int, check_34af9452b85c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_34af9452b85c_22 .day 6, check_34af9452b85c_22 .day 7, check_34af9452b85c_22 .day 8, check_34af9452b85c_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文
第二十五条　任何单位或个人禁止下列行为：
（一）伪造或冒用邮政徽、邮旗等邮政专用标志和邮政标志服；
（二）伪造或冒用邮政日戳、夹钳、邮袋、信报兜等邮政专用品；
（三）在邮政营业场所门前、出入通道和邮政设施前停放车辆，设摊摆档；
（四）涂污或损毁邮筒、信箱、邮政报刊亭、邮政编码牌等邮政公用设施；
（五）非法拦截、检查、扣押邮政运输车辆和邮件；
（六）阻碍邮政企业工作人员投递邮件，危害邮政企业工作人员的人身安全；
（七）利用邮政通信渠道进行法律、法规所禁止的活动。
禁止行为 · 「任何单位或个人禁止下列行为：」
-/
def check_34af9452b85c_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_34af9452b85c_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_34af9452b85c_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_34af9452b85c_25, and_assoc]
example : (check_34af9452b85c_25 false false false false false false false, check_34af9452b85c_25 false false false false false false true, check_34af9452b85c_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文
第七条　市林业部门、市农业农村部门应当会同市政务服务数据管理部门建立运行野生动物放生信息管理平台。
组织或者个人在放生区域内放生野生动物应当将拟放生的野生动物的图片、种类、数量、来源、放生时间和地点等信息提前三个工作日上传至野生动物放生信息管理平台。放生区域所在地的区林业部门、区农业农村部门应当在三个工作日内根据上传信息反馈是否适合在本地放生，并给予科学规范的放生指引。
市、区林业部门、农业农村部门应当对野生动物放生行为进行监督管理，并定期对野生动物放生区域进行重点巡查。
镇人民政府、街道办事处应当协助做好本辖区内野生动物放生行为的监督管理工作，及时劝阻、制止违法放生野生动物的行为；经劝阻、制止仍不改正的，及时报告区林业部门、区农业农村部门依法处理。
工作日数余量 · 「三个工作日内」
-/
def check_6e6f504ab947_7 := remaining .workday 3
theorem rule_6e6f504ab947_7 (used : Nat) :
    (∃ r : Int, check_6e6f504ab947_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6e6f504ab947_7 .workday 2, check_6e6f504ab947_7 .workday 3, check_6e6f504ab947_7 .workday 4, check_6e6f504ab947_7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文
第十一条　本规定自2023年11月1日起施行。
施行日 · 「本规定自2023年11月1日起施行。」
-/
def check_6e6f504ab947_11 := reached 20231101
theorem rule_6e6f504ab947_11 (d : Nat) (h : check_6e6f504ab947_11 d) (later : Nat) (le : d ≤ later) :
    check_6e6f504ab947_11 later := reached_later h le
example : ¬ check_6e6f504ab947_11 20231031 ∧ check_6e6f504ab947_11 20231101 := by
  unfold check_6e6f504ab947_11 reached
  decide

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文
第十条　违反本规定第二条、第八条的单位和个人，由公安机关分别作以下处罚：
（一）燃放烟花、爆竹的单位，处以10000元以上20000元以下罚款；对直接责任人、批准人，视情节轻重，分别处以2000元以上5000元以下罚款；
（二）燃放烟花、爆竹的个人，视情节轻重，处以500元以上5000元以下罚款；
（三）擅自将烟花、爆竹运入本市的，除没收烟花、爆竹外，并对货主或承运者处以5000元以上20000元以下罚款。
罚款区间 · 「10000元以上20000元以下罚款」
-/
def check_3476dca8e565_10 := inBand 1000000 2000000
theorem rule_3476dca8e565_10 (fen : Nat) :
    check_3476dca8e565_10 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3476dca8e565_10 999999, check_3476dca8e565_10 1000000, check_3476dca8e565_10 2000000, check_3476dca8e565_10 2000001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第二十六条　申请残疾人机动轮椅车注册登记的，应当交验车辆并提交以下证明和凭证：
（一）车辆所有人身份证明；
（二）购车发票等车辆来历证明；
（三）车辆合格证明或者进口凭证；
（四）残疾人联合会根据医学证明和《中华人民共和国残疾人证》或者《中华人民共和国残疾军人证》出具的残疾人下肢残疾证明。
市公安机关交通管理部门应当自受理申请之日起一个工作日内完成车辆的登记审查工作。符合前款规定条件的，应当发放非机动车登记证书、号牌和行驶证；不符合条件的，不予登记并向申请人书面说明理由。
工作日数余量 · 「自受理申请之日起一个工作日内」
-/
def check_670724c0a563_26 := remaining .workday 1
theorem rule_670724c0a563_26 (used : Nat) :
    (∃ r : Int, check_670724c0a563_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_670724c0a563_26 .workday 0, check_670724c0a563_26 .workday 1, check_670724c0a563_26 .workday 2, check_670724c0a563_26 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第三十条　已注册登记的残疾人机动轮椅车连续两个检验周期内未取得车辆检验合格标志，或者自注册登记之日起使用年限达到十年且经修理和调整仍不符合残疾人机动轮椅车安全技术对在用车有关要求的，应当报废。
残疾人机动轮椅车达到前款规定报废标准的，禁止上道路行驶，其所有人应当将车辆交付市残疾人联合会并申请报废。市残疾人联合会应当在五日内将回收的车辆登记证书、号牌、行驶证送交市公安机关交通管理部门办理注销登记。
对残疾人机动轮椅车的检验，依照国家、省有关残疾人机动轮椅车检验的具体规定执行。
日数余量 · 「五日内」
-/
def check_670724c0a563_30 := remaining .day 5
theorem rule_670724c0a563_30 (used : Nat) :
    (∃ r : Int, check_670724c0a563_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_670724c0a563_30 .day 4, check_670724c0a563_30 .day 5, check_670724c0a563_30 .day 6, check_670724c0a563_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第三十八条　违反本规定第八条、第十条、第十一条规定，未遵守道路通行规定的，由公安机关交通管理部门处警告或者五元以上五十元以下罚款；驾驶人拒绝接受罚款处罚的，可以扣留车辆。当事人在三十日内前来接受处理的，公安机关交通管理部门应当发还车辆。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_670724c0a563_38 := inBand 500 5000
theorem rule_670724c0a563_38 (fen : Nat) :
    check_670724c0a563_38 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_670724c0a563_38 499, check_670724c0a563_38 500, check_670724c0a563_38 5000, check_670724c0a563_38 5001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十一条　违反本规定第十五条第二款规定，未保持残疾人机动轮椅车限速装置性能状况良好的，由公安机关交通管理部门对驾驶人处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_670724c0a563_41 := inBand 5000 10000
theorem rule_670724c0a563_41 (fen : Nat) :
    check_670724c0a563_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_670724c0a563_41 4999, check_670724c0a563_41 5000, check_670724c0a563_41 10000, check_670724c0a563_41 10001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十二条　违反本规定第十六条规定，利用摩托车和残疾人机动轮椅车、电动自行车、人力三轮车等非机动车从事经营性客运或者货运活动的，由交通运输行政管理部门责令停止经营，并处二千元以上一万元以下罚款。
违反本规定第十六条规定，具有下列情形之一的，由交通运输行政管理部门责令停止经营，并处一万元以上三万元以下罚款：
（一）营运三次以上的；
（二）车辆安全性能不合格的；
（三）上下班高峰期或者人流密集时段在汽车站、火车站、地铁站出入口、专业批发市场、商场、展览馆等公共场所从事营运的；
（四）非下肢残疾人驾驶残疾人机动轮椅车营运的；
（五）具有其他严重情节的。
任一情形 · 「违反本规定第十六条规定，具有下列情形之一的，由交通运输行政管理部门责令停止经营，并处一万元以上三万元以下罚款：」
-/
def check_670724c0a563_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_670724c0a563_42 (x1 x2 x3 x4 x5 : Bool) :
    check_670724c0a563_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_670724c0a563_42, and_assoc]
example : (check_670724c0a563_42 false false false false false, check_670724c0a563_42 false false false false true, check_670724c0a563_42 true false false false false) =
    (false, true, true) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十五条　违反本规定第十九条规定，生产、销售拼装、非法加装、改装的非机动车的，由市场监督管理部门没收非法生产、销售的车辆，可以并处非法车辆每辆二千元的罚款；无法查清非法生产、销售车辆数量的，处一万元以上五万元以下罚款。
违反本规定第十九条规定，生产、销售拼装、非法加装、改装的摩托车的，由市场监督管理部门没收非法生产、销售的摩托车成品及配件，可以并处非法产品价值三倍以上五倍以下罚款；有营业执照的，由市场监督管理部门吊销营业执照，没有营业执照的，予以查封。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_670724c0a563_45 := inBand 1000000 5000000
theorem rule_670724c0a563_45 (fen : Nat) :
    check_670724c0a563_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_670724c0a563_45 999999, check_670724c0a563_45 1000000, check_670724c0a563_45 5000000, check_670724c0a563_45 5000001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十六条　违反本规定第二十一条第一款规定，禁止人力三轮车、电动自行车、摩托车通行区域范围内的公共停车场允许停放人力三轮车、电动自行车、摩托车的，由交通运输行政管理部门责令改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_670724c0a563_46 := inBand 500000 1000000
theorem rule_670724c0a563_46 (fen : Nat) :
    check_670724c0a563_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_670724c0a563_46 499999, check_670724c0a563_46 500000, check_670724c0a563_46 1000000, check_670724c0a563_46 1000001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十七条　违反本规定第二十九条规定，出租残疾人机动轮椅车的，由公安机关交通管理部门责令改正，可以并处一千元以上二千元以下罚款，有违法所得的，没收违法所得；出借残疾人机动轮椅车给不符合本规定第二十三条规定条件的其他人的，由公安机关交通管理部门责令改正，可以并处二百元以上五百元以下罚款。出租或者出借残疾人机动轮椅车被查处后再次出租或者出借的，公安机关交通管理部门可以按照有关规定将车辆移交市残疾人联合会核查处理。
违反本规定第三十条第二款规定，达到报废标准的残疾人机动轮椅车上道路行驶的，公安机关交通管理部门应当收缴车辆，依法销毁。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_670724c0a563_47 := inBand 100000 200000
theorem rule_670724c0a563_47 (fen : Nat) :
    check_670724c0a563_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_670724c0a563_47 99999, check_670724c0a563_47 100000, check_670724c0a563_47 200000, check_670724c0a563_47 200001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十九条　违反本规定第三十三条第三款、第四款、第五款规定，专业批发市场管理者不对人力三轮车进行规范管理的，或者专业批发市场管理者允许非机动车和摩托车进行货物配送、运输的，由交通运输行政管理部门责令改正，并对专业批发市场的管理者处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。对利用非机动车和摩托车进行货物配送、运输的专业批发市场的商户经营者处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_670724c0a563_49 := inBand 500000 3000000
theorem rule_670724c0a563_49 (fen : Nat) :
    check_670724c0a563_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_670724c0a563_49 499999, check_670724c0a563_49 500000, check_670724c0a563_49 3000000, check_670724c0a563_49 3000001) =
    (false, true, true, false) := by decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文
第三十八条　任何单位和个人有权对预防职务犯罪工作提出意见和建议。有关机关和单位应当及时研究处理。
任何单位和个人对国家机关和有关单位及其工作人员的违法行为，有权进行举报。有关机关和单位应当依法及时受理或者移送有管辖权的国家机关处理。
对于实名举报的，受理机关或者单位应当在四十五日内将举报处理情况答复举报人，法律、法规另有规定的除外。
日数余量 · 「四十五日内」
-/
def check_d5f65e098446_38 := remaining .day 45
theorem rule_d5f65e098446_38 (used : Nat) :
    (∃ r : Int, check_d5f65e098446_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_d5f65e098446_38 .day 44, check_d5f65e098446_38 .day 45, check_d5f65e098446_38 .day 46, check_d5f65e098446_38 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文
第二十九条　餐饮服务经营者违反本规定第二十条规定，有下列行为之一的，依照《中华人民共和国噪声污染防治法》的有关规定处理：
（一）噪声排放超过国家和地方标准的；
（二）使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传的；
（三）未对餐饮服务经营活动中产生的噪声采取有效措施造成噪声污染的。
任一情形 · 「餐饮服务经营者违反本规定第二十条规定，有下列行为之一的，依照《中华人民共和国噪声污染防治法》的有关规定处理：」
-/
def check_daa0d0b27457_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_daa0d0b27457_29 (x1 x2 x3 : Bool) :
    check_daa0d0b27457_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_daa0d0b27457_29, and_assoc]
example : (check_daa0d0b27457_29 false false false, check_daa0d0b27457_29 false false true, check_daa0d0b27457_29 true false false) =
    (false, true, true) := by decide

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文
第三十二条　本规定自2023年8月15日起施行。
施行日 · 「本规定自2023年8月15日起施行。」
-/
def check_daa0d0b27457_32 := reached 20230815
theorem rule_daa0d0b27457_32 (d : Nat) (h : check_daa0d0b27457_32 d) (later : Nat) (le : d ≤ later) :
    check_daa0d0b27457_32 later := reached_later h le
example : ¬ check_daa0d0b27457_32 20230814 ∧ check_daa0d0b27457_32 20230815 := by
  unfold check_daa0d0b27457_32 reached
  decide

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文
第三十条　违反本规定第十九条第一款规定，明知他人从事直接排放工业废水或者医疗、生活污水等法律法规禁止的生产经营项目和活动，仍然为他人提供土地、建筑物、构筑物以及相关设施的，由规划和自然资源、住房城乡建设行政管理部门根据各自职责责令停止违法行为，没收违法所得，并处以违法所得一倍以上五倍以下罚款。
违反本规定第十九条第二款规定，发现承租人或者承借人从事直接排放工业废水或者医疗、生活污水等法律法规禁止的生产经营项目和活动不向所在地生态环境主管部门报告的，生态环境主管部门应当通知规划和自然资源、住房城乡建设行政管理部门，由规划和自然资源、住房城乡建设行政管理部门根据各自职责处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3f6dbab5c7fe_30 := inBand 500000 1000000
theorem rule_3f6dbab5c7fe_30 (fen : Nat) :
    check_3f6dbab5c7fe_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3f6dbab5c7fe_30 499999, check_3f6dbab5c7fe_30 500000, check_3f6dbab5c7fe_30 1000000, check_3f6dbab5c7fe_30 1000001) =
    (false, true, true, false) := by decide

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文
第三十二条　本规定自2023年11月1日起施行。
施行日 · 「本规定自2023年11月1日起施行。」
-/
def check_3f6dbab5c7fe_32 := reached 20231101
theorem rule_3f6dbab5c7fe_32 (d : Nat) (h : check_3f6dbab5c7fe_32 d) (later : Nat) (le : d ≤ later) :
    check_3f6dbab5c7fe_32 later := reached_later h le
example : ¬ check_3f6dbab5c7fe_32 20231031 ∧ check_3f6dbab5c7fe_32 20231101 := by
  unfold check_3f6dbab5c7fe_32 reached
  decide

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文
第三十四条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_fcb849798720_34 := reached 20241101
theorem rule_fcb849798720_34 (d : Nat) (h : check_fcb849798720_34 d) (later : Nat) (le : d ≤ later) :
    check_fcb849798720_34 later := reached_later h le
example : ¬ check_fcb849798720_34 20241031 ∧ check_fcb849798720_34 20241101 := by
  unfold check_fcb849798720_34 reached
  decide

end LocalLaw.Supplement
