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

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文
第十四条　任何单位或者个人不得擅自改变依法批准的山体保护专项规划。
有下列情形之一，确需修改山体保护专项规划的，由市自然资源和规划主管部门提出修改方案，并按照本条例第十一条规定的程序进行修改：
（一）国土空间规划发生变更的；
（二）因国家和省、市人民政府批准的重大工程项目建设确需变更中心城区山体保护范围的；
（三）经市人民政府评估确需修改的。
任一情形 · 「有下列情形之一，确需修改山体保护专项规划的，由市自然资源和规划主管部门提出修改方案，并按照本条例第十一条规定的程序进行修改：」
-/
def check_a770aac2e55d_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a770aac2e55d_14 (x1 x2 x3 : Bool) :
    check_a770aac2e55d_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a770aac2e55d_14, and_assoc]
example : (check_a770aac2e55d_14 false false false, check_a770aac2e55d_14 false false true, check_a770aac2e55d_14 true false false) =
    (false, true, true) := by decide

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文
第十七条　在山体保护范围内禁止下列行为：
（一）未经规划许可或者违反规划许可修建建（构）筑物；
（二）擅自改变山体土地用途性质或者超出批准范围占用山体；
（三）擅自挖山、开矿、采石、取土、开垦等破坏山体完整性和原貌；
（四）倾倒、堆放、填埋生活垃圾、建筑垃圾、工业固体废物和危险废物等废弃物；
（五）擅自移动、损毁山体保护界碑或者标志；
（六）烧荒、野炊等野外用火；
（七）擅自砍伐林木、猎捕野生保护动物；
（八）其他损害山体及其生态环境的行为。
禁止行为 · 「在山体保护范围内禁止下列行为：」
-/
def check_a770aac2e55d_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a770aac2e55d_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a770aac2e55d_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a770aac2e55d_17, and_assoc]
example : (check_a770aac2e55d_17 false false false false false false false false, check_a770aac2e55d_17 false false false false false false false true, check_a770aac2e55d_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第十三条　市容和环境卫生责任区的责任人应当履行下列责任：
（一）建立健全责任区市容和环境卫生管理相关制度；
（二）指定专门机构、人员负责责任区市容和环境卫生管理具体工作；
（三）配备、完善和维护环卫等相关设施；
（四）建立日常保洁队伍或者安排保洁人员，保证责任区容貌秩序、环境卫生达到有关标准。
违反前款规定，责任人不履行义务，责任区的容貌秩序、环境卫生未达到有关标准的，予以警告，责令改正；拒不改正的，可以对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款，或者建议其上级主管部门对直接责任人及其主管人员给予处分。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_c5a06f06bd49_13 := inBand 10000 20000
theorem rule_c5a06f06bd49_13 (fen : Nat) :
    check_c5a06f06bd49_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c5a06f06bd49_13 9999, check_c5a06f06bd49_13 10000, check_c5a06f06bd49_13 20000, check_c5a06f06bd49_13 20001) =
    (false, true, true, false) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十一条　任何单位和个人都应当维护公共场所秩序，不得有下列行为：
（一）擅自挖掘城市道路；
（二）擅自在城市道路、桥梁、广场以及其他公共场所从事摆摊设点等经营活动；
（三）擅自在城市道路、桥梁、广场以及其他公共场所随意堆放物料、搭建建（构）筑物或者其他设施；
（四）擅自在城市道路及两侧、桥梁、广场等公共场所以及公共设施、树木上晾晒、吊挂、缠绕物品；
（五）擅自在城市道路设置路缘接坡、减速带，在人行道和公共场地上设置地锁、地桩、水泥墩、停车泊位等；
（六）擅自在城市主、次干道上以敲锣打鼓、人力抬举广告牌、移动式广告手推车、车载广告等形式进行商业巡游宣传活动。
违反本条第一款第一项规定的，责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条第一款第二项、第三项规定的，责令限期改正或者拆除；逾期未改正或者拆除的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
违反本条第一款第四项规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反本条第一款第五项规定的，责令限期改正；逾期未改正的，处一千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条第一款第六项规定的，责令改正；拒不改正的，对宣传内容发布者处五十元以上二百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c5a06f06bd49_21 := inBand 200000 2000000
theorem rule_c5a06f06bd49_21 (fen : Nat) :
    check_c5a06f06bd49_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c5a06f06bd49_21 199999, check_c5a06f06bd49_21 200000, check_c5a06f06bd49_21 2000000, check_c5a06f06bd49_21 2000001) =
    (false, true, true, false) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十二条　临街的商场、商店、餐馆等经营场所的经营者不得超出门窗、外墙摆放、买卖物品或者进行其他经营活动。
