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

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文
第三十五条　违反本条例第十七条规定，在游览区域内的人文景物或者设施上刻划、涂污或者乱扔废弃物的，由乐山大佛保护管理机构责令恢复原状或者采取其他补救措施，处二百元罚款。
在禁止水域和禁止时段游泳、垂钓、捕鱼的，由乐山大佛保护管理机构给予批评教育，可以处一百元以上三百元以下罚款。
在游览区域的禁火区内吸烟、生火的，由乐山大佛保护管理机构给予批评教育，可以处一百元以上一千元以下罚款。
擅自移动或者破坏界碑标识的，由乐山大佛保护管理机构责令改正、赔偿损失，可以处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_97f6520b1cbd_35 := inBand 10000 30000
theorem rule_97f6520b1cbd_35 (fen : Nat) :
    check_97f6520b1cbd_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_97f6520b1cbd_35 9999, check_97f6520b1cbd_35 10000, check_97f6520b1cbd_35 30000, check_97f6520b1cbd_35 30001) =
    (false, true, true, false) := by decide

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文
第三十六条　违反本条例第十八条规定，未经审核同意举办体育赛事、大型游乐、演艺娱乐等活动或者从事影视拍摄等活动的，由乐山大佛保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
未经审核同意从事实地教学、科考等活动，或者使用无人机的，由乐山大佛保护管理机构责令改正，可以处一百元以上二千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_97f6520b1cbd_36 := inBand 5000000 10000000
theorem rule_97f6520b1cbd_36 (fen : Nat) :
    check_97f6520b1cbd_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_97f6520b1cbd_36 4999999, check_97f6520b1cbd_36 5000000, check_97f6520b1cbd_36 10000000, check_97f6520b1cbd_36 10000001) =
    (false, true, true, false) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第十九条　禁止下列破坏生态环境和自然资源的行为：
（一）擅自设置排污口，非法排放污水，倾倒建筑垃圾、生活垃圾等固体废物；
（二）非法砍伐、毁坏林木，破坏园林绿化等岸线景观；
（三）擅自从事开山、采石、开矿、采砂等破坏地质环境的活动；
（四）毁损步行道、骑行道，毁损或者擅自移动、拆除市政设施；
（五）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，违规露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）法律法规规定的其他禁止行为。
禁止行为 · 「禁止下列破坏生态环境和自然资源的行为：」
-/
def check_c5a493458b75_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c5a493458b75_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c5a493458b75_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c5a493458b75_19, and_assoc]
example : (check_c5a493458b75_19 false false false false false false, check_c5a493458b75_19 false false false false false true, check_c5a493458b75_19 true false false false false false) =
    (false, true, true) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第二十三条　违反本条例规定，在三江岸线一公里范围内新建、扩建化工园区和化工项目，新建、改建、扩建尾矿库，或者违反生态环境准入清单规定从事生产建设活动的，由生态环境、自然资源和规划等部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处五十万元以上五百万元以下罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「五十万元以上五百万元以下罚款」
-/
def check_c5a493458b75_23 := inBand 50000000 500000000
theorem rule_c5a493458b75_23 (fen : Nat) :
    check_c5a493458b75_23 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_c5a493458b75_23 49999999, check_c5a493458b75_23 50000000, check_c5a493458b75_23 500000000, check_c5a493458b75_23 500000001) =
    (false, true, true, false) := by decide

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文
第十三条　禁止下列破坏或者妨害东风堰遗产保护的行为：
（一）破坏、侵占、损毁灌溉工程和相关遗产；
（二）在灌溉工程和相关历史文化遗存上刻划、涂污；
（三）擅自移动、损坏遗产保护标识标牌；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列破坏或者妨害东风堰遗产保护的行为：」
-/
def check_62cc8d957b21_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_62cc8d957b21_13 (x1 x2 x3 x4 : Bool) :
    check_62cc8d957b21_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_62cc8d957b21_13, and_assoc]
