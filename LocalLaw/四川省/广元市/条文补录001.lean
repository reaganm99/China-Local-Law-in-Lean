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

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第十六条　剑门蜀道保护范围内禁止从事下列行为：
（一）刻划、涂污、破坏、损毁剑门蜀道遗存及自然遗迹；
（二）存放易燃、易爆、易腐蚀等危及剑门蜀道安全的物品；
（三）擅自移动、涂改或者损毁剑门蜀道保护标识；
（四）毁林开荒、开矿采石、取土、开采地下水、修坟立碑；
（五）擅自改建、扩建、拆除剑门蜀道遗存及其所依存的建筑物、构筑物及其他设施；
（六）其他有损剑门蜀道安全及违反公序良俗的行为；
（七）法律法规禁止的其他行为。
禁止行为 · 「剑门蜀道保护范围内禁止从事下列行为：」
-/
def check_d683bfa29475_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d683bfa29475_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d683bfa29475_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d683bfa29475_16, and_assoc]
example : (check_d683bfa29475_16 false false false false false false false, check_d683bfa29475_16 false false false false false false true, check_d683bfa29475_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第三十条　违反本条例第十六条第一项规定，刻划、涂污剑门蜀道遗存及自然遗迹的，由市、县（区）人民政府文物主管部门给予警告或者二百元以下罚款；破坏、损毁剑门蜀道遗存及自然遗迹的，由市、县（区）人民政府文物主管部门处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d683bfa29475_30 := inBand 200000 2000000
theorem rule_d683bfa29475_30 (fen : Nat) :
    check_d683bfa29475_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d683bfa29475_30 199999, check_d683bfa29475_30 200000, check_d683bfa29475_30 2000000, check_d683bfa29475_30 2000001) =
    (false, true, true, false) := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第三十二条　违反本条例第十六条第四项规定，毁林开荒、采石取土、修坟立碑的，由市、县（区）人民政府文物主管部门责令停止违法行为，恢复原状或者限期拆除；造成严重后果的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d683bfa29475_32 := inBand 500000 5000000
theorem rule_d683bfa29475_32 (fen : Nat) :
    check_d683bfa29475_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d683bfa29475_32 499999, check_d683bfa29475_32 500000, check_d683bfa29475_32 5000000, check_d683bfa29475_32 5000001) =
    (false, true, true, false) := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第三十三条　违反本条例第十六条第五项、第十七条、第十八条规定，有下列行为之一的，由市、县（区）人民政府文物主管部门责令改正，造成严重后果的，处二万元以上二十万元以下的罚款：
（一）擅自改建、扩建、拆除剑门蜀道遗存的；
（二）擅自在剑门蜀道保护范围内进行工程建设或者爆破、钻探、挖掘等作业的；
（三）擅自对剑门蜀道遗存进行修复或修缮的。
任一情形 · 「违反本条例第十六条第五项、第十七条、第十八条规定，有下列行为之一的，由市、县（区）人民政府文物主管部门责令改正，造成严重后果的，处二万元以上二十万元以下的罚款：」
-/
def check_d683bfa29475_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d683bfa29475_33 (x1 x2 x3 : Bool) :
    check_d683bfa29475_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d683bfa29475_33, and_assoc]
example : (check_d683bfa29475_33 false false false, check_d683bfa29475_33 false false true, check_d683bfa29475_33 true false false) =
    (false, true, true) := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第三十六条　本条例自 2022年1月 1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_d683bfa29475_36 := reached 20220101
theorem rule_d683bfa29475_36 (d : Nat) (h : check_d683bfa29475_36 d) (later : Nat) (le : d ≤ later) :
    check_d683bfa29475_36 later := reached_later h le
example : ¬ check_d683bfa29475_36 20211231 ∧ check_d683bfa29475_36 20220101 := by
  unfold check_d683bfa29475_36 reached
  decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第二十八条　任何单位和个人不得擅自砍伐城市树木。有下列情形之一的，养护管理责任人应当及时向住房城乡建设主管部门申请树木砍伐：
（一）发生严重病虫害，已经无法挽救或者自然枯死的；
（二）严重倾斜，阻碍交通或者危及人身、建筑物和其他设施安全的；
（三）需要砍伐的其他情形。
任一情形 · 「有下列情形之一的，养护管理责任人应当及时向住房城乡建设主管部门申请树木砍伐：」
-/
def check_861956b7227f_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_861956b7227f_28 (x1 x2 x3 : Bool) :
    check_861956b7227f_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_861956b7227f_28, and_assoc]
example : (check_861956b7227f_28 false false false, check_861956b7227f_28 false false true, check_861956b7227f_28 true false false) =
    (false, true, true) := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第四十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_861956b7227f_40 := reached 20250101
