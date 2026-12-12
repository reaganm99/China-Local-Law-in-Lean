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

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文
第十四条　传统村落保护方案应当在传统村落内公示，公示时间不少于三十日。
传统村落保护方案经区（县级市）人民政府批准后，报市住房城乡建设部门备案。
镇人民政府、街道办事处应当自传统村落保护方案批准后三十日内向社会公布。
日数余量 · 「三十日内」
-/
def check_820066c043cf_14 := remaining .day 30
theorem rule_820066c043cf_14 (used : Nat) :
    (∃ r : Int, check_820066c043cf_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_820066c043cf_14 .day 29, check_820066c043cf_14 .day 30, check_820066c043cf_14 .day 31, check_820066c043cf_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文
第十七条　区（县级市）人民政府应当自传统村落名录公布之日起九十日内在传统村落主要出入口统一设置传统村落保护标志牌，并对传统建筑、古路桥涵、古井、古戏台、古码头、古树名木等保护对象实行挂牌保护。
日数余量 · 「自传统村落名录公布之日起九十日内」
-/
def check_820066c043cf_17 := remaining .day 90
theorem rule_820066c043cf_17 (used : Nat) :
    (∃ r : Int, check_820066c043cf_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_820066c043cf_17 .day 89, check_820066c043cf_17 .day 90, check_820066c043cf_17 .day 91, check_820066c043cf_17 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文
第二十三条　在传统村落保护范围内，禁止下列行为：
（一）破坏海湾、沙滩、礁石、海草床等地形地貌或者自然景观的活动；
（二）开山、采石、取土、开矿、爆破、填湖造地等破坏地形地貌、传统格局和历史风貌的活动；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库；
（四）非法采伐、擅自移植古树名木或者损害其生长环境；
（五）擅自拆除、损坏传统村落保护标志牌、保护牌等标识设施；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内，禁止下列行为：」
-/
def check_820066c043cf_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_820066c043cf_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_820066c043cf_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_820066c043cf_23, and_assoc]
example : (check_820066c043cf_23 false false false false false false, check_820066c043cf_23 false false false false false true, check_820066c043cf_23 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文
第四十二条　违反本条例第二十二条规定，传统村落保护范围内建筑物、构筑物的新建、改建、扩建，以及外立面的装饰装修，不符合传统村落保护方案要求，色彩、体量、高度、建筑形式与传统村落整体风貌不相协调的，由住房城乡建设部门责令停止违法行为，限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_820066c043cf_42 := inBand 1000000 3000000
theorem rule_820066c043cf_42 (fen : Nat) :
    check_820066c043cf_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_820066c043cf_42 999999, check_820066c043cf_42 1000000, check_820066c043cf_42 3000000, check_820066c043cf_42 3000001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第三十七条　违反本条例第二十条第二款规定，公共停车场和经营性道路停车泊位不配置停车管理信息系统，或者不向停车综合服务平台开放数据端口的，由公安机关交通管理部门责令改正；拒不改正的，处一万元以上两万元以下罚款。
罚款区间 · 「一万元以上两万元以下罚款」
-/
def check_b1f0c753829c_37 := inBand 1000000 2000000
theorem rule_b1f0c753829c_37 (fen : Nat) :
    check_b1f0c753829c_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b1f0c753829c_37 999999, check_b1f0c753829c_37 1000000, check_b1f0c753829c_37 2000000, check_b1f0c753829c_37 2000001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第三十八条　违反本条例第二十一条规定，公共停车场和经营性道路停车泊位未按照规定备案或者变更备案的，由公安机关交通管理部门责令改正；拒不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_b1f0c753829c_38 := inBand 200000 500000
theorem rule_b1f0c753829c_38 (fen : Nat) :
    check_b1f0c753829c_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_b1f0c753829c_38 199999, check_b1f0c753829c_38 200000, check_b1f0c753829c_38 500000, check_b1f0c753829c_38 500001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第三十九条　违反本条例第二十三条第一款第三项规定，出售或者以专用车位形式出租公共停车泊位的，由公安机关交通管理部门责令改正；拒不改正的，处一万元罚款，并没收违法所得。
违反本条例第二十三条第一款第四项规定，未保持停车场内标志标线清晰完整、设施设备完好、路面平整的，由公安机关交通管理部门责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b1f0c753829c_39 := inBand 1000000 10000000
theorem rule_b1f0c753829c_39 (fen : Nat) :
    check_b1f0c753829c_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1f0c753829c_39 999999, check_b1f0c753829c_39 1000000, check_b1f0c753829c_39 10000000, check_b1f0c753829c_39 10000001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第四十条　违反本条例第二十六条规定，擅自在公共区域内设置固定或者可移动障碍物阻碍机动车停放或者通行，以及在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁或者其他障碍物的，由公安机关交通管理部门或者城市管理主管部门依照其职责，责令改正；拒不改正的，处五百元罚款。
前款规定的公共区域属于住宅小区业主共有的，由该公共区域土地使用者、管理者或者住宅小区业主、业主委员会、物业服务企业进行劝阻。经劝阻不改正的，该公共区域土地使用者、管理者或者住宅小区业主、业主委员会、物业服务企业可以向城市管理主管部门报告，由城市管理主管部门依照《山东省物业管理条例》的有关规定处理。
违反本条例第二十六条规定，占用公共停车场从事经营活动的，由公安机关交通管理部门责令改正；拒不改正的，经营者属于个人的，处一千元以上五千元以下罚款。经营者属于法人的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b1f0c753829c_40 := inBand 100000 500000
theorem rule_b1f0c753829c_40 (fen : Nat) :
    check_b1f0c753829c_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b1f0c753829c_40 99999, check_b1f0c753829c_40 100000, check_b1f0c753829c_40 500000, check_b1f0c753829c_40 500001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第四十一条　违反本条例第二十九条第一项规定，机动车驾驶人在道路停车泊位停放车辆超过允许停放时段的，由公安机关交通管理部门予以警告，责令其立即驶离；机动车驾驶人拒绝立即驶离的，处二十元以上二百元以下罚款，可以将机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放，并及时将停放地点通知机动车所有人。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_b1f0c753829c_41 := inBand 2000 20000
theorem rule_b1f0c753829c_41 (fen : Nat) :
    check_b1f0c753829c_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_b1f0c753829c_41 1999, check_b1f0c753829c_41 2000, check_b1f0c753829c_41 20000, check_b1f0c753829c_41 20001) =
    (false, true, true, false) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_b1f0c753829c_45 := reached 20220101
theorem rule_b1f0c753829c_45 (d : Nat) (h : check_b1f0c753829c_45 d) (later : Nat) (le : d ≤ later) :
    check_b1f0c753829c_45 later := reached_later h le
example : ¬ check_b1f0c753829c_45 20211231 ∧ check_b1f0c753829c_45 20220101 := by
  unfold check_b1f0c753829c_45 reached
  decide

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文
第二十七条　禁止在刘公岛从事下列行为：
（一）开山、采石、开矿、开荒、盗伐林木、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）携带易燃易爆等危险物品；
（四）在景物、设施上刻划、涂污；
（五）乱扔垃圾；
（六）损毁或者擅自设置、迁移、拆除、涂改各类标志、标识、界碑和其他公用设施；
（七）擅自挖掘道路或者修建地下空间；
（八）擅自停靠船只；
（九）法律、法规禁止的其他行为。
禁止行为 · 「禁止在刘公岛从事下列行为：」
-/
def check_c4c35e0d212c_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c4c35e0d212c_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c4c35e0d212c_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c4c35e0d212c_27, and_assoc]
example : (check_c4c35e0d212c_27 false false false false false false false false false, check_c4c35e0d212c_27 false false false false false false false false true, check_c4c35e0d212c_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文
第二十六条　禁止下列损害城乡供水设施、危害城乡供水安全的行为：
（一）擅自将自建设施供水管网系统与城乡公共供水管网系统连接；
（二）将产生或者使用有毒有害物质的生产用水管网与城乡公共供水管网系统直接连接；
（三）将输送不同水质的管网与城乡公共供水管网系统直接连接；
（四）擅自拆除、移动、遮挡保护标志；
（五）掩埋、圈占、占压城乡供水设施；
（六）擅自启闭城乡供水设施；
（七）其他损害城乡供水设施或者危害城乡供水安全的行为。
禁止行为 · 「禁止下列损害城乡供水设施、危害城乡供水安全的行为：」
-/
def check_0aad0ee87cbc_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0aad0ee87cbc_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0aad0ee87cbc_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0aad0ee87cbc_26, and_assoc]
example : (check_0aad0ee87cbc_26 false false false false false false false, check_0aad0ee87cbc_26 false false false false false false true, check_0aad0ee87cbc_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文
第三十八条　禁止下列盗用城乡供水的行为：
（一）擅自开启消火栓和消防控制阀门取水；
（二）绕过结算水表取水；
（三）拆除、伪造、开启结算水表防盗装置取水；
（四）故意损坏或者干扰结算水表致使其停滞、失灵、逆行；
（五）隐瞒或者改变用水类别；
（六）其他盗用城乡供水的行为。
禁止行为 · 「禁止下列盗用城乡供水的行为：」
-/
def check_0aad0ee87cbc_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0aad0ee87cbc_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0aad0ee87cbc_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0aad0ee87cbc_38, and_assoc]
example : (check_0aad0ee87cbc_38 false false false false false false, check_0aad0ee87cbc_38 false false false false false true, check_0aad0ee87cbc_38 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_0aad0ee87cbc_45 := reached 20240101
theorem rule_0aad0ee87cbc_45 (d : Nat) (h : check_0aad0ee87cbc_45 d) (later : Nat) (le : d ≤ later) :
    check_0aad0ee87cbc_45 later := reached_later h le
example : ¬ check_0aad0ee87cbc_45 20231231 ∧ check_0aad0ee87cbc_45 20240101 := by
  unfold check_0aad0ee87cbc_45 reached
  decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文
第十四条　任何单位和个人都有权提出将具有保护价值的项目列入城市风貌保护名录的建议。
任何单位和个人发现尚未列入城市风貌保护名录但是可能具有保护价值的项目，面临被拆除、损毁、破坏等风险，可以向各级城市风貌保护行政主管部门报告，城市风貌保护行政主管部门应当自收到报告后三日内回复报告人。
日数余量 · 「三日内」
-/
def check_aa6d0d64f364_14 := remaining .day 3
theorem rule_aa6d0d64f364_14 (used : Nat) :
    (∃ r : Int, check_aa6d0d64f364_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_aa6d0d64f364_14 .day 2, check_aa6d0d64f364_14 .day 3, check_aa6d0d64f364_14 .day 4, check_aa6d0d64f364_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第二十一条　在一般保护区内，禁止实施下列行为：
（一）擅自探矿采矿；
（二）擅自开山采石、挖砂、取土；
（三）擅自新建、改建、扩建建（构）筑物；
（四）毁林开荒、乱砍滥伐林木；
（五）非法采挖重点保护野生植物，非法狩猎；
（六）倾倒、堆放生活垃圾或者建筑垃圾和其他废弃物；
（七）其他破坏山体的行为。
禁止行为 · 「在一般保护区内，禁止实施下列行为：」
-/
def check_59c3e7be575d_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_59c3e7be575d_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_59c3e7be575d_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_59c3e7be575d_21, and_assoc]
example : (check_59c3e7be575d_21 false false false false false false false, check_59c3e7be575d_21 false false false false false false true, check_59c3e7be575d_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第三十条　违反本条例第十七条第二款规定，擅自设立、移动、涂改或者损毁山体保护界桩或者标志牌的，由自然资源行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_59c3e7be575d_30 := inBand 100000 500000
theorem rule_59c3e7be575d_30 (fen : Nat) :
    check_59c3e7be575d_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_59c3e7be575d_30 99999, check_59c3e7be575d_30 100000, check_59c3e7be575d_30 500000, check_59c3e7be575d_30 500001) =
    (false, true, true, false) := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第三十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_59c3e7be575d_33 := reached 20210101
theorem rule_59c3e7be575d_33 (d : Nat) (h : check_59c3e7be575d_33 d) (later : Nat) (le : d ≤ later) :
    check_59c3e7be575d_33 later := reached_later h le
example : ¬ check_59c3e7be575d_33 20201231 ∧ check_59c3e7be575d_33 20210101 := by
  unfold check_59c3e7be575d_33 reached
  decide

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文
第六十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_7605d4e0e6dc_60 := reached 20190101
theorem rule_7605d4e0e6dc_60 (d : Nat) (h : check_7605d4e0e6dc_60 d) (later : Nat) (le : d ≤ later) :
    check_7605d4e0e6dc_60 later := reached_later h le
example : ¬ check_7605d4e0e6dc_60 20181231 ∧ check_7605d4e0e6dc_60 20190101 := by
  unfold check_7605d4e0e6dc_60 reached
  decide

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文
第四十二条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_f1b72052fde5_42 := reached 20260301
theorem rule_f1b72052fde5_42 (d : Nat) (h : check_f1b72052fde5_42 d) (later : Nat) (le : d ≤ later) :
    check_f1b72052fde5_42 later := reached_later h le
example : ¬ check_f1b72052fde5_42 20260228 ∧ check_f1b72052fde5_42 20260301 := by
  unfold check_f1b72052fde5_42 reached
  decide

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文
第二十六条　违反本规定第十条、第十一条，有关单位或者个人接到森林火灾隐患整改通知书逾期不消除火灾隐患的或者拒绝接受森林防火检查的，由林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处五千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_58940e2b3e6b_26 := inBand 20000 200000
theorem rule_58940e2b3e6b_26 (fen : Nat) :
    check_58940e2b3e6b_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_58940e2b3e6b_26 19999, check_58940e2b3e6b_26 20000, check_58940e2b3e6b_26 200000, check_58940e2b3e6b_26 200001) =
    (false, true, true, false) := by decide

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文
第二十七条　违反本规定第十四条，在常年森林防火区或者森林防火期内的森林防火区，未经批准擅自实施有关行为的，由林业主管部门责令停止违法行为，给予警告。其中，有第一项至第三项行为的，对个人并处三百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款；有第四项行为的，并处五万元以上十万元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_58940e2b3e6b_27 := inBand 30000 300000
theorem rule_58940e2b3e6b_27 (fen : Nat) :
    check_58940e2b3e6b_27 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_58940e2b3e6b_27 29999, check_58940e2b3e6b_27 30000, check_58940e2b3e6b_27 300000, check_58940e2b3e6b_27 300001) =
    (false, true, true, false) := by decide

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文
第三十二条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_58940e2b3e6b_32 := reached 20250101
theorem rule_58940e2b3e6b_32 (d : Nat) (h : check_58940e2b3e6b_32 d) (later : Nat) (le : d ≤ later) :
    check_58940e2b3e6b_32 later := reached_later h le
