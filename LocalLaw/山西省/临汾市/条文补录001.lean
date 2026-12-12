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

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文
第二十五条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_b331c9de7f92_25 := reached 20210101
theorem rule_b331c9de7f92_25 (d : Nat) (h : check_b331c9de7f92_25 d) (later : Nat) (le : d ≤ later) :
    check_b331c9de7f92_25 later := reached_later h le
example : ¬ check_b331c9de7f92_25 20201231 ∧ check_b331c9de7f92_25 20210101 := by
  unfold check_b331c9de7f92_25 reached
  decide

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文
第二十六条　违反本办法规定，承建方有下列行为之一的，由县（市、区）住房和城乡建设主管部门责令停止设计或者施工、限期改正，对个人可以并处五百元以上一千元以下罚款，对设计、施工、监理单位可以并处二千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未取得相应资质承揽农村房屋设计、施工业务的；
（二）无图施工、未按设计图纸施工或者擅自修改设计图纸施工的；
（三）不按照有关技术规定施工的；
（四）使用不符合工程质量要求的建筑材料和建筑构件的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_78ea5423b7fe_26 := inBand 50000 100000
theorem rule_78ea5423b7fe_26 (fen : Nat) :
    check_78ea5423b7fe_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_78ea5423b7fe_26 49999, check_78ea5423b7fe_26 50000, check_78ea5423b7fe_26 100000, check_78ea5423b7fe_26 100001) =
    (false, true, true, false) := by decide

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文
第二十八条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_78ea5423b7fe_28 := reached 20210101
theorem rule_78ea5423b7fe_28 (d : Nat) (h : check_78ea5423b7fe_28 d) (later : Nat) (le : d ≤ later) :
    check_78ea5423b7fe_28 later := reached_later h le
example : ¬ check_78ea5423b7fe_28 20201231 ∧ check_78ea5423b7fe_28 20210101 := by
  unfold check_78ea5423b7fe_28 reached
  decide

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文
第十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_0cf21354c052_16 := reached 20220301
theorem rule_0cf21354c052_16 (d : Nat) (h : check_0cf21354c052_16 d) (later : Nat) (le : d ≤ later) :
    check_0cf21354c052_16 later := reached_later h le
example : ¬ check_0cf21354c052_16 20220228 ∧ check_0cf21354c052_16 20220301 := by
  unfold check_0cf21354c052_16 reached
  decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第六十三条　市人民代表大会及其常务委员会审议通过的地方性法规，常务委员会应当将报请批准的书面报告、法规文本及其说明在法规通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「十五日内」
