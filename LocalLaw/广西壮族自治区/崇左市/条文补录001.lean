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

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文
第十九条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_cca7a7a95ac1_19 := reached 20240701
theorem rule_cca7a7a95ac1_19 (d : Nat) (h : check_cca7a7a95ac1_19 d) (later : Nat) (le : d ≤ later) :
    check_cca7a7a95ac1_19 later := reached_later h le
example : ¬ check_cca7a7a95ac1_19 20240630 ∧ check_cca7a7a95ac1_19 20240701 := by
  unfold check_cca7a7a95ac1_19 reached
  decide

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文
第三十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_7e40c4a6a930_33 := reached 20230901
theorem rule_7e40c4a6a930_33 (d : Nat) (h : check_7e40c4a6a930_33 d) (later : Nat) (le : d ≤ later) :
    check_7e40c4a6a930_33 later := reached_later h le
example : ¬ check_7e40c4a6a930_33 20230831 ∧ check_7e40c4a6a930_33 20230901 := by
  unfold check_7e40c4a6a930_33 reached
  decide

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文
第二十二条　农贸市场开办者违反本条例第十一条规定，有下列行为之一的，由县级人民政府城市管理执法部门责令改正；拒不改正的，处二百元以上一千元以下罚款：
（一）违反第一项规定，未配备卫生管理和保洁人员的；
（二）违反第二项规定，未配备符合标准的垃圾分类收集容器，或者未履行场内垃圾每日及时清空责任的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c26643a69b90_22 := inBand 20000 100000
theorem rule_c26643a69b90_22 (fen : Nat) :
    check_c26643a69b90_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c26643a69b90_22 19999, check_c26643a69b90_22 20000, check_c26643a69b90_22 100000, check_c26643a69b90_22 100001) =
    (false, true, true, false) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第九条　工程施工产生的建筑垃圾需要向施工场地外排放的，施工单位应当在工程开工前向项目所在地市容环境卫生行政主管部门申请建筑垃圾排放许可。