example : ¬ check_58940e2b3e6b_32 20241231 ∧ check_58940e2b3e6b_32 20250101 := by
  unfold check_58940e2b3e6b_32 reached
  decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第十三条　气瓶充装单位不得充装有下列情形之一的气瓶：
（一）有严重腐蚀、损伤等影响充装和使用安全的；
（二）超期未检验的；
（三）检验不合格的；
（四）出厂标志、颜色标记不符合规定，瓶内介质未确认的；
（五）气瓶附件损坏、缺失或者不符合规定的；
（六）充装可燃气体的新气瓶首次充装或者定期检验后的首次充装，未经过置换或者抽真空处理的；
（七）疑似改装、改造、翻新或者非法制造的；
（八）已明令淘汰或者禁止制造的；
（九）应当报废而未报废的；
（十）其他不能保证充装和使用安全的。
任一情形 · 「气瓶充装单位不得充装有下列情形之一的气瓶：」
-/
def check_1dd54055c470_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1dd54055c470_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1dd54055c470_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1dd54055c470_13, and_assoc]
example : (check_1dd54055c470_13 false false false false false false false false false false, check_1dd54055c470_13 false false false false false false false false false true, check_1dd54055c470_13 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第二十七条　瓶装气体使用人应当正确使用气瓶，不得有下列行为：
（一）将盛装气体的气瓶置于靠近热源的场所，或者对气瓶进行加热；
（二）击打、碰撞气瓶；
（三）不按照使用规范规定的放置方式使用气瓶；
（四）倾倒燃气或者其他有毒有害气瓶残液；
（五）使用明火检查燃气气瓶是否存在泄露；
（六）法律、法规、规章和安全技术规范等禁止的其他行为。
禁止行为 · 「瓶装气体使用人应当正确使用气瓶，不得有下列行为：」
-/
def check_1dd54055c470_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1dd54055c470_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1dd54055c470_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1dd54055c470_27, and_assoc]
example : (check_1dd54055c470_27 false false false false false false, check_1dd54055c470_27 false false false false false true, check_1dd54055c470_27 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第四十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1dd54055c470_41 := reached 20230101
theorem rule_1dd54055c470_41 (d : Nat) (h : check_1dd54055c470_41 d) (later : Nat) (le : d ≤ later) :
    check_1dd54055c470_41 later := reached_later h le
example : ¬ check_1dd54055c470_41 20221231 ∧ check_1dd54055c470_41 20230101 := by
  unfold check_1dd54055c470_41 reached
  decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第十七条　有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限航限速、划定交通管制区、单向通航、责令离港等相应交通管制措施，并向社会公告：
（一）天气、海况恶劣；
（二）发生影响航行的海上险情或者海上交通事故；
（三）进行军事训练、演习或者其他相关活动；
（四）开展大型水上水下活动；
（五）特定海域通航密度接近饱和；
（六）其他对海上交通安全有较大影响的情形。
任一情形 · 「有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限航限速、划定交通管制区、单向通航、责令离港等相应交通管制措施，并向社会公告：」
-/
def check_8fc48d1f0467_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8fc48d1f0467_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fc48d1f0467_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8fc48d1f0467_17, and_assoc]
example : (check_8fc48d1f0467_17 false false false false false false, check_8fc48d1f0467_17 false false false false false true, check_8fc48d1f0467_17 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第十八条　海事管理机构应当按照国家规定发布海上航行警告和航行通告。
有下列情形之一的，相关单位或者人员应当向海事管理机构申请发布航行警告或者航行通告：
（一）航标或者导航设施的设置、撤除、改建、故障、修复；
（二）航道变迁、航道实际尺度不能达到维护尺度；
（三）船舶试航；
（四）设置海洋牧场平台、垂钓场等海上渔业休闲活动设施；
（五）开展水上大型群众性活动或者体育比赛；
（六）其他需要发布航行警告或者航行通告的情形。
任一情形 · 「有下列情形之一的，相关单位或者人员应当向海事管理机构申请发布航行警告或者航行通告：」
-/
def check_8fc48d1f0467_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8fc48d1f0467_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fc48d1f0467_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8fc48d1f0467_18, and_assoc]
example : (check_8fc48d1f0467_18 false false false false false false, check_8fc48d1f0467_18 false false false false false true, check_8fc48d1f0467_18 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第二十条　船舶试航应当同时满足下列条件：
（一）船舶取得相应船舶检验机构核发的试航证书；
（二）已经申请发布了船舶试航的航行警告或者航行通告；
（三）配备满足船舶最低安全配员要求的船员；
（四）试航船员熟悉船舶结构以及船上各种操纵、通讯、救生、消防等设备设施；
（五）参与试航的人员通过了试航作业安全培训和救生演练。
全部条件 · 「船舶试航应当同时满足下列条件：」
-/
def check_8fc48d1f0467_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8fc48d1f0467_20 (x1 x2 x3 x4 x5 : Bool) :
    check_8fc48d1f0467_20 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8fc48d1f0467_20, and_assoc]