-/
def check_832ca0ef4d41_63 := remaining .day 15
theorem rule_832ca0ef4d41_63 (used : Nat) :
    (∃ r : Int, check_832ca0ef4d41_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_832ca0ef4d41_63 .day 14, check_832ca0ef4d41_63 .day 15, check_832ca0ef4d41_63 .day 16, check_832ca0ef4d41_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第六十五条　经批准的法规，应当在常务委员会主任签署公告后五日内，由常务委员会发布公告予以公布。公告和法规文本以及草案说明、审议结果报告等，应当在市人民代表大会常务委员会公报、网站和《临汾日报》上刊载。
发布法规的公告，应当载明该法规的制定机关、批准机关和通过、批准、施行日期。
在常务委员会公报上刊登的法规文本为标准文本。
日数余量 · 「五日内」
-/
def check_832ca0ef4d41_65 := remaining .day 5
theorem rule_832ca0ef4d41_65 (used : Nat) :
    (∃ r : Int, check_832ca0ef4d41_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_832ca0ef4d41_65 .day 4, check_832ca0ef4d41_65 .day 5, check_832ca0ef4d41_65 .day 6, check_832ca0ef4d41_65 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第六十九条　法规有下列情形之一的，由常务委员会解释：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用依据的。
任一情形 · 「法规有下列情形之一的，由常务委员会解释：」
-/
def check_832ca0ef4d41_69 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_832ca0ef4d41_69 (x1 x2 : Bool) :
    check_832ca0ef4d41_69 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_832ca0ef4d41_69]
example : (check_832ca0ef4d41_69 false false, check_832ca0ef4d41_69 false true, check_832ca0ef4d41_69 true false) =
    (false, true, true) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第七十三条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
常务委员会对法规作出的解释，应当在常务委员会通过之日起十日内报请省人民代表大会常务委员会备案。
日数余量 · 「十日内」
-/
def check_832ca0ef4d41_73 := remaining .day 10
theorem rule_832ca0ef4d41_73 (used : Nat) :
    (∃ r : Int, check_832ca0ef4d41_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_832ca0ef4d41_73 .day 9, check_832ca0ef4d41_73 .day 10, check_832ca0ef4d41_73 .day 11, check_832ca0ef4d41_73 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第十三条　犬只狂犬病免疫证、养犬登记证、犬只标识牌损毁、遗失的，养犬人应当自损毁或者遗失之日起十五日内申请补办。
养犬人变更住址、联系方式和身份信息的，应当自变更之日起十五日内向登记机关办理变更登记。
犬只死亡、丢失、转让他人的，养犬人应当在十五日内办理注销登记；犬只受让人应当依照本条例规定在十五日内重新申请养犬登记，取得《养犬登记证》。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_35e55a0b33be_13 := remaining .day 15
theorem rule_35e55a0b33be_13 (used : Nat) :
    (∃ r : Int, check_35e55a0b33be_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_35e55a0b33be_13 .day 14, check_35e55a0b33be_13 .day 15, check_35e55a0b33be_13 .day 16, check_35e55a0b33be_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第二十七条　违反本条例规定，有下列行为之一，由公安机关予以处罚：
（一）未办理养犬登记的，责令限期登记；逾期未登记的，对单位处一千元以上二千元以下罚款，对个人处二百元以上五百元以下罚款；
（二）未按规定办理变更、注销登记手续的，责令限期改正；逾期未改正的，对单位处一千元罚款，对个人处二百元罚款；
（三）个人饲养烈性犬、大型犬的，责令限期改正；拒不改正的，处每只一千元罚款。
任一情形 · 「违反本条例规定，有下列行为之一，由公安机关予以处罚：」
-/
def check_35e55a0b33be_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_35e55a0b33be_27 (x1 x2 x3 : Bool) :
    check_35e55a0b33be_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_35e55a0b33be_27, and_assoc]
example : (check_35e55a0b33be_27 false false false, check_35e55a0b33be_27 false false true, check_35e55a0b33be_27 true false false) =
    (false, true, true) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第二十八条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）占用道路、桥梁、人行天桥、地下通道、公园、广场等公共场所经营犬只的，责令限期改正；拒不改正的，处每只二百元罚款；
（二）携带犬只外出未使用符合要求的牵引带、未佩戴犬只标识牌的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款；
（三）携带犬只外出未即时清理犬只粪便的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款；
（四）不听从管理者或者经营者劝阻，携带犬只进入犬只禁入场所的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：」
-/
def check_35e55a0b33be_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_35e55a0b33be_28 (x1 x2 x3 x4 : Bool) :
    check_35e55a0b33be_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_35e55a0b33be_28, and_assoc]
example : (check_35e55a0b33be_28 false false false false, check_35e55a0b33be_28 false false false true, check_35e55a0b33be_28 true false false false) =
    (false, true, true) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第三十一条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_35e55a0b33be_31 := reached 20260601
theorem rule_35e55a0b33be_31 (d : Nat) (h : check_35e55a0b33be_31 d) (later : Nat) (le : d ≤ later) :
    check_35e55a0b33be_31 later := reached_later h le
example : ¬ check_35e55a0b33be_31 20260531 ∧ check_35e55a0b33be_31 20260601 := by
  unfold check_35e55a0b33be_31 reached
  decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第十七条　运输建筑垃圾的单位应当向市人民政府城市管理主管部门提出申请，获得城市建筑垃圾承运核准后，方可运输。
所在地行政审批主管部门应当自受理单位申请之日起二十个工作日内进行审核。符合条件的，予以核准；不符合条件的，不予核准并书面告知理由。
任何个人或者未经核准的单位不得承运建筑垃圾。
工作日数余量 · 「自受理单位申请之日起二十个工作日内」
-/
def check_c74753939a5b_17 := remaining .workday 20
theorem rule_c74753939a5b_17 (used : Nat) :
    (∃ r : Int, check_c74753939a5b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c74753939a5b_17 .workday 19, check_c74753939a5b_17 .workday 20, check_c74753939a5b_17 .workday 21, check_c74753939a5b_17 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第二十一条　市人民政府城市管理主管部门在接到办理准运证申请后，应当在两个工作日内完成审批，不予审批的应当说明理由。
工作日数余量 · 「两个工作日内」
-/
def check_c74753939a5b_21 := remaining .workday 2
theorem rule_c74753939a5b_21 (used : Nat) :
    (∃ r : Int, check_c74753939a5b_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c74753939a5b_21 .workday 1, check_c74753939a5b_21 .workday 2, check_c74753939a5b_21 .workday 3, check_c74753939a5b_21 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第二十二条　建筑垃圾运输车辆应当具备下列条件：
（一）装配全密闭运输机械装置或者密闭苫盖装置；
（二）安装卫星定位监控装置，统一接入建筑垃圾管理服务信息平台，保持卫星定位监控装置正常运行；
（三）保持统一外观、安装专用标牌、专用顶灯、建筑垃圾运输单位名称、监督部门投诉电话等统一标识；
（四）法律、法规规定的其他条件。
全部条件 · 「建筑垃圾运输车辆应当具备下列条件：」
-/
def check_c74753939a5b_22 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_c74753939a5b_22 (x1 x2 x3 x4 : Bool) :
    check_c74753939a5b_22 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_c74753939a5b_22, and_assoc]
example : (check_c74753939a5b_22 true true true true, check_c74753939a5b_22 true true true false, check_c74753939a5b_22 false true true true) =
    (true, false, false) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第三十二条　建筑垃圾消纳场所运营单位、资源化利用特许经营单位应当具备下列条件：
（一）选址符合国土空间规划，并与区域规划、相关专项规划相衔接，避开水源保护地、风景名胜区、文物保护区等；
（二）经批准的环境影响报告书（表）；
（三）核算建筑垃圾消纳量的相关资料和建筑垃圾现场分类消纳方案；
（四）消纳场地平面图、进场路线图、运营管理方案；
（五）符合规定的摊铺、碾压、除尘、照明等机械和设备，以及排水、消防等设施的设置方案；
（六）符合相关标准的出口道路硬化以及洗车槽、车辆冲洗设备、沉淀池的设置方案；
（七）具有封场绿化、复垦或者平整设计方案；
（八）法律、法规规定的其他条件。
全部条件 · 「建筑垃圾消纳场所运营单位、资源化利用特许经营单位应当具备下列条件：」
-/
def check_c74753939a5b_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_c74753939a5b_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c74753939a5b_32 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_c74753939a5b_32, and_assoc]
example : (check_c74753939a5b_32 true true true true true true true true, check_c74753939a5b_32 true true true true true true true false, check_c74753939a5b_32 false true true true true true true true) =
    (true, false, false) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第三十六条　违反本条例规定，个人、未经核准的单位承运建筑垃圾的，由市人民政府城市管理主管部门责令限期改正，并对单位处五千元以上三万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c74753939a5b_36 := inBand 500000 3000000
theorem rule_c74753939a5b_36 (fen : Nat) :
    check_c74753939a5b_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c74753939a5b_36 499999, check_c74753939a5b_36 500000, check_c74753939a5b_36 3000000, check_c74753939a5b_36 3000001) =
    (false, true, true, false) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第三十七条　违反本条例规定，取得城市建筑垃圾承运核准的建筑垃圾运输单位，有下列情形之一的，由市人民政府城市管理主管部门责令停止违法行为，限期改正，处以罚款，情节严重的，吊销城市建筑垃圾承运核准证：
