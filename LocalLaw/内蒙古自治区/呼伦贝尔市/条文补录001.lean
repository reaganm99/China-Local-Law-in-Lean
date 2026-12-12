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

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文
第十七条　违反本条例规定，有下列行为之一的单位和个人，由保护区管理机构责令其停止违法行为，并处罚款，可以查封、扣押有关设施、设备、物品；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未经批准进入核心区的，处以500元以上1000元以下的罚款；
（二）未经批准进入缓冲区的，处以300元以上500元以下的罚款；
（三）未经批准进入实验区的，处以100元以上300元以下的罚款；
（四）经批准进入保护区，不遵守有关规定或者不服从保护区管理机构管理的，处以100元以上500元以下的罚款；
（五）在保护区内从事科学研究、教学实习、标本采集等活动不按规定提交成果副本的，处以1000元以上5000元以下的罚款；
（六）擅自移动或者破坏保护区界标、标牌及其他设施、设备的，处以500元以上2000以下的罚款；
（七）在保护区的核心区和缓冲区内建设生产设施，在实验区内建设污染环境、破坏资源或者景观的生产设施的，责令限期拆除，恢复原状，并处以违法生产设施造价一倍的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_f3c4a32e9515_17 := inBand 50000 100000
theorem rule_f3c4a32e9515_17 (fen : Nat) :
    check_f3c4a32e9515_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f3c4a32e9515_17 49999, check_f3c4a32e9515_17 50000, check_f3c4a32e9515_17 100000, check_f3c4a32e9515_17 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第六十六条　违反本条例规定，有下列行为之一的，由苏木乡镇人民政府、街道办事处给予警告，责令限期改正；逾期不改正的，对单位处200元以上500元以下罚款，对个人处100元以下罚款；造成损失的，依法承担赔偿责任：
（一）在道路、建（构）筑物、树木及其他设施上擅自涂写、刻画和张贴广告、墙报、标语和海报等宣传品；
（二）占用道路、广场等公共场地堆放物料；
（三）侵占损毁公共绿地、广场、道路及其配套设施等；
（四）在垃圾收集容器内焚烧秸秆、树叶等废弃物。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_23f7c63f326b_66 := inBand 20000 50000
theorem rule_23f7c63f326b_66 (fen : Nat) :
    check_23f7c63f326b_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_23f7c63f326b_66 19999, check_23f7c63f326b_66 20000, check_23f7c63f326b_66 50000, check_23f7c63f326b_66 50001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第六十八条　违反本条例规定，将城镇生活垃圾、建筑垃圾向指定场所以外的乡村转移、倾倒、填埋或者跨旗(市、区)行政区域倾倒、填埋的，由相关主管部门责令停止违法行为，限期清除；逾期不清除的，处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_23f7c63f326b_68 := inBand 500000 5000000
theorem rule_23f7c63f326b_68 (fen : Nat) :
    check_23f7c63f326b_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_23f7c63f326b_68 499999, check_23f7c63f326b_68 500000, check_23f7c63f326b_68 5000000, check_23f7c63f326b_68 5000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第六十九条　违反本条例规定，损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物的，由相关主管部门责令改正，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，处2万元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_23f7c63f326b_69 := inBand 2000000 5000000
theorem rule_23f7c63f326b_69 (fen : Nat) :
    check_23f7c63f326b_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_23f7c63f326b_69 1999999, check_23f7c63f326b_69 2000000, check_23f7c63f326b_69 5000000, check_23f7c63f326b_69 5000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第七十条　违反本条例规定，乱堆乱放秸杆的，由苏木乡镇人民政府、街道办事处给予警告，责令限期改正；逾期不改正的，对单位处200元以上500元以下罚款，对个人处100元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_23f7c63f326b_70 := inBand 20000 50000
theorem rule_23f7c63f326b_70 (fen : Nat) :
    check_23f7c63f326b_70 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_23f7c63f326b_70 19999, check_23f7c63f326b_70 20000, check_23f7c63f326b_70 50000, check_23f7c63f326b_70 50001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第七十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_23f7c63f326b_72 := reached 20230501
theorem rule_23f7c63f326b_72 (d : Nat) (h : check_23f7c63f326b_72 d) (later : Nat) (le : d ≤ later) :
    check_23f7c63f326b_72 later := reached_later h le
example : ¬ check_23f7c63f326b_72 20230430 ∧ check_23f7c63f326b_72 20230501 := by
  unfold check_23f7c63f326b_72 reached
  decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文