example : (check_8fc48d1f0467_20 true true true true true, check_8fc48d1f0467_20 true true true true false, check_8fc48d1f0467_20 false true true true true) =
    (true, false, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第四十四条　有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动，必要时报请本级人民政府决定：
（一）海上搜寻救助行动获得成功；
（二）海上险情的危害彻底消除或者被控制，不再有复发或者扩展的可能；
（三）所有可能存在遇险人员的区域已经搜寻且没有生命迹象；
（四）险情发生在十一月至次年三月，海上搜寻时间超过七十二小时；险情发生在四月至十月，海上搜寻时间超过一百二十小时；
（五）经评估确认遇险人员在当时的气温、水温、风浪等自然条件下已无生还可能；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动，必要时报请本级人民政府决定：」
-/
def check_8fc48d1f0467_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8fc48d1f0467_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fc48d1f0467_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8fc48d1f0467_44, and_assoc]
example : (check_8fc48d1f0467_44 false false false false false false, check_8fc48d1f0467_44 false false false false false true, check_8fc48d1f0467_44 true false false false false false) =
    (false, true, true) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十条　违反本条例第十四条的规定，水路运输船舶未按照规定报告船位或者动态信息的，由海事管理机构对船舶所有人、经营人或者管理人处二万元以上二十万元以下的罚款，对船长、责任船员处二千元以上二万元以下的罚款，暂扣船员适任证书三个月至十二个月；情节严重的，吊销船长、责任船员的船员适任证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8fc48d1f0467_50 := inBand 2000000 20000000