（一）运输车辆未按规定安装统一标识的，每车处五百元以上一千元以下罚款；
（二）未按照准运证载明的路线、时间运往指定场所的，每车处五百元以上二千元以下罚款；
（三）运输车辆未安装卫星定位监控装置或者卫星定位监控装置不能正常运行的，处一千元以上三千元以下罚款；
（四）未实行分类运输或者与生活垃圾混装运输的，处一千元以上三千元以下罚款。
任一情形 · 「违反本条例规定，取得城市建筑垃圾承运核准的建筑垃圾运输单位，有下列情形之一的，由市人民政府城市管理主管部门责令停止违法行为，限期改正，处以罚款，情节严重的，吊销城市建筑垃圾承运核准证：」
-/
def check_c74753939a5b_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c74753939a5b_37 (x1 x2 x3 x4 : Bool) :
    check_c74753939a5b_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c74753939a5b_37, and_assoc]
example : (check_c74753939a5b_37 false false false false, check_c74753939a5b_37 false false false true, check_c74753939a5b_37 true false false false) =
    (false, true, true) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第三十八条　违反本条例规定，单位、个人擅自设立弃置场受纳建筑垃圾的，由市人民政府城市管理主管部门责令限期将受纳的建筑垃圾转运至核准的消纳场所或资源化利用特许经营场所，并对单位处五千元以上一万元以下罚款，对个人处三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c74753939a5b_38 := inBand 500000 1000000