申请建筑垃圾排放许可，应当提供下列材料：
（一）建筑垃圾处置方案，包括工程项目名称、施工地址、建筑垃圾种类和数量、运输企业、消纳场所等事项；
（二）与取得建筑垃圾运输许可的企业或者个人签订的建筑垃圾运输合同；
（三）取得建筑垃圾消纳许可的消纳场或者回填场地出具的同意消纳的证明材料；
（四）法律、法规、规章规定的其他材料。
市容环境卫生行政主管部门应当自受理申请之日起五个工作日内作出决定。符合条件的，准予许可；不符合条件的，不予许可，并向申请人书面说明理由。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_7f7b2673f39b_9 := remaining .workday 5
theorem rule_7f7b2673f39b_9 (used : Nat) :
    (∃ r : Int, check_7f7b2673f39b_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7f7b2673f39b_9 .workday 4, check_7f7b2673f39b_9 .workday 5, check_7f7b2673f39b_9 .workday 6, check_7f7b2673f39b_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第十二条　管线铺设、道路开挖、管道清污、绿化等市政工程施工产生的建筑垃圾，施工单位应当在工程竣工后二十四小时内清运完毕。
拆除工程产生的建筑垃圾，施工单位应当在拆除作业全部完成后十五日内清运完毕。
因抢险、救灾等特殊情况施工产生的建筑垃圾，市容环境卫生行政主管部门应当在险情、灾情消除后，督促责任单位及时清运。
日数余量 · 「十五日内」
-/
def check_7f7b2673f39b_12 := remaining .day 15
theorem rule_7f7b2673f39b_12 (used : Nat) :
    (∃ r : Int, check_7f7b2673f39b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7f7b2673f39b_12 .day 14, check_7f7b2673f39b_12 .day 15, check_7f7b2673f39b_12 .day 16, check_7f7b2673f39b_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第十七条　设置建筑垃圾消纳场的企业和个人，应当向消纳场所在地的市容环境卫生行政主管部门申请建筑垃圾消纳许可。
申请建筑垃圾消纳许可，应当符合《建筑垃圾处理技术标准》等相关行业标准要求，并提供下列材料：
（一）消纳场土地用途证明；
（二）消纳场场地平面图、进场路线图、消纳场运营管理方案；
（三）封场绿化、复垦或者平整设计方案；
（四）法律、法规、规章规定的其他材料。
市容环境卫生行政主管部门应当在接到申请之日起五个工作日内作出决定。符合条件的，准予许可；不符合条件的，不予许可，并向申请人书面说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_7f7b2673f39b_17 := remaining .workday 5
theorem rule_7f7b2673f39b_17 (used : Nat) :
    (∃ r : Int, check_7f7b2673f39b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7f7b2673f39b_17 .workday 4, check_7f7b2673f39b_17 .workday 5, check_7f7b2673f39b_17 .workday 6, check_7f7b2673f39b_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第二十七条　产生建筑垃圾的单位或者个人有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：
（一）违反本条例第九条规定，未取得建筑垃圾排放许可或者超出核准范围排放建筑垃圾的，对施工单位处一万元以上十万元以下罚款；
（二）违反本条例第十一条第二款规定，业主或者施工单位未实行袋装化收集等防撒漏措施或者未自行运至建筑垃圾堆放点的，对单位处二千元以上五千元以下罚款，对个人处五十元以上五百元以下罚款；
（三）违反本条例第十五条第一款规定，将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输的，对单位处一万元以上十万元以下罚款，对个人处五千元以上一万元以下罚款。
任一情形 · 「产生建筑垃圾的单位或者个人有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：」
-/
def check_7f7b2673f39b_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7f7b2673f39b_27 (x1 x2 x3 : Bool) :
    check_7f7b2673f39b_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7f7b2673f39b_27, and_assoc]
example : (check_7f7b2673f39b_27 false false false, check_7f7b2673f39b_27 false false true, check_7f7b2673f39b_27 true false false) =
    (false, true, true) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第二十八条　违反本条例第十四条第一款规定，未取得建筑垃圾运输许可运输建筑垃圾的，由城市管理执法主管部门责令停止违法行为，处每车次二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_7f7b2673f39b_28 := inBand 200000 500000
theorem rule_7f7b2673f39b_28 (fen : Nat) :
    check_7f7b2673f39b_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7f7b2673f39b_28 199999, check_7f7b2673f39b_28 200000, check_7f7b2673f39b_28 500000, check_7f7b2673f39b_28 500001) =
    (false, true, true, false) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第二十九条　违反本条例第十五条第二款规定，建筑垃圾运输企业或者个人有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：
（一）未密闭运输，或者未按照规定路线行驶的，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；
（二）运输车辆拖泥行驶的，处一千元以上三千元以下罚款；
（三）在运输过程中沿途泄露、遗撒建筑垃圾的，处五千元以上五万元以下罚款；
（四）运输车辆未随车携带建筑垃圾运输标识的，每车次处五十元罚款；
（五）运输车辆行驶记录仪、装卸记录仪及卫星定位等电子装置未正常使用的，处一千元以上五千元以下罚款。
任一情形 · 「违反本条例第十五条第二款规定，建筑垃圾运输企业或者个人有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：」
-/
def check_7f7b2673f39b_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7f7b2673f39b_29 (x1 x2 x3 x4 x5 : Bool) :
    check_7f7b2673f39b_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7f7b2673f39b_29, and_assoc]
example : (check_7f7b2673f39b_29 false false false false false, check_7f7b2673f39b_29 false false false false true, check_7f7b2673f39b_29 true false false false false) =
    (false, true, true) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第三十条　违反本条例第十七条第一款规定，未取得建筑垃圾消纳许可擅自受纳建筑垃圾的，由城市管理执法主管部门责令停止违法行为，限期改正，没收违法所得，并处五千元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7f7b2673f39b_30 := inBand 500000 5000000