theorem rule_8fc48d1f0467_50 (fen : Nat) :
    check_8fc48d1f0467_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8fc48d1f0467_50 1999999, check_8fc48d1f0467_50 2000000, check_8fc48d1f0467_50 20000000, check_8fc48d1f0467_50 20000001) =
    (false, true, true, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十一条　违反本条例第十五条第一款的规定，港口经营人、船舶修造企业未按照规定报告动态计划的，海事管理机构有权禁止该船舶进出港、靠离泊、锚泊、试航，对港口经营人、船舶修造企业处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_8fc48d1f0467_51 := inBand 500000 1000000
theorem rule_8fc48d1f0467_51 (fen : Nat) :
    check_8fc48d1f0467_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8fc48d1f0467_51 499999, check_8fc48d1f0467_51 500000, check_8fc48d1f0467_51 1000000, check_8fc48d1f0467_51 1000001) =
    (false, true, true, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十二条　船舶不遵守交通管制措施的，由海事管理机构责令改正，对船舶所有人、经营人或者管理人处二万元以上二十万元以下的罚款，对船长、责任船员处二千元以上二万元以下的罚款，暂扣船员适任证书三个月至十二个月；情节严重的，吊销船长、责任船员的船员适任证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8fc48d1f0467_52 := inBand 2000000 20000000
theorem rule_8fc48d1f0467_52 (fen : Nat) :
    check_8fc48d1f0467_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8fc48d1f0467_52 1999999, check_8fc48d1f0467_52 2000000, check_8fc48d1f0467_52 20000000, check_8fc48d1f0467_52 20000001) =
    (false, true, true, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十四条　试航船舶有下列情形之一的，由海事管理机构责令改正或者停止试航，对船舶修造企业或者船舶所有人、经营人、管理人处一万元以上三万元以下的罚款，对试航船长、责任船员处二千元以上二万元以下的罚款：
（一）试航总人数超过试航证书核准人数；
（二）试航船员不熟悉船舶结构以及船上各种操纵、通讯、救生、消防等设备设施。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_8fc48d1f0467_54 := inBand 1000000 3000000
theorem rule_8fc48d1f0467_54 (fen : Nat) :
    check_8fc48d1f0467_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8fc48d1f0467_54 999999, check_8fc48d1f0467_54 1000000, check_8fc48d1f0467_54 3000000, check_8fc48d1f0467_54 3000001) =
    (false, true, true, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十八条　休闲船舶违反本条例第三十五条、第三十六条第二款和第三十七条规定的，由海事管理机构、海洋发展行政管理部门依照各自职责责令改正，对船舶所有人、经营人或者管理人处二万元以上二十万元以下的罚款，对船长、责任船员处二千元以上二万元以下的罚款，暂扣船员适任证书三个月至十二个月；情节严重的，吊销船长、责任船员的船员适任证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8fc48d1f0467_58 := inBand 2000000 20000000
theorem rule_8fc48d1f0467_58 (fen : Nat) :
    check_8fc48d1f0467_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8fc48d1f0467_58 1999999, check_8fc48d1f0467_58 2000000, check_8fc48d1f0467_58 20000000, check_8fc48d1f0467_58 20000001) =
    (false, true, true, false) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第二十四条　区（县级市）人民政府应当严格保护沙滩资源，建立沙滩管护制度，保持沙滩清洁。