theorem rule_c74753939a5b_38 (fen : Nat) :
    check_c74753939a5b_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c74753939a5b_38 499999, check_c74753939a5b_38 500000, check_c74753939a5b_38 1000000, check_c74753939a5b_38 1000001) =
    (false, true, true, false) := by decide

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文
第三十一条　违反本条例规定，在已实行城市生活垃圾分类管理的区域，城市生活垃圾分类投放管理责任人未按照分类目录和分类指引设置城市生活垃圾分类投放点、收集容器的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_fd6de7a768f1_31 := inBand 500000 3000000
theorem rule_fd6de7a768f1_31 (fen : Nat) :
    check_fd6de7a768f1_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fd6de7a768f1_31 499999, check_fd6de7a768f1_31 500000, check_fd6de7a768f1_31 3000000, check_fd6de7a768f1_31 3000001) =
    (false, true, true, false) := by decide

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文
第三十二条　违反本条例规定，在已实行城市生活垃圾分类管理的区域，未在指定投放点的收集容器分类投放城市生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_fd6de7a768f1_32 := inBand 5000000 50000000
theorem rule_fd6de7a768f1_32 (fen : Nat) :
    check_fd6de7a768f1_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_fd6de7a768f1_32 4999999, check_fd6de7a768f1_32 5000000, check_fd6de7a768f1_32 50000000, check_fd6de7a768f1_32 50000001) =
    (false, true, true, false) := by decide

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文
第三十三条　违反本条例规定，在已实行城市生活垃圾分类管理的区域，收集、运输单位将已经分类投放的城市生活垃圾混合收集、运输的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；拒不改正的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_fd6de7a768f1_33 := inBand 5000000 50000000
theorem rule_fd6de7a768f1_33 (fen : Nat) :
    check_fd6de7a768f1_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_fd6de7a768f1_33 4999999, check_fd6de7a768f1_33 5000000, check_fd6de7a768f1_33 50000000, check_fd6de7a768f1_33 50000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第十五条　实行排污许可重点管理的单位应当依法安装使用大气污染物排放自动监测设备，与生态环境主管部门监测设备联网，并保证监测设备正常运行。实行排污许可重点管理单位应当按照国家有关规定，向社会公开污染物名称、排放方式、排放浓度和总量等信息。