违反前款规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c5a06f06bd49_22 := inBand 5000 20000
theorem rule_c5a06f06bd49_22 (fen : Nat) :
    check_c5a06f06bd49_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c5a06f06bd49_22 4999, check_c5a06f06bd49_22 5000, check_c5a06f06bd49_22 20000, check_c5a06f06bd49_22 20001) =
    (false, true, true, false) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十七条　户外广告、招牌以及标牌、交通标识等设施的设置应当符合城市容貌标准和技术规范的要求，保持安全、完好、整洁，符合城市特色、街区特点，与主体建筑风格和周边市容景观相协调。
户外广告设施、招牌出现外形污损、图文残缺、灯光显示不完整等影响市容或者存在安全隐患的，应当及时维修、更换或者拆除。户外广告设施、招牌灯光影响他人正常生产生活或者交通安全的，设置人应当予以调整。
违反本条第一款规定，户外广告、招牌以及标牌、交通标识等设施的设置违反城市容貌标准和技术规范的，责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
违反本条第二款规定的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c5a06f06bd49_27 := inBand 20000 200000
theorem rule_c5a06f06bd49_27 (fen : Nat) :
    check_c5a06f06bd49_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c5a06f06bd49_27 19999, check_c5a06f06bd49_27 20000, check_c5a06f06bd49_27 200000, check_c5a06f06bd49_27 200001) =
    (false, true, true, false) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十八条　街道办事处、镇人民政府经城市管理行政执法部门同意，可以在街巷等公共区域选择适当地点设置公共信息栏，并负责日常管理，保持整洁。
禁止在城市建（构）筑物、护栏、标牌、电线杆、路灯杆、树木、公共区域地面等涂写、刻画或者擅自张贴广告、墙报、标语和海报等宣传品。
违反本条第二款规定的，责令改正或者限期清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c5a06f06bd49_28 := inBand 5000 20000
theorem rule_c5a06f06bd49_28 (fen : Nat) :
    check_c5a06f06bd49_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c5a06f06bd49_28 4999, check_c5a06f06bd49_28 5000, check_c5a06f06bd49_28 20000, check_c5a06f06bd49_28 20001) =
    (false, true, true, false) := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第三十三条　任何单位和个人都应当爱护市容环境卫生。禁止下列行为：