除遵守本条例第十九条禁止性行为规定之外，禁止在沙滩从事下列行为：
（一）非法采挖海砂；
（二）擅自堆放物料，弃置、堆放或者处理固体废物；
（三）擅自设置经营摊点；
（四）在城市规划区内沙滩从事露天烧烤等污染海岸带环境的行为；
（五）其他破坏沙滩资源的行为。
禁止行为 · 「除遵守本条例第十九条禁止性行为规定之外，禁止在沙滩从事下列行为：」
-/
def check_329ec2c4b1d8_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_329ec2c4b1d8_24 (x1 x2 x3 x4 x5 : Bool) :
    check_329ec2c4b1d8_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_329ec2c4b1d8_24, and_assoc]
example : (check_329ec2c4b1d8_24 false false false false false, check_329ec2c4b1d8_24 false false false false true, check_329ec2c4b1d8_24 true false false false false) =
    (false, true, true) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第四十条　违反本条例第三十条第一款规定，通过非法圈占沙滩、海域、礁石等方式限制他人通行或者亲近海洋活动的，由海洋主管部门责令改正；拒不改正的，对个人处二百元以上二千元以下罚款，对单位处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_329ec2c4b1d8_40 := inBand 20000 200000
theorem rule_329ec2c4b1d8_40 (fen : Nat) :
    check_329ec2c4b1d8_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_329ec2c4b1d8_40 19999, check_329ec2c4b1d8_40 20000, check_329ec2c4b1d8_40 200000, check_329ec2c4b1d8_40 200001) =
    (false, true, true, false) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第二十七条　违反本条例第二十条第一项规定，海洋牧场平台未配备并开启符合标准的船舶自动识别终端，或者未按照规定正确显示号灯、号型的，由渔业行政主管部门责令改正；拒不改正的，对其所有人或者经营人处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d5cae19aab85_27 := inBand 2000000 5000000