example : (check_62cc8d957b21_13 false false false false, check_62cc8d957b21_13 false false false true, check_62cc8d957b21_13 true false false false) =
    (false, true, true) := by decide

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文
第十八条　违反本条例第十三条规定，在灌溉工程和相关历史文化遗存上刻划、涂污，或者擅自移动、损坏遗产保护标识标牌的，由夹江县人民政府水行政主管部门责令改正，可以处五百元以上二千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_62cc8d957b21_18 := inBand 50000 200000
theorem rule_62cc8d957b21_18 (fen : Nat) :
    check_62cc8d957b21_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_62cc8d957b21_18 49999, check_62cc8d957b21_18 50000, check_62cc8d957b21_18 200000, check_62cc8d957b21_18 200001) =
    (false, true, true, false) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十条　绿心范围内禁止下列损害生态环境卫生、损坏景观景物的行为：
（一）从事开山、采石、爆破，修坟立碑，非法弃土，擅自挖砂取土，开垦种植等破坏地形地貌的活动；
（二）破坏植物、植被或者水域、湿地；
（三）攀折树、竹、花、草；
（四）在景观景物或者公共设施上刻画、涂污，破坏文物古迹、公共设施；
（五）燃放烟花爆竹、孔明灯等野外用火；
（六）露天焚烧秸秆、落叶，露天烧烤或者为露天烧烤提供场地；
（七）倾倒、焚烧垃圾或者其他废弃物；
（八）损坏、擅自移动边界标志；
（九）其他损害生态环境卫生、损坏景观景物的行为。
禁止行为 · 「绿心范围内禁止下列损害生态环境卫生、损坏景观景物的行为：」
-/
def check_d878293bde03_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d878293bde03_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d878293bde03_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d878293bde03_20, and_assoc]
example : (check_d878293bde03_20 false false false false false false false false false, check_d878293bde03_20 false false false false false false false false true, check_d878293bde03_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十三条　违反本条例第十九条第二款规定，从事摆摊设点经营活动的，由城市管理行政执法部门责令改正或者清除；情节严重或者造成严重后果的，并处单位五百元以上二千元以下罚款，个人五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d878293bde03_23 := inBand 50000 200000
theorem rule_d878293bde03_23 (fen : Nat) :
    check_d878293bde03_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d878293bde03_23 49999, check_d878293bde03_23 50000, check_d878293bde03_23 200000, check_d878293bde03_23 200001) =
    (false, true, true, false) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十四条　违反本条例第二十条第六项规定，露天焚烧秸秆、落叶的，由城市管理行政执法部门责令改正，并处五百元以上二千元以下罚款；露天烧烤或者为露天烧烤提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
违反本条例第二十条第七项规定，焚烧沥青、塑料、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_d878293bde03_24 := inBand 50000 2000000
theorem rule_d878293bde03_24 (fen : Nat) :
    check_d878293bde03_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_d878293bde03_24 49999, check_d878293bde03_24 50000, check_d878293bde03_24 2000000, check_d878293bde03_24 2000001) =
    (false, true, true, false) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十六条　违反本条例第二十条第五项规定，在森林防火期内燃放烟花爆竹、孔明灯等野外用火，未引起森林火灾的，由林业行政主管部门责令停止违法行为，给予警告，对单位处二千元以上一万元以下罚款，对个人处二百元以上二千元以下罚款；引起森林火灾的，对单位处一万元以上五万元以下罚款，对个人处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d878293bde03_26 := inBand 200000 1000000
theorem rule_d878293bde03_26 (fen : Nat) :
    check_d878293bde03_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d878293bde03_26 199999, check_d878293bde03_26 200000, check_d878293bde03_26 1000000, check_d878293bde03_26 1000001) =
    (false, true, true, false) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十七条　违反本条例第二十条第三项规定，攀折树、竹、花、草的，由绿心管理机构责令停止违法行为，情节严重的，处一百元以上一千元以下罚款。