（一）随地吐痰、吐口香糖、便溺；
（二）乱扔瓜果皮核、烟头、纸屑、塑料袋等废弃物；
（三）乱倒污水、垃圾、渣土等废弃物；
（四）在居住区从事产生废气废水废渣的经营活动，影响居民正常生活；
（五）在城市道路、广场、居住区等公共场所抛撒、焚烧祭祀用品；
（六）焚烧秸秆、树叶等产生烟尘污染的物质；
（七）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（八）将餐厨垃圾倒入雨水、污水管道或者沟渠、河道以及其他水体；
（九）从建（构）筑物内向外抛掷物品；
（十）在居住区饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜或者食用鸽；
（十一）其他影响市容环境卫生的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_c5a06f06bd49_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_c5a06f06bd49_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_c5a06f06bd49_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_c5a06f06bd49_33, and_assoc]
example : (check_c5a06f06bd49_33 false false false false false false false false false false false, check_c5a06f06bd49_33 false false false false false false false false false false true, check_c5a06f06bd49_33 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文
第六十九条　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当在通过之日起十五日内，向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
日数余量 · 「十五日内」
-/
def check_463c8cd5aa99_69 := remaining .day 15
theorem rule_463c8cd5aa99_69 (used : Nat) :
    (∃ r : Int, check_463c8cd5aa99_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_463c8cd5aa99_69 .day 14, check_463c8cd5aa99_69 .day 15, check_463c8cd5aa99_69 .day 16, check_463c8cd5aa99_69 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文
第五十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_e2b28ad575cd_58 := reached 20230901
theorem rule_e2b28ad575cd_58 (d : Nat) (h : check_e2b28ad575cd_58 d) (later : Nat) (le : d ≤ later) :
    check_e2b28ad575cd_58 later := reached_later h le
example : ¬ check_e2b28ad575cd_58 20230831 ∧ check_e2b28ad575cd_58 20230901 := by
  unfold check_e2b28ad575cd_58 reached
  decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第二十七条　市场开办者违反本条例第二十一条第九项规定，未设置符合标准的垃圾分类收集容器，未及时清除污水、垃圾和废弃物，未定期清掏污水管网，未对农贸市场公共厕所进行保洁，环境卫生未达到有关标准的，由城市管理行政执法部门予以警告、责令改正；拒不改正的，可以对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_7783ed141a44_27 := inBand 10000 20000
theorem rule_7783ed141a44_27 (fen : Nat) :
    check_7783ed141a44_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_7783ed141a44_27 9999, check_7783ed141a44_27 10000, check_7783ed141a44_27 20000, check_7783ed141a44_27 20001) =
    (false, true, true, false) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第三十条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_7783ed141a44_30 := reached 20241001
theorem rule_7783ed141a44_30 (d : Nat) (h : check_7783ed141a44_30 d) (later : Nat) (le : d ≤ later) :
    check_7783ed141a44_30 later := reached_later h le
example : ¬ check_7783ed141a44_30 20240930 ∧ check_7783ed141a44_30 20241001 := by
  unfold check_7783ed141a44_30 reached
  decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第七条　任何单位和个人都有权对违反本条例的行为进行举报和投诉。
市、县（区）人民政府相关部门应当设置并公布举报电话，受理公众举报和投诉。接到公众举报和投诉，应当在三十日内将调查或者处理结果告知举报人或者投诉人。
日数余量 · 「三十日内」
-/
def check_5652cb56fbaf_7 := remaining .day 30
theorem rule_5652cb56fbaf_7 (used : Nat) :
    (∃ r : Int, check_5652cb56fbaf_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5652cb56fbaf_7 .day 29, check_5652cb56fbaf_7 .day 30, check_5652cb56fbaf_7 .day 31, check_5652cb56fbaf_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第二十四条　建筑垃圾排放、运输、消纳的单位或者企业，应当向城市管理行政执法部门提出申请，获得建筑垃圾处置核准后方可处置。未经核准不得擅自排放、运输、消纳建筑垃圾，不得处置超出核准范围的建筑垃圾。
城市管理行政执法部门应当在接到申请后的五日内作出是否核准的决定。予以核准的，颁发核准证书；不予核准的，书面告知申请人并说明理由。
城市建筑垃圾处置核准的具体条件按照国家和省有关规定执行。
日数余量 · 「五日内」
-/
def check_5652cb56fbaf_24 := remaining .day 5
theorem rule_5652cb56fbaf_24 (used : Nat) :
    (∃ r : Int, check_5652cb56fbaf_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5652cb56fbaf_24 .day 4, check_5652cb56fbaf_24 .day 5, check_5652cb56fbaf_24 .day 6, check_5652cb56fbaf_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第三十条　违反本条例第九条第二款规定，施工单位将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的企业运输的，由城市管理行政执法部门责令限期改正，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_5652cb56fbaf_30 := inBand 3000000 10000000
theorem rule_5652cb56fbaf_30 (fen : Nat) :
    check_5652cb56fbaf_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_5652cb56fbaf_30 2999999, check_5652cb56fbaf_30 3000000, check_5652cb56fbaf_30 10000000, check_5652cb56fbaf_30 10000001) =
    (false, true, true, false) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第三十一条　违反本条例第十四条规定，按照下列规定处罚：
（一）违反第二项至第五项规定的，由城市管理行政执法部门责令改正，并处一千元以上三千元以下罚款；
（二）违反第七项规定，未将建筑垃圾运送至核定的消纳场所的，由城市管理行政执法部门责令改正、消除污染，并处五万元以上十万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_5652cb56fbaf_31 := inBand 100000 300000
theorem rule_5652cb56fbaf_31 (fen : Nat) :
    check_5652cb56fbaf_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5652cb56fbaf_31 99999, check_5652cb56fbaf_31 100000, check_5652cb56fbaf_31 300000, check_5652cb56fbaf_31 300001) =
    (false, true, true, false) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第三十三条　单位或者企业违反本条例第二十四条第一款规定，未经核准擅自排放建筑垃圾或者排放建筑垃圾超出核定期限和范围的，由城市管理行政执法部门责令限期改正，并处三万元以上十万元以下罚款；未经核准擅自运输建筑垃圾的，由城市管理行政执法部门责令限期改正，并处一万元以上三万元以下罚款；未经核准擅自受纳建筑垃圾的，由城市管理行政执法部门责令改正，并处五千元以上二万元以下罚款。
个人违反本条例第二十四条第一款规定，擅自排放建筑垃圾的，由城市管理行政执法部门责令限期改正；擅自运输的，处二百元以上五百元以下罚款；擅自受纳的，处一千元以上三千元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_5652cb56fbaf_33 := inBand 3000000 10000000
theorem rule_5652cb56fbaf_33 (fen : Nat) :
    check_5652cb56fbaf_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_5652cb56fbaf_33 2999999, check_5652cb56fbaf_33 3000000, check_5652cb56fbaf_33 10000000, check_5652cb56fbaf_33 10000001) =
    (false, true, true, false) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第三十四条　施工单位违反本条例第二十六条规定的，由城市管理行政执法部门撤销建筑垃圾处置核准证书，并处五千元以上二万元以下罚款。