theorem rule_d5cae19aab85_27 (fen : Nat) :
    check_d5cae19aab85_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d5cae19aab85_27 1999999, check_d5cae19aab85_27 2000000, check_d5cae19aab85_27 5000000, check_d5cae19aab85_27 5000001) =
    (false, true, true, false) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第二十九条　违反本条例第二十二条规定的，由渔业行政主管部门责令改正，对其所有人或者经营人处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款，并责令停产停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d5cae19aab85_29 := inBand 2000000 5000000
theorem rule_d5cae19aab85_29 (fen : Nat) :
    check_d5cae19aab85_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d5cae19aab85_29 1999999, check_d5cae19aab85_29 2000000, check_d5cae19aab85_29 5000000, check_d5cae19aab85_29 5000001) =
    (false, true, true, false) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第三十条　海洋牧场平台临时登乘人员违反本条例第二十四条第一项、第二项规定的，海洋牧场平台所有人或者经营人应当进行劝阻；经劝阻后仍不改正的，应当告知渔业行政主管部门予以处理。渔业行政主管部门应当对违法的临时登乘人员进行批评教育，责令改正违法行为，予以警告，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d5cae19aab85_30 := inBand 20000 50000
theorem rule_d5cae19aab85_30 (fen : Nat) :
    check_d5cae19aab85_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d5cae19aab85_30 19999, check_d5cae19aab85_30 20000, check_d5cae19aab85_30 50000, check_d5cae19aab85_30 50001) =
    (false, true, true, false) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第三十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_d5cae19aab85_32 := reached 20220501