违反本条例第二十条第四项规定，在景观景物或者公共设施上刻画、涂污的，由绿心管理机构责令改正或者限期清除，并处五十元以上二百元以下罚款；破坏环境卫生设施的，责令限期改正、赔偿损失，并处二千元以上一万元以下罚款。
违反本条例第二十条第八项规定，损坏、擅自移动边界标志的，由绿心管理机构责令改正、赔偿损失，可以处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_d878293bde03_27 := inBand 10000 100000
theorem rule_d878293bde03_27 (fen : Nat) :
    check_d878293bde03_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_d878293bde03_27 9999, check_d878293bde03_27 10000, check_d878293bde03_27 100000, check_d878293bde03_27 100001) =
    (false, true, true, false) := by decide

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文
第十五条　建设单位或者个人应当按照规划条件进行建设。因公共利益确需变更规划条件的，建设单位或者个人可以向自然资源和规划主管部门申请变更规划条件。
有下列情形之一的，不得变更规划条件：
（一）不符合国土空间总体规划、详细规划的强制性内容；
（二）不符合规划条件确定的城市设计要求；
（三）以出让方式提供国有土地使用权的商业服务业、居住类建设项目，提高规划条件确定的容积率、建筑高度或者建筑密度，降低规划条件确定的绿地率，或者减少规划条件确定的基础设施、公共服务配套；
（四）法律、法规和国家规定的其他情形。
任一情形 · 「有下列情形之一的，不得变更规划条件：」
-/
def check_df4e2491fc71_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_df4e2491fc71_15 (x1 x2 x3 x4 : Bool) :
    check_df4e2491fc71_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_df4e2491fc71_15, and_assoc]
example : (check_df4e2491fc71_15 false false false false, check_df4e2491fc71_15 false false false true, check_df4e2491fc71_15 true false false false) =
    (false, true, true) := by decide

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文
第二十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_df4e2491fc71_28 := reached 20260101
theorem rule_df4e2491fc71_28 (d : Nat) (h : check_df4e2491fc71_28 d) (later : Nat) (le : d ≤ later) :
    check_df4e2491fc71_28 later := reached_later h le
example : ¬ check_df4e2491fc71_28 20251231 ∧ check_df4e2491fc71_28 20260101 := by
  unfold check_df4e2491fc71_28 reached
  decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第五十二条　市人民代表大会及其常务委员会通过的地方性法规应当在通过后十五日内报请省人民代表大会常务委员会批准。报请批准地方性法规的文件包括书面报告、地方性法规的文本、说明以及论证、听证情况等相关资料。
日数余量 · 「十五日内」
-/
def check_30daabc5cd8f_52 := remaining .day 15
theorem rule_30daabc5cd8f_52 (used : Nat) :
    (∃ r : Int, check_30daabc5cd8f_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30daabc5cd8f_52 .day 14, check_30daabc5cd8f_52 .day 15, check_30daabc5cd8f_52 .day 16, check_30daabc5cd8f_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第十二条　市、县（市、区）人民政府应当组织自然资源、住房城乡建设等有关部门制定户外广告设置规划、技术规范并向社会公布，对户外广告的数量和布局进行控制，确定允许和禁止设置户外广告的路段、区域，并规划适量的公益广告点位。
设置户外广告设施应当符合有关法律法规和户外广告设置规划、技术规范的规定。大型户外广告设施的设置应当经市容环境卫生主管部门同意，并按照有关规定办理审批手续。
户外广告由设置人负责维护、管理，存在安全隐患的，应当立即消除隐患；出现画面污损、褪色、字体残缺或者设施破损等影响市容市貌情形的，应当及时维修、更新；配置夜间照明设施或者设置霓虹灯、电子显示屏的，应当保持设施功能完好，出现断亮、残损的，设置者应当在两日内维修、更新。
日数余量 · 「两日内」
-/
def check_2aaf9b5d74ea_12 := remaining .day 2
theorem rule_2aaf9b5d74ea_12 (used : Nat) :
    (∃ r : Int, check_2aaf9b5d74ea_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_2aaf9b5d74ea_12 .day 1, check_2aaf9b5d74ea_12 .day 2, check_2aaf9b5d74ea_12 .day 3, check_2aaf9b5d74ea_12 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第十六条　城市功能照明和景观照明应当按照有关规划和技术规范设置，做到统一协调、节能环保。
公共设施和公共场所的景观照明设施由管理者或者运营者负责维护，非政府投资建设的景观照明设施由建设单位负责维护。重要节假日和重大活动期间，景观照明设施应当按照规定开启和关闭。
禁止下列破坏城市照明设施的行为：
（一）擅自在城市照明设施上架设线缆、安置其他设施或者接用电源；
（二）擅自迁移、拆除、利用城市照明设施；
（三）其他影响城市照明设施正常运行的行为。
禁止行为 · 「禁止下列破坏城市照明设施的行为：」
-/
def check_2aaf9b5d74ea_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2aaf9b5d74ea_16 (x1 x2 x3 : Bool) :
    check_2aaf9b5d74ea_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2aaf9b5d74ea_16, and_assoc]
example : (check_2aaf9b5d74ea_16 false false false, check_2aaf9b5d74ea_16 false false true, check_2aaf9b5d74ea_16 true false false) =
    (false, true, true) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第二十条　禁止下列影响市容环境卫生秩序的行为：
（一）在城镇道路、建（构）筑物、树木以及其他设施上擅自涂写、刻画和张贴墙报、海报等宣传品；
（二）通过拦车拦人等方式招揽顾客；
（三）占用城市道路和其他公共场所从事车辆修理、清洗、装饰和再生资源回收；
（四）违反规定占用城市道路、桥梁、人行天桥、地下通道、广场等公共场地摆摊设点、堆放物料以及从事经营性活动；
（五）随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮、食品包装等废弃物，随地便溺；
（六）从车辆内向外抛掷杂物、废弃物；
（七）其他影响市容环境卫生秩序的行为。
禁止行为 · 「禁止下列影响市容环境卫生秩序的行为：」
-/
def check_2aaf9b5d74ea_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2aaf9b5d74ea_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2aaf9b5d74ea_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2aaf9b5d74ea_20, and_assoc]
example : (check_2aaf9b5d74ea_20 false false false false false false false, check_2aaf9b5d74ea_20 false false false false false false true, check_2aaf9b5d74ea_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第二十七条　禁止下列影响城市大气环境的行为：
（一）在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地，露天熏制腊肉、香肠等腌腊制品；
（二）违规露天焚烧秸秆、落叶、杂草等产生烟尘污染的物质；
（三）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（四）在非指定区域、指定时段燃放烟花爆竹；
（五）其他影响城市大气环境的行为。
禁止行为 · 「禁止下列影响城市大气环境的行为：」
-/
def check_2aaf9b5d74ea_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2aaf9b5d74ea_27 (x1 x2 x3 x4 x5 : Bool) :
    check_2aaf9b5d74ea_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2aaf9b5d74ea_27, and_assoc]