自动监测设施因故障不能正常运行的，实行排污许可重点管理的单位应当及时向生态环境主管部门报告，并在五日内恢复正常运行。自动监测设施非正常运行期间，实行排污许可重点管理的单位应当采用租借自动监测设施或委托有资质的监测机构进行手工监测等方式对大气污染物排放状况进行监测，并及时报送监测数据。
日数余量 · 「五日内」
-/
def check_d442be7e0010_15 := remaining .day 5
theorem rule_d442be7e0010_15 (used : Nat) :
    (∃ r : Int, check_d442be7e0010_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d442be7e0010_15 .day 4, check_d442be7e0010_15 .day 5, check_d442be7e0010_15 .day 6, check_d442be7e0010_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十二条　违反本条例规定，煤矸石产生单位存放煤矸石，未采取防燃措施的，由生态环境主管部门责令限期改正，并处一万元以上十万元以下的罚款，拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d442be7e0010_62 := inBand 1000000 10000000
theorem rule_d442be7e0010_62 (fen : Nat) :
    check_d442be7e0010_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d442be7e0010_62 999999, check_d442be7e0010_62 1000000, check_d442be7e0010_62 10000000, check_d442be7e0010_62 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十五条　违反本条例规定，钢铁、发电、建材、焦化、有色金属、石油、化工、制药、矿山开采等企业未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_d442be7e0010_65 := inBand 2000000 20000000
theorem rule_d442be7e0010_65 (fen : Nat) :
    check_d442be7e0010_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d442be7e0010_65 1999999, check_d442be7e0010_65 2000000, check_d442be7e0010_65 20000000, check_d442be7e0010_65 20000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十六条　违反本条例规定，畜禽养殖场、养殖小区等场所的经营者未采取措施防止恶臭气体排放的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d442be7e0010_66 := inBand 1000000 10000000
theorem rule_d442be7e0010_66 (fen : Nat) :
    check_d442be7e0010_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d442be7e0010_66 999999, check_d442be7e0010_66 1000000, check_d442be7e0010_66 10000000, check_d442be7e0010_66 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十七条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d442be7e0010_67 := inBand 500000 5000000
theorem rule_d442be7e0010_67 (fen : Nat) :
    check_d442be7e0010_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d442be7e0010_67 499999, check_d442be7e0010_67 500000, check_d442be7e0010_67 5000000, check_d442be7e0010_67 5000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十八条　违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d442be7e0010_68 := inBand 1000000 10000000
theorem rule_d442be7e0010_68 (fen : Nat) :
    check_d442be7e0010_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d442be7e0010_68 999999, check_d442be7e0010_68 1000000, check_d442be7e0010_68 10000000, check_d442be7e0010_68 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第六十九条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由城市管理主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d442be7e0010_69 := inBand 1000000 10000000
theorem rule_d442be7e0010_69 (fen : Nat) :
    check_d442be7e0010_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d442be7e0010_69 999999, check_d442be7e0010_69 1000000, check_d442be7e0010_69 10000000, check_d442be7e0010_69 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第七十条　违反本条例规定，在人口集中地区对树木、花草喷洒剧毒、高毒农药；或者在禁止焚烧的区域和时段露天焚烧秸杆、落叶等产生烟尘污染的物质的，由城市管理主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_d442be7e0010_70 := inBand 50000 200000
theorem rule_d442be7e0010_70 (fen : Nat) :
    check_d442be7e0010_70 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d442be7e0010_70 49999, check_d442be7e0010_70 50000, check_d442be7e0010_70 200000, check_d442be7e0010_70 200001) =
    (false, true, true, false) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第七十一条　违反本条例规定，在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_d442be7e0010_71 := inBand 50000 500000
theorem rule_d442be7e0010_71 (fen : Nat) :
    check_d442be7e0010_71 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d442be7e0010_71 49999, check_d442be7e0010_71 50000, check_d442be7e0010_71 500000, check_d442be7e0010_71 500001) =
    (false, true, true, false) := by decide

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文
第二十六条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_d0f08edf5771_26 := reached 20230701
theorem rule_d0f08edf5771_26 (d : Nat) (h : check_d0f08edf5771_26 d) (later : Nat) (le : d ≤ later) :
    check_d0f08edf5771_26 later := reached_later h le
example : ¬ check_d0f08edf5771_26 20230630 ∧ check_d0f08edf5771_26 20230701 := by
  unfold check_d0f08edf5771_26 reached
  decide

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文
第十八条　违反本规定，施工单位有下列行为之一的，由住房城乡建设行政主管部门或者县级以上人民政府确定的监督管理部门责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治：
（一）未在施工现场边界设置硬质密闭围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘措施的；
（二）未及时清运或者未采用密闭式防尘网遮盖施工现场内堆存的建筑土方、建筑废弃物、工程渣土等散装物料的；
（三）未采取停止施工现场土石方作业或者建（构）筑物拆除施工等重污染天气应急措施的。
任一情形 · 「违反本规定，施工单位有下列行为之一的，由住房城乡建设行政主管部门或者县级以上人民政府确定的监督管理部门责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治：」
-/
def check_d3f127b8f70e_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d3f127b8f70e_18 (x1 x2 x3 : Bool) :
    check_d3f127b8f70e_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d3f127b8f70e_18, and_assoc]
example : (check_d3f127b8f70e_18 false false false, check_d3f127b8f70e_18 false false true, check_d3f127b8f70e_18 true false false) =
    (false, true, true) := by decide

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文
第十九条　违反本规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房城乡建设行政主管部门或者县级以上人民政府确定的其他监督管理部门责令限期改正，拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d3f127b8f70e_19 := inBand 1000000 10000000
theorem rule_d3f127b8f70e_19 (fen : Nat) :
    check_d3f127b8f70e_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d3f127b8f70e_19 999999, check_d3f127b8f70e_19 1000000, check_d3f127b8f70e_19 10000000, check_d3f127b8f70e_19 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文