运输企业违反本条例第二十六条规定的，由城市管理行政执法部门撤销建筑垃圾处置核准证书，并处三千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5652cb56fbaf_34 := inBand 500000 2000000
theorem rule_5652cb56fbaf_34 (fen : Nat) :
    check_5652cb56fbaf_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5652cb56fbaf_34 499999, check_5652cb56fbaf_34 500000, check_5652cb56fbaf_34 2000000, check_5652cb56fbaf_34 2000001) =
    (false, true, true, false) := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文
第三十一条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_be2d2b58c510_31 := reached 20210301
theorem rule_be2d2b58c510_31 (d : Nat) (h : check_be2d2b58c510_31 d) (later : Nat) (le : d ≤ later) :
    check_be2d2b58c510_31 later := reached_later h le
example : ¬ check_be2d2b58c510_31 20210228 ∧ check_be2d2b58c510_31 20210301 := by
  unfold check_be2d2b58c510_31 reached
  decide

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文
第十六条　在安岳石刻建设控制地带内禁止下列行为：
（一）擅自开山、采矿、采石、挖沙、取土；
（二）违法排放废气、废水、废渣等污染物；
（三）倾倒、堆放、焚烧垃圾；
（四）法律法规规定的其他行为。
禁止行为 · 「在安岳石刻建设控制地带内禁止下列行为：」
-/
def check_6ddd552e21a3_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6ddd552e21a3_16 (x1 x2 x3 x4 : Bool) :
    check_6ddd552e21a3_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6ddd552e21a3_16, and_assoc]