example : (check_2aaf9b5d74ea_27 false false false false false, check_2aaf9b5d74ea_27 false false false false true, check_2aaf9b5d74ea_27 true false false false false) =
    (false, true, true) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第三十一条　市、县（市、区）人民政府应当加强公园、绿地建设，发挥公园、绿地的景观、生态、游憩、文化、防灾等功能。鼓励和推广庭院小区绿化、立体绿化、屋顶绿化以及园林绿化认领种养。
禁止下列破坏城市绿化的行为：
（一）擅自改变城市绿化规划用地性质；
（二）损坏绿化用地的地形、地貌、水体和林木（竹）等植被；
（三）在绿地内晾晒物品，种植粮食、蔬菜，倾倒废弃物，停放车辆，或者擅自摆摊设点、堆放物料；
（四）未经批准砍伐或者迁移古树名木；
（五）攀折花木，采摘花草；
（六）其他破坏城市绿化的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_2aaf9b5d74ea_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2aaf9b5d74ea_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2aaf9b5d74ea_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2aaf9b5d74ea_31, and_assoc]
example : (check_2aaf9b5d74ea_31 false false false false false false, check_2aaf9b5d74ea_31 false false false false false true, check_2aaf9b5d74ea_31 true false false false false false) =
    (false, true, true) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十二条　违反本条例第九条第二款规定的，由城市管理行政执法部门责令改正，拒不改正的，处三千元以上一万元以下罚款。
违反本条例第九条第三款规定的，由城市管理行政执法部门或者其他有权查处的行政机关责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_2aaf9b5d74ea_42 := inBand 300000 1000000
theorem rule_2aaf9b5d74ea_42 (fen : Nat) :
    check_2aaf9b5d74ea_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_2aaf9b5d74ea_42 299999, check_2aaf9b5d74ea_42 300000, check_2aaf9b5d74ea_42 1000000, check_2aaf9b5d74ea_42 1000001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十三条　违反本条例第十二条第二款规定，未经审批设置大型户外广告设施的，由城市管理行政执法部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处二千元以上一万元以下罚款。