theorem rule_d5cae19aab85_32 (d : Nat) (h : check_d5cae19aab85_32 d) (later : Nat) (le : d ≤ later) :
    check_d5cae19aab85_32 later := reached_later h le
example : ¬ check_d5cae19aab85_32 20220430 ∧ check_d5cae19aab85_32 20220501 := by
  unfold check_d5cae19aab85_32 reached
  decide

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文
第三十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_5aebaae81f5b_31 := reached 20260101
theorem rule_5aebaae81f5b_31 (d : Nat) (h : check_5aebaae81f5b_31 d) (later : Nat) (le : d ≤ later) :
    check_5aebaae81f5b_31 later := reached_later h le
example : ¬ check_5aebaae81f5b_31 20251231 ∧ check_5aebaae81f5b_31 20260101 := by
  unfold check_5aebaae81f5b_31 reached
  decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十三条　违反本条例第四十三条第二款规定，在公园、广场从事危害他人人身安全或者妨碍社会秩序管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
违反本条例第四十三条第三款规定，驾驶汽车、摩托车等机动车进入公园、广场的休闲、健身区域的，由城市建设管理主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_a351da003a05_83 := inBand 50000 500000
theorem rule_a351da003a05_83 (fen : Nat) :
    check_a351da003a05_83 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a351da003a05_83 49999, check_a351da003a05_83 50000, check_a351da003a05_83 500000, check_a351da003a05_83 500001) =
    (false, true, true, false) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十四条　违反本条例第五十条第一款、第二款规定，电力、通信、广播电视等单位未按照要求敷设管线的，由城市建设管理主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