example : (check_6ddd552e21a3_16 false false false false, check_6ddd552e21a3_16 false false false true, check_6ddd552e21a3_16 true false false false) =
    (false, true, true) := by decide

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文
第十七条　除本条例第十六条规定的禁止行为以外，在安岳石刻保护范围内还禁止下列行为：
（一）擅自对安岳石刻进行妆修、增修、增刻或者重塑；
（二）刻划、涂抹、污损、攀爬安岳石刻；
（三）在非规定地点燃放烟花爆竹、燃烧香蜡纸烛、上油点灯；
（四）在禁止烟火区域吸烟或者用火；
（五）在禁止拍摄区域拍摄；
（六）损毁文物保护设施、设备；
（七）存放、生产爆炸性、易燃性、腐蚀性物品；
（八）擅自进行与安岳石刻保护无关的建设工程或者爆破、钻探、挖掘等作业；
（九）法律法规规定的其他行为。
禁止行为 · 「除本条例第十六条规定的禁止行为以外，在安岳石刻保护范围内还禁止下列行为：」
-/
def check_6ddd552e21a3_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6ddd552e21a3_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6ddd552e21a3_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6ddd552e21a3_17, and_assoc]
example : (check_6ddd552e21a3_17 false false false false false false false false false, check_6ddd552e21a3_17 false false false false false false false false true, check_6ddd552e21a3_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文
第二十九条　违反本条例第十七条规定，在安岳石刻保护范围内有下列行为的，按照下列规定予以处罚：
（一）擅自对安岳石刻进行妆修、增修、增刻或者重塑的，由文物主管部门责令停止违法行为，处二千元以上二万元以下罚款；造成明显改变文物原状等严重后果的，处五万元以上五十万元以下罚款。
（二）刻划、涂抹、污损、攀爬安岳石刻，损坏文物尚不严重的，由公安机关给予警告，不听劝阻的，可以并处二百元以下罚款。
（三）在非规定地点燃放烟花爆竹、燃烧香蜡纸烛、上油点灯的，在禁止烟火区域吸烟、用火的，或者在禁止拍摄区域拍摄的，由文物主管部门给予警告，不听劝阻的，可以并处二百元以下罚款。
（四）损毁文物保护设施、设备的，由公安机关依法给予处罚。
（五）存放、生产爆炸性、易燃性、腐蚀性物品的，由公安机关依法给予处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6ddd552e21a3_29 := inBand 200000 2000000
theorem rule_6ddd552e21a3_29 (fen : Nat) :
    check_6ddd552e21a3_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6ddd552e21a3_29 199999, check_6ddd552e21a3_29 200000, check_6ddd552e21a3_29 2000000, check_6ddd552e21a3_29 2000001) =
    (false, true, true, false) := by decide

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文
第三十三条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_6ddd552e21a3_33 := reached 20190201
theorem rule_6ddd552e21a3_33 (d : Nat) (h : check_6ddd552e21a3_33 d) (later : Nat) (le : d ≤ later) :
    check_6ddd552e21a3_33 later := reached_later h le
example : ¬ check_6ddd552e21a3_33 20190131 ∧ check_6ddd552e21a3_33 20190201 := by
  unfold check_6ddd552e21a3_33 reached
  decide

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文
第六条　担任村级河湖长应当具备下列条件：
（一）在本村（社区）居住或者工作、年满十八周岁的公民；
（二）具备履行职责的身体条件；
（三）熟悉本村（社区）情况；
（四）奉公守法、品行良好、公道正派、热心公益、具有履行职责的文化水平和工作能力。
全部条件 · 「担任村级河湖长应当具备下列条件：」
-/
def check_5ac08cec1af6_6 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_5ac08cec1af6_6 (x1 x2 x3 x4 : Bool) :
    check_5ac08cec1af6_6 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_5ac08cec1af6_6, and_assoc]
example : (check_5ac08cec1af6_6 true true true true, check_5ac08cec1af6_6 true true true false, check_5ac08cec1af6_6 false true true true) =
    (true, false, false) := by decide

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文
第七条　有下列情形之一的，不得担任村级河湖长：
（一）无民事行为能力的；
（二）限制民事行为能力的；
（三）无法正常履行村级河湖长职责的。
任一情形 · 「有下列情形之一的，不得担任村级河湖长：」
-/
def check_5ac08cec1af6_7 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5ac08cec1af6_7 (x1 x2 x3 : Bool) :
    check_5ac08cec1af6_7 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5ac08cec1af6_7, and_assoc]
example : (check_5ac08cec1af6_7 false false false, check_5ac08cec1af6_7 false false true, check_5ac08cec1af6_7 true false false) =
    (false, true, true) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十二条　首次业主大会会议筹备经费由建设单位承担。政府实施的拆迁安置房小区、保障性住房小区以及建设单位已经不存在的小区筹备首次业主大会会议的，县（区）人民政府可以给予补助。