违反本条例第十二条第三款规定的，由城市管理行政执法部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2aaf9b5d74ea_43 := inBand 200000 1000000
theorem rule_2aaf9b5d74ea_43 (fen : Nat) :
    check_2aaf9b5d74ea_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2aaf9b5d74ea_43 199999, check_2aaf9b5d74ea_43 200000, check_2aaf9b5d74ea_43 1000000, check_2aaf9b5d74ea_43 1000001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十四条　违反本条例第十九条规定，市容环境卫生责任单位、责任人不履行义务，责任区的容貌秩序、环境卫生未达到有关标准的，由城市管理行政执法部门对相应的违法责任人予以警告，责令改正；拒不改正的，可以对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款，或者建议其上级主管部门对直接责任人及其主管人员予以处分。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_2aaf9b5d74ea_44 := inBand 10000 20000
theorem rule_2aaf9b5d74ea_44 (fen : Nat) :
    check_2aaf9b5d74ea_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_2aaf9b5d74ea_44 9999, check_2aaf9b5d74ea_44 10000, check_2aaf9b5d74ea_44 20000, check_2aaf9b5d74ea_44 20001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十五条　违反本条例第二十条第一项规定的，由城市管理行政执法部门责令改正或者限期清除；拒不改正或者清除的，处二百元罚款。
违反本条例第二十条第三项规定的，由城市管理行政执法部门责令改正，恢复原状，处五百元以上二千元以下罚款。
违反本条例第二十条第四项至第六项规定的，由城市管理行政执法部门责令改正或者清除；拒不改正或者清除的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2aaf9b5d74ea_45 := inBand 5000 20000
theorem rule_2aaf9b5d74ea_45 (fen : Nat) :
    check_2aaf9b5d74ea_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2aaf9b5d74ea_45 4999, check_2aaf9b5d74ea_45 5000, check_2aaf9b5d74ea_45 20000, check_2aaf9b5d74ea_45 20001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十七条　违反本条例第二十三条第一款第一项规定，饲养烈性犬、大型犬的，由公安机关依法给予处罚。
违反本条例第二十三条第一款第二项规定的，由公安机关依法给予治安处罚；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第一款第四项规定的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上三千元以下罚款，由农业农村部门委托动物诊疗机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2aaf9b5d74ea_47 := inBand 100000 300000
theorem rule_2aaf9b5d74ea_47 (fen : Nat) :
    check_2aaf9b5d74ea_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2aaf9b5d74ea_47 99999, check_2aaf9b5d74ea_47 100000, check_2aaf9b5d74ea_47 300000, check_2aaf9b5d74ea_47 300001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十八条　违反本条例第三十条第二款第三项规定的，由城市管理行政执法部门予以警告，责令改正；拒不改正的，对组织者处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2aaf9b5d74ea_48 := inBand 20000 50000