违反本条例第五十条第三款规定，在建筑物外私自架线拉线的，由城市建设管理主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a351da003a05_84 := inBand 100000 1000000
theorem rule_a351da003a05_84 (fen : Nat) :
    check_a351da003a05_84 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a351da003a05_84 99999, check_a351da003a05_84 100000, check_a351da003a05_84 1000000, check_a351da003a05_84 1000001) =
    (false, true, true, false) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十五条　违反本条例第五十六条规定，有下列情形之一的，由城市建设管理主管部门责令限期改正；逾期未改正的，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款：
（一）未保持垃圾容器摆放整齐、外观清洁、密闭完好或者实施定期清洗、消毒的；
（二）将自用垃圾容器沿街摆放的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a351da003a05_85 := inBand 200000 2000000
theorem rule_a351da003a05_85 (fen : Nat) :
    check_a351da003a05_85 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a351da003a05_85 199999, check_a351da003a05_85 200000, check_a351da003a05_85 2000000, check_a351da003a05_85 2000001) =
    (false, true, true, false) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十七条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_a351da003a05_87 := reached 20201101
theorem rule_a351da003a05_87 (d : Nat) (h : check_a351da003a05_87 d) (later : Nat) (le : d ≤ later) :
    check_a351da003a05_87 later := reached_later h le
example : ¬ check_a351da003a05_87 20201031 ∧ check_a351da003a05_87 20201101 := by
  unfold check_a351da003a05_87 reached
  decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文
第十三条　有下列情形之一的，用水计划主管部门应当核减用水户的用水计划指标：
（一）单位用水量高于用水定额标准的；
（二）使用国家和省明令淘汰的用水技术、工艺、产品或者设备的；
（三）具备使用非常规水条件而不使用的。
任一情形 · 「有下列情形之一的，用水计划主管部门应当核减用水户的用水计划指标：」
-/
def check_96c2df1d4fe3_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_96c2df1d4fe3_13 (x1 x2 x3 : Bool) :
    check_96c2df1d4fe3_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_96c2df1d4fe3_13, and_assoc]
example : (check_96c2df1d4fe3_13 false false false, check_96c2df1d4fe3_13 false false true, check_96c2df1d4fe3_13 true false false) =
    (false, true, true) := by decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文
第四十九条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_96c2df1d4fe3_49 := reached 20251101
theorem rule_96c2df1d4fe3_49 (d : Nat) (h : check_96c2df1d4fe3_49 d) (later : Nat) (le : d ≤ later) :
    check_96c2df1d4fe3_49 later := reached_later h le
example : ¬ check_96c2df1d4fe3_49 20251031 ∧ check_96c2df1d4fe3_49 20251101 := by
  unfold check_96c2df1d4fe3_49 reached
  decide

end LocalLaw.Supplement