theorem rule_7f7b2673f39b_30 (fen : Nat) :
    check_7f7b2673f39b_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7f7b2673f39b_30 499999, check_7f7b2673f39b_30 500000, check_7f7b2673f39b_30 5000000, check_7f7b2673f39b_30 5000001) =
    (false, true, true, false) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第三十一条　违反本条例第十九、二十条规定，建筑垃圾消纳场有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：
（一）消纳建筑垃圾以外的其他垃圾的，处五千元以上一万元以下罚款；
（二）建筑垃圾消纳场在运营期间擅自关闭或者拒绝消纳建筑垃圾的，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例第十九、二十条规定，建筑垃圾消纳场有下列情形之一的，由城市管理执法主管部门责令停止违法行为，限期改正，并处罚款：」
-/
def check_7f7b2673f39b_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7f7b2673f39b_31 (x1 x2 : Bool) :
    check_7f7b2673f39b_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7f7b2673f39b_31]
example : (check_7f7b2673f39b_31 false false, check_7f7b2673f39b_31 false true, check_7f7b2673f39b_31 true false) =
    (false, true, true) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第三十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_7f7b2673f39b_33 := reached 20200101
theorem rule_7f7b2673f39b_33 (d : Nat) (h : check_7f7b2673f39b_33 d) (later : Nat) (le : d ≤ later) :
    check_7f7b2673f39b_33 later := reached_later h le
example : ¬ check_7f7b2673f39b_33 20191231 ∧ check_7f7b2673f39b_33 20200101 := by
  unfold check_7f7b2673f39b_33 reached
  decide

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文
第二十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_5f4d92354701_28 := reached 20230101
theorem rule_5f4d92354701_28 (d : Nat) (h : check_5f4d92354701_28 d) (later : Nat) (le : d ≤ later) :
    check_5f4d92354701_28 later := reached_later h le
example : ¬ check_5f4d92354701_28 20221231 ∧ check_5f4d92354701_28 20230101 := by
  unfold check_5f4d92354701_28 reached
  decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第十五条　在左江花山岩画文化景观保护区域的左江及其支流明江河段范围内禁止实施下列行为：
（一）采砂、滞留采砂机具等破坏河道和影响景观的行为；
（二）网箱养殖；
（三）违法排放污染物或者在坡岸倾倒、堆放垃圾、丢弃废弃物等污染环境的行为；
（四）违规在河堤、河滩经营餐饮或者烧烤；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在左江花山岩画文化景观保护区域的左江及其支流明江河段范围内禁止实施下列行为：」
-/
def check_99fabc6ed951_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_99fabc6ed951_15 (x1 x2 x3 x4 x5 : Bool) :
    check_99fabc6ed951_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_99fabc6ed951_15, and_assoc]
example : (check_99fabc6ed951_15 false false false false false, check_99fabc6ed951_15 false false false false true, check_99fabc6ed951_15 true false false false false) =
    (false, true, true) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第十六条　在左江花山岩画文化景观保护区域内，除本条例第十三条、第十四条、第十五条规定的禁止行为外，还禁止下列行为：