theorem rule_2aaf9b5d74ea_48 (fen : Nat) :
    check_2aaf9b5d74ea_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2aaf9b5d74ea_48 19999, check_2aaf9b5d74ea_48 20000, check_2aaf9b5d74ea_48 50000, check_2aaf9b5d74ea_48 50001) =
    (false, true, true, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第四十九条　违反本条例第三十六条第一款规定，在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电的，由消防救援机构责令改正，对个人处警告或者五百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2aaf9b5d74ea_49 := inBand 500000 5000000
theorem rule_2aaf9b5d74ea_49 (fen : Nat) :
    check_2aaf9b5d74ea_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2aaf9b5d74ea_49 499999, check_2aaf9b5d74ea_49 500000, check_2aaf9b5d74ea_49 5000000, check_2aaf9b5d74ea_49 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第十一条　城镇道路、管线铺设等市政基础设施施工除执行本条例第十条规定外，还应当采取下列措施防治扬尘污染：
（一）采取分段开挖、分段回填的方式，已回填的沟槽采取覆盖、洒水等防尘措施；
（二）实施路面破碎、挖掘等作业以及清扫施工现场时，采取洒水、喷淋等防尘措施；
（三）道路或者绿地内各类管线铺设完毕后，应当在七日内恢复道路、绿地原貌；暂不能恢复的，应当采取覆盖措施。
日数余量 · 「七日内」
-/
def check_cedce146adaa_11 := remaining .day 7
theorem rule_cedce146adaa_11 (used : Nat) :
    (∃ r : Int, check_cedce146adaa_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cedce146adaa_11 .day 6, check_cedce146adaa_11 .day 7, check_cedce146adaa_11 .day 8, check_cedce146adaa_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第二十六条　违反本条例第九条第三款规定，建设工程监理单位有下列行为之一的，由城市管理行政执法部门或者交通运输、水行政等部门按照职责分工，责令限期改正；情节严重的，可以处一万元以上五万元以下罚款：
（一）未将扬尘污染防治纳入工程监理细则；
（二）对发现的扬尘污染行为，未及时要求施工单位立即整改；
（三）对施工单位拒不整改或者扬尘污染行为情节严重的，未及时报告扬尘污染防治监督管理部门。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cedce146adaa_26 := inBand 1000000 5000000
theorem rule_cedce146adaa_26 (fen : Nat) :
    check_cedce146adaa_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cedce146adaa_26 999999, check_cedce146adaa_26 1000000, check_cedce146adaa_26 5000000, check_cedce146adaa_26 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第二十七条　违反本条例第十条第一款第二项至第九项、第十一条至第十三条规定，施工单位扬尘污染防治不符合要求的，由城市管理行政执法部门或者交通运输、水行政、生态环境等部门按照职责分工，责令改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_cedce146adaa_27 := inBand 2000000 5000000
theorem rule_cedce146adaa_27 (fen : Nat) :
    check_cedce146adaa_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_cedce146adaa_27 1999999, check_cedce146adaa_27 2000000, check_cedce146adaa_27 5000000, check_cedce146adaa_27 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第二十八条　违反本条例第十四条、第十五条规定，城镇道路和其他露天公共场所保洁、城镇园林绿化施工和养护不符合扬尘污染防治要求的，由城市管理行政执法部门予以警告，责令改正；拒不改正的，可以对单位处五百元以上二千元以下罚款，对个人处一百元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cedce146adaa_28 := inBand 50000 200000
theorem rule_cedce146adaa_28 (fen : Nat) :
    check_cedce146adaa_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cedce146adaa_28 49999, check_cedce146adaa_28 50000, check_cedce146adaa_28 200000, check_cedce146adaa_28 200001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第二十九条　违反本条例第十六条、第十七条第一款规定，矿山开采或者砂石、陶瓷、水泥生产和混凝土、砂浆搅拌等易产生扬尘的工业企业生产加工不符合扬尘污染防治要求的，由生态环境主管部门责令改正，处二万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例第十七条第二款规定，石材销售、加工企业和其他生产经营者在城镇建成区内露天切割、打磨石材的，由城市管理行政执法部门责令限期改正；逾期不改正的，对单位处一万元以上三万元以下罚款，对个人处五千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_cedce146adaa_29 := inBand 2000000 10000000
theorem rule_cedce146adaa_29 (fen : Nat) :
    check_cedce146adaa_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cedce146adaa_29 1999999, check_cedce146adaa_29 2000000, check_cedce146adaa_29 10000000, check_cedce146adaa_29 10000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第三十条　违反本条例第十八条规定，企业事业单位和其他生产经营者堆放物料不符合扬尘污染防治要求的，由生态环境主管部门或者城市管理行政执法部门按照职责分工，责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cedce146adaa_30 := inBand 1000000 5000000
theorem rule_cedce146adaa_30 (fen : Nat) :
    check_cedce146adaa_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cedce146adaa_30 999999, check_cedce146adaa_30 1000000, check_cedce146adaa_30 5000000, check_cedce146adaa_30 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第三十一条　违反本条例第十九条第一款规定，上路行驶的物料运输车辆不符合扬尘污染防治要求的，由城市管理行政执法部门或者交通运输主管部门按照职责分工，责令改正，对单位处二千元以上二万元以下罚款，对个人处一百元以上五百元以下罚款；拒不改正的，车辆不得上路行驶。
上路行驶的物料运输车辆泄漏遗撒或者违规倾倒的，除依据前款规定给予行政处罚外，由实施行政处罚的行政机关责令限期清除改正；不按期清除改正的，代为清除，其费用由违法行为人承担。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cedce146adaa_31 := inBand 200000 2000000
theorem rule_cedce146adaa_31 (fen : Nat) :
    check_cedce146adaa_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cedce146adaa_31 199999, check_cedce146adaa_31 200000, check_cedce146adaa_31 2000000, check_cedce146adaa_31 2000001) =
    (false, true, true, false) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第三十二条　违反本条例第二十条第一款规定，建设单位未对城镇建成区内暂时不能开工的建设用地的裸露地面进行覆盖的，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由城市管理行政执法部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cedce146adaa_32 := inBand 1000000 5000000
theorem rule_cedce146adaa_32 (fen : Nat) :
    check_cedce146adaa_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cedce146adaa_32 999999, check_cedce146adaa_32 1000000, check_cedce146adaa_32 5000000, check_cedce146adaa_32 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文
第二十二条　违反本条例第十八条第二款规定，海绵城市设施运行维护责任人未建立维护管理制度、操作规程或者未按要求检修、维护和保养，造成海绵城市设施不能正常安全运行的，由住房城乡建设主管部门责令改正并给予警告，逾期未改正的，处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0388459e1c40_22 := inBand 500000 5000000
theorem rule_0388459e1c40_22 (fen : Nat) :
    check_0388459e1c40_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0388459e1c40_22 499999, check_0388459e1c40_22 500000, check_0388459e1c40_22 5000000, check_0388459e1c40_22 5000001) =
    (false, true, true, false) := by decide

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文
第二十六条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_0388459e1c40_26 := reached 20250801
theorem rule_0388459e1c40_26 (d : Nat) (h : check_0388459e1c40_26 d) (later : Nat) (le : d ≤ later) :
    check_0388459e1c40_26 later := reached_later h le