筹备经费标准由市人民政府根据实际情况制定。
首次业主大会会议召开后，筹备组应当在业主委员会依法成立之日起十日内，将筹备经费的使用情况在物业服务区域显著位置公示，接受业主的监督。剩余筹备经费应当纳入业主共有资金账户。
日数余量 · 「十日内」
-/
def check_8a1feecfd901_12 := remaining .day 10
theorem rule_8a1feecfd901_12 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8a1feecfd901_12 .day 9, check_8a1feecfd901_12 .day 10, check_8a1feecfd901_12 .day 11, check_8a1feecfd901_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十三条　业主大会筹备组应当自成立之日起三个月内组织并召开首次业主大会会议，逾期未召开的，经街道办事处（乡镇人民政府）书面同意，可以延长期限，但延长时间不得超过三个月。逾期仍不能召开的，筹备组自行解散。
业主大会筹备组组织召开首次业主大会后，应当自业主委员会备案之日起十日内，向业主委员会移交筹备业主大会期间的全部资料并解散。
日数余量 · 「自业主委员会备案之日起十日内」
-/
def check_8a1feecfd901_13 := remaining .day 10
theorem rule_8a1feecfd901_13 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8a1feecfd901_13 .day 9, check_8a1feecfd901_13 .day 10, check_8a1feecfd901_13 .day 11, check_8a1feecfd901_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十四条　召开业主大会会议的组织者应当于会议召开十五日前通知全体业主，并将业主大会召开的时间、地点、方式、议题及其内容在物业服务区域显著位置、业主微信群等平台公示，公示前应当向物业所在地居（村）民委员会书面报告。业主大会会议不得就公示议题以外的事项进行表决。
业主大会首次会议应当表决通过管理规约和业主大会议事规则，选举产生业主委员会。
业主大会会议表决形式可以采用书面征求意见、现场投票、电子邮件、传真、短信、微信、APP平台等方式，表决形式应当如实反映业主意愿，具有可追溯性。
召开业主大会会议的组织者应当自会议召开之日起三日内将业主的表决情况及统计结果在物业服务区域显著位置、业主微信群等平台公示，公示期不少于三十日。
日数余量 · 「自会议召开之日起三日内」
-/
def check_8a1feecfd901_14 := remaining .day 3
theorem rule_8a1feecfd901_14 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8a1feecfd901_14 .day 2, check_8a1feecfd901_14 .day 3, check_8a1feecfd901_14 .day 4, check_8a1feecfd901_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十七条　业主委员会成员候选人可以通过下列方式产生：
（一）十名以上业主联名推荐；
（二）社区（村）党组织、居（村）民委员会根据业主自荐和小区党组织的建议等，在奉公守法、公道正派、热心公益的业主中进行推荐。
业主委员会成员候选人经确定后，应当自确定之日起三日内将候选人名单在物业服务区域显著位置公示，公示期七日。
日数余量 · 「自确定之日起三日内」
-/
def check_8a1feecfd901_17 := remaining .day 3
theorem rule_8a1feecfd901_17 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8a1feecfd901_17 .day 2, check_8a1feecfd901_17 .day 3, check_8a1feecfd901_17 .day 4, check_8a1feecfd901_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第二十条　业主委员会应当按照业主大会议事规则、业主委员会工作规则的约定召开业主委员会会议，会议应当有过半数成员出席。每名成员享有一票表决权。业主委员会成员不能委托代理人参加会议。业主委员会作出的决定必须经全体成员过半数同意并书面签字确认，自作出决定之日起三日内在物业服务区域显著位置公示，公示期不少于三十日。
业主委员会可以邀请物业所在地街道办事处（乡镇人民政府）、居（村）民委员会的代表以及业主代表列席会议。
日数余量 · 「自作出决定之日起三日内」
-/
def check_8a1feecfd901_20 := remaining .day 3
theorem rule_8a1feecfd901_20 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8a1feecfd901_20 .day 2, check_8a1feecfd901_20 .day 3, check_8a1feecfd901_20 .day 4, check_8a1feecfd901_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第二十四条　在物业服务区域内有下列情形之一的，经专有部分面积占比百分之十以上且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组织成立物业管理委员会，临时对物业服务区域实施管理：
（一）不具备成立业主大会条件或者具备成立业主大会条件但确有困难未成立的；
（二）未能选举产生业主委员会的。
物业管理委员会组成人员为五人至十五人的单数，由业主代表以及街道办事处（乡镇人民政府）、居（村）民委员会、辖区公安派出所派员组成。其中，业主代表不少于三分之二，由街道办事处（乡镇人民政府）在业主中推荐产生。物业管理委员会主任由街道办事处（乡镇人民政府）代表担任。
物业管理委员会任期一般不超过两年。期满仍未设立业主大会选举产生业主委员会的，由街道办事处（乡镇人民政府）重新组建物业管理委员会。
物业管理委员会成员名单应当自成立之日起三日内在物业服务区域显著位置公示，公示期不少于三十日。物业管理委员会成立之日起十五日内，街道办事处（乡镇人民政府）应当书面告知物业所在地住房和城乡建设主管部门。
物业管理委员会在临时管理期间应当适时组织业主召开业主大会会议，选举业主委员会，自业主委员会选举产生之日起停止履行职责并办理移交手续。
物业管理委员会的组建、职责、解散以及监督管理的具体办法，由市人民政府制定。
日数余量 · 「自成立之日起三日内」
-/
def check_8a1feecfd901_24 := remaining .day 3
theorem rule_8a1feecfd901_24 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8a1feecfd901_24 .day 2, check_8a1feecfd901_24 .day 3, check_8a1feecfd901_24 .day 4, check_8a1feecfd901_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第二十八条　物业服务人应当自承接物业后三十日内持下列资料向物业所在地住房和城乡建设主管部门备案：
（一）物业承接查验文件备案申请表；
（二）物业承接查验协议；
（三）承接查验移交资料清单；
（四）物业承接查验记录；
（五）物业交接记录；
（六）其他与承接查验有关的资料。
新建房屋办理首次登记时，建设单位应当向不动产登记机构提交物业承接查验文件备案表。
物业服务人应当将备案情况在物业服务区域显著位置公示，公示期不少于三十日。
住房和城乡建设主管部门应当将备案情况告知物业所在地街道办事处（乡镇人民政府）。
日数余量 · 「三十日内」
-/
def check_8a1feecfd901_28 := remaining .day 30
theorem rule_8a1feecfd901_28 (used : Nat) :
    (∃ r : Int, check_8a1feecfd901_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8a1feecfd901_28 .day 29, check_8a1feecfd901_28 .day 30, check_8a1feecfd901_28 .day 31, check_8a1feecfd901_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第三十五条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）擅自占用、利用或者允许他人占用、利用业主共有部分、共用设施设备进行经营活动；
（三）挪用、侵占、隐瞒属于业主共有部分的收益；
（四）抬高、虚增、截留或者挪用、侵占由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（五）擅自改变物业服务用房和物业共有部分、共用设施设备用途；
（六）泄露业主、物业使用人信息；
（七）与业主委员会成员串通，损害业主利益；
（八）强制业主、物业使用人通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）采取停止供水、供电、供气等方式催交物业费；
（十）其他损害业主、物业使用人合法权益的行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_8a1feecfd901_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8a1feecfd901_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8a1feecfd901_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8a1feecfd901_35, and_assoc]
example : (check_8a1feecfd901_35 false false false false false false false false false false, check_8a1feecfd901_35 false false false false false false false false false true, check_8a1feecfd901_35 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第四十八条　建设单位违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门或者城市管理行政执法主管部门在各自职责范围内予以处罚：
（一）违反本条例第二十五条第一款规定，未按照国家有关规定通过招投标方式选聘前期物业服务人的，责令限期改正；逾期不改正的，给予警告，处二万元以上十万元以下罚款；
（二）违反本条例第二十六条规定，在销售物业时，未以书面说明和图纸形式告知买受人或者未在销售现场显著位置公示相关内容的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门或者城市管理行政执法主管部门在各自职责范围内予以处罚：」
-/
def check_8a1feecfd901_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8a1feecfd901_48 (x1 x2 : Bool) :
    check_8a1feecfd901_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8a1feecfd901_48]
example : (check_8a1feecfd901_48 false false, check_8a1feecfd901_48 false true, check_8a1feecfd901_48 true false) =
    (false, true, true) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第五十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_8a1feecfd901_50 := reached 20230101
theorem rule_8a1feecfd901_50 (d : Nat) (h : check_8a1feecfd901_50 d) (later : Nat) (le : d ≤ later) :
    check_8a1feecfd901_50 later := reached_later h le
example : ¬ check_8a1feecfd901_50 20221231 ∧ check_8a1feecfd901_50 20230101 := by
  unfold check_8a1feecfd901_50 reached
  decide

end LocalLaw.Supplement