第四十八条　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
法制工作委员会应当在地方性法规表决通过后三十日内将报请批准的书面报告、地方性法规文本及其说明和有关资料，报送自治区人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_84393de6381b_48 := remaining .day 30
theorem rule_84393de6381b_48 (used : Nat) :
    (∃ r : Int, check_84393de6381b_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_84393de6381b_48 .day 29, check_84393de6381b_48 .day 30, check_84393de6381b_48 .day 31, check_84393de6381b_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第十五条　市、旗（市、区）人民政府住房和城乡建设主管部门会同同级文物主管部门对拟确定的历史建筑提出审查意见，报市、旗（市、区）人民政府确定并予以公布。历史建筑公布后30日内，市、旗（市、区）人民政府住房和城乡建设主管部门应当逐级上报自治区住房和城乡建设主管部门备案。
历史建筑的普查、申报、确定和公布的具体办法，由市人民政府住房和城乡建设主管部门制定。
日数余量 · 「30日内」
-/
def check_52afc730ab25_15 := remaining .day 30
theorem rule_52afc730ab25_15 (used : Nat) :
    (∃ r : Int, check_52afc730ab25_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52afc730ab25_15 .day 29, check_52afc730ab25_15 .day 30, check_52afc730ab25_15 .day 31, check_52afc730ab25_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第十七条　经确定公布的历史建筑不得擅自调整、撤销。因不可抗力导致历史建筑灭失或者损毁，确已失去保护意义，或者因情况发生重大变化需要调整、撤销的，应当由市、旗（市、区）人民政府住房和城乡建设主管部门会同同级文物主管部门提出意见，报同级人民政府批准。
市、旗（市、区）人民政府批准前应当予以公示。批准后30日内，市、旗（市、区）人民政府住房和城乡建设主管部门应当逐级上报自治区人民政府住房和城乡建设主管部门备案。
日数余量 · 「30日内」
-/
def check_52afc730ab25_17 := remaining .day 30
theorem rule_52afc730ab25_17 (used : Nat) :
    (∃ r : Int, check_52afc730ab25_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52afc730ab25_17 .day 29, check_52afc730ab25_17 .day 30, check_52afc730ab25_17 .day 31, check_52afc730ab25_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第三十条　禁止下列危害历史建筑的行为：
（一）损坏或者擅自迁移、拆除历史建筑；
（二）擅自拆卸历史建筑构件；
（三）未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质；
（四）在历史建筑上刻划、涂污；
（五）擅自设置、移动、涂改或者损毁历史建筑保护标志；
（六）其他破坏历史建筑安全和风貌的行为。
禁止行为 · 「禁止下列危害历史建筑的行为：」
-/
def check_52afc730ab25_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52afc730ab25_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52afc730ab25_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52afc730ab25_30, and_assoc]
example : (check_52afc730ab25_30 false false false false false false, check_52afc730ab25_30 false false false false false true, check_52afc730ab25_30 true false false false false false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第三十四条　违反本条例规定，擅自拆卸历史建筑构件的，由住房和城乡建设主管部门或者城市管理综合执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处5万元以上10万元以下罚款，对个人并处1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_52afc730ab25_34 := inBand 5000000 10000000
theorem rule_52afc730ab25_34 (fen : Nat) :
    check_52afc730ab25_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_52afc730ab25_34 4999999, check_52afc730ab25_34 5000000, check_52afc730ab25_34 10000000, check_52afc730ab25_34 10000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第三十五条　违反本条例规定，擅自设置、移动、涂改或者损毁历史建筑保护标志的，由住房和城乡建设主管部门或者城市管理综合执法部门责令限期改正；逾期不改正的，对单位处1万元以上5万元以下罚款，对个人处1000元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_52afc730ab25_35 := inBand 1000000 5000000
theorem rule_52afc730ab25_35 (fen : Nat) :
    check_52afc730ab25_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_52afc730ab25_35 999999, check_52afc730ab25_35 1000000, check_52afc730ab25_35 5000000, check_52afc730ab25_35 5000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第三十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_52afc730ab25_37 := reached 20250301
theorem rule_52afc730ab25_37 (d : Nat) (h : check_52afc730ab25_37 d) (later : Nat) (le : d ≤ later) :
    check_52afc730ab25_37 later := reached_later h le
example : ¬ check_52afc730ab25_37 20250228 ∧ check_52afc730ab25_37 20250301 := by
  unfold check_52afc730ab25_37 reached
  decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第十三条　实行养犬登记制度，未经登记，任何单位和个人不得饲养犬只。
养犬人自取得犬类免疫证明之日起三十日内，应当持居民身份证明与居住证明或者单位营业执照，并携带农牧部门指定机构开具的犬类免疫证或者免疫牌，携犬只到所在地旗（市区）公安机关指定的养犬登记服务机构办理信息登记。
公安机关收到养犬登记申请材料后应当当场进行审核，符合条件的，予以登记并发放养犬登记证和犬牌；不符合条件的，不予登记并说明理由。
日数余量 · 「自取得犬类免疫证明之日起三十日内」
-/
def check_3802efd37c2e_13 := remaining .day 30
theorem rule_3802efd37c2e_13 (used : Nat) :
    (∃ r : Int, check_3802efd37c2e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3802efd37c2e_13 .day 29, check_3802efd37c2e_13 .day 30, check_3802efd37c2e_13 .day 31, check_3802efd37c2e_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第二十三条　犬只收容中心应当对收留的犬只建立信息档案。对佩戴犬牌的流浪犬只，应当在三日内通知养犬人认领；无法通知或者未佩戴犬牌的，自被收容之日起三十日内无人认领的，视为无主犬只，由犬只收容中心收养。
支持相关行业协会和动物保护组织等社会团体、动物诊疗机构和爱心人士参与犬只的收留领养等救助活动。
对送交、没收以及无人认领的犬只，犬只收容中心可以为其
寻找领养人或者依法采取其他方式进行处理。
日数余量 · 「三日内」
-/
def check_3802efd37c2e_23 := remaining .day 3
theorem rule_3802efd37c2e_23 (used : Nat) :
    (∃ r : Int, check_3802efd37c2e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3802efd37c2e_23 .day 2, check_3802efd37c2e_23 .day 3, check_3802efd37c2e_23 .day 4, check_3802efd37c2e_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第二十七条　违反本条例第十三条第一款规定，未经登记饲养犬只的，由公安机关责令限期登记；逾期未登记的，对单位处1000元以上5000元以下罚款，对个人处500元以上1000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_3802efd37c2e_27 := inBand 100000 500000
theorem rule_3802efd37c2e_27 (fen : Nat) :
    check_3802efd37c2e_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3802efd37c2e_27 99999, check_3802efd37c2e_27 100000, check_3802efd37c2e_27 500000, check_3802efd37c2e_27 500001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第二十八条　违反本条例第十四条第三款、第十五条、第二十条第三款规定，有下列行为之一的，由公安机关责令改正，并处1000元以上3000元以下罚款；拒不改正的，没收犬只：
（一）居民饲养烈性犬、大型犬的；
（二）单位违反规定饲养护卫犬的；
（三）遗弃、虐待犬只或者组织、参与斗犬的。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_3802efd37c2e_28 := inBand 100000 300000
theorem rule_3802efd37c2e_28 (fen : Nat) :
    check_3802efd37c2e_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3802efd37c2e_28 99999, check_3802efd37c2e_28 100000, check_3802efd37c2e_28 300000, check_3802efd37c2e_28 300001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第二十九条　违反本条例第十七条第一款规定，养犬人未为犬只接种狂犬病疫苗的，由农牧部门责令限期改正；拒不改正的，处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_3802efd37c2e_29 := inBand 20000 100000
theorem rule_3802efd37c2e_29 (fen : Nat) :
    check_3802efd37c2e_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3802efd37c2e_29 19999, check_3802efd37c2e_29 20000, check_3802efd37c2e_29 100000, check_3802efd37c2e_29 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第三十条　违反本条例第十八条第二项至四项、第十九条第二项、第三项、第二十二条规定，有下列行为之一的，由城市管理执法部门责令改正；拒不改正的，可以扣押犬只，并处200元以上1000元以下罚款：
（一）携犬外出未佩戴犬牌的；
（二）携犬外出未主动避让行人的；
（三）乘坐电梯或者在人员密集场所，未为犬只佩戴嘴套，未将犬只装入犬袋、犬笼或者怀抱的；
（四）携犬进入候车厅、候机室、图书馆、博物馆、纪念馆、体育场馆、广场、饭店、商店、游乐场、影剧院、洗浴等公共场所的；
（五）携犬乘坐除出租车以外的公共交通工具的；
（六）自行掩埋或者丢弃犬只尸体未进行无害化处理的。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_3802efd37c2e_30 := inBand 20000 100000
theorem rule_3802efd37c2e_30 (fen : Nat) :
    check_3802efd37c2e_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3802efd37c2e_30 19999, check_3802efd37c2e_30 20000, check_3802efd37c2e_30 100000, check_3802efd37c2e_30 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第三十一条　违反本条例第十八条第一项、第五项规定，有下列行为之一的，由城市管理执法部门责令改正，并处200元罚款：
（一）携犬外出未使用牵引带（绳）牵领或者牵引带（绳）超过1.5米的；
（二）未即时清除犬只粪便的。
任一情形 · 「违反本条例第十八条第一项、第五项规定，有下列行为之一的，由城市管理执法部门责令改正，并处200元罚款：」
-/
def check_3802efd37c2e_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3802efd37c2e_31 (x1 x2 : Bool) :
    check_3802efd37c2e_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3802efd37c2e_31]
example : (check_3802efd37c2e_31 false false, check_3802efd37c2e_31 false true, check_3802efd37c2e_31 true false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第三十二条　违反本条例第十九条第一项规定，携犬进入从事公务活动的机关、医院、学校、幼儿园等场所的，由公安机关责令改正；拒不改正的，扣押犬只，并处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_3802efd37c2e_32 := inBand 50000 100000
theorem rule_3802efd37c2e_32 (fen : Nat) :
    check_3802efd37c2e_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3802efd37c2e_32 49999, check_3802efd37c2e_32 50000, check_3802efd37c2e_32 100000, check_3802efd37c2e_32 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第三十三条　违反本条例第二十条规定，有下列行为之一的，由公安机关处警告；警告后不改正的，处200元以上500元以下罚款。
（一）占用公共楼道等共有区域养犬的；
（二）犬吠影响他人正常生活且未采取有效措施制止的。
驱使或者放任犬只恐吓、伤害他人的，按照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_3802efd37c2e_33 := inBand 20000 50000
theorem rule_3802efd37c2e_33 (fen : Nat) :
    check_3802efd37c2e_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3802efd37c2e_33 19999, check_3802efd37c2e_33 20000, check_3802efd37c2e_33 50000, check_3802efd37c2e_33 50001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第三十四条　违反本条例第二十四条第二款规定，未取得动物诊疗许可证从事犬只诊疗活动的，由农牧部门责令停止诊疗活动，没收违法所得；违法所得在3万元以上的，并处违法所得一倍以上三倍以下罚款；违法所得1万元以上不足3万元的，并处1万元以上3万元以下罚款；没有违法所得或者违法所得不足1万元的，并处3000元以上1万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_3802efd37c2e_34 := inBand 1000000 3000000
theorem rule_3802efd37c2e_34 (fen : Nat) :
    check_3802efd37c2e_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3802efd37c2e_34 999999, check_3802efd37c2e_34 1000000, check_3802efd37c2e_34 3000000, check_3802efd37c2e_34 3000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十三条　违反本条例规定，有下列行为之一的，按照下列规定处罚：
（一）在城市建成区范围内饲养猪、羊、牛、马、兔、鸡、鸭、鹅、食用鸽等家畜家禽的，责令限期处理；逾期未处理的，予以没收，可以处100元以上1000元以下罚款；
（二）公共绿地作业单位未及时清除作业所产生的枝叶、泥土的，处500元以上2000元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定处罚：」
-/
def check_9b3e344dd748_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9b3e344dd748_43 (x1 x2 : Bool) :
    check_9b3e344dd748_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9b3e344dd748_43]
example : (check_9b3e344dd748_43 false false, check_9b3e344dd748_43 false true, check_9b3e344dd748_43 true false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十四条　违反本条例规定，有下列行为之一的，责令改正或者拆除；拒不改正或者拒不拆除的，处100元以上1000元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）在临街建（构）筑物门前、窗外、墙外、阳台、屋顶，安装、吊挂、堆放有碍市容物品；
（二）在临街各种护栏、电线杆、围墙等处晾晒衣物或者吊挂有碍市容物品；
（三）擅自在街道两侧和桥梁、人行天桥、地下通道、广场等公共场所（地）开展设摊经营、生产加工、兜售物品、劳务交易等活动；
（四）九座以上客车、中大型货运机动车以及工程机械设备碾压步道板；
（五）擅自在店外经营、作业以及展示商品或者摆放物品。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_9b3e344dd748_44 := inBand 10000 100000
theorem rule_9b3e344dd748_44 (fen : Nat) :
    check_9b3e344dd748_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9b3e344dd748_44 9999, check_9b3e344dd748_44 10000, check_9b3e344dd748_44 100000, check_9b3e344dd748_44 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十五条　违反本条例规定，广告牌、宣传牌、标识牌、门店招牌、霓虹灯、灯箱、电子显示屏（牌）、画廊等户外广告的画面污损、字体残缺、灯光显示不完整的，责令改正；逾期不改正的，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_9b3e344dd748_45 := inBand 50000 100000
theorem rule_9b3e344dd748_45 (fen : Nat) :
    check_9b3e344dd748_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9b3e344dd748_45 49999, check_9b3e344dd748_45 50000, check_9b3e344dd748_45 100000, check_9b3e344dd748_45 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十六条　违反本条例规定，在建（构）筑物、市政设施以及地面上乱喷涂、乱刻画、乱张贴的，责令清除，处200元以上1000元以下罚款；在街道和公共场所（地）散发商业广告影响环境卫生的，对实施者予以警告，责令改正，可以处500元以下罚款；对组织实施的单位和个人可以处3000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_9b3e344dd748_46 := inBand 20000 100000
theorem rule_9b3e344dd748_46 (fen : Nat) :
    check_9b3e344dd748_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9b3e344dd748_46 19999, check_9b3e344dd748_46 20000, check_9b3e344dd748_46 100000, check_9b3e344dd748_46 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十七条　违反本条例规定，有下列行为之一的，按照下列规定处罚：
（一）破坏或者擅自占用、拆除垃圾收集、转运等设施或者改变其功能、用途的，责令恢复原状，属于经营行为的处5000元以上1万元以下罚款，属于非经营行为的处500元以上1000元以下罚款；
（二）擅自改变公共停车场用途或者停止使用的，予以警告，责令限期改正；逾期不改正的，处5000元以上1万元以下罚款；
（三）损坏和擅自拆除、迁移、改动停车设施的，责令立即停止违法行为，限期改正，处500元以上2000元以下罚款；
（四）在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，带泥运行的，责令改正，处200元以上500元以下罚款；
（五）擅自设置地桩、地锁等障碍物的，责令限期改正，处200元罚款；
（六）非机动车未按照规定的地点停放的，责令改正，可以处10元以上50元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定处罚：」
-/
def check_9b3e344dd748_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9b3e344dd748_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9b3e344dd748_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9b3e344dd748_47, and_assoc]
example : (check_9b3e344dd748_47 false false false false false false, check_9b3e344dd748_47 false false false false false true, check_9b3e344dd748_47 true false false false false false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十八条　违反本条例规定，有下列行为之一的，责令限期清除；逾期未清除或者未达到清除标准的，处200元以上1000元以下罚款：
（一）责任人未按照时限、标准清扫、清运积雪；
（二）责任人在公交车停靠站、绿地等公共区域内堆放积雪；
（三）责任人未将积雪清运到指定地点随意倾倒；
（四）向道路两侧堆放的积雪上倾倒垃圾、污物或者向生活垃圾容器中倾倒积雪；
（五）给水、排水、供热管道溢水未及时处理造成路面结冰，责任单位未在二十四小时内清除。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_9b3e344dd748_48 := inBand 20000 100000
theorem rule_9b3e344dd748_48 (fen : Nat) :
    check_9b3e344dd748_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9b3e344dd748_48 19999, check_9b3e344dd748_48 20000, check_9b3e344dd748_48 100000, check_9b3e344dd748_48 100001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文
第三十二条　禁止下列损坏绿地及绿化设施的行为：
（一）损毁草坪树篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果；
（二）在树木上钉栓、悬挂易致树木损坏的重物等；
（三）擅自在绿地内摆摊设点；
（四）擅自在绿地内设置商业广告、行驶车辆或者在绿地内非停车区域停车；
（五）在绿地内种植农作物、放养家禽家畜；
（六）在绿地内取土、采石、用火、填埋物品、堆放杂物；
（七）擅自在绿地内搭建建筑物或者构筑物；
（八）在树木旁、树穴内或者绿地内倾倒、排放垃圾、渣土、水泥、沥青、污水、污油、含有融雪剂的残雪等影响植物生长的物质；
（九）损坏滴灌、微灌等绿化设施和坐凳、雕塑、护栏等绿化附属设施；
（十）未按照有关技术规范和标准截除树木主干、去除树冠；
（十一）其他损坏绿地及绿化设施的行为。
禁止行为 · 「禁止下列损坏绿地及绿化设施的行为：」
-/
def check_716b915a4f5e_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_716b915a4f5e_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_716b915a4f5e_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_716b915a4f5e_32, and_assoc]
example : (check_716b915a4f5e_32 false false false false false false false false false false false, check_716b915a4f5e_32 false false false false false false false false false false true, check_716b915a4f5e_32 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文
第十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_d0747b4b4e1d_18 := reached 20241201
theorem rule_d0747b4b4e1d_18 (d : Nat) (h : check_d0747b4b4e1d_18 d) (later : Nat) (le : d ≤ later) :
    check_d0747b4b4e1d_18 later := reached_later h le
example : ¬ check_d0747b4b4e1d_18 20241130 ∧ check_d0747b4b4e1d_18 20241201 := by
  unfold check_d0747b4b4e1d_18 reached
  decide

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文
第十八条　禁止下列毁坏樟子松及其生存环境的行为：
（一）刻划、钉钉、攀爬、折枝、挖根、剥损树皮，缠绕、悬挂重物或者以树干为支撑物；
（二）在樟子松及其生存环境保护范围内开垦、放牧、毁苗、挖坑取土，非保护性填土、取水、烧火、采石取沙；
（三）擅自在樟子松及其生存环境保护范围内铺设非通透性硬化地面、铺设管线、架设电线等；
（四）倾倒污水垃圾、堆放或者倾倒易燃易爆和有毒有害物品；
（五）擅自移动或者毁坏樟子松古树保护设施和标志；
（六）擅自迁移樟子松古树；
（七）盗伐、盗挖、滥伐、滥挖樟子松；
（八）其他毁坏樟子松及其生存环境的行为。
禁止行为 · 「禁止下列毁坏樟子松及其生存环境的行为：」
-/
def check_4df1c9f4b6f0_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4df1c9f4b6f0_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4df1c9f4b6f0_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4df1c9f4b6f0_18, and_assoc]
example : (check_4df1c9f4b6f0_18 false false false false false false false false, check_4df1c9f4b6f0_18 false false false false false false false true, check_4df1c9f4b6f0_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文
第二十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_4df1c9f4b6f0_23 := reached 20230901
theorem rule_4df1c9f4b6f0_23 (d : Nat) (h : check_4df1c9f4b6f0_23 d) (later : Nat) (le : d ≤ later) :
    check_4df1c9f4b6f0_23 later := reached_later h le
example : ¬ check_4df1c9f4b6f0_23 20230831 ∧ check_4df1c9f4b6f0_23 20230901 := by
  unfold check_4df1c9f4b6f0_23 reached
  decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第十三条　电梯安装、改造、重大修理完成并经监督检验合格后三十日内，电梯施工单位应当将钥匙、相关技术资料和文件等移交给电梯所有权人或者其使用单位。电梯使用单位应当将其存入电梯安全技术档案。
电梯施工单位应当在交付使用前采取措施保障电梯安全。
日数余量 · 「三十日内」
-/
def check_cfd7fc1dd184_13 := remaining .day 30
theorem rule_cfd7fc1dd184_13 (used : Nat) :
    (∃ r : Int, check_cfd7fc1dd184_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cfd7fc1dd184_13 .day 29, check_cfd7fc1dd184_13 .day 30, check_cfd7fc1dd184_13 .day 31, check_cfd7fc1dd184_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第十六条　电梯使用单位应当履行下列安全管理责任：
（一）依法办理电梯使用登记、变更登记、注销手续；
（二）在电梯轿厢内显著位置张贴有效的特种设备使用标志、安全注意事项、警示标志、检验有效期、应急救援电话等，其中自动扶梯、自动人行道的紧急制停按钮应当以明示方式告知；
（三）按照规定设置电梯安全管理机构或者配备电梯安全管理人员；
（四）制定日常巡查、定期报检、安全培训、意外事件或者事故的应急专项预案与应急救援演练等安全管理制度，落实安全管理责任；
（五）建立电梯安全技术档案；使用单位发生变更的，应当及时移交档案；
（六）委托依法取得相应许可的单位进行维护保养，不得出现无维护保养单位的情形；对维护保养作业进行现场监督和签字确认，配合做好现场安全工作，并将确认资料纳入电梯安全技术档案；更换电梯维护保养单位的，在新维护保养合同生效后十五日内到原登记机关办理变更手续；
（七）按照规定向检验、检测机构提出定期检验、检测的要求，及时整改检验、检测中发现的问题和隐患，对检验、检测活动进行现场监督和确认，配合做好现场安全工作，并将确认资料纳入电梯安全技术档案；
（八）在电梯内安装电子广告设施的，不得影响电梯使用安全；
（九）对电梯使用情况进行日常检查，发现不安全乘坐电梯行为的，及时制止；
（十）对运载建筑材料、建筑垃圾等可能影响电梯使用安全的，采取安全防护技术措施或者安排人员进行现场管理；
（十一）保证电梯应急照明正常有效，紧急报警装置与电梯使用单位的安全管理机构或者安全管理人员能够有效应答紧急呼救；
（十二）发现电梯出现故障、发生异常情况，或者接到电梯维护保养单位、检验、检测机构事故隐患报告的，应当及时进行全面检查，事故隐患消除前，应当停止电梯使用，做好警戒工作，故障排除后方可继续使用；电梯需要停止运行超过二十四小时的，应当公告停止运行的原因和所需时间；
（十三）法律、法规和安全技术规范规定的其他安全管理责任。
日数余量 · 「十五日内」
-/
def check_cfd7fc1dd184_16 := remaining .day 15
theorem rule_cfd7fc1dd184_16 (used : Nat) :
    (∃ r : Int, check_cfd7fc1dd184_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cfd7fc1dd184_16 .day 14, check_cfd7fc1dd184_16 .day 15, check_cfd7fc1dd184_16 .day 16, check_cfd7fc1dd184_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十二条　从事电梯维护保养工作的单位应当取得许可，符合法律、法规和安全技术规范的规定，在许可范围内开展工作，对其维护保养的电梯安全性能负责。
在业务所在地首次开展电梯维护保养工作前，电梯维护保养单位应当将单位名称、负责人、资质范围、办公场所、配备的作业人员、仪器设备、应急救援电话号码等信息向旗（市、区）人民政府市场监督管理部门备案。信息发生变更的，应当自变更之日起十日内报原备案部门办理变更手续。
日数余量 · 「自变更之日起十日内」
-/
def check_cfd7fc1dd184_22 := remaining .day 10
theorem rule_cfd7fc1dd184_22 (used : Nat) :
    (∃ r : Int, check_cfd7fc1dd184_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cfd7fc1dd184_22 .day 9, check_cfd7fc1dd184_22 .day 10, check_cfd7fc1dd184_22 .day 11, check_cfd7fc1dd184_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十七条　电梯拟停用一年以上或者电梯停用超过一次检验、检测周期的，电梯使用单位应当封存电梯并且设置警示标志，落实必要的防护措施，在停用之日起三十日内到原登记机构办理停用备案手续。启用已经停用的电梯，应当到原登记机构重新办理使用手续；停用一年以上的电梯重新启用前，应当进行定期检验，检验合格后，办理启用手续。
电梯经安全评估认定为报废的，电梯使用单位应当依法报废电梯，并向原登记机关办理注销手续。报废的电梯不得转让、销售或者再使用。
日数余量 · 「三十日内」
-/
def check_cfd7fc1dd184_27 := remaining .day 30
theorem rule_cfd7fc1dd184_27 (used : Nat) :
    (∃ r : Int, check_cfd7fc1dd184_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cfd7fc1dd184_27 .day 29, check_cfd7fc1dd184_27 .day 30, check_cfd7fc1dd184_27 .day 31, check_cfd7fc1dd184_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十八条　电梯安全评估机构应当按照约定出具评估报告，并在出具评估报告之日起三个工作日内，向办理使用登记的市场监督管理部门报送评估结果。
电梯安全评估机构不得出具虚假的评估结果。
工作日数余量 · 「三个工作日内」
-/
def check_cfd7fc1dd184_28 := remaining .workday 3
theorem rule_cfd7fc1dd184_28 (used : Nat) :
    (∃ r : Int, check_cfd7fc1dd184_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cfd7fc1dd184_28 .workday 2, check_cfd7fc1dd184_28 .workday 3, check_cfd7fc1dd184_28 .workday 4, check_cfd7fc1dd184_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第四十条　违反本条例规定，电梯使用单位未委托依法取得相应许可的单位进行维护保养的，由市、旗（市、区）人民政府市场监督管理部门责令限期改正；逾期未改正的，责令停止使用有关电梯，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_cfd7fc1dd184_40 := inBand 1000000 5000000
theorem rule_cfd7fc1dd184_40 (fen : Nat) :
    check_cfd7fc1dd184_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cfd7fc1dd184_40 999999, check_cfd7fc1dd184_40 1000000, check_cfd7fc1dd184_40 5000000, check_cfd7fc1dd184_40 5000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第四十一条　违反本条例规定，电梯使用单位使用未经检测的电梯，或者未及时整改检测中发现的问题和隐患的，由市、旗（市、区）人民政府市场监督管理部门责令限期改正；逾期未改正的，责令停止使用有关电梯，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_cfd7fc1dd184_41 := inBand 1000000 10000000
theorem rule_cfd7fc1dd184_41 (fen : Nat) :
    check_cfd7fc1dd184_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cfd7fc1dd184_41 999999, check_cfd7fc1dd184_41 1000000, check_cfd7fc1dd184_41 10000000, check_cfd7fc1dd184_41 10000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第四十二条　违反本条例规定，电梯生产、经营、使用、维护保养等单位通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养的，由市、旗（市、区）人民政府市场监督管理部门责令停止违法行为，处1万元以上10万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_cfd7fc1dd184_42 := inBand 1000000 10000000
theorem rule_cfd7fc1dd184_42 (fen : Nat) :
    check_cfd7fc1dd184_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cfd7fc1dd184_42 999999, check_cfd7fc1dd184_42 1000000, check_cfd7fc1dd184_42 10000000, check_cfd7fc1dd184_42 10000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文
第四十一条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_9440267c77ff_41 := reached 20240701
theorem rule_9440267c77ff_41 (d : Nat) (h : check_9440267c77ff_41 d) (later : Nat) (le : d ≤ later) :
    check_9440267c77ff_41 later := reached_later h le
example : ¬ check_9440267c77ff_41 20240630 ∧ check_9440267c77ff_41 20240701 := by
  unfold check_9440267c77ff_41 reached
  decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第十三条　在集中式饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建生物发酵、冶炼、炼焦、炼油、化工、制药、印染等对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）堆放、倾倒和填埋垃圾、粪便、工业废渣、放射性物品、有毒有害废弃物等固体废物；
（三）从事可能严重影响集中式饮用水水源水量和水质的矿产勘查、开采活动；
（四）丢弃农药、农药包装物或者清洗施药器械；
（五）法律、法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在集中式饮用水水源准保护区内，禁止下列行为：」
-/
def check_0e6a442b04a8_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e6a442b04a8_13 (x1 x2 x3 x4 x5 : Bool) :
    check_0e6a442b04a8_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e6a442b04a8_13, and_assoc]
example : (check_0e6a442b04a8_13 false false false false false, check_0e6a442b04a8_13 false false false false true, check_0e6a442b04a8_13 true false false false false) =
    (false, true, true) := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第三十一条　违反本条例第十四条第四项规定，在集中式饮用水水源二级保护区，从事挖沙、取土、采石、非合理化养殖、灌溉等其他可能造成水土流失的活动的，由生态环境主管部门会同相关部门责令停止违法行为，没收非法所得，并处1万元以上10万元以下的罚款。
违反本条例第十四条第五项规定，在集中式饮用水水源一级保护区、二级保护区内从事与集中式饮用水供水无关的勘查、开采等活动的，由生态环境主管部门责令停止违法行为、恢复原貌，没收违法所得，并处10万元以上50万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_0e6a442b04a8_31 := inBand 1000000 10000000
theorem rule_0e6a442b04a8_31 (fen : Nat) :
    check_0e6a442b04a8_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0e6a442b04a8_31 999999, check_0e6a442b04a8_31 1000000, check_0e6a442b04a8_31 10000000, check_0e6a442b04a8_31 10000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第二十五条　有下列情形之一的，经市、旗（市、区）人民政府文化主管部门核实后，取消其非物质文化遗产代表性传承人资格，并予以公布：
（一）丧失中华人民共和国国籍；
（二）采取弄虚作假等不正当手段取得资格；
（三）无正当理由不履行传承义务，累计两次考核评估不合格；
（四）常年居住本市行政管辖区域外，连续两年无法在本市正常履行传承义务；
（五）故意以歪曲、贬损等方式使用非物质文化遗产；
（六）违反法律法规或者违背社会公德，造成重大不良社会影响；
（七）其他具有应当取消非物质文化遗产代表性传承人资格的情形。
任一情形 · 「有下列情形之一的，经市、旗（市、区）人民政府文化主管部门核实后，取消其非物质文化遗产代表性传承人资格，并予以公布：」
-/
def check_091e3df74af0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_091e3df74af0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_091e3df74af0_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_091e3df74af0_25, and_assoc]
example : (check_091e3df74af0_25 false false false false false false false, check_091e3df74af0_25 false false false false false false true, check_091e3df74af0_25 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
