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

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文
第四条　代表议案应当符合下列条件：
（一）由十名以上代表联名向市人民代表大会提出；
（二）内容属于市人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入市人民代表大会及其常务委员会会议议程进行审议的事项。
全部条件 · 「代表议案应当符合下列条件：」
-/
def check_6c0ccca11d67_4 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_6c0ccca11d67_4 (x1 x2 x3 : Bool) :
    check_6c0ccca11d67_4 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_6c0ccca11d67_4, and_assoc]
example : (check_6c0ccca11d67_4 true true true, check_6c0ccca11d67_4 true true false, check_6c0ccca11d67_4 false true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文
第二十二条　本条例自2017 年3月1日起施行。
施行日 · 「本条例自2017年3月1日起施行。」
-/
def check_e38a1a1b5c30_22 := reached 20170301
theorem rule_e38a1a1b5c30_22 (d : Nat) (h : check_e38a1a1b5c30_22 d) (later : Nat) (le : d ≤ later) :
    check_e38a1a1b5c30_22 later := reached_later h le
example : ¬ check_e38a1a1b5c30_22 20170228 ∧ check_e38a1a1b5c30_22 20170301 := by
  unfold check_e38a1a1b5c30_22 reached
  decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十条　本市实行养犬登记制度。养犬人饲养的犬只按照国家有关规定进行免疫后十五日内，应当办理养犬登记。养犬登记每满一年且需要继续饲养的，在期满前三十日内，养犬人应当办理延续登记。
日数余量 · 「十五日内」
-/
def check_9526c430861e_10 := remaining .day 15
theorem rule_9526c430861e_10 (used : Nat) :
    (∃ r : Int, check_9526c430861e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9526c430861e_10 .day 14, check_9526c430861e_10 .day 15, check_9526c430861e_10 .day 16, check_9526c430861e_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十二条　单位因工作需要饲养犬只的，应当具备下列条件：
（一）有犬笼、犬舍和围墙等圈养设施；
（二）有看管犬只的专门人员；
（三）有健全的养犬安全管理制度；
（四）单位所在地不在办公楼、居民小区。
全部条件 · 「单位因工作需要饲养犬只的，应当具备下列条件：」
-/
def check_9526c430861e_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9526c430861e_12 (x1 x2 x3 x4 : Bool) :
    check_9526c430861e_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9526c430861e_12, and_assoc]
example : (check_9526c430861e_12 true true true true, check_9526c430861e_12 true true true false, check_9526c430861e_12 false true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十四条　区（县）公安机关应当自收到养犬登记申办材料之日起三个工作日内进行审核。符合条件的，准予登记，发放《养犬登记证》和犬牌；毁损或者遗失的，应当补办。
工作日数余量 · 「自收到养犬登记申办材料之日起三个工作日内」
-/
def check_9526c430861e_14 := remaining .workday 3
theorem rule_9526c430861e_14 (used : Nat) :
    (∃ r : Int, check_9526c430861e_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9526c430861e_14 .workday 2, check_9526c430861e_14 .workday 3, check_9526c430861e_14 .workday 4, check_9526c430861e_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十五条　养犬人的居住地或者单位住所地变更的，应当自变更之日起十五日内持《养犬登记证》到现居住地或者单位住所地的区（县）公安机关指定场所办理变更手续。
日数余量 · 「自变更之日起十五日内」
-/
def check_9526c430861e_15 := remaining .day 15
theorem rule_9526c430861e_15 (used : Nat) :
    (∃ r : Int, check_9526c430861e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9526c430861e_15 .day 14, check_9526c430861e_15 .day 15, check_9526c430861e_15 .day 16, check_9526c430861e_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十六条　有下列情形之一的，养犬人应当持《养犬登记证》到原办证机构办理注销手续：
（一）饲养的犬只死亡或者失踪的，应当自犬只死亡或者失踪之日起十五日内办理；
（二）放弃饲养犬只的，应当自送交他人饲养或者送交犬只收容场所之日起十五日内办理。
犬只免疫有效期已满，养犬人未按条例对饲养的犬只进行狂犬病免疫接种的，由公安机关注销《养犬登记证》。
日数余量 · 「自犬只死亡或者失踪之日起十五日内」
-/
def check_9526c430861e_16 := remaining .day 15
theorem rule_9526c430861e_16 (used : Nat) :
    (∃ r : Int, check_9526c430861e_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9526c430861e_16 .day 14, check_9526c430861e_16 .day 15, check_9526c430861e_16 .day 16, check_9526c430861e_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第二十八条　经依法登记的走失犬只，犬只收容场所应当自犬只被收容之日起三个工作日内通知养犬人认领。
养犬人应当自收到通知之日起五日内到犬只收容场所认领，逾期视为弃养。
工作日数余量 · 「自犬只被收容之日起三个工作日内」
-/
def check_9526c430861e_28 := remaining .workday 3
theorem rule_9526c430861e_28 (used : Nat) :
    (∃ r : Int, check_9526c430861e_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9526c430861e_28 .workday 2, check_9526c430861e_28 .workday 3, check_9526c430861e_28 .workday 4, check_9526c430861e_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十三条　违反本条例规定，未对犬只依法进行狂犬病免疫接种和药物驱虫的，由动物卫生监督机构责令改正，拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9526c430861e_33 := inBand 50000 100000
theorem rule_9526c430861e_33 (fen : Nat) :
    check_9526c430861e_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9526c430861e_33 49999, check_9526c430861e_33 50000, check_9526c430861e_33 100000, check_9526c430861e_33 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十五条　违反本条例规定，遗弃犬只的，由公安机关处五百元以上二千元以下罚款，并吊销《养犬登记证》，养犬人三年内不得申请办理《养犬登记证》。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9526c430861e_35 := inBand 50000 200000
theorem rule_9526c430861e_35 (fen : Nat) :
    check_9526c430861e_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9526c430861e_35 49999, check_9526c430861e_35 50000, check_9526c430861e_35 200000, check_9526c430861e_35 200001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十六条　违反本条例第十九条第（一）、（二）、（三）、（四）项养犬行为规范的，由公安机关责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第十九条第（五）项规定，未即时清除犬只粪便的，由城市管理部门责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9526c430861e_36 := inBand 20000 100000
theorem rule_9526c430861e_36 (fen : Nat) :
    check_9526c430861e_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9526c430861e_36 19999, check_9526c430861e_36 20000, check_9526c430861e_36 100000, check_9526c430861e_36 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十七条　违反本条例第二十条第一款规定，携带犬只进入禁止场所的，由公安机关责令改正，拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9526c430861e_37 := inBand 20000 100000
theorem rule_9526c430861e_37 (fen : Nat) :
    check_9526c430861e_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9526c430861e_37 19999, check_9526c430861e_37 20000, check_9526c430861e_37 100000, check_9526c430861e_37 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文
第五十六条　市人民代表大会及其常务委员会通过的法规和法规解释，在通过后三十日内，由常务委员会报送自治区人民代表大会常务委员会批准。经批准后由常务委员会发布公告予以公布。
日数余量 · 「三十日内」
-/
def check_4fb05441b184_56 := remaining .day 30
theorem rule_4fb05441b184_56 (used : Nat) :
    (∃ r : Int, check_4fb05441b184_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fb05441b184_56 .day 29, check_4fb05441b184_56 .day 30, check_4fb05441b184_56 .day 31, check_4fb05441b184_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会在法规公布后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_4fb05441b184_61 := remaining .day 30
theorem rule_4fb05441b184_61 (used : Nat) :
    (∃ r : Int, check_4fb05441b184_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fb05441b184_61 .day 29, check_4fb05441b184_61 .day 30, check_4fb05441b184_61 .day 31, check_4fb05441b184_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文
第二十三条　计划经市人民代表大会批准后，市人民政府应当及时向社会公开，并下达计划，通知相关行业主管部门。
市发改委应当于计划下达后的三十日内，将下达的计划抄送市人民代表大会财政经济委员会。
日数余量 · 「三十日内」
-/
def check_55f0e797b17b_23 := remaining .day 30
theorem rule_55f0e797b17b_23 (used : Nat) :
    (∃ r : Int, check_55f0e797b17b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_55f0e797b17b_23 .day 29, check_55f0e797b17b_23 .day 30, check_55f0e797b17b_23 .day 31, check_55f0e797b17b_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文
第二十四条　预算经市人民代表大会批准后，市财政局应当在二十日内向本级各部门批复预算。各部门应当在接到市财政局批复的本部门预算后十五日内向所属各单位批复预算。
市财政局应当于预算批复后的三十日内，将批复的预算抄送市人民代表大会财政经济委员会。
日数余量 · 「二十日内」
-/
def check_55f0e797b17b_24 := remaining .day 20
theorem rule_55f0e797b17b_24 (used : Nat) :
    (∃ r : Int, check_55f0e797b17b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_55f0e797b17b_24 .day 19, check_55f0e797b17b_24 .day 20, check_55f0e797b17b_24 .day 21, check_55f0e797b17b_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第二十四条　在管廊安全保护范围内，禁止下列行为：
（一）损坏或者擅自占用管廊；
（二）堆放垃圾、杂物、渣土、易燃易爆物质，倾倒污水、建筑泥浆、排放腐蚀性液体或气体；
（三）覆盖、涂改、移动、拆除、损坏管廊安全警示标识；
（四）擅自开启孔口、盖板和进入管廊；
（五）其他危害管廊安全的行为。
禁止行为 · 「在管廊安全保护范围内，禁止下列行为：」
-/
def check_34e5a026d9a4_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_34e5a026d9a4_24 (x1 x2 x3 x4 x5 : Bool) :
    check_34e5a026d9a4_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_34e5a026d9a4_24, and_assoc]
example : (check_34e5a026d9a4_24 false false false false false, check_34e5a026d9a4_24 false false false false true, check_34e5a026d9a4_24 true false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第三十二条　有下列情形之一的，城乡规划主管部门不得核发临时建设规划许可证：
（一）城市、镇没有控制性详细规划的；
（二）影响控制性详细规划或者近期建设规划的实施以及交通、市容、安全的；
（三）在临时用地上建造非简易型建筑物、构筑物或者其他设施的；
（四）以临时建设为名，建造居住房屋或者商业、工业、仓储、餐饮、养殖等生产经营活动的建筑物、构筑物或者其他设施的；
（五）法律、法规、规章规定不予办理的其他情形。
任一情形 · 「有下列情形之一的，城乡规划主管部门不得核发临时建设规划许可证：」
-/
def check_4c38efe96492_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4c38efe96492_32 (x1 x2 x3 x4 x5 : Bool) :
    check_4c38efe96492_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4c38efe96492_32, and_assoc]
example : (check_4c38efe96492_32 false false false false false, check_4c38efe96492_32 false false false false true, check_4c38efe96492_32 true false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第三十三条　临时建设规划许可批准的临时建设使用期限不得超过二年。需要延续临时建设使用期限的，应当在使用期届满三十日前提出申请。城乡规划主管部门应当在受理申请后二十个工作日内依法作出是否准予延续的决定。
工作日数余量 · 「二十个工作日内」
-/
def check_4c38efe96492_33 := remaining .workday 20
theorem rule_4c38efe96492_33 (used : Nat) :
    (∃ r : Int, check_4c38efe96492_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4c38efe96492_33 .workday 19, check_4c38efe96492_33 .workday 20, check_4c38efe96492_33 .workday 21, check_4c38efe96492_33 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第四十七条　未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设，有下列情形之一的，由城乡规划主管部门责令限期拆除，无法实施拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下罚款：
（一）违反城乡规划主管部门作出责令停止建设、进行整改的决定，继续进行建设的；
（二）在法律、法规规定禁止建设的区域建设或者违反城乡规划有关禁止建设的强制性规定的；
（三）非法占用城市规划的公园、绿地、道路、停车场、广场、高压供电走廊、压占各种地下管线和消防通道进行建设的；
（四）妨碍公共安全、公共卫生、城市交通、市容景观和侵占公共用地的；
（五）违反城乡规划和相关国家标准、规范的强制性内容，无法采取改正措施消除对城乡规划实施影响的。
任一情形 · 「未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设，有下列情形之一的，由城乡规划主管部门责令限期拆除，无法实施拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下罚款：」
-/
def check_4c38efe96492_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4c38efe96492_47 (x1 x2 x3 x4 x5 : Bool) :
    check_4c38efe96492_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4c38efe96492_47, and_assoc]
example : (check_4c38efe96492_47 false false false false false, check_4c38efe96492_47 false false false false true, check_4c38efe96492_47 true false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第四十九条　建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除临时建（构）筑物，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除临时建（构）筑物，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_4c38efe96492_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4c38efe96492_49 (x1 x2 x3 : Bool) :
    check_4c38efe96492_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4c38efe96492_49, and_assoc]
example : (check_4c38efe96492_49 false false false, check_4c38efe96492_49 false false true, check_4c38efe96492_49 true false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第五十一条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由城乡规划主管部门责令限期报送；逾期不报送的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4c38efe96492_51 := inBand 1000000 5000000
theorem rule_4c38efe96492_51 (fen : Nat) :
    check_4c38efe96492_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4c38efe96492_51 999999, check_4c38efe96492_51 1000000, check_4c38efe96492_51 5000000, check_4c38efe96492_51 5000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第五十二条　擅自改变建筑物、构筑物规划使用性质的，由城乡规划主管部门责令限期恢复原使用性质，并处违法部分工程造价百分之五以上百分之十以下的罚款。
擅自变更规划的建筑物、构筑物外立面造型、色彩的，由城乡规划主管部门责令限期改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4c38efe96492_52 := inBand 5000000 10000000
theorem rule_4c38efe96492_52 (fen : Nat) :
    check_4c38efe96492_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4c38efe96492_52 4999999, check_4c38efe96492_52 5000000, check_4c38efe96492_52 10000000, check_4c38efe96492_52 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第十九条　城市供水企业应当具备下列条件：
（一）有稳定的供水水源；
（二）有符合设计要求的制水、输水和配水设施；
（三）有符合国家城市供水水质标准的水质检测报告；
（四）有源水水质和供水水质检测能力；
（五）有卫生行政管理部门核发的卫生许可证；
（六）有合格的从业人员；
（七）有保证安全、稳定供水的应急制度；
（八）符合法律、法规规定的其他条件。
全部条件 · 「城市供水企业应当具备下列条件：」
-/
def check_59caad0b5898_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_59caad0b5898_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_59caad0b5898_19 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_59caad0b5898_19, and_assoc]
example : (check_59caad0b5898_19 true true true true true true true true, check_59caad0b5898_19 true true true true true true true false, check_59caad0b5898_19 false true true true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第三十六条　用户不得有下列行为：
（一）擅自拆卸、改装、迁移或者损坏城市供水管网及其附属设施；
（二）盗用水或者违反合同约定改变用水用途；
（三）未经许可转供城市公共供水。
禁止行为 · 「用户不得有下列行为：」
-/
def check_59caad0b5898_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_59caad0b5898_36 (x1 x2 x3 : Bool) :
    check_59caad0b5898_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_59caad0b5898_36, and_assoc]
example : (check_59caad0b5898_36 false false false, check_59caad0b5898_36 false false true, check_59caad0b5898_36 true false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第四十五条　禁止在城市供水管道及其附属设施安全距离范围内实施下列行为：
（一）擅自修建建（构）筑物或从事挖掘、挖坑取土、打桩、爆破或者种植深根植物；
（二）堆放易燃易爆物品，或者倾倒、排放腐蚀性液体、气体；
（三）向供水阀门井、管沟排放污水或倾倒垃圾、积雪、残液；
（四）违反国家有关技术标准、规范进行勘察、施工等建设活动；
（五）其他损坏城市供水管网及其附属设施，影响其安全、正常运转的行为。
禁止行为 · 「禁止在城市供水管道及其附属设施安全距离范围内实施下列行为：」
-/
def check_59caad0b5898_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59caad0b5898_45 (x1 x2 x3 x4 x5 : Bool) :
    check_59caad0b5898_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59caad0b5898_45, and_assoc]
example : (check_59caad0b5898_45 false false false false false, check_59caad0b5898_45 false false false false true, check_59caad0b5898_45 true false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第四十七条　违反本条例规定，未取得城市公共供水特许经营权证或未取得城市供水企业经营许可证擅自从事供水经营活动的，由水务行政主管部门责令停止经营，没收违法所得，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_59caad0b5898_47 := inBand 3000000 5000000
theorem rule_59caad0b5898_47 (fen : Nat) :
    check_59caad0b5898_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_59caad0b5898_47 2999999, check_59caad0b5898_47 3000000, check_59caad0b5898_47 5000000, check_59caad0b5898_47 5000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第四十八条　违反本条例规定，城市供水企业有下列行为之一的， 由水务行政主管部门责令限期改正，并处一万元以上三万元以下罚款；造成后果的，依法承担赔偿责任：
（一）供水水质达不到国家规定标准的；
（二）未按规定进行水质检测的。
供水企业逾期未能使供水水质达到国家标准的，人民政府在采取替代供水措施以后，应责令其停业。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_59caad0b5898_48 := inBand 1000000 3000000
theorem rule_59caad0b5898_48 (fen : Nat) :
    check_59caad0b5898_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_59caad0b5898_48 999999, check_59caad0b5898_48 1000000, check_59caad0b5898_48 3000000, check_59caad0b5898_48 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第四十九条　违反本条例规定，城市供水企业有下列行为之一的， 由水务行政主管部门责令限期改正，并处一千元以上一万元以下罚款：
（一）未按规定设置测压点或未按规定进行测压的，或测压点压力低于国家规定标准的；
（二）擅自停止供水或未履行停水通知义务的；
（三）未按规定上报水质报表的。
任一情形 · 「违反本条例规定，城市供水企业有下列行为之一的，由水务行政主管部门责令限期改正，并处一千元以上一万元以下罚款：」
-/
def check_59caad0b5898_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_59caad0b5898_49 (x1 x2 x3 : Bool) :
    check_59caad0b5898_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_59caad0b5898_49, and_assoc]
example : (check_59caad0b5898_49 false false false, check_59caad0b5898_49 false false true, check_59caad0b5898_49 true false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第五十条　二次供水设施管理维护单位违反本条例第二十一条规定的，由卫生行政管理部门责令限期改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_59caad0b5898_50 := inBand 100000 500000
theorem rule_59caad0b5898_50 (fen : Nat) :
    check_59caad0b5898_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_59caad0b5898_50 99999, check_59caad0b5898_50 100000, check_59caad0b5898_50 500000, check_59caad0b5898_50 500001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第五十一条　供水设施养护维修单位未按规定履行养护维修责任的，由水务行政主管部门责令限期改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_59caad0b5898_51 := inBand 500000 1000000
theorem rule_59caad0b5898_51 (fen : Nat) :
    check_59caad0b5898_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_59caad0b5898_51 499999, check_59caad0b5898_51 500000, check_59caad0b5898_51 1000000, check_59caad0b5898_51 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第五十二条　违反本条例第二十六条规定的，由水务行政主管部门责令限期改正，并对公民处五十元以上二百元以下的罚款，对法人或者其他组织处五百元以上一千元以下的罚款；属于经营活动的，处一万元以上三万元以下罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_59caad0b5898_52 := inBand 5000 20000
theorem rule_59caad0b5898_52 (fen : Nat) :
    check_59caad0b5898_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_59caad0b5898_52 4999, check_59caad0b5898_52 5000, check_59caad0b5898_52 20000, check_59caad0b5898_52 20001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第五十三条　违反本条例第四十四条、第四十五条、第四十六条规定的，由水务行政主管部门责令停止违法行为，拆除违法建筑物、构筑物和设施、设备，并处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_59caad0b5898_53 := inBand 1000000 3000000
theorem rule_59caad0b5898_53 (fen : Nat) :
    check_59caad0b5898_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_59caad0b5898_53 999999, check_59caad0b5898_53 1000000, check_59caad0b5898_53 3000000, check_59caad0b5898_53 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文
第三十九条　违反本条例，有下列行为之一的，由市容环境卫生行政主管部门责令其纠正违法行为，采取补救措施，并可按下列规定予以处罚：
（一）随地吐痰、便溺、乱倒污水，乱扔果皮、纸屑和烟头等废弃物的，处以五十元以上一百元以下罚款；
（二）在城市建（构）筑物、设施以及树木上涂写、刻画或者乱贴、乱挂的，每处处以五十元以上五百元以下罚款；
（三）在城市主要街道临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品的，处以五十元以上一百元以下罚款；
（四）未按规定倾倒垃圾和擅自焚烧垃圾污染环境的，对个人处以五十元以上一百元以下罚款，对单位处以 一千元以上二千元以下罚款；
（五）不履行卫生责任区清扫保洁义务或者不按规定清运、处理垃圾和粪便的，处以五百元以上二千元以下罚款；
（六）运输液体、散装货物不做密封、包扎、覆盖，或者密封、包扎、履盖不严，造成环境污染的，处以一千元以上二千元以下罚款；
（七）建筑工地不按规定设置护栏、护墙、厕所或者不作遮挡、停工场地不及时整理并作必要覆盖或者竣工后不及时清理和平整场地，影响市容环境卫生的，处以一千元以上三千元以下罚款；
（八）不按规定处理带有病毒、病菌和其他有毒有害废弃物的，处以一万元以上三万元以下罚款。
任一情形 · 「违反本条例，有下列行为之一的，由市容环境卫生行政主管部门责令其纠正违法行为，采取补救措施，并可按下列规定予以处罚：」
-/
def check_c566d4a0ec6d_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c566d4a0ec6d_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c566d4a0ec6d_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c566d4a0ec6d_39, and_assoc]
example : (check_c566d4a0ec6d_39 false false false false false false false false, check_c566d4a0ec6d_39 false false false false false false false true, check_c566d4a0ec6d_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文
第四十条　违反本条例，有下列行为之—的，由市容环境卫生行政主管部门责令其纠正违法行为、采取补救措施，并可按下列规定予以处罚：
（一）未经市容环境卫生行政管理部门同意，擅自设置户外广告， 影响市容的，处以五百元以上两千元以下罚款；
（二）擅自在人行道和公共场地临时堆放物料，摆放其他设施影响市容的，处以五百元以上三千元以下罚款；
（三）未经批准擅自拆除环境卫生设施或者未按批准的拆迁方案进行拆迁的，除赔偿损失外，可处以一千元以上五千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_c566d4a0ec6d_40 := inBand 50000 200000
theorem rule_c566d4a0ec6d_40 (fen : Nat) :
    check_c566d4a0ec6d_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c566d4a0ec6d_40 49999, check_c566d4a0ec6d_40 50000, check_c566d4a0ec6d_40 200000, check_c566d4a0ec6d_40 200001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文
第四十二条　违反本条例，有下列行为之一的，由市容环境卫生行政管理部门按下列规定予以处罚：
（一）没有在规定的时间内清除责任区冰雪的，责令限期清除；逾期不清除的，处以每平方米十元以上二十元以下罚款；
（二）在主干道两侧的堆雪中倒入砖、石、混凝土、陶瓷、金属等废弃物品、损坏清雪机械的，责令赔偿损失，并处以一百元以上一千元以下罚款；
（三）不按规定倾倒冰雪的，责令限期清除，并可处以五十元以上一百元以下罚款。
任一情形 · 「违反本条例，有下列行为之一的，由市容环境卫生行政管理部门按下列规定予以处罚：」
-/
def check_c566d4a0ec6d_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c566d4a0ec6d_42 (x1 x2 x3 : Bool) :
    check_c566d4a0ec6d_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c566d4a0ec6d_42, and_assoc]
example : (check_c566d4a0ec6d_42 false false false, check_c566d4a0ec6d_42 false false true, check_c566d4a0ec6d_42 true false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第十五条　水务行政主管部门对提出的申请，应当在受理申请之日起十五日内作出是否批准的决定。
排水单位变更排水许可内容的，应提前三十日申请办理排水许可变更登记。
日数余量 · 「十五日内」
-/
def check_50a753d7c8bd_15 := remaining .day 15
theorem rule_50a753d7c8bd_15 (used : Nat) :
    (∃ r : Int, check_50a753d7c8bd_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_50a753d7c8bd_15 .day 14, check_50a753d7c8bd_15 .day 15, check_50a753d7c8bd_15 .day 16, check_50a753d7c8bd_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第二十三条　禁止下列损坏城市排水设施的行为：
（一）毁损城市排水设施；
（二）向城市排水设施排放有毒有害、易燃易爆等物质；
（三）向城市排水设施倾倒垃圾、渣土、污泥、冰雪等废弃物；
（四）擅自堵塞、占压、拆卸、移动城市排水设施；
（五）损害城市排水设施的其他行为。
禁止行为 · 「禁止下列损坏城市排水设施的行为：」
-/
def check_50a753d7c8bd_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_50a753d7c8bd_23 (x1 x2 x3 x4 x5 : Bool) :
    check_50a753d7c8bd_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_50a753d7c8bd_23, and_assoc]
example : (check_50a753d7c8bd_23 false false false false false, check_50a753d7c8bd_23 false false false false true, check_50a753d7c8bd_23 true false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第三十条　违反本条例规定，未经许可向城市排水设施排水的，由水务行政主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_50a753d7c8bd_30 := inBand 500000 1000000
theorem rule_50a753d7c8bd_30 (fen : Nat) :
    check_50a753d7c8bd_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_50a753d7c8bd_30 499999, check_50a753d7c8bd_30 500000, check_50a753d7c8bd_30 1000000, check_50a753d7c8bd_30 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第三十一条　违反本条例规定，有下列行为之一的，由水务行政主管部门责令限期改正，并处五千元以上一万元以下罚款：
（一）擅自变更排水许可内容的；
（二）擅自向排水设施加压排水的；
（三）擅自穿越、迁移排水设施的；
（四）建筑工地临时排水未先行沉淀的。
任一情形 · 「违反本条例规定，有下列行为之一的，由水务行政主管部门责令限期改正，并处五千元以上一万元以下罚款：」
-/
def check_50a753d7c8bd_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50a753d7c8bd_31 (x1 x2 x3 x4 : Bool) :
    check_50a753d7c8bd_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50a753d7c8bd_31, and_assoc]
example : (check_50a753d7c8bd_31 false false false false, check_50a753d7c8bd_31 false false false true, check_50a753d7c8bd_31 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第三十二条　违反本条例第二十三条（三）、（四）、（五）项规定之一的，由水务行政主管部门责令限期改正，逾期不改正的，对个人处五十元以上二百元以下罚款，对单位处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十三条（一）、（二）项规定之一的，由市水务行政主管部门处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_50a753d7c8bd_32 := inBand 5000 20000
theorem rule_50a753d7c8bd_32 (fen : Nat) :
    check_50a753d7c8bd_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_50a753d7c8bd_32 4999, check_50a753d7c8bd_32 5000, check_50a753d7c8bd_32 20000, check_50a753d7c8bd_32 20001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第十九条　城市热力管道及其附属设施外缘安全距离范围内禁止下列行为：
（一）擅自修建建（构）筑物或从事挖掘、打桩、爆破等活动；
（二）向供热阀门井、管、沟排放污水或倾倒垃圾、残液；
（三）擅自拆除、安装、移动、占压供热管道、管道支架、井盖、阀门、仪表及其他设备；
（四）其他影响城市热力设施安全的行为。
禁止行为 · 「城市热力管道及其附属设施外缘安全距离范围内禁止下列行为：」
-/
def check_b5316fb27c78_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5316fb27c78_19 (x1 x2 x3 x4 : Bool) :
    check_b5316fb27c78_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5316fb27c78_19, and_assoc]
example : (check_b5316fb27c78_19 false false false false, check_b5316fb27c78_19 false false false true, check_b5316fb27c78_19 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第二十条　城市供热经营实行许可证制度。从事城市供热经营活动的供热企业，在取得市城市热力行政主管部门核发的城市供热经营许可证后，方可经营供热。取得城市供热经营许可证应当具备下列条件：
（一）具备法人资格；
（二）符合城市热力专项规划要求；
（三）具备建设单位或者产权单位提供的热源及供热设施、设备的建设审批手续或委托管理手续；
（四）具有与其经营规模相适应的资金，有固定的经营场所、完善的安全管理制度和健全的经营方案；
（五）具有相应从业资格的供热技术人员和安全管理人员；
（六）没有擅自停热或弃管记录；
（七）法律、法规规定的其他条件。
全部条件 · 「取得城市供热经营许可证应当具备下列条件：」
-/
def check_b5316fb27c78_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_b5316fb27c78_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b5316fb27c78_20 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_b5316fb27c78_20, and_assoc]
example : (check_b5316fb27c78_20 true true true true true true true, check_b5316fb27c78_20 true true true true true true false, check_b5316fb27c78_20 false true true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第三十七条　用热户不得有下列行为：
（一）损坏或擅自拆除、移动、增设城市热力设施；
（二）隐瞒用热面积或擅自并网，改变城市热力设施使用性质及运行方式；
（三）擅自在城市热力设施上安装热水循环装置或放水装置；
（四）其他损害城市热力设施和影响供热效果的行为。
禁止行为 · 「用热户不得有下列行为：」
-/
def check_b5316fb27c78_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5316fb27c78_37 (x1 x2 x3 x4 : Bool) :
    check_b5316fb27c78_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5316fb27c78_37, and_assoc]
example : (check_b5316fb27c78_37 false false false false, check_b5316fb27c78_37 false false false true, check_b5316fb27c78_37 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第四十四条　因供热企业的原因，连续二十四小时达不到规定温度的，供热企业应按供热面积及天数退还用户热费。
供热企业退还热费的，应当在供热期结束后三十日内退还用热户。
日数余量 · 「三十日内」
-/
def check_b5316fb27c78_44 := remaining .day 30
theorem rule_b5316fb27c78_44 (used : Nat) :
    (∃ r : Int, check_b5316fb27c78_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b5316fb27c78_44 .day 29, check_b5316fb27c78_44 .day 30, check_b5316fb27c78_44 .day 31, check_b5316fb27c78_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第四十八条　违反本条例规定有下列行为之一的，由城市热力行政主管部门按下列规定予以处罚：
（一）城市热力工程未按照批准的方案进行建设的，责令停止建设，并限期改正；逾期不改正的，予以拆除并处三万元罚款；
（二）城市热力工程未经验收或者验收不合格擅自投入使用的，责令限期改正，并处三万元以上五万元以下罚款；
（三）擅自从事城市供热经营的，责令改正，并处三万元以上五万元以下罚款；
（四）供热企业擅自改变供热能力、范围或方式的，责令改正，没收非法所得，并处三万元以上五万元以下罚款。
任一情形 · 「违反本条例规定有下列行为之一的，由城市热力行政主管部门按下列规定予以处罚：」
-/
def check_b5316fb27c78_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5316fb27c78_48 (x1 x2 x3 x4 : Bool) :
    check_b5316fb27c78_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5316fb27c78_48, and_assoc]
example : (check_b5316fb27c78_48 false false false false, check_b5316fb27c78_48 false false false true, check_b5316fb27c78_48 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第四十九条　违反本条例规定供热企业有下列行为之一的，由城市热力行政主管部门责令改正，并按以下规定处罚；造成损失的，依法承担赔偿责任：
（一）未按规定时间供热，处以一万元以上三万元以下罚款；
（二）城市热力设施发生故障或因其他原因停止供热未立即组织抢修恢复供热的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b5316fb27c78_49 := inBand 1000000 3000000
theorem rule_b5316fb27c78_49 (fen : Nat) :
    check_b5316fb27c78_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b5316fb27c78_49 999999, check_b5316fb27c78_49 1000000, check_b5316fb27c78_49 3000000, check_b5316fb27c78_49 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第五十条　违反本条例规定供热企业有下列行为之一的，由城市热力行政主管部门责令改正，并处五千元以上一万元以下罚款：
（一）未按规定设置城市热力设施安全保护标志的；
（二）未与用热户签订供用热合同的；
（三）充水试压未提前七日通知用热户的；
（四）未按规定设置测温点、定期进行测温的；
（五）停止供热八小时以上未及时通知用热户的；
（六）未按规定退还热费的。
任一情形 · 「违反本条例规定供热企业有下列行为之一的，由城市热力行政主管部门责令改正，并处五千元以上一万元以下罚款：」
-/
def check_b5316fb27c78_50 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b5316fb27c78_50 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b5316fb27c78_50 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b5316fb27c78_50, and_assoc]
example : (check_b5316fb27c78_50 false false false false false false, check_b5316fb27c78_50 false false false false false true, check_b5316fb27c78_50 true false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第五十一条　违反本条例第十九条、第三十七条规定之一的，由城市热力行政主管部门责令限期改正，对单位处一万元以上三万元以下罚款；对个人处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b5316fb27c78_51 := inBand 1000000 3000000
theorem rule_b5316fb27c78_51 (fen : Nat) :
    check_b5316fb27c78_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b5316fb27c78_51 999999, check_b5316fb27c78_51 1000000, check_b5316fb27c78_51 3000000, check_b5316fb27c78_51 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第十条　在证据可能灭失或者以后难以取得的情况下，可以将证据先行登记保存。
对先行登记保存的证据，应当在七日内作出处理决定。
日数余量 · 「七日内」
-/
def check_bc659efdb77f_10 := remaining .day 7
theorem rule_bc659efdb77f_10 (used : Nat) :
    (∃ r : Int, check_bc659efdb77f_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bc659efdb77f_10 .day 6, check_bc659efdb77f_10 .day 7, check_bc659efdb77f_10 .day 8, check_bc659efdb77f_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第十二条　有下列情形之一的，可以查封、扣押涉嫌违法的工具、物品：
（一）适用先行登记保存不足以防止当事人销毁或者转移证据的；
（二）当事人拒不改正或者有证据证明其转移财产逃避义务的；
（三）有可能危害人身健康、威胁公共安全、破坏环境资源的物品；
（四）有法律、法规规定的其他情形的。
任一情形 · 「有下列情形之一的，可以查封、扣押涉嫌违法的工具、物品：」
-/
def check_bc659efdb77f_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc659efdb77f_12 (x1 x2 x3 x4 : Bool) :
    check_bc659efdb77f_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc659efdb77f_12, and_assoc]
example : (check_bc659efdb77f_12 false false false false, check_bc659efdb77f_12 false false false true, check_bc659efdb77f_12 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第十五条　城市管理行政综合执法机关实施查封、扣押措施后，应当在三十日内对违法行为作出处理决定；情况复杂的，可以延长三十日。逾期未作出处理决定的，应当将查封、扣押的工具、物品退还给当事人。
日数余量 · 「三十日内」
-/
def check_bc659efdb77f_15 := remaining .day 30
theorem rule_bc659efdb77f_15 (used : Nat) :
    (∃ r : Int, check_bc659efdb77f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bc659efdb77f_15 .day 29, check_bc659efdb77f_15 .day 30, check_bc659efdb77f_15 .day 31, check_bc659efdb77f_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第二十一条　城市管理行政综合执法机关和相关行政机关应当建立健全信息共享机制，相互通报如下行政管理信息：
（一）相关行政机关实施涉及城市管理行政综合执法职责范围内的行政许可事项和监督管理的相关信息；
（二）城市管理行政综合执法机关实施行政处罚的情况和在执法中发现应当告知相关行政机关的信息；
（三）城市管理中的专项整治行动；
（四）其他需要共享的相关信息。
前款第（一）项、第（二）项行政管理信息的通报应当在信息获取或具体行政行为结束后的三日内完成。
日数余量 · 「三日内」
-/
def check_bc659efdb77f_21 := remaining .day 3
theorem rule_bc659efdb77f_21 (used : Nat) :
    (∃ r : Int, check_bc659efdb77f_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bc659efdb77f_21 .day 2, check_bc659efdb77f_21 .day 3, check_bc659efdb77f_21 .day 4, check_bc659efdb77f_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第二十二条　城市管理行政综合执法机关查处违法行为需要查询有关资料的，相关行政机关应当依法提供，不得收取费用。
需要相关行政机关提供专业意见的，相关行政机关应当自收到协助通知之日起五日内出具书面意见；案情复杂，需要延期的，应当以书面形式向城市管理行政综合执法机关说明理由并明确答复期限。相关行政机关出具书面意见前需要城市管理综合执法机关补充资料的， 应当一次性告知，补充资料所用时间不计入答复期限。
日数余量 · 「自收到协助通知之日起五日内」
-/
def check_bc659efdb77f_22 := remaining .day 5
theorem rule_bc659efdb77f_22 (used : Nat) :
    (∃ r : Int, check_bc659efdb77f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_bc659efdb77f_22 .day 4, check_bc659efdb77f_22 .day 5, check_bc659efdb77f_22 .day 6, check_bc659efdb77f_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文
第十一条　用水单位需调整用水计划或临时使用城市公共供水的，应按有关规定向市节水办申报。市节水办应在三十日内予以办理。
日数余量 · 「三十日内」
-/
def check_e2be91c522d3_11 := remaining .day 30
theorem rule_e2be91c522d3_11 (used : Nat) :
    (∃ r : Int, check_e2be91c522d3_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2be91c522d3_11 .day 29, check_e2be91c522d3_11 .day 30, check_e2be91c522d3_11 .day 31, check_e2be91c522d3_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文
第二十四条　有下列行为之一的，由市节约用水行政管理部门责令改正，并处以一千元以上五千元以下罚款；情节严重的，限制供水或停止供水：
（一）未按规定申报用水计划用水的；
（二）调整用水计划或者临时使用城市公共供水未申报的；
（三）擅自停止使用节约用水设施的；
（四）未使用节水型设备或未建立循环用水系统开设营业性洗车场（点）、洗浴（桑拿）、游泳场所的；
（五）使用城市公共供水从事农业、林业浇灌和水产养殖的；
（六）对供水设施养护、维修管理不善、造成漏水损失严重的；
（七）未按规定进行水量平衡测试的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e2be91c522d3_24 := inBand 100000 500000
theorem rule_e2be91c522d3_24 (fen : Nat) :
    check_e2be91c522d3_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e2be91c522d3_24 99999, check_e2be91c522d3_24 100000, check_e2be91c522d3_24 500000, check_e2be91c522d3_24 500001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文
第九条　城市道路范围内禁止下列行为：
（一）擅自占用、挖掘城市道路；
（二）履带车、铁轮车或者超重、超高、超长的车辆擅自在城市道路上行驶；
（三）擅自进行对城市道路有损害的各种作业；
（四）向路面排放污水、倾倒垃圾废物及冰雪；
（五）擅自在桥梁或路灯设施上悬挂标语、广告或其他挂浮物；
（六）其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_5263dfcf94ea_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5263dfcf94ea_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5263dfcf94ea_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5263dfcf94ea_9, and_assoc]
example : (check_5263dfcf94ea_9 false false false false false false, check_5263dfcf94ea_9 false false false false false true, check_5263dfcf94ea_9 true false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文
第十九条　违反本条例第十一条和第十四条第（三）、
（四）、（五）项规定，或者有下列行为之一的，由城市道路行政主管部门责令限期改正，并可处5000元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自挖掘城市道路的；
（二）履带车、铁轮车擅自在城市道路上行驶的；
（三）擅自进行对城市道路有损害的各种作业的；
（四）向路面排放污水、倾倒垃圾废物及冰雪，情节严重的；
（五）其他损害城市道路的。
罚款区间 · 「5000元以上二万元以下罚款」
-/
def check_5263dfcf94ea_19 := inBand 500000 2000000
theorem rule_5263dfcf94ea_19 (fen : Nat) :
    check_5263dfcf94ea_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5263dfcf94ea_19 499999, check_5263dfcf94ea_19 500000, check_5263dfcf94ea_19 2000000, check_5263dfcf94ea_19 2000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第八条　申请从事巡游车经营的企业应当具备下列条件：
（一）具有法人资格；
（二）有符合规定要求的客运车辆或者提供保证投入车辆的承诺书；
（三）有符合规定的技术等管理人员和驾驶员；
（四）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（五）有与经营规模相适应的固定经营场所和停车场地；
（六）依法取得巡游出租汽车经营权；
（七）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事巡游车经营的企业应当具备下列条件：」
-/
def check_1593c14a785c_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_1593c14a785c_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1593c14a785c_8 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_1593c14a785c_8, and_assoc]
example : (check_1593c14a785c_8 true true true true true true true, check_1593c14a785c_8 true true true true true true false, check_1593c14a785c_8 false true true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第九条　投入运营的巡游车车辆应当具备下列条件：
（一）安装客运出租汽车标志灯、消防器材、卫星定位装置、应急报警装置等设施设备，按照规定在醒目位置设置收费标准、企业名称、监督电话、车牌号等监督服务信息；
（二）车辆技术性能符合国家及行业要求，鼓励使用新能源车；
（三）安装经法定计量检定机构检定合格的计程计价设备；
（四）法律、法规、规章规定的其他条件。
全部条件 · 「投入运营的巡游车车辆应当具备下列条件：」
-/
def check_1593c14a785c_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_1593c14a785c_9 (x1 x2 x3 x4 : Bool) :
    check_1593c14a785c_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_1593c14a785c_9, and_assoc]
example : (check_1593c14a785c_9 true true true true, check_1593c14a785c_9 true true true false, check_1593c14a785c_9 false true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十一条　申请从事网约车经营应当具备下列条件：
（一）具有企业法人资格；
（二）在本市有相应服务机构、服务能力；
（三）具备开展网约车经营的互联网平台和与拟开展业务相适应的信息数据交互及处理能力，具备供交通、通信、公安、税务等相关监管部门依法调取查询相关网络数据信息的条件，依法取得线上服务能力认定结果，按照相关规定设置服务器，有符合规定的网络安全管理制度和安全保护技术措施；
（四）使用电子支付的，应当与银行、非银行支付机构签订提供支付结算服务的协议；
（五）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事网约车经营应当具备下列条件：」
-/
def check_1593c14a785c_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_1593c14a785c_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1593c14a785c_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_1593c14a785c_11, and_assoc]
example : (check_1593c14a785c_11 true true true true true true, check_1593c14a785c_11 true true true true true false, check_1593c14a785c_11 false true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十二条　投入运营的网约车车辆应当具备下列条件：
（一）七座及以下乘用车；
（二）安装具有行驶记录功能的车辆卫星定位装置、应急报警装置等设备；
（三）车辆技术性能符合国家及行业要求，鼓励使用新能源车；
（四）车辆使用性质为预约出租客运；
（五）车辆行驶证载明的初次注册日期至申请之日未满六个月；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「投入运营的网约车车辆应当具备下列条件：」
-/
def check_1593c14a785c_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_1593c14a785c_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1593c14a785c_12 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_1593c14a785c_12, and_assoc]
example : (check_1593c14a785c_12 true true true true true true, check_1593c14a785c_12 true true true true true false, check_1593c14a785c_12 false true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十三条　客运出租汽车驾驶员应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内没有记满十二分记录；
（二）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无酒后驾驶记录；
（三）符合国务院交通运输主管部门规定的年龄要求；
（四）经市交通运输主管部门从业资格考试合格，取得从业资格证；
（五）办理从业资格注册手续；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「客运出租汽车驾驶员应当符合下列条件：」
-/
def check_1593c14a785c_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_1593c14a785c_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1593c14a785c_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_1593c14a785c_13, and_assoc]
example : (check_1593c14a785c_13 true true true true true true, check_1593c14a785c_13 true true true true true false, check_1593c14a785c_13 false true true true true true) =
    (true, false, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十九条　客运出租汽车运营过程中有下列情形之一的，乘客有权拒绝支付费用：
（一）巡游车驾驶员不按照规定使用计程计价设备，或者计程计价设备发生故障后继续运营的；
（二）巡游车驾驶员不按照规定出具发票的；
（三）巡游车驾驶员拒绝收取现金的；
（四）驾驶员未经乘客同意另载他人的；
（五）驾驶员因自身或者车辆原因，不能将乘客送达目的地的；
（六）网约车驾驶员诱导乘客取消线上订单、进行线下交易的；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「客运出租汽车运营过程中有下列情形之一的，乘客有权拒绝支付费用：」
-/
def check_1593c14a785c_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1593c14a785c_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1593c14a785c_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1593c14a785c_19, and_assoc]
example : (check_1593c14a785c_19 false false false false false false false, check_1593c14a785c_19 false false false false false false true, check_1593c14a785c_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二十二条　市、区（县）交通运输主管部门应当建立投诉举报制度，公开投诉电话、通信地址，接受投诉和社会监督。受理的投诉，应当自受理之日起十日内办结；情况复杂的，应当在三十日内办结。
日数余量 · 「自受理之日起十日内」
-/
def check_1593c14a785c_22 := remaining .day 10
theorem rule_1593c14a785c_22 (used : Nat) :
    (∃ r : Int, check_1593c14a785c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1593c14a785c_22 .day 9, check_1593c14a785c_22 .day 10, check_1593c14a785c_22 .day 11, check_1593c14a785c_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二十六条　未取得巡游车道路运输证、网络预约出租汽车运输证，从事客运出租汽车经营活动的，由市交通运输主管部门扣押其车辆，处三千元以上一万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_1593c14a785c_26 := inBand 300000 1000000
theorem rule_1593c14a785c_26 (fen : Nat) :
    check_1593c14a785c_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_1593c14a785c_26 299999, check_1593c14a785c_26 300000, check_1593c14a785c_26 1000000, check_1593c14a785c_26 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二十七条　客运出租汽车经营者未按照本条例规定安装设施设备、设置营运标志，设施设备无法正常使用的；或者驾驶员未按照规定使用设施设备的，由市交通运输主管部门责令改正，处两百元以上五百元以下罚款。
罚款区间 · 「两百元以上五百元以下罚款」
-/
def check_1593c14a785c_27 := inBand 20000 50000
theorem rule_1593c14a785c_27 (fen : Nat) :
    check_1593c14a785c_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1593c14a785c_27 19999, check_1593c14a785c_27 20000, check_1593c14a785c_27 50000, check_1593c14a785c_27 50001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二十八条　第三方网络聚合平台违反本条例规定，接入未取得网约车经营许可的企业的，由市交通运输主管部门责令停止违法行为，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1593c14a785c_28 := inBand 1000000 3000000
theorem rule_1593c14a785c_28 (fen : Nat) :
    check_1593c14a785c_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1593c14a785c_28 999999, check_1593c14a785c_28 1000000, check_1593c14a785c_28 3000000, check_1593c14a785c_28 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文
第二十三条　违反本条例规定，居家养老服务组织及其从业人员侵害老年人合法权益，造成居家老年人人身伤害或者财产损失的，依法承担民事责任；情节严重的，由民政部门对居家养老服务组织处以二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8bd8b17d80c3_23 := inBand 200000 1000000
theorem rule_8bd8b17d80c3_23 (fen : Nat) :
    check_8bd8b17d80c3_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8bd8b17d80c3_23 199999, check_8bd8b17d80c3_23 200000, check_8bd8b17d80c3_23 1000000, check_8bd8b17d80c3_23 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十二条　违反本条例规定，建设单位有下列行为之一的，由市建设行政主管部门责令改正，并处二十万元以上五十万元以下的罚款：
（一）明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工的；
（二）明示或者暗示施工单位使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的；
（三）采购不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的；
（四）使用列入禁止使用目录的技术、工艺、材料和设备的。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，由市建设行政主管部门责令改正，并处二十万元以上五十万元以下的罚款：」
-/
def check_fcff33f0bec0_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fcff33f0bec0_32 (x1 x2 x3 x4 : Bool) :
    check_fcff33f0bec0_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fcff33f0bec0_32, and_assoc]
example : (check_fcff33f0bec0_32 false false false false, check_fcff33f0bec0_32 false false false true, check_fcff33f0bec0_32 true false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十三条　违反本条例规定，设计单位未按照民用建筑节能强制性标准进行设计，或者使用列入禁止使用目录的技术、工艺、材料和设备的，由市建设行政主管部门责令改正，并处十万元以上三十万元以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_fcff33f0bec0_33 := inBand 10000000 30000000
theorem rule_fcff33f0bec0_33 (fen : Nat) :
    check_fcff33f0bec0_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fcff33f0bec0_33 9999999, check_fcff33f0bec0_33 10000000, check_fcff33f0bec0_33 30000000, check_fcff33f0bec0_33 30000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十四条　违反本条例规定，施工单位未取得建筑节能工程相应资质证书承揽工程的，由市建设行政主管部门予以取缔，并处民用建筑项目合同价款百分之二以上百分之四以下的罚款；有违法所得的，予以没收。
施工单位未按照民用建筑节能强制性标准进行施工的，由市建设行政主管部门责令改正，并处民用建筑项目合同价款百分之二以上百分之四以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
施工单位不履行保修义务或者拖延履行保修义务的，由市建设行政主管部门责令改正，并处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_fcff33f0bec0_34 := inBand 10000000 20000000
theorem rule_fcff33f0bec0_34 (fen : Nat) :
    check_fcff33f0bec0_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fcff33f0bec0_34 9999999, check_fcff33f0bec0_34 10000000, check_fcff33f0bec0_34 20000000, check_fcff33f0bec0_34 20000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十五条　违反本条例规定，工程监理单位有下列行为之一的，由市建设行政主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）未按照民用建筑节能强制性标准实施监理的；
（二）墙体、屋面的保温工程施工时，未采取旁站、巡视和平行检验等形式实施监理的。
对不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备，按照符合施工图设计文件要求签字的，依照《建设工程质量管理条例》第六十七条的规定处罚。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_fcff33f0bec0_35 := inBand 10000000 30000000
theorem rule_fcff33f0bec0_35 (fen : Nat) :
    check_fcff33f0bec0_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fcff33f0bec0_35 9999999, check_fcff33f0bec0_35 10000000, check_fcff33f0bec0_35 30000000, check_fcff33f0bec0_35 30000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十六条　房地产开发企业违反本条例第十四条规定的，由市建设行政主管部门责令限期改正，逾期不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_fcff33f0bec0_36 := inBand 3000000 5000000
theorem rule_fcff33f0bec0_36 (fen : Nat) :
    check_fcff33f0bec0_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_fcff33f0bec0_36 2999999, check_fcff33f0bec0_36 3000000, check_fcff33f0bec0_36 5000000, check_fcff33f0bec0_36 5000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十七条　从事民用建筑节能咨询、评估、检测、施工图审查等服务的机构提供虚假信息的，由市建设行政主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fcff33f0bec0_37 := inBand 5000000 10000000
theorem rule_fcff33f0bec0_37 (fen : Nat) :
    check_fcff33f0bec0_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fcff33f0bec0_37 4999999, check_fcff33f0bec0_37 5000000, check_fcff33f0bec0_37 10000000, check_fcff33f0bec0_37 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十八条　违反本条例规定，未经依法认定的建筑节能产品用于民用建筑节能项目的，由市建筑节能管理机构没收建筑节能产品和违法所得，可以并处5000元以上三万元以下的罚款。
罚款区间 · 「5000元以上三万元以下的罚款」
-/
def check_fcff33f0bec0_38 := inBand 500000 3000000
theorem rule_fcff33f0bec0_38 (fen : Nat) :
    check_fcff33f0bec0_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fcff33f0bec0_38 499999, check_fcff33f0bec0_38 500000, check_fcff33f0bec0_38 3000000, check_fcff33f0bec0_38 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第三十九条　违反本条例规定，生产实心粘土砖的，由建设行政主管部门提请本级人民政府依法取缔，没收违法所得。
使用实心粘土砖的，由市建筑节能管理机构责令限期改正；逾期不改正的，按实心粘土砖使用量，处以每立方米30元以上50元以下的罚款。
罚款区间 · 「30元以上50元以下的罚款」
-/
def check_fcff33f0bec0_39 := inBand 3000 5000
theorem rule_fcff33f0bec0_39 (fen : Nat) :
    check_fcff33f0bec0_39 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_fcff33f0bec0_39 2999, check_fcff33f0bec0_39 3000, check_fcff33f0bec0_39 5000, check_fcff33f0bec0_39 5001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第十二条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志的；
（二）影响市政公用设施、交通安全设施、消防安全设施、交通标志正常使用或者妨碍车辆和行人通行的；
（三）妨碍他人生产经营或者影响居民生活、影响他人对建（构）筑物使用权益的；
（四）利用违章建筑、危险房屋及其他可能危及公共安全的建（构）筑物和设施的；
（五）国家机关、学校、文物保护单位、名胜风景点的建筑控制地带；
（六）利用树木、占用绿地或影响园林景观的；
（七）市人民政府禁止设置户外广告设施的其他区域。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_b8a3b682fcd5_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b8a3b682fcd5_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b8a3b682fcd5_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b8a3b682fcd5_12, and_assoc]
example : (check_b8a3b682fcd5_12 false false false false false false false, check_b8a3b682fcd5_12 false false false false false false true, check_b8a3b682fcd5_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文
第二十八条　行政管理部门年度行政检查工作计划应当在上年度十一月三十日前报同级人民政府法制机构，人民政府法制机构应当按照合法、精简的原则进行审核和协调，并在十二月三十日以前批复行政管理部门。
行政管理部门需要对年度行政检查工作计划进行调整的，应当报同级人民政府法制机构，人民政府法制机构应当自收到报告之日起十日内予以批复。
行政管理部门应当按照批复的年度行政检查工作计划组织实施。
日数余量 · 「自收到报告之日起十日内」
-/
def check_55bb1cc815a9_28 := remaining .day 10
theorem rule_55bb1cc815a9_28 (used : Nat) :
    (∃ r : Int, check_55bb1cc815a9_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_55bb1cc815a9_28 .day 9, check_55bb1cc815a9_28 .day 10, check_55bb1cc815a9_28 .day 11, check_55bb1cc815a9_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文
第二十九条　因举报实施的行政检查，行政执法人员应当持有本部门负责人签发的检查批准文书，并在检查结束后五日内报同级人民政府法制机构备案。
日数余量 · 「五日内」
-/
def check_55bb1cc815a9_29 := remaining .day 5
theorem rule_55bb1cc815a9_29 (used : Nat) :
    (∃ r : Int, check_55bb1cc815a9_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_55bb1cc815a9_29 .day 4, check_55bb1cc815a9_29 .day 5, check_55bb1cc815a9_29 .day 6, check_55bb1cc815a9_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文
第六十条　违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）对投资者和企业索取的书面信息资料拒不提供的；
（二）以开会、学习等理由影响办公时效的；
（三）对咨询人的咨询不接待、不答复的；
（四）对符合法定条件的审批办证申请不予受理的；
（五）申请人提交申请材料不齐全或者不符合法定形式，不一次书面告知申请人应当补正的全部内容的；
（六）对审批办证作出不予批准的决定未书面说明理由的；
（七）在受理、审查、决定审批办证申请过程中，未向申请人履行法定告知义务的；
（八）不按时参加联合审批和现场联合踏勘或者不反馈意见的；
（九）政务信息公开内容涉及国家秘密、商业秘密的。
任一情形 · 「违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_55bb1cc815a9_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_55bb1cc815a9_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_55bb1cc815a9_60 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_55bb1cc815a9_60, and_assoc]
example : (check_55bb1cc815a9_60 false false false false false false false false false, check_55bb1cc815a9_60 false false false false false false false false true, check_55bb1cc815a9_60 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十条　违反本条例第十一条规定，开发建设单位未按照批准的机动车停车场设计方案施工的，由市城市管理委员会责令限期改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3d742c8d7643_30 := inBand 5000000 10000000
theorem rule_3d742c8d7643_30 (fen : Nat) :
    check_3d742c8d7643_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3d742c8d7643_30 4999999, check_3d742c8d7643_30 5000000, check_3d742c8d7643_30 10000000, check_3d742c8d7643_30 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十一条　违反本条例第十三条规定，擅自改变停车场用途或者将停车泊位改作他用的，由市城市管理委员会责令限期改正，并处以每个停车泊位一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_3d742c8d7643_31 := inBand 1000000 2000000
theorem rule_3d742c8d7643_31 (fen : Nat) :
    check_3d742c8d7643_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3d742c8d7643_31 999999, check_3d742c8d7643_31 1000000, check_3d742c8d7643_31 2000000, check_3d742c8d7643_31 2000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十二条　违反本条例第十四条规定，未经批准擅自利用待建土地、自用场地开办临时公共停车场的，由市城市管理委员会责令限期改正，并处以三万元以上五万元以下罚款，没收其违法所得。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_3d742c8d7643_32 := inBand 3000000 5000000
theorem rule_3d742c8d7643_32 (fen : Nat) :
    check_3d742c8d7643_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_3d742c8d7643_32 2999999, check_3d742c8d7643_32 3000000, check_3d742c8d7643_32 5000000, check_3d742c8d7643_32 5000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十三条　公共停车场管理者违反本条例第十七条第(一)、（二）、（五）项规定之一的，道路临时停车泊位管理者违反本条例第二十九条第（一）、（四）项规定之一的，由市城市管理委员责令限期改正;
逾期不改正的，处以500元以上1000元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_3d742c8d7643_33 := inBand 50000 100000
theorem rule_3d742c8d7643_33 (fen : Nat) :
    check_3d742c8d7643_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3d742c8d7643_33 49999, check_3d742c8d7643_33 50000, check_3d742c8d7643_33 100000, check_3d742c8d7643_33 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十四条　违反本条例第十八条规定，未按照规定办理停车场备案登记手续的，由市城市管理委员会责令限期改正;
逾期不改正的，处以3000元以上5000元以下罚款。
罚款区间 · 「3000元以上5000元以下罚款」
-/
def check_3d742c8d7643_34 := inBand 300000 500000
theorem rule_3d742c8d7643_34 (fen : Nat) :
    check_3d742c8d7643_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_3d742c8d7643_34 299999, check_3d742c8d7643_34 300000, check_3d742c8d7643_34 500000, check_3d742c8d7643_34 500001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十五条　违反本条例第二十七条规定，擅自占用城市道路设置临时停车泊位的，由市城市管理委员会责令改正，并处以3000元以上一万元以下罚款，没收其违法所得。
罚款区间 · 「3000元以上一万元以下罚款」
-/
def check_3d742c8d7643_35 := inBand 300000 1000000
theorem rule_3d742c8d7643_35 (fen : Nat) :
    check_3d742c8d7643_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_3d742c8d7643_35 299999, check_3d742c8d7643_35 300000, check_3d742c8d7643_35 1000000, check_3d742c8d7643_35 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第三十九条　本条例自2012年2月1日起施行。
施行日 · 「本条例自2012年2月1日起施行。」
-/
def check_3d742c8d7643_39 := reached 20120201
theorem rule_3d742c8d7643_39 (d : Nat) (h : check_3d742c8d7643_39 d) (later : Nat) (le : d ≤ later) :
    check_3d742c8d7643_39 later := reached_later h le
example : ¬ check_3d742c8d7643_39 20120131 ∧ check_3d742c8d7643_39 20120201 := by
  unfold check_3d742c8d7643_39 reached
  decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文
第二十九条　违反本条例规定，伪造机动车、非道路移动机械排放检验结果或者出具虚假排放检验报告的，由环境保护行政主管部门没收违法所得，并处十万元以上五十万元以下的罚款，情节严重的，由负责资质认定的部门取消检验资格。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_bb0aee8de5a2_29 := inBand 10000000 50000000
theorem rule_bb0aee8de5a2_29 (fen : Nat) :
    check_bb0aee8de5a2_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bb0aee8de5a2_29 9999999, check_bb0aee8de5a2_29 10000000, check_bb0aee8de5a2_29 50000000, check_bb0aee8de5a2_29 50000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文
第三十二条　非道路移动机械所有人或者使用人违反本条例规定，有下列行为之一的，由环境保护及相关行业行政主管部门责令改正，处五千元罚款：
（一）使用排放不合格的非道路移动机械的；
（二）未按照规定加装、更换污染控制装置的；
（三）在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的。
任一情形 · 「非道路移动机械所有人或者使用人违反本条例规定，有下列行为之一的，由环境保护及相关行业行政主管部门责令改正，处五千元罚款：」
-/
def check_bb0aee8de5a2_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bb0aee8de5a2_32 (x1 x2 x3 : Bool) :
    check_bb0aee8de5a2_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bb0aee8de5a2_32, and_assoc]
example : (check_bb0aee8de5a2_32 false false false, check_bb0aee8de5a2_32 false false true, check_bb0aee8de5a2_32 true false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文
第二十二条　有下列行为之一的，由水行政主管部门依法责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款：
（一）未经批准擅自取水的；
（二）未依照批准的取水许可规定条件取水的；
前款第(二)项情节严重的，吊销其取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d381e2ed950a_22 := inBand 2000000 10000000
theorem rule_d381e2ed950a_22 (fen : Nat) :
    check_d381e2ed950a_22 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d381e2ed950a_22 1999999, check_d381e2ed950a_22 2000000, check_d381e2ed950a_22 10000000, check_d381e2ed950a_22 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文
第三十一条　违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处警告或者五百元以下罚款；拒不改正的，对经营性单位和个人处两千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款：
（一）在公共门厅、疏散通道、楼梯间、安全出口、消防车通道等公共区域停放电动摩托车、电动自行车、放置蓄电池或者为电动摩托车、电动自行车、蓄电池充电；
（二）携带电动摩托车、电动自行车及其蓄电池进入电梯轿厢；
（三）违反用电安全要求私拉电线和插座给电动摩托车、电动自行车或者蓄电池充电。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_1750f1c76530_31 := inBand 200000 1000000
theorem rule_1750f1c76530_31 (fen : Nat) :
    check_1750f1c76530_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1750f1c76530_31 199999, check_1750f1c76530_31 200000, check_1750f1c76530_31 1000000, check_1750f1c76530_31 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第十条　物业管理区域内，已交付使用的新建物业有下列情形之一的，应当召开首次业主大会会议：
（一）专有部分交付的建筑面积达到建筑物总面积的百分之五十以上且业主入住率达到百分之五十以上的；
（二）自首位业主入住之日起满两年且业主入住率达到百分之二十五以上的。
任一情形 · 「物业管理区域内，已交付使用的新建物业有下列情形之一的，应当召开首次业主大会会议：」
-/
def check_5a700e25ed78_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5a700e25ed78_10 (x1 x2 : Bool) :
    check_5a700e25ed78_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5a700e25ed78_10]
example : (check_5a700e25ed78_10 false false, check_5a700e25ed78_10 false true, check_5a700e25ed78_10 true false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第十二条　街道办事处或者乡镇人民政府应当在收到筹备业主大会书面申请之日起六十日内，负责组织、指导成立首次业主大会会议筹备组。筹备组应当自组成之日起九十日内完成筹备工作，组织召开首次业主大会会议。
日数余量 · 「六十日内」
-/
def check_5a700e25ed78_12 := remaining .day 60
theorem rule_5a700e25ed78_12 (used : Nat) :
    (∃ r : Int, check_5a700e25ed78_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5a700e25ed78_12 .day 59, check_5a700e25ed78_12 .day 60, check_5a700e25ed78_12 .day 61, check_5a700e25ed78_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第二十条　业主委员会委员有下列情况之一的，由业主委员会三分之一以上委员或者持有百分之二十以上投票权数的业主提议，业主大会或者业主委员会根据业主大会的授权，可以决定是否终止其委员资格：
（一）以书面方式提出辞职请求的；
（二）不履行委员职责的；
（三）利用委员资格谋取私利的；
（四）拒不履行业主义务的；
（五）侵害他人合法权益的；
（六）因其他原因不宜担任业主委员会委员的。
业主委员会委员资格终止的，应当自终止之日起三日内将所保管的档案资料、印章及其他应当移交的财物，移交给业主委员会；不及时移交的，社区居民委员会应当协调督促其移交，拒不移交的，物业所在地公安机关应当予以协助。
日数余量 · 「自终止之日起三日内」
-/
def check_5a700e25ed78_20 := remaining .day 3
theorem rule_5a700e25ed78_20 (used : Nat) :
    (∃ r : Int, check_5a700e25ed78_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5a700e25ed78_20 .day 2, check_5a700e25ed78_20 .day 3, check_5a700e25ed78_20 .day 4, check_5a700e25ed78_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第二十九条　业主委员会应当与业主大会选聘或者续聘的物业服务企业签订物业服务合同。
物业服务企业应当于合同签订之日起十五日内将物业服务合同报区（县）房产行政管理部门和街道办事处或者乡镇人民政府备案。
日数余量 · 「十五日内」
-/
def check_5a700e25ed78_29 := remaining .day 15
theorem rule_5a700e25ed78_29 (used : Nat) :
    (∃ r : Int, check_5a700e25ed78_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5a700e25ed78_29 .day 14, check_5a700e25ed78_29 .day 15, check_5a700e25ed78_29 .day 16, check_5a700e25ed78_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第三十五条　物业服务合同期限届满业主大会决定选聘新的物业服务企业或者物业服务合同依法解除的，原物业服务企业应当在物业服务合同终止之日起三十日内履行下列交接义务，并撤出物业管理区域：
（一）移交物业共用部分；
（二）移交本条例第二十六条第一款规定的相关资料；
（三）移交物业服务期间形成的物业和设施设备使用、维护保养和定期检验等技术资料，运行、维护保养记录；
（四）结清预收、代收的有关费用；
（五）法律、法规、规章规定和物业服务合同约定的其他事项。
日数余量 · 「三十日内」
-/
def check_5a700e25ed78_35 := remaining .day 30
theorem rule_5a700e25ed78_35 (used : Nat) :
    (∃ r : Int, check_5a700e25ed78_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5a700e25ed78_35 .day 29, check_5a700e25ed78_35 .day 30, check_5a700e25ed78_35 .day 31, check_5a700e25ed78_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第四十二条　在物业管理区域内禁止下列行为：
（一）损坏房屋承重结构、主体结构，破坏房屋外貌的；
（二）占用、损坏建筑物共有部分、共用设施设备及相关场地，擅自移装建筑物共用设施设备；
（三）违章搭建、私设摊位，在非指定位置倾倒或抛弃垃圾、杂物；
（四）违反有关规定堆放易燃、易爆、剧毒、放射性物品，排放恶臭气体、有毒有害物质，发出超标噪声；
（五）违反有关规定饲养宠物及家禽家畜；
（六）利用物业从事危害公共利益和侵害他人合法权益的活动；
（七）法律、法规、管理规约禁止的其他行为。
禁止行为 · 「在物业管理区域内禁止下列行为：」
-/
def check_5a700e25ed78_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5a700e25ed78_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5a700e25ed78_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5a700e25ed78_42, and_assoc]
example : (check_5a700e25ed78_42 false false false false false false false, check_5a700e25ed78_42 false false false false false false true, check_5a700e25ed78_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第五十九条　违反本条例规定，开发建设单位擅自处分属于业主的物业共有部分、共用设施设备的所有权或者使用权的，由房产行政管理部门处五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5a700e25ed78_59 := inBand 5000000 20000000
theorem rule_5a700e25ed78_59 (fen : Nat) :
    check_5a700e25ed78_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5a700e25ed78_59 4999999, check_5a700e25ed78_59 5000000, check_5a700e25ed78_59 20000000, check_5a700e25ed78_59 20000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第六十条　违反本条例规定，开发建设单位在物业管理区域内不按照规定配置必要的物业管理用房的，由房产行政管理部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5a700e25ed78_60 := inBand 10000000 50000000
theorem rule_5a700e25ed78_60 (fen : Nat) :
    check_5a700e25ed78_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5a700e25ed78_60 9999999, check_5a700e25ed78_60 10000000, check_5a700e25ed78_60 50000000, check_5a700e25ed78_60 50000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第六十一条　违反本条例规定，未经业主大会同意，物业服务企业擅自改变物业管理用房的用途的，由房产行政管理部门责令限期改正，给予警告，并处一万元以上十万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5a700e25ed78_61 := inBand 1000000 10000000
theorem rule_5a700e25ed78_61 (fen : Nat) :
    check_5a700e25ed78_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5a700e25ed78_61 999999, check_5a700e25ed78_61 1000000, check_5a700e25ed78_61 10000000, check_5a700e25ed78_61 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第六十二条　违反本条例规定，有下列行为之一的，由房产行政管理部门责令限期改正，给予警告，并按照本条第二款的规定处以罚款；所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用：
（一）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途的；
（二）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的；
（三）擅自利用物业共用部位、共用设施设备进行经营的。
个人有前款规定行为之一的，处3000元以上一万元以下的罚款;单位有前款规定行为之一的，处五万元以上二十万元以下的罚款。
罚款区间 · 「3000元以上一万元以下的罚款」
-/
def check_5a700e25ed78_62 := inBand 300000 1000000
theorem rule_5a700e25ed78_62 (fen : Nat) :
    check_5a700e25ed78_62 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_5a700e25ed78_62 299999, check_5a700e25ed78_62 300000, check_5a700e25ed78_62 1000000, check_5a700e25ed78_62 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第六十三条　违反本条例第四十五条规定，擅自改变住宅使用性质的，由规划行政主管部门责令限期改正，逾期不改正的，并处以2000元以上三万元以下罚款。
罚款区间 · 「2000元以上三万元以下罚款」
-/
def check_5a700e25ed78_63 := inBand 200000 3000000
theorem rule_5a700e25ed78_63 (fen : Nat) :
    check_5a700e25ed78_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_5a700e25ed78_63 199999, check_5a700e25ed78_63 200000, check_5a700e25ed78_63 3000000, check_5a700e25ed78_63 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第三十七条　对违反本条例规定，擅自改变用水性质的用水户，由水行政部门责令限期改正，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6ecc7719b904_37 := inBand 100000 1000000
theorem rule_6ecc7719b904_37 (fen : Nat) :
    check_6ecc7719b904_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6ecc7719b904_37 99999, check_6ecc7719b904_37 100000, check_6ecc7719b904_37 1000000, check_6ecc7719b904_37 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第三十八条　违反本条例规定，非居民生活用水户擅自停止使用已有节约用水设施，或者未按照规定进行水平衡测试的，由水行政部门责令限期改正，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_6ecc7719b904_38 := inBand 1000000 2000000
theorem rule_6ecc7719b904_38 (fen : Nat) :
    check_6ecc7719b904_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_6ecc7719b904_38 999999, check_6ecc7719b904_38 1000000, check_6ecc7719b904_38 2000000, check_6ecc7719b904_38 2000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第三十九条　公共供水管网漏损率未达到规定标准的，由水行政部门责令限期改正；逾期不改正的，处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_6ecc7719b904_39 := inBand 500000 2000000
theorem rule_6ecc7719b904_39 (fen : Nat) :
    check_6ecc7719b904_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6ecc7719b904_39 499999, check_6ecc7719b904_39 500000, check_6ecc7719b904_39 2000000, check_6ecc7719b904_39 2000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第四十条　违反本条例规定，建设项目的节水设施没有建成或者没有达到国家规定要求，擅自投入使用的，由水行政部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ecc7719b904_40 := inBand 5000000 10000000
theorem rule_6ecc7719b904_40 (fen : Nat) :
    check_6ecc7719b904_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ecc7719b904_40 4999999, check_6ecc7719b904_40 5000000, check_6ecc7719b904_40 10000000, check_6ecc7719b904_40 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第四十一条　违反本条例规定，有下列行为之一的，由水行政部门责令限期改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款：
（一）以水为原料生产纯净水、矿泉水、饮料等产品的工业企业，原料水的利用率未达到国家有关标准的；
（二）餐饮、宾馆、水上娱乐、洗浴、高尔夫球场、滑雪场、游泳馆、洗车等服务业，未采用低耗水、循环用水等节水技术、设备或者设施的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6ecc7719b904_41 := inBand 500000 2000000
theorem rule_6ecc7719b904_41 (fen : Nat) :
    check_6ecc7719b904_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6ecc7719b904_41 499999, check_6ecc7719b904_41 500000, check_6ecc7719b904_41 2000000, check_6ecc7719b904_41 2000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第四十五条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_6ecc7719b904_45 := reached 20190901
theorem rule_6ecc7719b904_45 (d : Nat) (h : check_6ecc7719b904_45 d) (later : Nat) (le : d ≤ later) :
    check_6ecc7719b904_45 later := reached_later h le
example : ¬ check_6ecc7719b904_45 20190831 ∧ check_6ecc7719b904_45 20190901 := by
  unfold check_6ecc7719b904_45 reached
  decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文
第十九条　城市轨道交通经营单位应当为乘客提供安全、便捷、优质的客运服务，履行下列职责：
（一）建立公众监督机制，公布监督电话，接受公众对运营安全和服务的投诉和建议，自受理投诉之日起七个工作日内作出答复；
（二）合理配置岗位工作人员，维护车站和列车内秩序，及时有序疏导客流；
（三）合理设置人工售票窗口、自动售票检票设备，提供规范、便捷的售票检票服务；
（四）提供乘客遗失物招领服务，及时发布遗失物招领信息，并依法处理无人认领的遗失物；
（五）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在车厢内设置专座；
（六）建立公共卫生管理制度，落实卫生管理和污染防治措施；合理配置急救药箱及体外自动除颤仪等设备；
（七）其他依法应当履行的职责。
城市轨道交通经营单位应当向社会公布运营服务质量承诺，报市交通运输主管部门备案，并定期报告履行情况。
工作日数余量 · 「自受理投诉之日起七个工作日内」
-/
def check_5c8ff840c3c6_19 := remaining .workday 7
theorem rule_5c8ff840c3c6_19 (used : Nat) :
    (∃ r : Int, check_5c8ff840c3c6_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5c8ff840c3c6_19 .workday 6, check_5c8ff840c3c6_19 .workday 7, check_5c8ff840c3c6_19 .workday 8, check_5c8ff840c3c6_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文
第三十三条　违反本条例第十六条规定，作业单位未征得城市轨道交通经营单位同意进行作业、未制定和落实安全防护方案、未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患的，由市住房和城乡建设、交通运输主管部门按照各自职责，责令改正，暂时停止作业，可以处五万元以下的罚款；拒不改正的，责令停止作业，并处五万元以上二十万元以下的罚款；造成城市轨道交通设施损坏或者影响运营安全的，并处二十万元以上一百万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5c8ff840c3c6_33 := inBand 5000000 20000000
theorem rule_5c8ff840c3c6_33 (fen : Nat) :
    check_5c8ff840c3c6_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5c8ff840c3c6_33 4999999, check_5c8ff840c3c6_33 5000000, check_5c8ff840c3c6_33 20000000, check_5c8ff840c3c6_33 20000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文
第十九条　驾驶机动车有下列情形之一的，由公安机关交通管理部门处以200元罚款,并采取措施进行教育：
（一）违反限行、禁行规定的；
（二）逆向行驶的；
（三）违反交通信号灯指示通行的；
（四）违反交通禁停标志的；
（五）进入导向车道，未按规定行驶的；
（六）故意遮挡、污损或者不按规定安装机动车号牌的；
（七）遇有前方车辆停车排队等候或者缓慢行驶时，穿插等候车
辆的；
（八）在一个记分周期内累计记满12分，仍驾驶机动车的。
任一情形 · 「驾驶机动车有下列情形之一的，由公安机关交通管理部门处以200元罚款,并采取措施进行教育：」
-/
def check_3be8499e9693_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3be8499e9693_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3be8499e9693_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3be8499e9693_19, and_assoc]
example : (check_3be8499e9693_19 false false false false false false false false, check_3be8499e9693_19 false false false false false false false true, check_3be8499e9693_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文
第二十条　故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的，由公安机关交通管理部门处以200元以上2000元以下罚款，并责令改正。造成危害后果构成犯罪的，依法追究刑事责任。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_3be8499e9693_20 := inBand 20000 200000
theorem rule_3be8499e9693_20 (fen : Nat) :
    check_3be8499e9693_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3be8499e9693_20 19999, check_3be8499e9693_20 20000, check_3be8499e9693_20 200000, check_3be8499e9693_20 200001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第二十五条　违反本条例第十四条规定，邮政企业、快递企业额外收取用户费用、损害用户权益的，由市邮政管理机构对邮政企业、快递企业处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_eb4dafc7cff9_25 := inBand 100000 1000000
theorem rule_eb4dafc7cff9_25 (fen : Nat) :
    check_eb4dafc7cff9_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_eb4dafc7cff9_25 99999, check_eb4dafc7cff9_25 100000, check_eb4dafc7cff9_25 1000000, check_eb4dafc7cff9_25 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第二十六条　违反本条例第十五条规定的，由市邮政管理机构对邮政企业、快递企业处一千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_eb4dafc7cff9_26 := inBand 100000 1000000
theorem rule_eb4dafc7cff9_26 (fen : Nat) :
    check_eb4dafc7cff9_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_eb4dafc7cff9_26 99999, check_eb4dafc7cff9_26 100000, check_eb4dafc7cff9_26 1000000, check_eb4dafc7cff9_26 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第三十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_eb4dafc7cff9_30 := reached 20200101
theorem rule_eb4dafc7cff9_30 (d : Nat) (h : check_eb4dafc7cff9_30 d) (later : Nat) (le : d ≤ later) :
    check_eb4dafc7cff9_30 later := reached_later h le
example : ¬ check_eb4dafc7cff9_30 20191231 ∧ check_eb4dafc7cff9_30 20200101 := by
  unfold check_eb4dafc7cff9_30 reached
  decide

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文
第二十九条　违反本条例规定，侵占、损毁或者擅自移动雷电监测和预警设施、防雷装置的，或者危害雷电监测的探测环境的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处一千元以上一万元以下罚款；情节严重的，可以并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4dbf274a3075_29 := inBand 100000 1000000
theorem rule_4dbf274a3075_29 (fen : Nat) :
    check_4dbf274a3075_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4dbf274a3075_29 99999, check_4dbf274a3075_29 100000, check_4dbf274a3075_29 1000000, check_4dbf274a3075_29 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