theorem rule_861956b7227f_40 (d : Nat) (h : check_861956b7227f_40 d) (later : Nat) (le : d ≤ later) :
    check_861956b7227f_40 later := reached_later h le
example : ¬ check_861956b7227f_40 20241231 ∧ check_861956b7227f_40 20250101 := by
  unfold check_861956b7227f_40 reached
  decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第十五条　任何单位和个人不得有下列行为：
（一）擅自占用城市道路、广场、绿地以及其他公共场地从事施工作业、搭建建（构）筑物、堆放物料；
（二）擅自占用城市道路、广场、绿地等公共场所设置停车场（点）、施划停车位或设置车辆门禁设施；
（三）擅自占用道路、广场、桥梁、绿地及其他公共场地摆摊设点、从事经营活动和举办文化娱乐活动；
（四）临街商场、店铺、餐馆等经营者超出门窗、外墙摆放经营设施、商品从事经营活动；
（五）在城市道路、桥梁、护栏、标牌、电线杆、路灯杆、树木、绿篱等晾晒、吊挂衣物和其他物品；
（六）占用机动车、非机动车公共停放场点，擅自拆除、移动、遮蔽、损毁或者涂改停车设施、设备和标识；
（七）法律法规禁止的其他影响城市市容的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_76ff025e8a28_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_76ff025e8a28_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_76ff025e8a28_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_76ff025e8a28_15, and_assoc]
example : (check_76ff025e8a28_15 false false false false false false false, check_76ff025e8a28_15 false false false false false false true, check_76ff025e8a28_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第二十二条　设置户外广告应当符合法律法规的规定、城市容貌标准和有关技术规范。
有下列情形之一的，不得设置户外广告：
（一）危及建（构）筑物使用安全的；
（二）影响原建（构）筑物风貌或超过城市规划中限定的建（构）筑物高度的；
（三）利用树木或者损毁绿地的；
（四）法律法规以及市、县（区）人民政府禁止设置户外广告的区域。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_76ff025e8a28_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_76ff025e8a28_22 (x1 x2 x3 x4 : Bool) :
    check_76ff025e8a28_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_76ff025e8a28_22, and_assoc]
example : (check_76ff025e8a28_22 false false false false, check_76ff025e8a28_22 false false false true, check_76ff025e8a28_22 true false false false) =
    (false, true, true) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第五十条　违反本条例第十五条第二项规定，擅自占用城市道路、广场、绿地等公共场所设置停车场（点）、私划停车位或设置车辆门禁设施的，由市、县（区）人民政府有关主管部门责令改正，拒不改正的，对个人处一千元以上五千元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_76ff025e8a28_50 := inBand 100000 500000
theorem rule_76ff025e8a28_50 (fen : Nat) :
    check_76ff025e8a28_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_76ff025e8a28_50 99999, check_76ff025e8a28_50 100000, check_76ff025e8a28_50 500000, check_76ff025e8a28_50 500001) =
    (false, true, true, false) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第五十二条　违反本条例第三十条第四项规定，临街经营场所在经营活动中污损街面道路的，由市、县（区）人民政府城市市容环境卫生主管部门责令改正或者清除；拒不改正或者清除的，代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处个人五十元以上二百元以下罚款，单位五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76ff025e8a28_52 := inBand 5000 20000
theorem rule_76ff025e8a28_52 (fen : Nat) :
    check_76ff025e8a28_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76ff025e8a28_52 4999, check_76ff025e8a28_52 5000, check_76ff025e8a28_52 20000, check_76ff025e8a28_52 20001) =
    (false, true, true, false) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第五十三条　违反本条例第三十二条第一款规定，机动车辆污损路面的，由市、县（区）人民政府市容环境卫生主管部门责令改正或者限期清除，拒不改正或者清除的，代为清除，清除费用由当事人承担，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_76ff025e8a28_53 := inBand 100000 500000
theorem rule_76ff025e8a28_53 (fen : Nat) :
    check_76ff025e8a28_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_76ff025e8a28_53 99999, check_76ff025e8a28_53 100000, check_76ff025e8a28_53 500000, check_76ff025e8a28_53 500001) =
    (false, true, true, false) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第五十四条　违反本条例第三十八条规定，单位、物业服务企业未按照要求设置垃圾分类投放设施的，由市、县（区）人民政府市容环境卫生主管部门责令改正，拒不改正的，处一千元以上五千元以下罚款；个人未按分类投放生活垃圾的，责令改正，拒不改正的，处二百元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_76ff025e8a28_54 := inBand 100000 500000