example : ¬ check_0388459e1c40_26 20250731 ∧ check_0388459e1c40_26 20250801 := by
  unfold check_0388459e1c40_26 reached
  decide

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文
第二十条　违反本条例第九条规定，在禁养区内建设或者在限养区内违反规划新建、扩建养殖场所开展畜禽、水产养殖活动的，分别由生态环境、农业农村主管部门按照职责责令停止违法行为；拒不停止违法行为的，处三千元以上一万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_5e7772b01814_20 := inBand 300000 1000000
theorem rule_5e7772b01814_20 (fen : Nat) :
    check_5e7772b01814_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_5e7772b01814_20 299999, check_5e7772b01814_20 300000, check_5e7772b01814_20 1000000, check_5e7772b01814_20 1000001) =
    (false, true, true, false) := by decide

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文
第二十一条　违反本条例第十条第一款规定，畜禽养殖者未建设符合污染防治要求、与养殖规模相适应的污染防治配套设施并确保正常运行，也未委托专业从事废弃物综合利用和无害化处理服务的单位代为处置的，由生态环境主管部门责令停止生产或者使用，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_5e7772b01814_21 := inBand 100000 500000
theorem rule_5e7772b01814_21 (fen : Nat) :
    check_5e7772b01814_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5e7772b01814_21 99999, check_5e7772b01814_21 100000, check_5e7772b01814_21 500000, check_5e7772b01814_21 500001) =
    (false, true, true, false) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第十八条　集中式饮用水水源一级保护区内，除遵守本条例第十六条、第十七条规定外，禁止下列行为：
（一）新建、改建、扩建与取供水设施和保护水源无关的建设项目、建（构）筑物；
（二）与保护水源无关的船舶停靠、装卸；
（三）在水体清洗机动车辆；
（四）使用化肥；
（五）从事旅游、游泳、垂钓或者其他污染饮用水水体的活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「集中式饮用水水源一级保护区内，除遵守本条例第十六条、第十七条规定外，禁止下列行为：」
-/
def check_ee8a81935659_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee8a81935659_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee8a81935659_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee8a81935659_18, and_assoc]
example : (check_ee8a81935659_18 false false false false false false, check_ee8a81935659_18 false false false false false true, check_ee8a81935659_18 true false false false false false) =
    (false, true, true) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第三十一条　违反本条例第十六条第一款第一项规定，设置排污口的，由市、县（市、区）人民政府环境保护主管部门责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，责令停产整治，处五十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ee8a81935659_31 := inBand 10000000 50000000