（一）采石、采矿、取土，擅自凿山开路等破坏景观和地形地貌的行为；
（二）毁林开垦等破坏植被或者景观的行为；
（三）违规燃放烟花爆竹和野外用火；
（四）规模化养殖畜禽；
（五）修建人造景点或者设置大型户外广告设施；
（六）在遗产区擅自升放热气球或者使用无人驾驶航空器等飞行器；
（七）擅自移动、损毁界桩或者其他保护标识；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在左江花山岩画文化景观保护区域内，除本条例第十三条、第十四条、第十五条规定的禁止行为外，还禁止下列行为：」
-/
def check_99fabc6ed951_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_99fabc6ed951_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_99fabc6ed951_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_99fabc6ed951_16, and_assoc]
example : (check_99fabc6ed951_16 false false false false false false false false, check_99fabc6ed951_16 false false false false false false false true, check_99fabc6ed951_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第二十八条　违反本条例第十三条第二项、第三项、第五项、第十四条第一项、第二项、第三项的规定，由县级以上人民政府文物行政部门给予警告、责令限期改正、采取其他补救措施、赔偿损失，并处以罚款：
（一）在岩画本体和岩画所依附的崖壁用颜料填绘、补绘、添绘岩画或者凿刻新的图画、符号及文字的，处一万元以上五万元以下罚款；
（二）在岩画本体和岩画所依附的崖壁擅自搭架临摹岩画的，处五百元以上一千元以下罚款，有文物临摹图纸的，依法予以没收；
（三）在岩画本体所依附崖壁以外的山体岩面新绘、凿刻图画、符号及文字的，处三千元以上五千元以下罚款；
（四）在岩画依附的山体进行攀岩、探险等活动的，处一千元以上五千元以下罚款；
（五）在遗产区的山体新建、扩建坟墓的，可以处一万元以上五万元以下罚款。
违反本条例第十三条第一项以及第十六条第七项规定，在岩画本体和岩画所依附的崖壁刻划、涂污、损坏画面尚不严重的，或者擅自移动、损毁界桩或者其他保护标识的，由公安机关或者文物行政部门责令赔偿损失，处二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_99fabc6ed951_28 := inBand 50000 100000
theorem rule_99fabc6ed951_28 (fen : Nat) :
    check_99fabc6ed951_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_99fabc6ed951_28 49999, check_99fabc6ed951_28 50000, check_99fabc6ed951_28 100000, check_99fabc6ed951_28 100001) =
    (false, true, true, false) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第二十九条　违反本条例第十五条第四项、第十六条第三项、第六项规定，由保护管理机构依法给予警告、责令停止违法行为、限期改正、没收违法所得或者赔偿损失，并处以罚款：
（一）违规烧烤的，没收烧烤工具，处五百元以上两万元以下罚款；
（二）违规燃放烟花爆竹的，可以处五十元以下罚款；
（三）在遗产区擅自升放热气球或者使用无人驾驶航空器等飞行器的，处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上两万元以下罚款」
-/
def check_99fabc6ed951_29 := inBand 50000 2000000
theorem rule_99fabc6ed951_29 (fen : Nat) :
    check_99fabc6ed951_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_99fabc6ed951_29 49999, check_99fabc6ed951_29 50000, check_99fabc6ed951_29 2000000, check_99fabc6ed951_29 2000001) =
    (false, true, true, false) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第三十四条　违反本条例第十六条第三项规定，违规野外用火的，由县级以上人民政府林业主管部门给予警告、责令停止违法行为，赔偿损失，对单位处一万元以上五万元以下罚款，对个人处二百元以上三千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99fabc6ed951_34 := inBand 1000000 5000000
theorem rule_99fabc6ed951_34 (fen : Nat) :
    check_99fabc6ed951_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99fabc6ed951_34 999999, check_99fabc6ed951_34 1000000, check_99fabc6ed951_34 5000000, check_99fabc6ed951_34 5000001) =
    (false, true, true, false) := by decide

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文
第二十四条　旅游民宿经营者应当遵循诚实信用、明码标价、公平竞争的原则，依法为消费者提供质量保障、价格合理的服务，不得有下列行为：
（一）价格欺诈、恶意取消订单；
（二）在网络平台或者以其他方式发布虚假信息；
（三）其他违反法律、法规的行为。
禁止行为 · 「旅游民宿经营者应当遵循诚实信用、明码标价、公平竞争的原则，依法为消费者提供质量保障、价格合理的服务，不得有下列行为：」
-/
def check_9d97705d184e_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9d97705d184e_24 (x1 x2 x3 : Bool) :
    check_9d97705d184e_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9d97705d184e_24, and_assoc]