theorem rule_76ff025e8a28_54 (fen : Nat) :
    check_76ff025e8a28_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_76ff025e8a28_54 99999, check_76ff025e8a28_54 100000, check_76ff025e8a28_54 500000, check_76ff025e8a28_54 500001) =
    (false, true, true, false) := by decide

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文
第三十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_f0810309e45a_34 := reached 20231201
theorem rule_f0810309e45a_34 (d : Nat) (h : check_f0810309e45a_34 d) (later : Nat) (le : d ≤ later) :
    check_f0810309e45a_34 later := reached_later h le
example : ¬ check_f0810309e45a_34 20231130 ∧ check_f0810309e45a_34 20231201 := by
  unfold check_f0810309e45a_34 reached
  decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文
第三十二条　湖区禁止下列影响和污染环境的行为：
（一）向水体倾倒船舶垃圾或者排放船舶的残油、废油的；
（二）向水体排放油类、酸液、碱液或者剧毒废液，在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）堆放工业、有毒有害废弃物等污染物；
（四）乱扔泡沫、塑料餐饮具、塑料袋等生活垃圾；
（五）在饮用水水源一级保护区、二级保护区内设置排污口；
（六）在湖区水域新建排污口；
（七）使用国家禁止的剧毒、高毒、高残留的农药；
（八）在湖区最高水位线以下种植庄稼、养殖家畜家禽、弃土、弃渣；
（九）焚烧秸秆；
（十）其他影响和污染环境的行为。
禁止行为 · 「湖区禁止下列影响和污染环境的行为：」
-/
def check_4ee2f5f66ba0_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4ee2f5f66ba0_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4ee2f5f66ba0_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4ee2f5f66ba0_32, and_assoc]
example : (check_4ee2f5f66ba0_32 false false false false false false false false false false, check_4ee2f5f66ba0_32 false false false false false false false false false true, check_4ee2f5f66ba0_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文
第三十七条　违反本条例第三十一条规定，在禁止养殖区域内建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_4ee2f5f66ba0_37 := inBand 3000000 10000000
theorem rule_4ee2f5f66ba0_37 (fen : Nat) :
    check_4ee2f5f66ba0_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4ee2f5f66ba0_37 2999999, check_4ee2f5f66ba0_37 3000000, check_4ee2f5f66ba0_37 10000000, check_4ee2f5f66ba0_37 10000001) =
    (false, true, true, false) := by decide

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文
第二十四条　皇泽寺和千佛崖摩崖造像保护范围内禁止下列行为：
（一）燃香、烧纸、点蜡、燃放烟花爆竹；
（二）攀岩、露营、狩猎；
（三）触摸文物，攀爬文物及其保护设施；
（四）擅自进行妆彩、增修、增刻或者重塑摩崖造像；
（五）刻划、涂抹、污损摩崖造像；
（六）在禁止烟火区域吸烟或者用火；
（七）未经批准擅自修复、复制、拓印摩崖造像；
（八）损毁摩崖造像保护设施、设备；
（九）生产或者储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
（十）法律法规规定的其他行为。
禁止行为 · 「皇泽寺和千佛崖摩崖造像保护范围内禁止下列行为：」
-/
def check_c754e6bd564d_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c754e6bd564d_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c754e6bd564d_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c754e6bd564d_24, and_assoc]
example : (check_c754e6bd564d_24 false false false false false false false false false false, check_c754e6bd564d_24 false false false false false false false false false true, check_c754e6bd564d_24 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文
第二十七条　违反本条例第二十四条第一、二、三项的，由市人民政府文物行政部门责令改正；拒不改正的，由市人民政府文物行政部门给予警告，并对单位处二千元以上二万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c754e6bd564d_27 := inBand 200000 2000000
theorem rule_c754e6bd564d_27 (fen : Nat) :
    check_c754e6bd564d_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c754e6bd564d_27 199999, check_c754e6bd564d_27 200000, check_c754e6bd564d_27 2000000, check_c754e6bd564d_27 2000001) =
    (false, true, true, false) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第十四条　在建设工程、农业生产或者其他作业中，单位或者个人发现红色革命遗址遗迹，应当立即停止建设或者生产活动，及时保护现场并报告当地县区文物主管部门，文物主管部门接到报告后，应当在二十四小时内赶赴现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_51abef99a56e_14 := remaining .day 7