theorem rule_ee8a81935659_31 (fen : Nat) :
    check_ee8a81935659_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ee8a81935659_31 9999999, check_ee8a81935659_31 10000000, check_ee8a81935659_31 50000000, check_ee8a81935659_31 50000001) =
    (false, true, true, false) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第三十二条　违反本条例第十六条第一款第三项、第四项规定，使用剧毒、高毒、高残留农药，或者丢弃农药、农药包装物以及清洗施药器械的，由市、县（市、区）人民政府农业主管部门责令改正，对单位处五万元以上十万元以下的罚款，对个人处一万元以下的罚款。
违反本条例第十六条第一款第三项规定，滥用化肥的，由市、县（市、区）人民政府农业主管部门责令改正；情节严重的，处五千元以上二万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ee8a81935659_32 := inBand 5000000 10000000
theorem rule_ee8a81935659_32 (fen : Nat) :
    check_ee8a81935659_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ee8a81935659_32 4999999, check_ee8a81935659_32 5000000, check_ee8a81935659_32 10000000, check_ee8a81935659_32 10000001) =
    (false, true, true, false) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第三十五条　违反本条例第二十条第四款规定，擅自改变、破坏集中式饮用水水源保护区内的标志、隔离设施、视频监控的，由市、县（市、区）人民政府环境保护主管部门责令停止违法行为，恢复原状；情节严重的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_ee8a81935659_35 := inBand 200000 2000000
theorem rule_ee8a81935659_35 (fen : Nat) :
    check_ee8a81935659_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ee8a81935659_35 199999, check_ee8a81935659_35 200000, check_ee8a81935659_35 2000000, check_ee8a81935659_35 2000001) =
    (false, true, true, false) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第四十一条　违反本条例第二十条规定，在人文景物或者设施上刻划、涂污或者乱扔废弃物的，由峨眉山保护管理机构责令恢复原状或者采取其他补救措施，处二百元罚款。
在禁火区域内吸烟、生火的，由峨眉山保护管理机构给予批评教育，可以处一百元以上一千元以下罚款。
擅自移动或者破坏界碑标识的，由峨眉山保护管理机构责令改正、赔偿损失，可以处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_6ddf28d3f5e0_41 := inBand 10000 100000
theorem rule_6ddf28d3f5e0_41 (fen : Nat) :
    check_6ddf28d3f5e0_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6ddf28d3f5e0_41 9999, check_6ddf28d3f5e0_41 10000, check_6ddf28d3f5e0_41 100000, check_6ddf28d3f5e0_41 100001) =
    (false, true, true, false) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第四十二条　违反本条例第二十一条规定，未经审核同意举办体育赛事、大型游乐、演艺娱乐等活动，从事影视拍摄等活动，或者从事商用、私用直升机起降等活动的，由峨眉山保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
未经审核同意从事野外教学、科考等活动的，由峨眉山保护管理机构责令改正，可以处一百元以上二千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ddf28d3f5e0_42 := inBand 5000000 10000000
theorem rule_6ddf28d3f5e0_42 (fen : Nat) :
    check_6ddf28d3f5e0_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ddf28d3f5e0_42 4999999, check_6ddf28d3f5e0_42 5000000, check_6ddf28d3f5e0_42 10000000, check_6ddf28d3f5e0_42 10000001) =
    (false, true, true, false) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第四十四条　违反本条例第三十二条规定，在游人集散地、步游道等公共场所采取拉客揽客方式兜售商品或者提供服务的，由峨眉山保护管理机构责令停止违法行为；情节严重的，处二百元罚款。
擅自搭棚、设摊、设点、占道或者扩大面积经营的，由峨眉山保护管理机构责令改正或者清除；拒不改正或者清除的，对个人处二百元罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6ddf28d3f5e0_44 := inBand 50000 200000
theorem rule_6ddf28d3f5e0_44 (fen : Nat) :
    check_6ddf28d3f5e0_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6ddf28d3f5e0_44 49999, check_6ddf28d3f5e0_44 50000, check_6ddf28d3f5e0_44 200000, check_6ddf28d3f5e0_44 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