example : (check_9d97705d184e_24 false false false, check_9d97705d184e_24 false false true, check_9d97705d184e_24 true false false) =
    (false, true, true) := by decide

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文
第二十六条　市、县级人民政府和相关部门及其工作人员在旅游民宿促进工作中有下列情形之一的，依法追究直接负责的主管人员和其他直接责任人员的责任：
（一）发现旅游民宿存在违法经营行为不予查处或者予以包庇的；
（二）对旅游民宿进行没有合法依据的检查、收费或者处罚的；
（三）无法律、法规依据，擅自增设开办旅游民宿限制性条件的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县级人民政府和相关部门及其工作人员在旅游民宿促进工作中有下列情形之一的，依法追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_9d97705d184e_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9d97705d184e_26 (x1 x2 x3 x4 : Bool) :
    check_9d97705d184e_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9d97705d184e_26, and_assoc]
example : (check_9d97705d184e_26 false false false false, check_9d97705d184e_26 false false false true, check_9d97705d184e_26 true false false false) =
    (false, true, true) := by decide

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文
第二十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_9d97705d184e_27 := reached 20250101
theorem rule_9d97705d184e_27 (d : Nat) (h : check_9d97705d184e_27 d) (later : Nat) (le : d ≤ later) :
    check_9d97705d184e_27 later := reached_later h le
example : ¬ check_9d97705d184e_27 20241231 ∧ check_9d97705d184e_27 20250101 := by
  unfold check_9d97705d184e_27 reached
  decide

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文
第十九条　违反本条例第十五条规定，在禁止燃放烟花爆竹的区域、场所或者时段，提供庆典、殡仪、宴席等服务的经营者为服务对象提供烟花爆竹燃放服务的，由公安机关责令停止违法行为，对提供烟花爆竹燃放服务的经营者处五百元以上二千元以下罚款；对在其服务场所内未履行劝阻或者报告义务，并发生燃放烟花爆竹行为的，由公安机关对经营者处一百元以上三百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_44f6fcfbfc76_19 := inBand 50000 200000
theorem rule_44f6fcfbfc76_19 (fen : Nat) :
    check_44f6fcfbfc76_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_44f6fcfbfc76_19 49999, check_44f6fcfbfc76_19 50000, check_44f6fcfbfc76_19 200000, check_44f6fcfbfc76_19 200001) =
    (false, true, true, false) := by decide

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文
第二十一条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_44f6fcfbfc76_21 := reached 20210501
theorem rule_44f6fcfbfc76_21 (d : Nat) (h : check_44f6fcfbfc76_21 d) (later : Nat) (le : d ≤ later) :
    check_44f6fcfbfc76_21 later := reached_later h le
example : ¬ check_44f6fcfbfc76_21 20210430 ∧ check_44f6fcfbfc76_21 20210501 := by
  unfold check_44f6fcfbfc76_21 reached
  decide

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文
第二十七条　违反本条例第二十条第二项、第三项、第四项、第五项、第七项、第八项规定，由自然保护区管理机构或者县级林业主管部门按照以下规定给予处罚：
（一）擅自攀爬、进入白头叶猴夜宿地的，责令停止违法行为，处一千元以上五千元以下罚款；
（二）放任或者驱使犬只追赶、伤害白头叶猴的，责令停止违法行为，处两百元以上五百元以下罚款;造成伤害等严重后果的，处五千元以上五万元以下罚款；
（三）使用无人驾驶航空器等追逐拍摄白头叶猴的，责令停止违法行为，处一千元以上五千元以下罚款；
（四）故意惊扰、追赶或者投喂白头叶猴的，责令停止违法行为；拒不改正的，处五百元以下罚款；
（五）擅自移动、毁损界碑、界桩、保护标识的，责令停止违法行为，可以处一百元以上五千元以下罚款；
（六）在生态廊道上悬挂、张贴标语广告等宣传品的，责令改正；拒不改正的，处五百元以下罚款。
罚款区间 · 「两百元以上五百元以下罚款」
-/
def check_719c4c6a3d9c_27 := inBand 20000 50000
theorem rule_719c4c6a3d9c_27 (fen : Nat) :
    check_719c4c6a3d9c_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_719c4c6a3d9c_27 19999, check_719c4c6a3d9c_27 20000, check_719c4c6a3d9c_27 50000, check_719c4c6a3d9c_27 50001) =
    (false, true, true, false) := by decide

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文
第二十八条　违反本条例第二十三条第二款规定，在白头叶猴栖息地范围内的水体丢弃农药、农药包装物或者清洗施药器械的，由县级农业农村主管部门责令改正，农药使用者为单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_719c4c6a3d9c_28 := inBand 5000000 10000000
theorem rule_719c4c6a3d9c_28 (fen : Nat) :
    check_719c4c6a3d9c_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_719c4c6a3d9c_28 4999999, check_719c4c6a3d9c_28 5000000, check_719c4c6a3d9c_28 10000000, check_719c4c6a3d9c_28 10000001) =
    (false, true, true, false) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第四十八条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准后施行。