第四十四条　违反本条例规定，机动车驾驶人有下列情形之一，由公安机关交通管理部门依法予以处理：
（一）占用公交车道、盲道停放车辆的；
（二）行车过程中以手持方式使用电话的；
（三）不按规定礼让行人的。
任一情形 · 「违反本条例规定，机动车驾驶人有下列情形之一，由公安机关交通管理部门依法予以处理：」
-/
def check_f2d790909ac1_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f2d790909ac1_44 (x1 x2 x3 : Bool) :
    check_f2d790909ac1_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f2d790909ac1_44, and_assoc]
example : (check_f2d790909ac1_44 false false false, check_f2d790909ac1_44 false false true, check_f2d790909ac1_44 true false false) =
    (false, true, true) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文
第四十五条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门依法予以处理：
（一）机动车驾乘人员未按规定使用安全带；
（二）机动车驾乘人员向车外抛洒物品；
（三）摩托车、电动自行车驾乘人员未按规定佩戴安全头盔。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关交通管理部门依法予以处理：」
-/
def check_f2d790909ac1_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f2d790909ac1_45 (x1 x2 x3 : Bool) :
    check_f2d790909ac1_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f2d790909ac1_45, and_assoc]
example : (check_f2d790909ac1_45 false false false, check_f2d790909ac1_45 false false true, check_f2d790909ac1_45 true false false) =
    (false, true, true) := by decide

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文
第五十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_0653bb47e2a6_50 := reached 20240501
theorem rule_0653bb47e2a6_50 (d : Nat) (h : check_0653bb47e2a6_50 d) (later : Nat) (le : d ≤ later) :
    check_0653bb47e2a6_50 later := reached_later h le
example : ¬ check_0653bb47e2a6_50 20240430 ∧ check_0653bb47e2a6_50 20240501 := by
  unfold check_0653bb47e2a6_50 reached
  decide

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文
第二十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_8fd637efd0d6_29 := reached 20230701
theorem rule_8fd637efd0d6_29 (d : Nat) (h : check_8fd637efd0d6_29 d) (later : Nat) (le : d ≤ later) :
    check_8fd637efd0d6_29 later := reached_later h le
example : ¬ check_8fd637efd0d6_29 20230630 ∧ check_8fd637efd0d6_29 20230701 := by
  unfold check_8fd637efd0d6_29 reached
  decide

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文
第二十九条　违反本规定，在禁燃区内新建、扩建燃用高污染燃料的设施，或者在集中供热管网覆盖区域新建、扩建分散燃煤供热锅炉，或者未按照规定拆除已建成的不能达标排放的燃煤供热锅炉的，由生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_80641606b31d_29 := inBand 2000000 20000000
theorem rule_80641606b31d_29 (fen : Nat) :
    check_80641606b31d_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_80641606b31d_29 1999999, check_80641606b31d_29 2000000, check_80641606b31d_29 20000000, check_80641606b31d_29 20000001) =
    (false, true, true, false) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第十六条　电动自行车所有人应当按照下列规定期限，向公安机关交通管理部门申请注册登记：
（一）本条例施行后购置的电动自行车，自购买之日起三十日内申请注册登记；
（二）本条例施行前购置的符合国家标准的电动自行车，自本条例施行之日起六个月内申请注册登记；
（三）本条例施行前购置的不符合国家标准的电动自行车，实行限期退出过渡制度，具体过渡时限由市人民政府规定。过渡期内经备案并悬挂公安机关核发的临时通行号牌方可上道路行驶，过渡期满后不得上道路行驶。
日数余量 · 「自购买之日起三十日内」
-/
def check_b2dfcd624314_16 := remaining .day 30
theorem rule_b2dfcd624314_16 (used : Nat) :
    (∃ r : Int, check_b2dfcd624314_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2dfcd624314_16 .day 29, check_b2dfcd624314_16 .day 30, check_b2dfcd624314_16 .day 31, check_b2dfcd624314_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第十八条　经公安机关交通管理部门注册登记后，电动自行车所有人应当在车辆指定位置悬挂电动自行车号牌，保证号牌清晰完整。使用电动自行车号牌，不得有下列行为：
（一）故意污损、遮挡号牌；
（二）伪造、变造或者使用伪造、变造电动自行车号牌；
（三）使用其他电动自行车的号牌；
（四）出借、出租或者非法转让电动自行车的号牌。
禁止行为 · 「使用电动自行车号牌，不得有下列行为：」
-/
def check_b2dfcd624314_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b2dfcd624314_18 (x1 x2 x3 x4 : Bool) :
    check_b2dfcd624314_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b2dfcd624314_18, and_assoc]