theorem rule_51abef99a56e_14 (used : Nat) :
    (∃ r : Int, check_51abef99a56e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_51abef99a56e_14 .day 6, check_51abef99a56e_14 .day 7, check_51abef99a56e_14 .day 8, check_51abef99a56e_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第二十一条　在红色革命遗址遗迹保护范围内禁止从事下列行为：
（一）刻划、涂污红色革命遗址遗迹；
（二）存放易燃、易爆、易腐蚀等危及红色革命遗址遗迹安全的物品；
（三）损坏红色革命遗址遗迹保护设施；
（四）擅自移动、涂改或者损毁红色革命遗址遗迹标识；
（五）毁林开荒、开矿采石、取土、开采地下水、修坟立碑；
（六）破坏、损毁红色革命遗址遗迹；
（七）建设污染红色革命遗址遗迹及其环境的设施；
（八）擅自改建、扩建、拆除红色遗址遗迹及其所依存的建筑物、构筑物及其他设施；
（九）法律法规禁止的其他行为。
禁止行为 · 「在红色革命遗址遗迹保护范围内禁止从事下列行为：」
-/
def check_51abef99a56e_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_51abef99a56e_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_51abef99a56e_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_51abef99a56e_21, and_assoc]
example : (check_51abef99a56e_21 false false false false false false false false false, check_51abef99a56e_21 false false false false false false false false true, check_51abef99a56e_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第二十八条　市、县区人民政府文物主管部门应当建立投诉举报制度，及时受理对损坏红色革命遗址遗迹行为的投诉举报。对属于本部门职责范围内的事项，应当及时调查处理；对不属于本部门职责范围内的事项，应当在三个工作日内移交有管辖权的部门进行处理。
工作日数余量 · 「三个工作日内」
-/
def check_51abef99a56e_28 := remaining .workday 3
theorem rule_51abef99a56e_28 (used : Nat) :
    (∃ r : Int, check_51abef99a56e_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_51abef99a56e_28 .workday 2, check_51abef99a56e_28 .workday 3, check_51abef99a56e_28 .workday 4, check_51abef99a56e_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第三十九条　违反本条例第二十一条第八项、第二十二条、第二十三条规定，有下列行为之一的，由市、县区人民政府文物主管部门责令改正，造成严重后果的，处二万元以上二十万元以下的罚款：
（一）擅自改建、扩建、拆除红色革命遗址遗迹及其所依存建筑物、构筑物及其他设施；
（二）擅自迁移、拆除红色革命遗址遗迹；
（三）擅自在红色革命遗址遗迹保护范围内进行工程建设或者爆破、钻探、挖掘等作业。
任一情形 · 「违反本条例第二十一条第八项、第二十二条、第二十三条规定，有下列行为之一的，由市、县区人民政府文物主管部门责令改正，造成严重后果的，处二万元以上二十万元以下的罚款：」
-/
def check_51abef99a56e_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_51abef99a56e_39 (x1 x2 x3 : Bool) :
    check_51abef99a56e_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_51abef99a56e_39, and_assoc]
example : (check_51abef99a56e_39 false false false, check_51abef99a56e_39 false false true, check_51abef99a56e_39 true false false) =
    (false, true, true) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第四十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_51abef99a56e_41 := reached 20210101
theorem rule_51abef99a56e_41 (d : Nat) (h : check_51abef99a56e_41 d) (later : Nat) (le : d ≤ later) :
    check_51abef99a56e_41 later := reached_later h le
example : ¬ check_51abef99a56e_41 20201231 ∧ check_51abef99a56e_41 20210101 := by
  unfold check_51abef99a56e_41 reached
  decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第四十条　违反本条例第十九条第四项规定，使用炸药、毒药、电具等捕杀各种水生动物的，由市、县区人民政府农业农村主管部门没收渔获物和违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8c227f46cd81_40 := inBand 100000 1000000
theorem rule_8c227f46cd81_40 (fen : Nat) :
    check_8c227f46cd81_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8c227f46cd81_40 99999, check_8c227f46cd81_40 100000, check_8c227f46cd81_40 1000000, check_8c227f46cd81_40 1000001) =
    (false, true, true, false) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第四十一条　违反本条例第十九条第五项、第六项规定，使用农药、丢弃农药包装物或者清洗施药器械的，由市、县区人民政府农业农村主管部门责令改正，对单位处五万元以上八万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「五万元以上八万元以下罚款」
-/
def check_8c227f46cd81_41 := inBand 5000000 8000000
theorem rule_8c227f46cd81_41 (fen : Nat) :
    check_8c227f46cd81_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (check_8c227f46cd81_41 4999999, check_8c227f46cd81_41 5000000, check_8c227f46cd81_41 8000000, check_8c227f46cd81_41 8000001) =
    (false, true, true, false) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第四十二条　违反本条例第二十一条第三项规定，焚烧垃圾和秸秆的，由市、县区人民政府生态环境主管部门责令改正，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_8c227f46cd81_42 := inBand 5000 50000
theorem rule_8c227f46cd81_42 (fen : Nat) :
    check_8c227f46cd81_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_8c227f46cd81_42 4999, check_8c227f46cd81_42 5000, check_8c227f46cd81_42 50000, check_8c227f46cd81_42 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