报请批准法规的书面报告、法规文本及其说明和有关资料的准备和报送工作，由常务委员会法制工作机构负责办理。
日数余量 · 「自通过之日起三十日内」
-/
def check_95b01c94bf01_48 := remaining .day 30
theorem rule_95b01c94bf01_48 (used : Nat) :
    (∃ r : Int, check_95b01c94bf01_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95b01c94bf01_48 .day 29, check_95b01c94bf01_48 .day 30, check_95b01c94bf01_48 .day 31, check_95b01c94bf01_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第五十一条　市人民代表大会及其常务委员会制定的地方性法规有下列情形之一的，由常务委员会负责解释：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规实施后出现新的情况，需要明确适用依据的。
任一情形 · 「市人民代表大会及其常务委员会制定的地方性法规有下列情形之一的，由常务委员会负责解释：」
-/
def check_95b01c94bf01_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_95b01c94bf01_51 (x1 x2 : Bool) :
    check_95b01c94bf01_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_95b01c94bf01_51]
example : (check_95b01c94bf01_51 false false, check_95b01c94bf01_51 false true, check_95b01c94bf01_51 true false) =
    (false, true, true) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第五十五条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
地方性法规解释同地方性法规具有同等效力。
日数余量 · 「三十日内」
-/
def check_95b01c94bf01_55 := remaining .day 30
theorem rule_95b01c94bf01_55 (used : Nat) :
    (∃ r : Int, check_95b01c94bf01_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95b01c94bf01_55 .day 29, check_95b01c94bf01_55 .day 30, check_95b01c94bf01_55 .day 31, check_95b01c94bf01_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文
第六十一条　市人民政府规章制定程序按国务院的有关规定执行。
市人民政府制定的规章应当自公布之日起三十日内，报国务院和市人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。市人民代表大会常务委员会对报请备案的规章的审查，依照国家和自治区的有关规定执行。
日数余量 · 「自公布之日起三十日内」
-/
def check_95b01c94bf01_61 := remaining .day 30
theorem rule_95b01c94bf01_61 (used : Nat) :
    (∃ r : Int, check_95b01c94bf01_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95b01c94bf01_61 .day 29, check_95b01c94bf01_61 .day 30, check_95b01c94bf01_61 .day 31, check_95b01c94bf01_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文
第十三条　本规定自2022年7月1日起施行。
施行日 · 「本规定自2022年7月1日起施行。」
-/
def check_f55dc3b3a093_13 := reached 20220701
theorem rule_f55dc3b3a093_13 (d : Nat) (h : check_f55dc3b3a093_13 d) (later : Nat) (le : d ≤ later) :
    check_f55dc3b3a093_13 later := reached_later h le
example : ¬ check_f55dc3b3a093_13 20220630 ∧ check_f55dc3b3a093_13 20220701 := by
  unfold check_f55dc3b3a093_13 reached
  decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第十八条　龙峡山保护范围内禁止下列行为：
（一）毁林开垦、采石、采砂、采土；
（二）非法猎捕、杀害野生动物；
（三）新建、改建、扩建坟墓；
（四）擅自移动、损毁界碑、界桩和保护标识；
（五）刻划、污损树木、岩石和公共设施；
（六）擅自采折、采挖花草、树木；
（七）露天烧烤食品或者为露天烧烤食品提供场地；
（八）野外用火；
（九）擅自摆摊设点、兜售物品；
（十）法律、法规禁止的其他行为。
禁止行为 · 「龙峡山保护范围内禁止下列行为：」
-/
def check_775a4520fdea_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_775a4520fdea_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_775a4520fdea_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_775a4520fdea_18, and_assoc]
example : (check_775a4520fdea_18 false false false false false false false false false false, check_775a4520fdea_18 false false false false false false false false false true, check_775a4520fdea_18 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第二十条　违反本条例第十五条、第十八条第四项、第五项、第六项、第七项、第九项规定，由龙峡山保护管理机构按照以下规定予以处罚：
（一）工程竣工后，施工单位未及时清理施工场地，恢复植被和环境原貌的，责令限期恢复原状或者采取其他补救措施，并处五千元以上五万元以下罚款;
（二）擅自移动、损毁界碑、界桩和保护标识的，责令改正，赔偿损失，并处五百元以上五千元以下罚款；
（三）刻划、污损树木、岩石和公共设施，情节轻微的，给予警告，可以并处二百元以下罚款；
（四）擅自采折、采挖花草、树木的，责令停止违法行为，给予警告，可以并处五十元以上二百元以下罚款;
（五）露天烧烤食品或者为露天烧烤食品提供场地的，责令改正,没收烧烤工具和违法所得,并处五百元以上二万元以下罚款；
（六）擅自摆摊设点、兜售物品的，责令改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_775a4520fdea_20 := inBand 500000 5000000
theorem rule_775a4520fdea_20 (fen : Nat) :
    check_775a4520fdea_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_775a4520fdea_20 499999, check_775a4520fdea_20 500000, check_775a4520fdea_20 5000000, check_775a4520fdea_20 5000001) =
    (false, true, true, false) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第二十一条　违反本条例第十三条第一款规定，在龙峡山保护范围内新建、改建、扩建与保护无关的建设项目的，由县级以上人民政府自然资源主管部门责令停止建设、限期拆除，可以对个人处五万元以上十万元以下罚款，对单位处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_775a4520fdea_21 := inBand 5000000 10000000
theorem rule_775a4520fdea_21 (fen : Nat) :
    check_775a4520fdea_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_775a4520fdea_21 4999999, check_775a4520fdea_21 5000000, check_775a4520fdea_21 10000000, check_775a4520fdea_21 10000001) =
    (false, true, true, false) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第二十二条　违反本条例第十六条规定，擅自引进、投放外来物种或者放生野生动物的，由县级以上人民政府林业主管部门责令停止违法行为，采取相应补救措施，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款；对龙峡山保护范围原有动植物造成损害或者损失的，处所造成直接损失三倍的罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_775a4520fdea_22 := inBand 100000 500000
theorem rule_775a4520fdea_22 (fen : Nat) :
    check_775a4520fdea_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_775a4520fdea_22 99999, check_775a4520fdea_22 100000, check_775a4520fdea_22 500000, check_775a4520fdea_22 500001) =
    (false, true, true, false) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第二十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_775a4520fdea_26 := reached 20210101
theorem rule_775a4520fdea_26 (d : Nat) (h : check_775a4520fdea_26 d) (later : Nat) (le : d ≤ later) :
    check_775a4520fdea_26 later := reached_later h le
example : ¬ check_775a4520fdea_26 20201231 ∧ check_775a4520fdea_26 20210101 := by
  unfold check_775a4520fdea_26 reached
  decide

end LocalLaw.Supplement