example : (check_b2dfcd624314_18 false false false false, check_b2dfcd624314_18 false false false true, check_b2dfcd624314_18 true false false false) =
    (false, true, true) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第十九条　电动自行车所有权发生转移的，当事人双方应当在所有权转移之日起三十日内，到原注册登记部门办理登记。
过渡期备案管理的不符合国家标准的电动自行车，不予办理所有权转移手续。
日数余量 · 「三十日内」
-/
def check_b2dfcd624314_19 := remaining .day 30
theorem rule_b2dfcd624314_19 (used : Nat) :
    (∃ r : Int, check_b2dfcd624314_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2dfcd624314_19 .day 29, check_b2dfcd624314_19 .day 30, check_b2dfcd624314_19 .day 31, check_b2dfcd624314_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二十七条　驾驶电动自行车，驾驶人不得有下列行为：
（一）驾驶时接听浏览电子通讯工具或者手离车把、手中持物；
（二）醉酒或者服用国家管制的精神药品以及麻醉药品后驾驶；
（三）牵引动物；
（四）驾驶拼装、改装、加装影响安全的装置的电动自行车上道路行驶。
禁止行为 · 「驾驶电动自行车，驾驶人不得有下列行为：」
-/
def check_b2dfcd624314_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b2dfcd624314_27 (x1 x2 x3 x4 : Bool) :
    check_b2dfcd624314_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b2dfcd624314_27, and_assoc]
example : (check_b2dfcd624314_27 false false false false, check_b2dfcd624314_27 false false false true, check_b2dfcd624314_27 true false false false) =
    (false, true, true) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第四十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_b2dfcd624314_47 := reached 20220101
theorem rule_b2dfcd624314_47 (d : Nat) (h : check_b2dfcd624314_47 d) (later : Nat) (le : d ≤ later) :
    check_b2dfcd624314_47 later := reached_later h le
example : ¬ check_b2dfcd624314_47 20211231 ∧ check_b2dfcd624314_47 20220101 := by
  unfold check_b2dfcd624314_47 reached
  decide

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文
第三十条　违反本条例规定，有下列行为之一的，由市、县（市、区）文化和旅游部门或者退役军人事务部门责令限期改正；造成严重后果的，处五万元以上五十万元以下的罚款：
（一）在红色文化资源保护范围内从事采石、采矿、爆破、开荒、挖掘、取土活动的；
（二）擅自改建、扩建、迁移、损毁、拆除旧址、遗址、故居、旧居的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_91d93685b12e_30 := inBand 5000000 50000000
theorem rule_91d93685b12e_30 (fen : Nat) :
    check_91d93685b12e_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_91d93685b12e_30 4999999, check_91d93685b12e_30 5000000, check_91d93685b12e_30 50000000, check_91d93685b12e_30 50000001) =
    (false, true, true, false) := by decide

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文
第三十二条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_91d93685b12e_32 := reached 20230301
theorem rule_91d93685b12e_32 (d : Nat) (h : check_91d93685b12e_32 d) (later : Nat) (le : d ≤ later) :
    check_91d93685b12e_32 later := reached_later h le
example : ¬ check_91d93685b12e_32 20230228 ∧ check_91d93685b12e_32 20230301 := by
  unfold check_91d93685b12e_32 reached
  decide

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文
第二十六条　本办法自2017年10月1日起施行。
施行日 · 「本办法自2017年10月1日起施行。」
-/
def check_b15b918371c3_26 := reached 20171001
theorem rule_b15b918371c3_26 (d : Nat) (h : check_b15b918371c3_26 d) (later : Nat) (le : d ≤ later) :
    check_b15b918371c3_26 later := reached_later h le
example : ¬ check_b15b918371c3_26 20170930 ∧ check_b15b918371c3_26 20171001 := by
  unfold check_b15b918371c3_26 reached
  decide

end LocalLaw.Supplement
