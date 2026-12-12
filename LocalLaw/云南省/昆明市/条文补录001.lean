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

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文
第三十八条　行政管理部门在学生体质健康促进工作中有下列行为之一的，对其主要负责人和直接责任人依法给予行政处分：
（一）因工作失职造成严重后果的；
（二）学生体质健康状况监测结果连续三年下降的；
（三）其他违反本条例规定的行为。
任一情形 · 「行政管理部门在学生体质健康促进工作中有下列行为之一的，对其主要负责人和直接责任人依法给予行政处分：」
-/
def check_72f7661f52a4_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_72f7661f52a4_38 (x1 x2 x3 : Bool) :
    check_72f7661f52a4_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_72f7661f52a4_38, and_assoc]
example : (check_72f7661f52a4_38 false false false, check_72f7661f52a4_38 false false true, check_72f7661f52a4_38 true false false) =
    (false, true, true) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文
第四十六条　经省人民代表大会常务委员会批准的地方性法规，由常务委员会在批准后30日内发布公告予以公布，并在常务委员会公报、昆明人大网、《昆明日报》等媒体上刊载。以常务委员会公报刊登的文本为标准文本。
地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
常务委员会在地方性法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「30日内」
-/
def check_ad2f08168a05_46 := remaining .day 30
theorem rule_ad2f08168a05_46 (used : Nat) :
    (∃ r : Int, check_ad2f08168a05_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad2f08168a05_46 .day 29, check_ad2f08168a05_46 .day 30, check_ad2f08168a05_46 .day 31, check_ad2f08168a05_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文
第二十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f9dae1a85e8b_27 := reached 20240101
theorem rule_f9dae1a85e8b_27 (d : Nat) (h : check_f9dae1a85e8b_27 d) (later : Nat) (le : d ≤ later) :
    check_f9dae1a85e8b_27 later := reached_later h le
example : ¬ check_f9dae1a85e8b_27 20231231 ∧ check_f9dae1a85e8b_27 20240101 := by
  unfold check_f9dae1a85e8b_27 reached
  decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第十七条　申请公共汽车客运线路运营许可的，应当具备下列条件：
（一）依法取得相关客运运营许可；
（二）有与公共汽车客运服务相适应并经检测合格的车辆；
（三）有与公共汽车运营业务相适应的从业人员；
（四）有符合要求的公共汽车客运服务设施或者与公共汽车客运服务设施管理者达成使用协议的证明；
（五）有明确的线路和站点方案；
（六）有健全的安全生产管理制度；
（七）法律、法规规定的其他条件。
全部条件 · 「申请公共汽车客运线路运营许可的，应当具备下列条件：」
-/
def check_d63762267307_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_d63762267307_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d63762267307_17 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_d63762267307_17, and_assoc]
example : (check_d63762267307_17 true true true true true true true, check_d63762267307_17 true true true true true true false, check_d63762267307_17 false true true true true true true) =
    (true, false, false) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第十八条　从事公共汽车客运服务的驾驶人员应当具备下列条件：
（一）年龄不超过60周岁；
（二）身体健康，无职业禁忌；
（三）持有与准驾车型相符合的机动车驾驶证；
（四）3年内未发生负有主要或者全部责任的重大以上交通事故；
（五）经本市公共汽车客运行业培训合格。
全部条件 · 「从事公共汽车客运服务的驾驶人员应当具备下列条件：」
-/
def check_d63762267307_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d63762267307_18 (x1 x2 x3 x4 x5 : Bool) :
    check_d63762267307_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d63762267307_18, and_assoc]
example : (check_d63762267307_18 true true true true true, check_d63762267307_18 true true true true false, check_d63762267307_18 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第十九条　公共汽车客运管理机构自受理公共汽车客运线路运营申请之日起，应当在7日内审查完毕，并作出许可或者不予许可的决定。
日数余量 · 「7日内」
-/
def check_d63762267307_19 := remaining .day 7
theorem rule_d63762267307_19 (used : Nat) :
    (∃ r : Int, check_d63762267307_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d63762267307_19 .day 6, check_d63762267307_19 .day 7, check_d63762267307_19 .day 8, check_d63762267307_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第四十三条　违反本条例规定，有下列情形之一的，由公共汽车客运管理机构按照下列规定进行处罚：
（一）擅自迁移、拆除、占用、关闭公共汽车客运服务设施、或者改变设施用途的，责令限期改正，逾期不改正的，处以1万元以上3万元以下罚款；造成损失的，依法承担赔偿责任；
（二）公共汽车客运经营者聘用不符合规定条件的驾驶员从事客运活动的，按照每人次处以500元以上1000元以下罚款；情节严重的，吊销公共汽车客运线路运营许可证照；
（三）未取得公共汽车客运运营许可和公共汽车客运线路运营许可，从事运营的，责令停止运营，处以3万元以上10万元以下罚款；
（四）公共汽车客运经营者未按规定投保有关险种的，责令限期投保；拒不投保的，吊销公共汽车客运线路运营许可证照；
（五）公共汽车客运服务设施的管理者未能确保公共汽车客运服务设施性能完好、正常运行的，发现故障未及时抢修，造成严重后果的，处以5000元以上2万元以下罚款；造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，有下列情形之一的，由公共汽车客运管理机构按照下列规定进行处罚：」
-/
def check_d63762267307_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d63762267307_43 (x1 x2 x3 x4 x5 : Bool) :
    check_d63762267307_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d63762267307_43, and_assoc]
example : (check_d63762267307_43 false false false false false, check_d63762267307_43 false false false false true, check_d63762267307_43 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第四十四条　违反本条例规定，转让公共汽车客运运营许可或者公共汽车客运线路运营许可证照的，由公共汽车客运管理机构责令改正，处以2000元以上1万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销有关许可证照。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_d63762267307_44 := inBand 200000 1000000
theorem rule_d63762267307_44 (fen : Nat) :
    check_d63762267307_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d63762267307_44 199999, check_d63762267307_44 200000, check_d63762267307_44 1000000, check_d63762267307_44 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第四十五条　违反本条例规定，擅自变更运营线路或者暂停、终止运营服务的，由公共汽车客运管理机构责令改正，处以1万元以上5万元以下罚款。情节严重的，吊销公共汽车客运线路运营许可证照。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d63762267307_45 := inBand 1000000 5000000
theorem rule_d63762267307_45 (fen : Nat) :
    check_d63762267307_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d63762267307_45 999999, check_d63762267307_45 1000000, check_d63762267307_45 5000000, check_d63762267307_45 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第四十六条　违反本条例规定，公共汽车客运经营者有下列情形之一的，由公共汽车客运管理机构责令限期改正，处以3000元以上5000元以下罚款：
（一）未建立安全生产责任制、岗位责任制和安全生产管理各项制度的；
（二）未定期对客运车辆进行维护和检测的；
（三）未建立投诉受理制度的；
（四）投入运营的公共汽车客运车辆不符合本条例规定的。
任一情形 · 「违反本条例规定，公共汽车客运经营者有下列情形之一的，由公共汽车客运管理机构责令限期改正，处以3000元以上5000元以下罚款：」
-/
def check_d63762267307_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d63762267307_46 (x1 x2 x3 x4 : Bool) :
    check_d63762267307_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d63762267307_46, and_assoc]
example : (check_d63762267307_46 false false false false, check_d63762267307_46 false false false true, check_d63762267307_46 true false false false) =
    (false, true, true) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第四十八条　违反本条例规定，乘客有下列情形之一的，由公共汽车客运管理机构给予处罚：
（一）携带宠物或者其他有碍乘客安全的物品乘车的，处以50元以上100元以下罚款；
（二）在车厢内吸烟、随地吐痰、乱扔垃圾、散发广告、
向车外抛掷物品及其他影响车辆正常行驶、乘客安全和乘车秩序行为的，处以10元以上50元以下罚款。
任一情形 · 「违反本条例规定，乘客有下列情形之一的，由公共汽车客运管理机构给予处罚：」
-/
def check_d63762267307_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d63762267307_48 (x1 x2 : Bool) :
    check_d63762267307_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d63762267307_48]
example : (check_d63762267307_48 false false, check_d63762267307_48 false true, check_d63762267307_48 true false) =
    (false, true, true) := by decide

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文
第十八条　公园内禁止下列行为：
（一）在建筑物、构筑物及其附属设施、树木、山石上攀爬、涂写、刻划、吊挂、晾晒、张贴；
（二）翻越围墙、栏杆、绿篱；
（三）随地吐痰、便溺，乱扔垃圾、杂物；
（四）在禁止区域吸烟、燃放烟花爆竹；
（五）在非游泳区游泳、非垂钓区垂钓、非宿营区宿营；
（六）取土采石，采挖植物，攀折花木，损毁草坪和树木；
（七）焚烧杂物，倾倒污物、污水；
（八）捕捉、恐吓、伤害动物或者在非投喂区投喂动物；
（九）其他损害公园环境、设施的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_e033b96895f6_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_e033b96895f6_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_e033b96895f6_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_e033b96895f6_18, and_assoc]
example : (check_e033b96895f6_18 false false false false false false false false false, check_e033b96895f6_18 false false false false false false false false true, check_e033b96895f6_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文
第二十一条　违反本条例下列规定的，由城市管理综合行政执法部门或者其委托的公园管理单位责令限期改正；逾期不改正的，按照下列规定给予处罚；造成经济损失的，依法赔偿。
（一）违反本条例第十四条第一款规定的，处以应购门票价款一倍以上两倍以下罚款；
（二）违反本条例第十六条第一款，第十七条，第十八条第(一)、(二)、（四）、（五）项规定的，处以50元以上200元以下罚款；
（三）违反本条例第十八条第(三)项规定的，处以10元以上50元以下罚款；
（四）违反本条例第十八条第（六）、（七）、（八）项规定的，处以100元以上500元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_e033b96895f6_21 := inBand 5000 20000
theorem rule_e033b96895f6_21 (fen : Nat) :
    check_e033b96895f6_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e033b96895f6_21 4999, check_e033b96895f6_21 5000, check_e033b96895f6_21 20000, check_e033b96895f6_21 20001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第二十八条　违反本条例第十三条规定的，由公安机关责令限期改正，对个人处200元以上500元以下罚款，对单位处1000元以上3000元以下罚款；逾期不改正的，没收其犬只。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_989a2c6474d8_28 := inBand 20000 50000
theorem rule_989a2c6474d8_28 (fen : Nat) :
    check_989a2c6474d8_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_989a2c6474d8_28 19999, check_989a2c6474d8_28 20000, check_989a2c6474d8_28 50000, check_989a2c6474d8_28 50001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第三十四条　违反本条例第二十一条第（一）、（二）项规定的，由公安机关依照相关法律、法规予以处罚。
违反本条例第二十一条第（三）项规定的，由城市管理等行政管理部门给予警告，责令其改正；拒不改正的，处100元以上500元以下罚款。
违反本条例第二十一条第（四）项规定的，由公安机关给予警告，责令其改正；拒不改正的，处200元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_989a2c6474d8_34 := inBand 10000 50000
theorem rule_989a2c6474d8_34 (fen : Nat) :
    check_989a2c6474d8_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_989a2c6474d8_34 9999, check_989a2c6474d8_34 10000, check_989a2c6474d8_34 50000, check_989a2c6474d8_34 50001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第三十五条　违反本条例第二十二条第（一）、（二）、（三）项规定的，由公安机关给予警告，责令其改正；拒不改正的，处200元以上500元以下罚款。
违反本条例第二十二条第（四）项规定的，由城市管理行政管理部门给予警告，责令其改正；拒不改正的，处50元以上200元以下罚款。
违反本条例第二十二条第（六）项规定的，由农业（畜牧）行政管理部门给予警告，责令其改正；拒不改正的，处200元以上500元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_989a2c6474d8_35 := inBand 5000 20000
theorem rule_989a2c6474d8_35 (fen : Nat) :
    check_989a2c6474d8_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_989a2c6474d8_35 4999, check_989a2c6474d8_35 5000, check_989a2c6474d8_35 20000, check_989a2c6474d8_35 20001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第三十七条　违反本条例第二十四条第一款规定的，由工商行政管理部门予以取缔，没收违法所得，并处5000元以上1万元以下罚款。
违反本条例第二十四条第二款规定的，由工商、城市管理行政管理部门依照相关法律、法规予以处罚。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_989a2c6474d8_37 := inBand 500000 1000000
theorem rule_989a2c6474d8_37 (fen : Nat) :
    check_989a2c6474d8_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_989a2c6474d8_37 499999, check_989a2c6474d8_37 500000, check_989a2c6474d8_37 1000000, check_989a2c6474d8_37 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第三十八条　违反本条例第二十六条第二款规定，发现犬只患有疑似狂犬病或者人畜共患传染疫病，养犬人隐瞒不报的，由农业（畜牧）行政管理部门给予警告，并处500元以上1000元以下罚款。单位隐瞒不报的，由农业（畜牧）行政管理部门给予警告，并处2000元以上5000元以下罚款；对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_989a2c6474d8_38 := inBand 50000 100000
theorem rule_989a2c6474d8_38 (fen : Nat) :
    check_989a2c6474d8_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_989a2c6474d8_38 49999, check_989a2c6474d8_38 50000, check_989a2c6474d8_38 100000, check_989a2c6474d8_38 100001) =
    (false, true, true, false) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文
第五十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_314241a8136c_57 := reached 20220101
theorem rule_314241a8136c_57 (d : Nat) (h : check_314241a8136c_57 d) (later : Nat) (le : d ≤ later) :
    check_314241a8136c_57 later := reached_later h le
example : ¬ check_314241a8136c_57 20211231 ∧ check_314241a8136c_57 20220101 := by
  unfold check_314241a8136c_57 reached
  decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第三十条　违反本条例第十八条规定，设立再生资源回收站（点）、分拣中心、集散市场不符合再生资源回收行业发展规划或者回收网点专项规划的，由商务行政管理部门责令限期改正；逾期未改正的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_95439ec4bd5f_30 := inBand 500000 2000000
theorem rule_95439ec4bd5f_30 (fen : Nat) :
    check_95439ec4bd5f_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_95439ec4bd5f_30 499999, check_95439ec4bd5f_30 500000, check_95439ec4bd5f_30 2000000, check_95439ec4bd5f_30 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第三十一条　违反本条例第二十三条规定，再生资源回收站（点）未定期消毒，违规从事拆解、清洗等再生资源加工业务的，由商务行政管理部门责令限期改正；逾期未改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_95439ec4bd5f_31 := inBand 100000 500000
theorem rule_95439ec4bd5f_31 (fen : Nat) :
    check_95439ec4bd5f_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_95439ec4bd5f_31 99999, check_95439ec4bd5f_31 100000, check_95439ec4bd5f_31 500000, check_95439ec4bd5f_31 500001) =
    (false, true, true, false) := by decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第三十三条　违反本条例第二十九条规定，未建立内部管理制度和经营者档案，或者未做好相关日常管理工作的，由商务行政管理部门责令限期改正；逾期不改正的，处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_95439ec4bd5f_33 := inBand 200000 1000000
theorem rule_95439ec4bd5f_33 (fen : Nat) :
    check_95439ec4bd5f_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_95439ec4bd5f_33 199999, check_95439ec4bd5f_33 200000, check_95439ec4bd5f_33 1000000, check_95439ec4bd5f_33 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第二十条　市、县（市、区）级保护对象的保护规划由本级人民政府批准公布。
保护规划自批准后20个工作日内，应当在政府网站和主要新闻媒体上公布。
经批准的保护规划不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案，修改后的保护规划，应当按照原审批程序报批。
工作日数余量 · 「20个工作日内」
-/
def check_1fb030bb8a9d_20 := remaining .workday 20
theorem rule_1fb030bb8a9d_20 (used : Nat) :
    (∃ r : Int, check_1fb030bb8a9d_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1fb030bb8a9d_20 .workday 19, check_1fb030bb8a9d_20 .workday 20, check_1fb030bb8a9d_20 .workday 21, check_1fb030bb8a9d_20 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第三十八条　违反本条例第二十六条第一项至第四项规定的，由所在地县（市、区）人民政府相关行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，由城市管理行政主管部门没收违法所得；逾期不恢复原状或者不采取其他补救措施的，所在地县（市、区）人民政府指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成损失的，依法承担赔偿责任；造成严重后果的，由城市管理行政主管部门按照下列规定予以处罚：
（一）违反第一项至第三项规定的，对单位并处50万元以上100万元以下罚款，对个人并处5万元以上10万元以下罚款；
（二）违反第四项规定的，对单位并处20万元以上50万元以下罚款，对个人并处10万元以上20万元以下罚款。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_1fb030bb8a9d_38 := inBand 50000000 100000000
theorem rule_1fb030bb8a9d_38 (fen : Nat) :
    check_1fb030bb8a9d_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_1fb030bb8a9d_38 49999999, check_1fb030bb8a9d_38 50000000, check_1fb030bb8a9d_38 100000000, check_1fb030bb8a9d_38 100000001) =
    (false, true, true, false) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第三十九条　违反本条例第二十六条第五项、第八项规定的，由所在地县（市、区）人民政府相关行政主管部门责令停止违法行为，限期修复；逾期不修复的，由所在地县（市、区）人民政府组织修复，所需费用由违法者承担，由城市管理行政主管部门并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1fb030bb8a9d_39 := inBand 1000000 10000000
theorem rule_1fb030bb8a9d_39 (fen : Nat) :
    check_1fb030bb8a9d_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1fb030bb8a9d_39 999999, check_1fb030bb8a9d_39 1000000, check_1fb030bb8a9d_39 10000000, check_1fb030bb8a9d_39 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第四十二条　违反本条例第三十一条规定的，由所在地县（市、区）人民政府相关行政主管部门责令限期改正；逾期不改正的，由城市管理行政主管部门对单位处1万元以上2万元以下罚款，对个人处500元以上2000元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_1fb030bb8a9d_42 := inBand 1000000 2000000
theorem rule_1fb030bb8a9d_42 (fen : Nat) :
    check_1fb030bb8a9d_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_1fb030bb8a9d_42 999999, check_1fb030bb8a9d_42 1000000, check_1fb030bb8a9d_42 2000000, check_1fb030bb8a9d_42 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第四十三条　违反本条例第三十六条规定，擅自设置、移动或者涂改、损毁保护标志（识）的，由所在地县（市、区）人民政府相关行政主管部门责令限期改正；逾期不改正的，由城市管理行政主管部门对单位处1万元以上5万元以下罚款，对个人处1000元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_1fb030bb8a9d_43 := inBand 1000000 5000000
theorem rule_1fb030bb8a9d_43 (fen : Nat) :
    check_1fb030bb8a9d_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1fb030bb8a9d_43 999999, check_1fb030bb8a9d_43 1000000, check_1fb030bb8a9d_43 5000000, check_1fb030bb8a9d_43 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文
第十九条　经批准立项的专项发展规划，发展规划编制责任单位应当在收到立项批复之日起十五个工作日内向发展和改革部门提交规划编制建议书。规划编制建议书应当包括：
（一）规划名称、密级；
（二）规划编制目的和意义；
（三）规划编制方式、时间进度、经费预算；
（四）其他相关事项。
工作日数余量 · 「十五个工作日内」
-/
def check_849a9b82c6da_19 := remaining .workday 15
theorem rule_849a9b82c6da_19 (used : Nat) :
    (∃ r : Int, check_849a9b82c6da_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_849a9b82c6da_19 .workday 14, check_849a9b82c6da_19 .workday 15, check_849a9b82c6da_19 .workday 16, check_849a9b82c6da_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文
第二十六条　发展规划经批准后，不得调整。有下列情形之一的，按照法定程序进行调整：
（一）国家、省、市发展战略、发展布局有重大调整的；
（二）经济社会情况发生重大变化的；
（三）经过中期评估需要调整的；
（四）上级发展规划发生变更需要调整的；
（五）依法需要调整的其他情形。
任一情形 · 「有下列情形之一的，按照法定程序进行调整：」
-/
def check_849a9b82c6da_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_849a9b82c6da_26 (x1 x2 x3 x4 x5 : Bool) :
    check_849a9b82c6da_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_849a9b82c6da_26, and_assoc]
example : (check_849a9b82c6da_26 false false false false false, check_849a9b82c6da_26 false false false false true, check_849a9b82c6da_26 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文
第十七条　矿产资源开采、地下工程建设等疏干排水量总体规模达到每年5万立方米以上的，应当依法申请取水许可，安装排水计量设施，定期向取水许可审批机关报送疏干排水量和地下水水位状况。
为保障矿井等地下工程施工安全和生产安全必须进行临时应急取（排）水的，不需要申请取水许可。取（排）水单位和个人应当于临时应急取（排）水结束后5个工作日内，向有管理权限的水行政主管部门备案。
开采矿产资源或者建设地下工程的单位和个人，应当优先利用疏干水作为生产用水，对能利用而不利用的，有管理权限的水行政主管部门，应当责令其限期整改；对充分利用后仍有剩余且确需外排的疏干水，应当经处理后达标排放，需设置入河排污口的，应当依法办理入河排污口设置审批手续。
工作日数余量 · 「5个工作日内」
-/
def check_f8648c4fb3c6_17 := remaining .workday 5
theorem rule_f8648c4fb3c6_17 (used : Nat) :
    (∃ r : Int, check_f8648c4fb3c6_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f8648c4fb3c6_17 .workday 4, check_f8648c4fb3c6_17 .workday 5, check_f8648c4fb3c6_17 .workday 6, check_f8648c4fb3c6_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文
第二十九条　禁止下列污染或者可能污染地下水的行为：
（一）利用渗井、渗坑、裂隙、溶洞以及私设暗管等逃避监管的方式排放水污染物；
（二）利用岩层孔隙、裂隙、溶洞、废弃矿坑等贮存石化原料及产品、农药、危险废物、城镇污水处理设施产生的污泥和处理后的污泥或者其他有毒有害物质；
（三）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒污染物的废水、含病原体的污水和其他废弃物；
（四）法律、法规禁止的其他污染或者可能污染地下水的行为。
禁止行为 · 「禁止下列污染或者可能污染地下水的行为：」
-/
def check_f8648c4fb3c6_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8648c4fb3c6_29 (x1 x2 x3 x4 : Bool) :
    check_f8648c4fb3c6_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8648c4fb3c6_29, and_assoc]
example : (check_f8648c4fb3c6_29 false false false false, check_f8648c4fb3c6_29 false false false true, check_f8648c4fb3c6_29 true false false false) =
    (false, true, true) := by decide

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文
第三十八条　违反本条例第二十八条规定，侵占、填埋地下水出露泉点的，由水行政主管部门责令停止违法行为，限期改正，可以处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_f8648c4fb3c6_38 := inBand 1000000 3000000
theorem rule_f8648c4fb3c6_38 (fen : Nat) :
    check_f8648c4fb3c6_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f8648c4fb3c6_38 999999, check_f8648c4fb3c6_38 1000000, check_f8648c4fb3c6_38 3000000, check_f8648c4fb3c6_38 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第二十二条　有下列情形之一的，组织编制机关方可对控制性详细规划和城市天际线控制规划进行修改：
（一）因总体规划修改，城市、镇用地布局和功能发生变化的；
（二）因实施国家、省重点工程项目需要修改的；
（三）经对控制性详细规划和城市天际线控制规划实施情况评估、论证确需修改的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可对控制性详细规划和城市天际线控制规划进行修改：」
-/
def check_56aa018d56cd_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56aa018d56cd_22 (x1 x2 x3 x4 : Bool) :
    check_56aa018d56cd_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56aa018d56cd_22, and_assoc]
example : (check_56aa018d56cd_22 false false false false, check_56aa018d56cd_22 false false false true, check_56aa018d56cd_22 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第三十八条　在城市、镇规划区内，因公益事业和基础设施等建设需要临时使用土地的，应当经城乡规划主管部门批准。对符合条件的，核发临时建设用地规划许可证。
有下列情形之一的，城乡规划主管部门不得批准临时建设用地规划手续：
（一）侵占城镇规划控制线的；
（二）破坏生态景观、污染环境、危害公共安全的；
（三）在近期规划建设的区域、地段内进行建设的；
（四）其他法律、法规禁止的。
任一情形 · 「有下列情形之一的，城乡规划主管部门不得批准临时建设用地规划手续：」
-/
def check_56aa018d56cd_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56aa018d56cd_38 (x1 x2 x3 x4 : Bool) :
    check_56aa018d56cd_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56aa018d56cd_38, and_assoc]
example : (check_56aa018d56cd_38 false false false false, check_56aa018d56cd_38 false false false true, check_56aa018d56cd_38 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第四十一条　有下列情形之一的，建设单位可以申请变更规划许可和规划条件：
（一）因城乡规划修改而改变地块建设条件，无法按照原规划许可进行建设的；
（二）因历史文化古迹保护，地质灾害防治和基础设施、市政设施、公共服务设施的建设需要，以及其他涉及公共利益原因，造成地块范围和建设条件发生变化，无法按照原规划许可进行建设的；
（三）因不可抗力因素，在建设过程中确需对原规划许可进行变更的；
（四）因法律、法规和政策发生变化，确需对原规划许可进行变更的。
任一情形 · 「有下列情形之一的，建设单位可以申请变更规划许可和规划条件：」
-/
def check_56aa018d56cd_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56aa018d56cd_41 (x1 x2 x3 x4 : Bool) :
    check_56aa018d56cd_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56aa018d56cd_41, and_assoc]
example : (check_56aa018d56cd_41 false false false false, check_56aa018d56cd_41 false false false true, check_56aa018d56cd_41 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第五十二条　县（市、区）、乡、镇人民政府、产业园区管理部门、街道办事处及行政管理部门有下列行为之一的，由上级人民政府或者有关主管部门依据职权责令改正，通报批评，并对有关责任人依法追究责任：
（一）对城乡规划的领导、监管不力，造成重大损失或者严重社会影响的；
（二）对违法建筑监管不到位，严重影响城市规划实施和市容秩序的；
（三）应当编制城乡规划而未按规定编制的；
（四）擅自下放城乡规划编制、审批、修改权限或者未按照规定组织编制、审批、修改城乡规划的；
（五）委托不具有相应资质等级的单位编制、修改城乡规划的。
任一情形 · 「县（市、区）、乡、镇人民政府、产业园区管理部门、街道办事处及行政管理部门有下列行为之一的，由上级人民政府或者有关主管部门依据职权责令改正，通报批评，并对有关责任人依法追究责任：」
-/
def check_56aa018d56cd_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_56aa018d56cd_52 (x1 x2 x3 x4 x5 : Bool) :
    check_56aa018d56cd_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_56aa018d56cd_52, and_assoc]
example : (check_56aa018d56cd_52 false false false false false, check_56aa018d56cd_52 false false false false true, check_56aa018d56cd_52 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第五十四条　城管综合执法部门有下列情形之一的，由县级以上人民政府和有关部门责令改正，并对主管人员和其他责任人依法追究责任：
（一）对违法建设行为不及时查处或者查处不力，造成严重后果的；
（二）对发现的违法建设工程，应当拆除但未依法在规定时限内作出限期拆除决定的；
（三）对不能拆除的违法建设工程未依法没收实物或者违法收入的；
（四）未按照规定进行巡查、检查，及时发现和制止违法建设行为的；
（五）违反法律、法规的其他情形。
任一情形 · 「城管综合执法部门有下列情形之一的，由县级以上人民政府和有关部门责令改正，并对主管人员和其他责任人依法追究责任：」
-/
def check_56aa018d56cd_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_56aa018d56cd_54 (x1 x2 x3 x4 x5 : Bool) :
    check_56aa018d56cd_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_56aa018d56cd_54, and_assoc]
example : (check_56aa018d56cd_54 false false false false false, check_56aa018d56cd_54 false false false false true, check_56aa018d56cd_54 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第五十九条　建设工程有下列情形之一的，由城管综合执法部门责令限期拆除，并处建设工程造价百分之五以上百分之十以下的罚款：
（一）侵占城乡道路、规划道路用地、城乡公共空间、城市绿地，以及市政设施和公共服务设施用地的；
（二）侵占电信、电力、燃气、供（排）水等管线用地和安全保护用地的；
（三）侵占消防、救护、人防工程等紧急通道的；
（四）侵占单位、居民小区等通道、出入口的；
（五）侵占水库、湖泊、河道、水源保护地和机场、军事安全控制区、国家储备库、危险品仓库等用地的；
（六）侵占风景名胜区、历史文物保护区、历史建筑保护区用地的；
（七）阻碍无线电微波通道，有碍永久性测量标识，有碍国家安全和国防设施的；
（八）不符合国家、省、市有关标准、规范和规定的；
（九）其他影响城乡规划实施的。
任一情形 · 「建设工程有下列情形之一的，由城管综合执法部门责令限期拆除，并处建设工程造价百分之五以上百分之十以下的罚款：」
-/
def check_56aa018d56cd_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_56aa018d56cd_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_56aa018d56cd_59 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_56aa018d56cd_59, and_assoc]
example : (check_56aa018d56cd_59 false false false false false false false false false, check_56aa018d56cd_59 false false false false false false false false true, check_56aa018d56cd_59 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第六十一条　有下列行为之一的，由城管综合执法部门责令限期拆除，可以并处临时建设工程造价一倍的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）擅自改变临时建筑物、构筑物使用性质的；
（四）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「有下列行为之一的，由城管综合执法部门责令限期拆除，可以并处临时建设工程造价一倍的罚款：」
-/
def check_56aa018d56cd_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56aa018d56cd_61 (x1 x2 x3 x4 : Bool) :
    check_56aa018d56cd_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56aa018d56cd_61, and_assoc]
example : (check_56aa018d56cd_61 false false false false, check_56aa018d56cd_61 false false false true, check_56aa018d56cd_61 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第六十二条　建设单位未在建设工程竣工验收后六个月内按相关规定向城乡建设档案机构移交建设工程档案的，由城管综合执法部门责令限期移交；逾期不交的，处以l万元以上3万元以下的罚款；情节严重的，处以3万元以上10万元以下的罚款。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_56aa018d56cd_62 := inBand 3000000 10000000
theorem rule_56aa018d56cd_62 (fen : Nat) :
    check_56aa018d56cd_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_56aa018d56cd_62 2999999, check_56aa018d56cd_62 3000000, check_56aa018d56cd_62 10000000, check_56aa018d56cd_62 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第三十四条　任何单位和个人不得有下列行为：
（一）损坏或者擅自启动、关闭、拆除、改装、迁移城市公共供水设施设备，擅自在城市公共供水的水表井等供水设施设备内安装水管或者穿插其他管道；
（二）在城市公共供水管道上直接装泵抽水；
（三）擅自将自建设施设备供水管网系统、自备水源管道、再生水管道和加压储水设备（含二次供水设施设备）等与城市公共供水管网系统及设施设备连接；
（四）干扰、阻挠城市供水单位正常巡查、检查和维护。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_bc9b53592022_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc9b53592022_34 (x1 x2 x3 x4 : Bool) :
    check_bc9b53592022_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc9b53592022_34, and_assoc]
example : (check_bc9b53592022_34 false false false false, check_bc9b53592022_34 false false false true, check_bc9b53592022_34 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第四十二条　城市供水单位、二次供水管理单位有下列行为之一的，由城市供水用水行政主管部门给予警告，并处以3万元的罚款：
（一）使用未经检验或者检验不合格的净水剂及与制水、供水有关的设备、管网材料的；
（二）未按照规定进行水质定期检测、委托检测和报告的；
（三）隐瞒、缓报、谎报水质突发事件或者水质信息的；
（四）二次供水管理单位，未按规定对各类储水设施设备进行清洗消毒的。
任一情形 · 「城市供水单位、二次供水管理单位有下列行为之一的，由城市供水用水行政主管部门给予警告，并处以3万元的罚款：」
-/
def check_bc9b53592022_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc9b53592022_42 (x1 x2 x3 x4 : Bool) :
    check_bc9b53592022_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc9b53592022_42, and_assoc]
example : (check_bc9b53592022_42 false false false false, check_bc9b53592022_42 false false false true, check_bc9b53592022_42 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第四十三条　城市供水单位、二次供水管理单位有下列行为之一的，由城市供水用水行政主管部门责令改正，可以处以2万元以上10万元以下的罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予行政处分：
（一）擅自停止供水或者未履行停水通知义务的；
（二）未按照规定检修供水设施设备或者在供水设施设备发生故障后未及时抢修的。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_bc9b53592022_43 := inBand 2000000 10000000
theorem rule_bc9b53592022_43 (fen : Nat) :
    check_bc9b53592022_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bc9b53592022_43 1999999, check_bc9b53592022_43 2000000, check_bc9b53592022_43 10000000, check_bc9b53592022_43 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第四十四条　有下列行为之一的，由城市供水用水行政主管部门或者授权的单位责令限期改正，可以处以4000元以上2万元以下罚款；情节严重的，可以处以2万元以上lO万元以下罚款：
（一）盗用或者转供城市公共供水的；
（二）在规定的城市公共供水管道及其附属设施设备的地面和地下的安全保护范围内进行危害供水设施设备活动的。
罚款区间 · 「4000元以上2万元以下罚款」
-/
def check_bc9b53592022_44 := inBand 400000 2000000
theorem rule_bc9b53592022_44 (fen : Nat) :
    check_bc9b53592022_44 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_bc9b53592022_44 399999, check_bc9b53592022_44 400000, check_bc9b53592022_44 2000000, check_bc9b53592022_44 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文
第三十五条　违反本条例第十二条规定，未经规划核实擅自投入使用的管线工程，由城乡规划执法部门责令限期改正；拒不改正的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7ada2b8e38d2_35 := inBand 1000000 5000000
theorem rule_7ada2b8e38d2_35 (fen : Nat) :
    check_7ada2b8e38d2_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7ada2b8e38d2_35 999999, check_7ada2b8e38d2_35 1000000, check_7ada2b8e38d2_35 5000000, check_7ada2b8e38d2_35 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文
第三十六条　违反本条例第十六条规定，未按照规定敷设示踪线、永久性标识或者安全警示标识的，由住房和城乡建设执法部门责令改正；拒不改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7ada2b8e38d2_36 := inBand 1000000 3000000
theorem rule_7ada2b8e38d2_36 (fen : Nat) :
    check_7ada2b8e38d2_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7ada2b8e38d2_36 999999, check_7ada2b8e38d2_36 1000000, check_7ada2b8e38d2_36 3000000, check_7ada2b8e38d2_36 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文
第三十八条　违反本条例第二十五条第二、三款和第三十一条规定的，由城乡规划执法部门责令限期改正；拒不改正的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7ada2b8e38d2_38 := inBand 1000000 5000000
theorem rule_7ada2b8e38d2_38 (fen : Nat) :
    check_7ada2b8e38d2_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7ada2b8e38d2_38 999999, check_7ada2b8e38d2_38 1000000, check_7ada2b8e38d2_38 5000000, check_7ada2b8e38d2_38 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文
第三十九条　违反本条例第三十条、三十二条规定的，由城乡规划执法部门责令限期移交；逾期不移交的，处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_7ada2b8e38d2_39 := inBand 1000000 5000000
theorem rule_7ada2b8e38d2_39 (fen : Nat) :
    check_7ada2b8e38d2_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7ada2b8e38d2_39 999999, check_7ada2b8e38d2_39 1000000, check_7ada2b8e38d2_39 5000000, check_7ada2b8e38d2_39 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十三条　在城市内进行建设和施工的单位，应当在施工前与项目所在地的城市管理部门签订市容保洁责任书。
施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施，防止污染道路。工程渣土等建筑垃圾、建筑土方应当及时清运；在场地内堆存的，应当采用密闭式防尘网遮盖。
建设工程竣工时，应当清理施工现场和周边环境，经城市管理部门验收合格，方能撤离施工现场。
违反第一、三款规定的，由城市管理部门处一千元以上二千元以下罚款。违反第二款规定的，由住房城乡建设部门和城市管理部门按照职责分工，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_b2c1eed80d09_13 := inBand 100000 200000
theorem rule_b2c1eed80d09_13 (fen : Nat) :
    check_b2c1eed80d09_13 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_b2c1eed80d09_13 99999, check_b2c1eed80d09_13 100000, check_b2c1eed80d09_13 200000, check_b2c1eed80d09_13 200001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十六条　在城市道路和公共场所设置的声屏障、护栏、报栏、公告栏、宣传橱窗、亭棚、休息椅、体育锻炼等公共设施，应当符合有关标准，并保持完好、整洁、美观。
违反前款规定的，责令限期改正；逾期不改的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_16 := inBand 20000 100000
theorem rule_b2c1eed80d09_16 (fen : Nat) :
    check_b2c1eed80d09_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b2c1eed80d09_16 19999, check_b2c1eed80d09_16 20000, check_b2c1eed80d09_16 100000, check_b2c1eed80d09_16 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十七条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成污染，并按照规定路线行驶。
违反前款规定的，由城市管理、住房城乡建设、交通运输等部门按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b2c1eed80d09_17 := inBand 200000 2000000
theorem rule_b2c1eed80d09_17 (fen : Nat) :
    check_b2c1eed80d09_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b2c1eed80d09_17 199999, check_b2c1eed80d09_17 200000, check_b2c1eed80d09_17 2000000, check_b2c1eed80d09_17 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十八条　禁止在建筑物、构筑物、公共设施、树木上擅自刻画、挂贴、喷涂。不得擅自在城市道路、广场及户外的公共场所散发各类经营性广告及宣传品。
利用条幅、旗帜、充气式装置、实物造型等载体设置标语和宣传品的，应当按照城市管理部门批准的要求和期限设置，并保持完好、整洁、美观。
违反第一款规定的，责令清除或者予以没收，并对行为人处以三百元以上一千元以下罚款，对经营者处以一万元以上三万元以下罚款；违反第二款规定的，处以三百元以上一千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b2c1eed80d09_18 := inBand 1000000 3000000
theorem rule_b2c1eed80d09_18 (fen : Nat) :
    check_b2c1eed80d09_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b2c1eed80d09_18 999999, check_b2c1eed80d09_18 1000000, check_b2c1eed80d09_18 3000000, check_b2c1eed80d09_18 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十九条　城市照明总体规划和实施方案，由市城市管理部门会同市自然资源规划行政部门共同制定，报市人民政府批准后组织实施。
城市照明设施的管理者应当保持灯光设施的完好和正常使用。
任何单位和个人不得损坏城市照明设施。
违反第二、三款规定的，责令限期改正；逾期不改的，处以五百元以上一千元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_19 := inBand 50000 100000
theorem rule_b2c1eed80d09_19 (fen : Nat) :
    check_b2c1eed80d09_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b2c1eed80d09_19 49999, check_b2c1eed80d09_19 50000, check_b2c1eed80d09_19 100000, check_b2c1eed80d09_19 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十条　在城市道路和公共场所临时举办商业性的宣传、纪念、庆典、展示等活动的，应当保持活动场地及周边环境整洁。
违反前款规定的，责令改正，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_20 := inBand 50000 100000
theorem rule_b2c1eed80d09_20 (fen : Nat) :
    check_b2c1eed80d09_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b2c1eed80d09_20 49999, check_b2c1eed80d09_20 50000, check_b2c1eed80d09_20 100000, check_b2c1eed80d09_20 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十一条　在城市道路设置地下管网检修井和窨井（沟）的，所有权人或者维护管理单位应当在窨井（沟）盖相应部位设置标志，逐一编号登记报城市管理部门备案，定期巡查，保持窨井（沟）盖完好、正位。
任何单位和个人不得损坏、挪用城市道路上设置的井盖、沟盖。
所有权人或者维护管理单位发现窨井（沟）盖破损、移位或者丢失的，应当设置明显警示标志，并及时予以更换、补缺或者正位。
任何单位或者个人发现窨井（沟）盖破损、移位或者丢失的，可以向城市管理部门报告；城市管理部门应当在接到报告后及时通知所有权人或者维护管理单位及时予以更换、补缺或者正位。
违反第二款规定的，责令赔偿，处以一千元以上五千元以下罚款；违反第三、四款规定，所有权人或者维护管理单位未按照规定设置警示标志或者更换、补缺、正位的，每处处以一千元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b2c1eed80d09_21 := inBand 100000 500000
theorem rule_b2c1eed80d09_21 (fen : Nat) :
    check_b2c1eed80d09_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b2c1eed80d09_21 99999, check_b2c1eed80d09_21 100000, check_b2c1eed80d09_21 500000, check_b2c1eed80d09_21 500001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十二条　城市道路和其他公共场所的护栏、电线杆、路牌等公共设施上不得晾晒、吊挂物品。
城市主要道路临街建筑物的屋顶、阳台和窗外不得堆放、晾晒、吊挂有碍市容的物品。
建筑物屋顶安装的太阳能等设施设备应当规范设置，废弃的太阳能等设施设备应当自行拆除，保持屋顶整洁、美观。
违反第一、二款规定的，责令改正；不改正的，处以三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_22 := inBand 30000 100000
theorem rule_b2c1eed80d09_22 (fen : Nat) :
    check_b2c1eed80d09_22 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_b2c1eed80d09_22 29999, check_b2c1eed80d09_22 30000, check_b2c1eed80d09_22 100000, check_b2c1eed80d09_22 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十三条　任何单位和个人不得擅自占用城市道路、桥梁、广场、地下通道及其他公共场所堆放物品、摆摊设点。
在县（市、区）人民政府划定的临时设摊区域内的经营者应当遵守有关经营时间、地点等管理规定，并保持环境卫生整洁。
违反第一款规定的，责令改正；不改正的，处以三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_23 := inBand 30000 100000
theorem rule_b2c1eed80d09_23 (fen : Nat) :
    check_b2c1eed80d09_23 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_b2c1eed80d09_23 29999, check_b2c1eed80d09_23 30000, check_b2c1eed80d09_23 100000, check_b2c1eed80d09_23 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十四条　禁止下列影响城市环境卫生的行为：
（一）随地吐痰、便溺，乱扔烟蒂、纸屑、塑料袋、食物残渣等垃圾；
（二）从屋内、车内向外抛掷垃圾；
（三）随意排放或者倾倒污水、污物；
（四）在城市道路、河道两侧、广场等公共场所和环卫设施内焚烧树叶、垃圾或者其他物品；
（五）其他影响城市环境卫生的行为。
违反本条规定的，由城市管理部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_24 := inBand 10000 100000
theorem rule_b2c1eed80d09_24 (fen : Nat) :
    check_b2c1eed80d09_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b2c1eed80d09_24 9999, check_b2c1eed80d09_24 10000, check_b2c1eed80d09_24 100000, check_b2c1eed80d09_24 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第二十九条　从事废品收购和废弃物接纳作业的，应当保持经营场所周围环境卫生整洁，采取措施，防止污染环境卫生。
违反前款规定的，责令限期改正；逾期不改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b2c1eed80d09_29 := inBand 20000 100000
theorem rule_b2c1eed80d09_29 (fen : Nat) :
    check_b2c1eed80d09_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b2c1eed80d09_29 19999, check_b2c1eed80d09_29 20000, check_b2c1eed80d09_29 100000, check_b2c1eed80d09_29 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第三十条　因栽培、修剪树木、花草、浇灌植物等作业产生渣土、枝叶等杂物的，作业单位应当及时清除。
违反前款规定的，责令限期清除；逾期不清除的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b2c1eed80d09_30 := inBand 100000 500000
theorem rule_b2c1eed80d09_30 (fen : Nat) :
    check_b2c1eed80d09_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b2c1eed80d09_30 99999, check_b2c1eed80d09_30 100000, check_b2c1eed80d09_30 500000, check_b2c1eed80d09_30 500001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第三十一条　城市建筑垃圾的处置场地由城市管理部门会同相关部门统一设置。
城市工程建设单位，应当在开工前向城市管理部门申报建筑垃圾处置计划，交纳建筑垃圾处置费，在指定地点倾倒建筑垃圾。
违反第二款规定未交纳建筑垃圾处置费的，限期补交；未在指定地点倾倒建筑垃圾的，责令清除，并按照每倾倒一立方米处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b2c1eed80d09_31 := inBand 20000 50000
theorem rule_b2c1eed80d09_31 (fen : Nat) :
    check_b2c1eed80d09_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b2c1eed80d09_31 19999, check_b2c1eed80d09_31 20000, check_b2c1eed80d09_31 50000, check_b2c1eed80d09_31 50001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第三十二条　对居民装修房屋产生的垃圾，业主、物业服务企业或者社区居委会应当及时清运至城市管理部门指定的场所。
违反规定未将装修垃圾运至指定场所的，由城市管理部门责令清除倾倒的垃圾，并按照每倾倒一立方米处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b2c1eed80d09_32 := inBand 20000 50000
theorem rule_b2c1eed80d09_32 (fen : Nat) :
    check_b2c1eed80d09_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b2c1eed80d09_32 19999, check_b2c1eed80d09_32 20000, check_b2c1eed80d09_32 50000, check_b2c1eed80d09_32 50001) =
    (false, true, true, false) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文
第十七条　在证据可能灭失或者以后难以取得的情况下，经城市管理综合行政执法部门负责人批准，可以将证据先行登记保存。
对先行登记保存的证据，应当在七日内作出处理决定，逾期未作出处理决定的，先行登记保存措施自动解除。
日数余量 · 「七日内」
-/
def check_e0b7f11ad147_17 := remaining .day 7
theorem rule_e0b7f11ad147_17 (used : Nat) :
    (∃ r : Int, check_e0b7f11ad147_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e0b7f11ad147_17 .day 6, check_e0b7f11ad147_17 .day 7, check_e0b7f11ad147_17 .day 8, check_e0b7f11ad147_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文
第二十条　城市管理综合行政执法部门采取查封、扣押措施的，应当制作查封、扣押决定书和清单，并在三十日内对违法行为作出处理决定；情况复杂的，经城市管理综合行政执法部门主要负责人批准，可以延长，但延长期限不得超过三十日。
城市管理综合行政执法部门不得对查封、扣押的工具、物品收取保管费。
日数余量 · 「三十日内」
-/
def check_e0b7f11ad147_20 := remaining .day 30
theorem rule_e0b7f11ad147_20 (used : Nat) :
    (∃ r : Int, check_e0b7f11ad147_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e0b7f11ad147_20 .day 29, check_e0b7f11ad147_20 .day 30, check_e0b7f11ad147_20 .day 31, check_e0b7f11ad147_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第四十六条　违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期改正，逾期不改的，视情节轻重，按下列规定予以处罚：
（一）纳入计划管理的非居民用水单位未按规定报送统计报表或者拒不签订计划用水管理责任书的，或者供水企业未按要求报送非居民用水单位的用水量和相关用水资料的，处300元以上1000元以下罚款；
（二）使用公共供水或者自建设施供水的非居民用水单位未按规定安装计量仪表的，处500元以上2000元以下罚款；
（三）建设单位未办理再生水利用设施建设备案的，处1000元以上2000元以下罚款；
（四）非居民用水单位或者物业管理单位擅自停止使用节水设施，或未按规定进行水量平衡测试的，处3000元以上5000元以下罚款；
（五）再生水利用设施产权单位或者再生水运营管理单位的再生水水质未达到国家城市污水再生利用分类标准的，处2000元以上5000元以下罚款；
（六）从事洗车、洗浴、游泳、水上娱乐业务的单位或者个人未安装节水设施的，处5000元以上1万元以下罚款；
（七）再生水利用设施的产权单位或运营管理单位擅自停止运行或者供水的，处5000元以上2万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期改正，逾期不改的，视情节轻重，按下列规定予以处罚：」
-/
def check_07a174633bef_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_07a174633bef_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_07a174633bef_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_07a174633bef_46, and_assoc]
example : (check_07a174633bef_46 false false false false false false false, check_07a174633bef_46 false false false false false false true, check_07a174633bef_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第四十七条　违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期改正，并视情节轻重，按下列规定予以处罚：
（一）单位或者个人将再生水管道与自来水、地下水供水管道连接的，处5000元以上1万元以下罚款；
（二）新建、改建、扩建建设项目符合再生水利用设施建设条件但未按相应规模同期建设，或者可以使用其他再生水利用设施但未配套建设再生水用水管道及其附属设施和使用再生水的，对建设单位处5万元以上10万元以下罚款；
（三）已建成的建设项目符合再生水利用设施建设条件但未按相应规模组织建设，或者可以使用其它再生水利用设施但未组织安装再生水用水管道及其附属设施和使用再生水的，对物业管理单位处5000元以上1万元以下罚款，对产权单位处3万元以上5万元以下罚款，并核减计划用水指标；
（四）新建、改建、扩建建设项目竣工后，节水设施没有建成或者没有达到国家规定要求，擅自投入使用的，对建设单位处5万元以上10万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期改正，并视情节轻重，按下列规定予以处罚：」
-/
def check_07a174633bef_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_07a174633bef_47 (x1 x2 x3 x4 : Bool) :
    check_07a174633bef_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_07a174633bef_47, and_assoc]
example : (check_07a174633bef_47 false false false false, check_07a174633bef_47 false false false true, check_07a174633bef_47 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第四十八条　违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期修复，逾期不修复的，处损失水量总价20倍以下罚款，罚款总额不超过5万元：
（一）供水企业和非居民用水单位因失修、失养或者人为造成供、用水设施、设备、器具损坏漏水的；
（二）施工单位因施工损坏供水管网造成漏水的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市城市节约用水行政主管部门责令限期修复，逾期不修复的，处损失水量总价20倍以下罚款，罚款总额不超过5万元：」
-/
def check_07a174633bef_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_07a174633bef_48 (x1 x2 : Bool) :
    check_07a174633bef_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_07a174633bef_48]
example : (check_07a174633bef_48 false false, check_07a174633bef_48 false true, check_07a174633bef_48 true false) =
    (false, true, true) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第四十九条　非居民用水单位未按要求更换原已安装的国家明令淘汰的用水器具的，由市城市节约用水行政主管部门按每套（件、只）处30元以上100元以下罚款，罚款总额最高不超过3万元。
罚款区间 · 「30元以上100元以下罚款」
-/
def check_07a174633bef_49 := inBand 3000 10000
theorem rule_07a174633bef_49 (fen : Nat) :
    check_07a174633bef_49 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (check_07a174633bef_49 2999, check_07a174633bef_49 3000, check_07a174633bef_49 10000, check_07a174633bef_49 10001) =
    (false, true, true, false) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第五十五条　禁止下列危害城市轨道交通安全的行为：
（一）擅自进入城市轨道交通控制中心、驾驶室等场所；
（二）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（三）擅自移动、遮盖安全消防警示标志、疏散导向标志、测量设施以及安全防护设备；
（四）在行车设施上丢弃物品，向城市轨道交通列车、机车、维修工程车等设施投掷物品；
（五）在城市轨道交通的地面线路轨道上铺设平交道口、平交人行道；
（六）损坏城市轨道交通设施；
（七）在城市轨道交通过湖、过河隧道控制保护区内的水域实施抛锚、拖锚等活动；
（八）在城市轨道交通地面线路或者高架线路两侧修建妨碍行车瞭望的建（构）筑物或者种植妨碍行车瞭望的树木；
（九）故意干扰城市轨道交通专用通讯频率；
（十）其他危害城市轨道交通安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通安全的行为：」
-/
def check_9fe057337e06_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_9fe057337e06_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_9fe057337e06_55 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_9fe057337e06_55, and_assoc]
example : (check_9fe057337e06_55 false false false false false false false false false false, check_9fe057337e06_55 false false false false false false false false false true, check_9fe057337e06_55 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第五十六条　违反本条例第四十二条、第四十四条规定，在城市轨道交通控制保护区和特别保护区内施工作业的单位未制定安全防护方案，或者未按照安全防护方案进行施工，或者拒绝城市轨道交通建设经营单位进入施工现场查看的，由城市管理综合行政执法或者有关行政管理部门责令限期改正，拒不改正的，处以5万元以上10万元以下罚款；造成损失或者安全事故的，依法追究相关单位及责任人法律责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_9fe057337e06_56 := inBand 5000000 10000000
theorem rule_9fe057337e06_56 (fen : Nat) :
    check_9fe057337e06_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9fe057337e06_56 4999999, check_9fe057337e06_56 5000000, check_9fe057337e06_56 10000000, check_9fe057337e06_56 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第五十七条　城市轨道交通建设经营单位有下列行为之一的，由市交通运输行政管理部门执法机构责令改正，处以1万元以上3万元以下罚款：
（一）违反本条例第二十一条规定，未经市交通运输行政管理部门组织初期运营安全评估合格，擅自投入初期运营的；
（二）违反本条例第二十五条规定，未统一设置各类导向标志，未能保持通道、出入口畅通，未在车站等醒目位置公布列车运行信息和换乘提示的；
（三）违反本条例第三十七条规定，未建立投诉受理制度或者未依法处理乘客投诉的；
（四）违反本条例第四十六条规定，未按照国家有关标准设置消防、防汛、防护、报警、救援等器材和设备，未定期进行检查、维护、更新，未能保持其完好、有效的；
（五）违反本条例第四十七条规定，未在城市轨道交通沿线采取技术保护和监测措施，未定期进行有关评估、安全性检查和评价的；
（六）违反本条例第五十一条、第五十二条规定，未及时排除故障，恢复运营或者采取相应的组织疏散、换乘、限制客流等临时措施，未及时将城市轨道交通设施发生故障的有关信息向社会公告和向市交通运输行政管理部门报告的。
任一情形 · 「城市轨道交通建设经营单位有下列行为之一的，由市交通运输行政管理部门执法机构责令改正，处以1万元以上3万元以下罚款：」
-/
def check_9fe057337e06_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9fe057337e06_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9fe057337e06_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9fe057337e06_57, and_assoc]
example : (check_9fe057337e06_57 false false false false false false, check_9fe057337e06_57 false false false false false true, check_9fe057337e06_57 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第六十条　有下列行为之一的，由城市轨道交通建设经营单位责令改正，并视情节轻重处以警告或者罚款：
（一）冒用他人优惠类记名票卡（证件）的，处以50元以上100元以下的罚款，有关信息纳入信用信息系统；
（二）在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内擅自停放车辆、堆放杂物、摆摊设点、兜售及派发印刷品的，处以50元以上200元以下罚款；
（三）在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内吸烟、乞讨、卖艺、随地便溺、吐痰和吐口香糖、乱扔垃圾等废弃物的，处以50元以上200元以下罚款；
（四）在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施上擅自书写、刻画、张贴、悬挂物品的，处以300元以上1000元以下罚款；
（五）擅自携带畜禽、宠物（导盲犬除外）进站乘车的，处以200元以上500元以下罚款；
（六）携带自行车进站乘车（已折叠的自行车除外），在车站、列车内使用滑板、溜冰鞋等代步用具的，处以50元罚款；
（七）在列车上进食（婴儿、特殊病人除外）的，处以10元以上50元以下罚款。
罚款区间 · 「50元以上100元以下的罚款」
-/
def check_9fe057337e06_60 := inBand 5000 10000
theorem rule_9fe057337e06_60 (fen : Nat) :
    check_9fe057337e06_60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_9fe057337e06_60 4999, check_9fe057337e06_60 5000, check_9fe057337e06_60 10000, check_9fe057337e06_60 10001) =
    (false, true, true, false) := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文
第二十三条　城市道路范围内禁止下列行为：
（一）擅自占用和挖掘城市道路、堆放物品、设置障碍、搭建建筑物、构筑物；
（二）运输车辆载物拖刮、泄漏、污染路面；
（三）利用城市道路附属设施进行围栏、吊装、牵拉等施工作业或者在桥梁、隧道保护范围内堆放物料等；
（四）冲洗机动车辆、倾倒污水污物；
（五）盗窃、损毁、破坏、挪动城市道路附属设施；
（六）擅自在城市道路附属设施或者桥梁、隧道上设置悬挂物；
（七）其他损坏、侵占城市道路及其附属设施的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_683f3652a228_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_683f3652a228_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_683f3652a228_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_683f3652a228_23, and_assoc]
example : (check_683f3652a228_23 false false false false false false false, check_683f3652a228_23 false false false false false false true, check_683f3652a228_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第二十条　排入城镇排水设施的污水水质应当符合国家排放标准；地方标准高于国家标准的，执行地方标准。
有下列情形之一的，应当按照国家有关规定进行预处理，达到排放标准后方可排放：
（一）排放医疗卫生、生物制造、科学实验、肉类加工等所产生的含有病原体的污水；
（二）排放含有强酸、强碱或者有毒、有害物质的污水；
（三）排放含有重金属或者放射性物质的污水；
（四）排放其他未达到排放标准的污水。
任一情形 · 「有下列情形之一的，应当按照国家有关规定进行预处理，达到排放标准后方可排放：」
-/
def check_b731d81dfe0d_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b731d81dfe0d_20 (x1 x2 x3 x4 : Bool) :
    check_b731d81dfe0d_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b731d81dfe0d_20, and_assoc]
example : (check_b731d81dfe0d_20 false false false false, check_b731d81dfe0d_20 false false false true, check_b731d81dfe0d_20 true false false false) =
    (false, true, true) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第二十三条　排水户申请办理排水许可证应当具备下列条件：
（一）污水排放口的设置符合城镇排水与污水处理专项规划的要求；
（二）排放污水的水质符合国家和地方规定的有关排放标准；
（三）按照国家有关规定建设相应的预处理设施；
（四）重点排水户按照国家有关规定在排放口设置便于采样和水量计量的专用检测井和计量设备；实行排污许可重点管理的排水户已安装主要水污染物排放自动监测设备；
（五）法律、法规规定的其他条件。
全部条件 · 「排水户申请办理排水许可证应当具备下列条件：」
-/
def check_b731d81dfe0d_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_b731d81dfe0d_23 (x1 x2 x3 x4 x5 : Bool) :
    check_b731d81dfe0d_23 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_b731d81dfe0d_23, and_assoc]
example : (check_b731d81dfe0d_23 true true true true true, check_b731d81dfe0d_23 true true true true false, check_b731d81dfe0d_23 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十一条　禁止下列危及城镇排水与污水处理设施安全的行为：
（一）损毁、盗窃城镇排水与污水处理设施；
（二）穿凿、堵塞、填埋城镇排水与污水处理设施，或者在城镇排水设施内布设其他管线；
（三）建设占压城镇排水与污水处理设施的建筑物、构筑物或者其他设施；
（四）向城镇排水与污水处理设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（五）向城镇排水与污水处理设施排放或者倾倒油污、油烟、垃圾、渣土、施工泥浆、粪便等废弃物；
（六）擅自向城镇排水设施直接加压排水；
（七）擅自启闭闸门、开启检查井盖；
（八）其他危及城镇排水与污水处理设施安全的行为。
禁止行为 · 「禁止下列危及城镇排水与污水处理设施安全的行为：」
-/
def check_b731d81dfe0d_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b731d81dfe0d_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b731d81dfe0d_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b731d81dfe0d_41, and_assoc]
example : (check_b731d81dfe0d_41 false false false false false false false false, check_b731d81dfe0d_41 false false false false false false false true, check_b731d81dfe0d_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十五条　违反本条例第十一条第二款规定，具有转输功能的排水设施的产权单位或者使用单位，擅自阻塞、填埋、缩小断面、改变功能或者高程的，由城镇排水主管部门责令限期改正，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b731d81dfe0d_45 := inBand 5000000 10000000
theorem rule_b731d81dfe0d_45 (fen : Nat) :
    check_b731d81dfe0d_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b731d81dfe0d_45 4999999, check_b731d81dfe0d_45 5000000, check_b731d81dfe0d_45 10000000, check_b731d81dfe0d_45 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十六条　违反本条例第十七条第一款规定，在雨水、污水分流区域，建设单位、施工单位将雨水管网、污水管网混接的，由城镇排水主管部门责令改正，处5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十七条第一款规定，在雨水、污水分流区域，将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对个人处2万元以上10万元以下罚款，对单位处10万元以上20万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b731d81dfe0d_46 := inBand 5000000 10000000
theorem rule_b731d81dfe0d_46 (fen : Nat) :
    check_b731d81dfe0d_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b731d81dfe0d_46 4999999, check_b731d81dfe0d_46 5000000, check_b731d81dfe0d_46 10000000, check_b731d81dfe0d_46 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十七条　违反本条例第二十条第一款规定，排入城镇排水设施的污水水质不符合排放标准的，由城镇排水主管部门责令改正，处1万元以上5万元以下罚款。
违反本条例第二十条第二款规定，未按照国家有关规定进行预处理的，由城镇排水主管部门责令改正，处5万元以上20万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b731d81dfe0d_47 := inBand 1000000 5000000
theorem rule_b731d81dfe0d_47 (fen : Nat) :
    check_b731d81dfe0d_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b731d81dfe0d_47 999999, check_b731d81dfe0d_47 1000000, check_b731d81dfe0d_47 5000000, check_b731d81dfe0d_47 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十八条　违反本条例第二十一条第三款规定，排水户未取得排水许可证向城镇排水设施排放污水的，由城镇排水主管部门责令停止违法行为，限期采取治理措施，补办排水许可证，可以处50万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十一条第三款规定，排水户未按照排水许可证的要求排放污水的，由城镇排水主管部门责令停止违法行为，限期改正，可以处5万元以下罚款；造成严重后果的，吊销排水许可证，并处5万元以上50万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_b731d81dfe0d_48 := inBand 5000000 50000000
theorem rule_b731d81dfe0d_48 (fen : Nat) :
    check_b731d81dfe0d_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b731d81dfe0d_48 4999999, check_b731d81dfe0d_48 5000000, check_b731d81dfe0d_48 50000000, check_b731d81dfe0d_48 50000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第四十九条　违反本条例第二十四条第一款规定，未建设相应的预处理设施、处理设施未正常运行的，由城镇排水主管部门责令改正，可以处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b731d81dfe0d_49 := inBand 500000 2000000
theorem rule_b731d81dfe0d_49 (fen : Nat) :
    check_b731d81dfe0d_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b731d81dfe0d_49 499999, check_b731d81dfe0d_49 500000, check_b731d81dfe0d_49 2000000, check_b731d81dfe0d_49 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第五十条　违反本条例第三十三条规定，城镇污水处理设施维护运营单位或者污泥处理处置单位对产生的污泥以及处理处置后的污泥的流向、用途、用量等未进行跟踪、记录的，或者处理处置后的污泥不符合国家有关标准的，由城镇排水主管部门责令改正，给予警告；造成严重后果的，并处10万元以上20万元以下罚款；拒不改正的，指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第三十三条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧污泥的，由城镇排水主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处20万元以上200万元以下罚款；对直接负责的主管人员和其他直接责任人员处2万元以上10万元以下罚款；情节严重的，责令限制生产、停产整治；造成严重后果的，处200万元以上500万元以下罚款；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_b731d81dfe0d_50 := inBand 10000000 20000000
theorem rule_b731d81dfe0d_50 (fen : Nat) :
    check_b731d81dfe0d_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b731d81dfe0d_50 9999999, check_b731d81dfe0d_50 10000000, check_b731d81dfe0d_50 20000000, check_b731d81dfe0d_50 20000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第五十一条　违反本条例第四十一条规定，有危及城镇排水与污水处理设施安全行为的，由城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对个人处2万元以上10万元以下罚款，对单位处10万元以上30万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_b731d81dfe0d_51 := inBand 2000000 10000000
theorem rule_b731d81dfe0d_51 (fen : Nat) :
    check_b731d81dfe0d_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b731d81dfe0d_51 1999999, check_b731d81dfe0d_51 2000000, check_b731d81dfe0d_51 10000000, check_b731d81dfe0d_51 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第五十二条　违反本条例第四十二条第二款、第四十三条第三款规定，有关单位未与施工单位、设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施的，由城镇排水主管部门责令改正，处2万元以上5万元以下罚款；造成严重后果的，处5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_b731d81dfe0d_52 := inBand 2000000 5000000
theorem rule_b731d81dfe0d_52 (fen : Nat) :
    check_b731d81dfe0d_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_b731d81dfe0d_52 1999999, check_b731d81dfe0d_52 2000000, check_b731d81dfe0d_52 5000000, check_b731d81dfe0d_52 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第五十三条　违反本条例规定，擅自拆除、改动城镇排水与污水处理设施的，由城镇排水主管部门责令改正，恢复原状或者采取其他补救措施，处5万元以上10万元以下罚款；造成严重后果的，处10万元以上30万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b731d81dfe0d_53 := inBand 5000000 10000000
theorem rule_b731d81dfe0d_53 (fen : Nat) :
    check_b731d81dfe0d_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b731d81dfe0d_53 4999999, check_b731d81dfe0d_53 5000000, check_b731d81dfe0d_53 10000000, check_b731d81dfe0d_53 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第五十四条　违反本条例规定，城镇排水与污水处理设施维护运营单位有下列情形之一的，由城镇排水主管部门责令限期改正，给予警告；逾期不改正或者造成严重后果的，处10万元以上50万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按照国家有关规定履行日常巡查、维修和养护责任，保障设施安全运行的；
（二）未及时采取防护措施、组织事故抢修的；
（三）因巡查、维护不到位，导致检查井盖丢失、损毁，造成人员伤亡和财产损失的。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_b731d81dfe0d_54 := inBand 10000000 50000000
theorem rule_b731d81dfe0d_54 (fen : Nat) :
    check_b731d81dfe0d_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b731d81dfe0d_54 9999999, check_b731d81dfe0d_54 10000000, check_b731d81dfe0d_54 50000000, check_b731d81dfe0d_54 50000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文
第三十五条　在城镇绿地内禁止下列行为：
（一）损坏花坛、绿篱、栏杆、草坪、钉栓刻划树木、攀折花木；
（二）行驶、停放车辆，燃放烟花爆竹；
（三）擅自设置广告牌、营业摊点、堆放物料；
（四）开垦种植、饲养家畜家禽；
（五）取土、挖沙、采石；
（六）偷盗、损坏雕塑、建筑小品等园林设施；
（七）其他损坏绿化及其设施的行为。
禁止行为 · 「在城镇绿地内禁止下列行为：」
-/
def check_9068056a7dfd_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9068056a7dfd_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9068056a7dfd_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9068056a7dfd_35, and_assoc]
example : (check_9068056a7dfd_35 false false false false false false false, check_9068056a7dfd_35 false false false false false false true, check_9068056a7dfd_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文
第十七条　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照规定安装、使用、维护大气污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控平台（设备）联网，保证自动监测设备正常运行，保存原始监测记录，并依法公开排放信息。
自动监测设备不能正常运行的，排污单位应当在12小时内向属地生态环境主管部门报告，并在5个工作日内恢复正常运行。自动监测设备停运期间，应当采取人工监测等方式对大气污染物进行监测，并及时向属地生态环境主管部门报送监测数据。
实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，并对监测数据的真实性、准确性负责，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于5年。
工作日数余量 · 「5个工作日内」
-/
def check_2de1d706e95b_17 := remaining .workday 5
theorem rule_2de1d706e95b_17 (used : Nat) :
    (∃ r : Int, check_2de1d706e95b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2de1d706e95b_17 .workday 4, check_2de1d706e95b_17 .workday 5, check_2de1d706e95b_17 .workday 6, check_2de1d706e95b_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文
第五十一条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查和突发生态环境事件调查处理，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门、机构按照职责分工责令改正，处5万元以上20万元以下罚款；对直接负责的主管人员和其他直接责任人员，处5000元以上5万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_2de1d706e95b_51 := inBand 5000000 20000000
theorem rule_2de1d706e95b_51 (fen : Nat) :
    check_2de1d706e95b_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2de1d706e95b_51 4999999, check_2de1d706e95b_51 5000000, check_2de1d706e95b_51 20000000, check_2de1d706e95b_51 20000001) =
    (false, true, true, false) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文
第五十三条　违反本条例规定，有下列行为之一的，由住房城乡建设等主管部门按照职责责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治：
（一）在施工现场周边、施工作业区域，未设置连续硬质围挡、采用喷淋、洒水等措施，或者工地内主要道路未进行硬化处理的；
（二）未对施工现场可能产生扬尘的物料堆放场所采用密闭式防尘网遮盖等措施的，或者未对其他非作业面的裸露场地进行覆盖的；
（三）道路挖掘施工未采取洒水等有效措施防治扬尘污染的，或者完成后未及时恢复路面的；
（四）建筑物拆除、土石方作业等易产生扬尘的施工作业时，未采取湿法作业的；
（五）施工车辆未采取除泥、冲洗等除尘措施驶出工地的。
违反本条例规定，建设单位未对未开工、停工，或者超过3个月仍未开工、恢复建设的建设用地裸露地面进行覆盖、绿化、铺装或者遮盖的，由住房城乡建设等主管部门依照前款规定进行处罚。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_2de1d706e95b_53 := inBand 1000000 10000000
theorem rule_2de1d706e95b_53 (fen : Nat) :
    check_2de1d706e95b_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2de1d706e95b_53 999999, check_2de1d706e95b_53 1000000, check_2de1d706e95b_53 10000000, check_2de1d706e95b_53 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文
第五十六条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施、未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由生态环境主管部门责令改正，处5000元以上5万元以下罚款；拒不改正的，责令停业整治。
违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由生态环境、市场监管等主管部门责令改正；拒不改正的，责令关闭，并处1万元以上10万元以下罚款。
违反本条例规定，在市、县（市、区）人民政府、开发（度假）园区管委会禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由生态环境、城市管理、市场监管等主管部门按照职责分工责令改正，没收烧烤工具和违法所得，并处500元以上5000元以下罚款；拒不改正的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_2de1d706e95b_56 := inBand 500000 5000000
theorem rule_2de1d706e95b_56 (fen : Nat) :
    check_2de1d706e95b_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2de1d706e95b_56 499999, check_2de1d706e95b_56 500000, check_2de1d706e95b_56 5000000, check_2de1d706e95b_56 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文
第二十四条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_805215e0c397_24 := reached 20230201
theorem rule_805215e0c397_24 (d : Nat) (h : check_805215e0c397_24 d) (later : Nat) (le : d ≤ later) :
    check_805215e0c397_24 later := reached_later h le
example : ¬ check_805215e0c397_24 20230131 ∧ check_805215e0c397_24 20230201 := by
  unfold check_805215e0c397_24 reached
  decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十三条　申请从事网约车经营的，应当符合下列条件：
（一）具有企业法人资格；
（二）网络服务平台数据接入公安机关和客运出租汽车管理机构的监管平台；
（三）在服务所在地设立服务机构，拥有保障服务的办公场所、培训教育场所、企业管理人员、工程技术人员；
（四）具有健全的经营管理、安全生产管理和服务质量保障制度，包括驾驶员培训教育、考核奖惩、车辆检测维护、网约车服务评价和乘客投诉处理等制度；
（五）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事网约车经营的，应当符合下列条件：」
-/
def check_b8e5cba23f30_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_b8e5cba23f30_13 (x1 x2 x3 x4 x5 : Bool) :
    check_b8e5cba23f30_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_b8e5cba23f30_13, and_assoc]
example : (check_b8e5cba23f30_13 true true true true true, check_b8e5cba23f30_13 true true true true false, check_b8e5cba23f30_13 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十五条　从事客运出租汽车经营的车辆，应当符合下列条件：
（一）有本市公安机关交通管理部门核发的机动车号牌和行驶证，车辆使用性质登记为“巡游出租客运”或者“预约出租客运”；
（二）车辆的安全性能符合国家标准《机动车运行安全技术条件》及相关规定；
（三）选用符合当地技术规定的车型；
（四）具有调度管理、车辆定位、动态监控、应急报警等功能的装置，并按要求喷涂或者粘贴明显的运营标识；
（五）按规定投保相应保险；
（六）巡游车按规定设置顶灯、计价器，外观颜色符合客运出租汽车管理机构的规定；网约车注册登记时间不超过4年，车身颜色和标识等应当与巡游车有所区别；
（七）法律、法规、规章规定的其他条件。
全部条件 · 「从事客运出租汽车经营的车辆，应当符合下列条件：」
-/
def check_b8e5cba23f30_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_b8e5cba23f30_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b8e5cba23f30_15 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_b8e5cba23f30_15, and_assoc]
example : (check_b8e5cba23f30_15 true true true true true true true, check_b8e5cba23f30_15 true true true true true true false, check_b8e5cba23f30_15 false true true true true true true) =
    (true, false, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十七条　从事客运出租汽车经营服务的驾驶员，应当符合下列条件：
（一）持有公安机关交通管理部门核发的C1以上机动车驾驶证，并具有3年以上驾驶经历；
（二）年龄在65周岁以下，身体健康；
（三）5年内无被吊销出租汽车从业资格证的记录；
（四）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续3个记分周期内没有记满12分的记录；
（五）经服务所在地客运出租汽车管理机构从业资格考试合格；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「从事客运出租汽车经营服务的驾驶员，应当符合下列条件：」
-/
def check_b8e5cba23f30_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b8e5cba23f30_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b8e5cba23f30_17 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b8e5cba23f30_17, and_assoc]
example : (check_b8e5cba23f30_17 true true true true true true, check_b8e5cba23f30_17 true true true true true false, check_b8e5cba23f30_17 false true true true true true) =
    (true, false, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十六条　网约车经营者承担承运人责任，遵守下列规定：
（一）建立服务标准和规程、车辆检修、驾驶员守则、安全行车、学习和业务培训、营运管理、服务质量管理、投诉举报等制度；
（二）通过网约车平台及服务终端，对车辆运行和服务过程进行实时动态监控，保证线上提供的驾驶员、车辆与线下实际提供服务的驾驶员、车辆一致；
（三）平台数据库向服务所在地公安机关和客运出租汽车管理机构的监管平台实时传输运营动态数据，确保数据信息真实、完整；
（四）提供不间断运营服务，并明确服务项目，公布服务质量承诺，建立服务评价体系，如实记录车辆、驾驶员服务信息；
（五）合理确定网约车运价，实行明码标价，公布计程计价方式，提供相应的出租汽车发票；
（六）保持车辆技术状况良好，对接入平台的车辆按规定喷涂或者粘贴明显的运营标识；
（七）承担驾驶员甩客、故意绕道等服务问题的管理责任，对乘客提出的服务质量问题及时调查处理并在7日内作出答复；
（八）对服务过程中发生的安全事故，承担先行赔付责任，不得以任何形式向乘客及驾驶员转移运输服务风险。不得向驾驶员转嫁或者变相转嫁经营风险；
（九）按照规定组织实施驾驶员学习教育，开展岗前培训、业务培训和日常教育指导；
（十）依法投保法律、行政法规规定的强制性保险；
（十一）不得组织或者帮助他人以私人小客车合乘名义提供网约车运营服务；
（十二）保障用户对所采集信息的知情权，采集信息不得超越网约车业务所需范围；
（十三）除配合国家机关行使监督检查权或者刑事侦查权外，不得向第三方提供用户的个人信息，不得泄露涉及国家安全的信息；
（十四）依法配合相关部门开展调取查阅数据信息等工作；
（十五）法律、法规、规章的其他规定。
日数余量 · 「7日内」
-/
def check_b8e5cba23f30_26 := remaining .day 7
theorem rule_b8e5cba23f30_26 (used : Nat) :
    (∃ r : Int, check_b8e5cba23f30_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b8e5cba23f30_26 .day 6, check_b8e5cba23f30_26 .day 7, check_b8e5cba23f30_26 .day 8, check_b8e5cba23f30_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第三十九条　客运出租汽车管理机构应当建立投诉受理机制，公布投诉受理电话。在受理投诉时应当登记投诉人的基本情况、投诉事实和要求，并按照下列程序进行处理：
（一）自受理投诉之日起3个工作日内，将投诉的事实和理由告知被投诉人，并根据需要调取被投诉车辆的运营数据；
（二）被投诉人自收到通知之日起3个工作日内，向客运出租汽车管理机构提出答辩意见和有关证据材料；
（三）自受理投诉之日起7个工作日内处理完毕，特殊情况不得超过10个工作日，并将处理情况告知投诉人。
投诉人投诉应当自权益被侵害之日起10日内提出，并提供客运出租汽车专用票据或者其他证据。
客运出租汽车经营者及驾驶员应当配合客运出租汽车管理机构的调查。
工作日数余量 · 「自受理投诉之日起3个工作日内」
-/
def check_b8e5cba23f30_39 := remaining .workday 3
theorem rule_b8e5cba23f30_39 (used : Nat) :
    (∃ r : Int, check_b8e5cba23f30_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b8e5cba23f30_39 .workday 2, check_b8e5cba23f30_39 .workday 3, check_b8e5cba23f30_39 .workday 4, check_b8e5cba23f30_39 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十一条　交通运输行政主管部门在实施监督检查过程中，有下列情形之一的，可以扣押车辆，并责令当事人15日内到指定地点接受处理：
（一）无车辆营运证件又不能当场提供有效证明的载客营运车辆；
（二）使用无效道路运输证的客运出租汽车；
（三）使用伪造、变造的巡游车专用牌照的车辆。
交通运输行政主管部门对扣押的车辆应当妥善保管，不得使用，不得收取或者变相收取保管费用。
交通运输行政主管部门依照第一款规定扣押车辆后，应当在30日内依法作出行政处理决定；情况复杂的，经部门负责人批准，可以延长，但是延长期限不得超过30日。依法处理完毕的，交通运输行政主管部门应当及时返还扣押车辆。违法行为人在法定期限内不申请行政复议或者提起行政诉讼，经催告、公告发布90日内仍不履行的，交通运输行政主管部门可以对扣押车辆依法作出拍卖等处理；被扣押车辆属于拼装车或者已经达到报废标准的，移送公安机关交通管理部门依法处理。
公安机关交通管理部门对拍卖或者报废的车辆依法清除违法记录，办理转籍或者注销手续。
日数余量 · 「30日内」
-/
def check_b8e5cba23f30_41 := remaining .day 30
theorem rule_b8e5cba23f30_41 (used : Nat) :
    (∃ r : Int, check_b8e5cba23f30_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8e5cba23f30_41 .day 29, check_b8e5cba23f30_41 .day 30, check_b8e5cba23f30_41 .day 31, check_b8e5cba23f30_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十三条　违反本条例，有下列行为之一的，由客运出租汽车管理机构责令停止违法行为，有违法所得的，没收违法所得，并处1万元以上2万元以下罚款：
（一）未取得客运出租汽车经营许可从事客运出租汽车运营的；
（二）使用未取得道路运输证的车辆从事客运出租汽车运营的。
任一情形 · 「违反本条例，有下列行为之一的，由客运出租汽车管理机构责令停止违法行为，有违法所得的，没收违法所得，并处1万元以上2万元以下罚款：」
-/
def check_b8e5cba23f30_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b8e5cba23f30_43 (x1 x2 : Bool) :
    check_b8e5cba23f30_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b8e5cba23f30_43]
example : (check_b8e5cba23f30_43 false false, check_b8e5cba23f30_43 false true, check_b8e5cba23f30_43 true false) =
    (false, true, true) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十四条　客运出租汽车经营者有下列情形之一的，由客运出租汽车管理机构按照下列规定予以处罚：
（一）违反本条例第二十条第一款，第二十二条第一项、第三项规定，第三十一条规定的，责令限期改正，处以1000元以上3000元以下罚款；情节严重的，责令停业整顿；
（二）违反本条例第二十二条第六项，第二十六条第二项至第八项、第十一项至第十四项规定的，责令限期改正，处以5000元以上1万元以下罚款，情节严重的，处以1万元以上3万元以下罚款；
（三）违反本条例第二十二条第五项和第二十六条第十项规定的，由客运出租汽车管理机构责令限期改正；拒不改正的，吊销道路运输经营许可证或者道路运输证。
违反本条例第二十二条第四项规定的，由价格主管部门依法予以处罚。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_b8e5cba23f30_44 := inBand 100000 300000
theorem rule_b8e5cba23f30_44 (fen : Nat) :
    check_b8e5cba23f30_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b8e5cba23f30_44 99999, check_b8e5cba23f30_44 100000, check_b8e5cba23f30_44 300000, check_b8e5cba23f30_44 300001) =
    (false, true, true, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十五条　客运出租汽车驾驶员有下列情形之一的，由客运出租汽车管理机构按照下列规定予以处罚：
（一）违反本条例第二十三条第二项、第四项，第二十五条第五项，第二十七条第五项规定的，责令限期改正，处以100元以上300元以下罚款；
（二）违反本条例第二十三条第一项、第五项至第七项、第九项，第二十五条第一项、第二项、第四项，第二十七条第二项、第三项、第六项规定的，责令限期改正，处以500元以上1000元以下罚款；
（三）违反本条例第二十三条第三项规定的，责令限期改正，处以200元以上1000元以下罚款；
（四）违反本条例第二十三条第八项，第二十四条第一款，第二十五条第三项，第二十七条第四项规定的，责令限期改正，处以1000以上2000元以下罚款；
（五）违反本条例第二十七条第一项规定的，责令限期改正，处以5000元以上1万元以下罚款，情节严重的，处以1万元以上3万元以下罚款；
（六）违反本条例第三十条规定的，处以5000元以上2万元以下罚款。
违反本条例第二十三条第六项至第九项，第二十四条第一款，第二十五条第三项，第二十七条第一项至第四项、第六项，第三十条规定，情节严重的，吊销其从业资格证，五年内不得从事客运出租汽车运营服务。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_b8e5cba23f30_45 := inBand 10000 30000
theorem rule_b8e5cba23f30_45 (fen : Nat) :
    check_b8e5cba23f30_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_b8e5cba23f30_45 9999, check_b8e5cba23f30_45 10000, check_b8e5cba23f30_45 30000, check_b8e5cba23f30_45 30001) =
    (false, true, true, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十七条　违反本条例第三十三条规定的，由客运出租汽车管理机构责令停止违法行为，没收非法证件或者设施，并处5000元以上2万元以下罚款。
使用伪造、变造的客运出租汽车专用牌照的，由公安机关依照有关法律法规予以处罚。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b8e5cba23f30_47 := inBand 500000 2000000
theorem rule_b8e5cba23f30_47 (fen : Nat) :
    check_b8e5cba23f30_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b8e5cba23f30_47 499999, check_b8e5cba23f30_47 500000, check_b8e5cba23f30_47 2000000, check_b8e5cba23f30_47 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第四十九条　有下列情形之一的，由客运出租汽车管理机构吊销道路运输证：
（一）违规变更巡游车车辆经营主体的；
（二）本车有2名以上驾驶员在考核周期内结果B级的；
（三）客运出租汽车经营者服务质量信誉考核结果连续两年或者累计四次B级的；
（四）经营过程中出现重大服务质量问题、重大安全生产责任事故、违法经营情节严重的。
任一情形 · 「有下列情形之一的，由客运出租汽车管理机构吊销道路运输证：」
-/
def check_b8e5cba23f30_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b8e5cba23f30_49 (x1 x2 x3 x4 : Bool) :
    check_b8e5cba23f30_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b8e5cba23f30_49, and_assoc]
example : (check_b8e5cba23f30_49 false false false false, check_b8e5cba23f30_49 false false false true, check_b8e5cba23f30_49 true false false false) =
    (false, true, true) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第十六条　在劳动关系存续期间，有下列情形之一的，用人单位应当从劳动者工资中代扣或者代缴：
（一）应当由劳动者个人缴纳的税款；
（二）应当由劳动者个人缴纳的社会保险费；
（三）协助人民法院执行判决、裁定由劳动者负担的抚养费、赡养费等费用；
（四）法律、法规规定的其他费用。
任一情形 · 「在劳动关系存续期间，有下列情形之一的，用人单位应当从劳动者工资中代扣或者代缴：」
-/
def check_3aa9a383fe68_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3aa9a383fe68_16 (x1 x2 x3 x4 : Bool) :
    check_3aa9a383fe68_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3aa9a383fe68_16, and_assoc]
example : (check_3aa9a383fe68_16 false false false false, check_3aa9a383fe68_16 false false false true, check_3aa9a383fe68_16 true false false false) =
    (false, true, true) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第三十六条　劳动者发现用人单位有下列情形之一的，有权向人力资源社会保障部门举报：
（一）未按照劳动合同约定支付工资的；
（二）支付工资低于当地最低工资标准的；
（三）克扣或者无故拖欠工资的；
（四）拒不支付延长工作时间工资的；
（五）用人单位因拖欠工资有意转移财产，法定代表人或者经营负责人有意回避、逃匿的；
（六）影响工资支付的其他情形。
任一情形 · 「劳动者发现用人单位有下列情形之一的，有权向人力资源社会保障部门举报：」
-/
def check_3aa9a383fe68_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3aa9a383fe68_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3aa9a383fe68_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3aa9a383fe68_36, and_assoc]
example : (check_3aa9a383fe68_36 false false false false false false, check_3aa9a383fe68_36 false false false false false true, check_3aa9a383fe68_36 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第四十一条　用人单位有下列情形之一的，由市、县（市、区）人力资源社会保障部门责令限期改正；逾期未改正的，对用人单位处以5000元以上1万元以下罚款：
（一）未按照要求开展集体协商签订集体合同的；
（二）未依法制定工资支付制度并告知本单位全体劳动者的；
（三）未以货币形式支付劳动者工资的；
（四）未将工资支付给劳动者本人的；
（五）未在终止或者解除劳动关系5个工作日内结清并一次性支付劳动者工资的；
（六）未向劳动者本人提供其工资清单的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_3aa9a383fe68_41 := inBand 500000 1000000
theorem rule_3aa9a383fe68_41 (fen : Nat) :
    check_3aa9a383fe68_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3aa9a383fe68_41 499999, check_3aa9a383fe68_41 500000, check_3aa9a383fe68_41 1000000, check_3aa9a383fe68_41 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第四十二条　用人单位有下列情形之一的，由市、县（市、区）人力资源社会保障部门责令限期支付劳动报酬、加班费；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之百以下的标准向劳动者加付赔偿金：
（一）未按照劳动合同的约定或者国家规定及时足额支付劳动者劳动报酬的；
（二）低于当地最低工资标准支付劳动者工资的；
（三）安排加班不支付加班费的；
（四）解除或者终止劳动合同，未依法向劳动者支付经济补偿的。
拖欠工资涉及10人以上或者超过3个月或者拖欠工资数额超过10万元的，由市、县（市、区）人力资源社会保障部门对用人单位处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_3aa9a383fe68_42 := inBand 5000000 10000000
theorem rule_3aa9a383fe68_42 (fen : Nat) :
    check_3aa9a383fe68_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3aa9a383fe68_42 4999999, check_3aa9a383fe68_42 5000000, check_3aa9a383fe68_42 10000000, check_3aa9a383fe68_42 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第四十三条　工程建设领域施工单位未对劳动者实行实名制管理并建立管理台帐的，由市、县（市、区）人力资源社会保障部门责令限期改正；逾期未改正的，对用人单位处以1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_3aa9a383fe68_43 := inBand 1000000 2000000
theorem rule_3aa9a383fe68_43 (fen : Nat) :
    check_3aa9a383fe68_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3aa9a383fe68_43 999999, check_3aa9a383fe68_43 1000000, check_3aa9a383fe68_43 2000000, check_3aa9a383fe68_43 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第四十四条　工程建设领域施工单位未按照规定实行工资专户管理的，由市、县（市、区）人力资源社会保障部门责令限期改正；逾期未改正的，处以1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_3aa9a383fe68_44 := inBand 1000000 2000000
theorem rule_3aa9a383fe68_44 (fen : Nat) :
    check_3aa9a383fe68_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3aa9a383fe68_44 999999, check_3aa9a383fe68_44 1000000, check_3aa9a383fe68_44 2000000, check_3aa9a383fe68_44 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第四十六条　用人单位法定代表人或者主要负责人无正当理由不到现场协助处理因拖欠、克扣工资等引发严重影响公共秩序事件的，由市、县（市、区）人力资源社会保障部门处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_3aa9a383fe68_46 := inBand 1000000 5000000
theorem rule_3aa9a383fe68_46 (fen : Nat) :
    check_3aa9a383fe68_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3aa9a383fe68_46 999999, check_3aa9a383fe68_46 1000000, check_3aa9a383fe68_46 5000000, check_3aa9a383fe68_46 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文
第二十四条　志愿者组织安排志愿者开展志愿服务时，有下列情形之一的，志愿者组织应当与志愿者、志愿服务对象签订书面协议，明确各方的权利和义务：
（一）可能危及人身安全、有损身体健康；
（二）为大型社会公益活动提供志愿服务；
（三）组织志愿者在本行政区域以外开展志愿服务活动；
（四）任何一方要求签订书面协议。
任一情形 · 「志愿者组织安排志愿者开展志愿服务时，有下列情形之一的，志愿者组织应当与志愿者、志愿服务对象签订书面协议，明确各方的权利和义务：」
-/
def check_1c29325dfb70_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c29325dfb70_24 (x1 x2 x3 x4 : Bool) :
    check_1c29325dfb70_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c29325dfb70_24, and_assoc]
example : (check_1c29325dfb70_24 false false false false, check_1c29325dfb70_24 false false false true, check_1c29325dfb70_24 true false false false) =
    (false, true, true) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第二十九条　有下列行为之一的，由工商行政管理部门予以处罚：
（一）违反本条例第七条第一款、第九条、第十条规定，未取得户外广告登记证发布户外广告的，责令限期改正，没收非法所得，可并处5000元以上2万元以下罚款；
（二）违反本条例第十一条、第十二条规定的，责令限期改正，处以1000元以上5000元以下罚款；逾期不改正的，吊销《户外广告登记证》。
任一情形 · 「有下列行为之一的，由工商行政管理部门予以处罚：」
-/
def check_9ba129a496f0_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9ba129a496f0_29 (x1 x2 : Bool) :
    check_9ba129a496f0_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9ba129a496f0_29]
example : (check_9ba129a496f0_29 false false, check_9ba129a496f0_29 false true, check_9ba129a496f0_29 true false) =
    (false, true, true) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第三十条　有下列行为之一的，由城市管理行政部门予以处罚：
（一）违反本条例第十六条第一款、第十七条、第十八条、第十九条规定的，责令限期改正；逾期不改正的，处以1万元以上3万元以下罚款，并依法拆除广告设施，费用由责任人承担；
（二）违反本条例第二十一条规定的，责令限期改正；逾期不改正的，处以1000元以上5000元以下的罚款；
（三）违反本条例第二十七条规定的，责令清除，没收其物品和相关工具，对行为人并处300元以上1000元以下的罚款；对制作者、经营者处1万元以上3万元以下的罚款，并可采取限制通讯服务的措施。
任一情形 · 「有下列行为之一的，由城市管理行政部门予以处罚：」
-/
def check_9ba129a496f0_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9ba129a496f0_30 (x1 x2 x3 : Bool) :
    check_9ba129a496f0_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9ba129a496f0_30, and_assoc]
example : (check_9ba129a496f0_30 false false false, check_9ba129a496f0_30 false false true, check_9ba129a496f0_30 true false false) =
    (false, true, true) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第三十二条　违反本条例第二十六条规定的，由工商行政管理或者城市管理行政部门吊销《户外广告登记证》或者《昆明市户外广告设施设置许可证》，并处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_9ba129a496f0_32 := inBand 1000000 3000000
theorem rule_9ba129a496f0_32 (fen : Nat) :
    check_9ba129a496f0_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9ba129a496f0_32 999999, check_9ba129a496f0_32 1000000, check_9ba129a496f0_32 3000000, check_9ba129a496f0_32 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文
第三十七条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_7299504fe63b_37 := reached 20181201
theorem rule_7299504fe63b_37 (d : Nat) (h : check_7299504fe63b_37 d) (later : Nat) (le : d ≤ later) :
    check_7299504fe63b_37 later := reached_later h le
example : ¬ check_7299504fe63b_37 20181130 ∧ check_7299504fe63b_37 20181201 := by
  unfold check_7299504fe63b_37 reached
  decide

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文
第四条　观赏红嘴鸥时，禁止下列行为：
（一）故意侵扰、惊吓、驱赶、伤害红嘴鸥；
（二）在红嘴鸥聚集觅食、栖息地，燃放烟花爆竹、擅自放飞无人机等惊扰红嘴鸥的行为；
（三）非法猎捕红嘴鸥。
禁止行为 · 「观赏红嘴鸥时，禁止下列行为：」
-/
def check_a078c1ea6991_4 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a078c1ea6991_4 (x1 x2 x3 : Bool) :
    check_a078c1ea6991_4 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a078c1ea6991_4, and_assoc]
example : (check_a078c1ea6991_4 false false false, check_a078c1ea6991_4 false false true, check_a078c1ea6991_4 true false false) =
    (false, true, true) := by decide

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文
第七条　本规定自2023年11月1日起施行。
施行日 · 「本规定自2023年11月1日起施行。」
-/
def check_a078c1ea6991_7 := reached 20231101
theorem rule_a078c1ea6991_7 (d : Nat) (h : check_a078c1ea6991_7 d) (later : Nat) (le : d ≤ later) :
    check_a078c1ea6991_7 later := reached_later h le
example : ¬ check_a078c1ea6991_7 20231031 ∧ check_a078c1ea6991_7 20231101 := by
  unfold check_a078c1ea6991_7 reached
  decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第二十七条　在建设工程施工或者工、农业生产中，任何单位或者个人发现文物，应当立即停止施工或局部停工，保护现场，并及时报告当地文物行政主管部门。文物行政主管部门在接到报告后，二十四小时内提出停工或者复工意见。停工的，应当在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_1205c19a06f3_27 := remaining .day 7
theorem rule_1205c19a06f3_27 (used : Nat) :
    (∃ r : Int, check_1205c19a06f3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1205c19a06f3_27 .day 6, check_1205c19a06f3_27 .day 7, check_1205c19a06f3_27 .day 8, check_1205c19a06f3_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第三十三条　公安、工商、海关等行政主管部门和司法机关依法查缴、没收的文物，应当登记造册，妥善保管，并在结案后三十日内无偿移交文物行政主管部门。
日数余量 · 「三十日内」
-/
def check_1205c19a06f3_33 := remaining .day 30
theorem rule_1205c19a06f3_33 (used : Nat) :
    (∃ r : Int, check_1205c19a06f3_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1205c19a06f3_33 .day 29, check_1205c19a06f3_33 .day 30, check_1205c19a06f3_33 .day 31, check_1205c19a06f3_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第三十五条　擅自拆除、迁移不可移动文物的，依照《中华人民共和国文物保护法》的有关规定进行处罚。
擅自改建不可移动文物的，由县级以上文物行政主管部门责令限期恢复原状，并处五万元以上十万元以下罚款。
擅自中止迁移不可移动文物的，由县级以上文物行政主管部门责令限期完成迁移；在规定期限内拒不迁移或者造成文物损毁、灭失情节严重的，对建设单位处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1205c19a06f3_35 := inBand 5000000 10000000
theorem rule_1205c19a06f3_35 (fen : Nat) :
    check_1205c19a06f3_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1205c19a06f3_35 4999999, check_1205c19a06f3_35 5000000, check_1205c19a06f3_35 10000000, check_1205c19a06f3_35 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第三十六条　未经批准，擅自对文物保护单位进行修缮的，由县级以上文物行政主管部门责令限期补办手续，并处五千元以上五万元以下罚款。
修缮过程中，明显改变文物保护单位原状的，由县级以上文物行政主管部门责令恢复原状，并处五万元以上五十万元以下罚款，相关责任人承担相应的民事责任。
非国有不可移动文物的所有人具备修缮能力而拒不依法履行修缮义务，当地人民政府进行了抢救修缮，所有人拒不支付修缮费用的，由当地人民政府向人民法院提起诉讼。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1205c19a06f3_36 := inBand 500000 5000000
theorem rule_1205c19a06f3_36 (fen : Nat) :
    check_1205c19a06f3_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1205c19a06f3_36 499999, check_1205c19a06f3_36 500000, check_1205c19a06f3_36 5000000, check_1205c19a06f3_36 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第三十七条　在建设工程施工或工、农业生产中发现文物隐匿不报或者拒不上交的，由县级以上文物行政主管部门会同公安机关追缴文物。情节严重的，由县级以上文物行政主管部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1205c19a06f3_37 := inBand 500000 5000000
theorem rule_1205c19a06f3_37 (fen : Nat) :
    check_1205c19a06f3_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1205c19a06f3_37 499999, check_1205c19a06f3_37 500000, check_1205c19a06f3_37 5000000, check_1205c19a06f3_37 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第二十一条　旅游经营者或者旅游从业人员不得有下列行为：
（一）出租、出借旅游等级标志、导游证等有关证件；
（二）利用宗教、民俗活动或者其他方式误导、欺骗、胁迫旅游者消费；
（三）向旅游者索取合同约定之外的费用；
（四）未经旅游者书面同意转并旅游团队；
（五）降低旅游服务质量标准或者提供的旅游服务不符合规范要求；
（六）旅行社以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目，强迫或者变相强迫旅游者消费的；
（七）不按旅游合同的约定或者旅游团队运行计划表提供服务，擅自改变或者误导、欺骗旅游者改变合同内容；
（八）对旅游服务范围、内容、标准等作虚假或者使人误解的宣传；
（九）强行滞留旅游团队、甩团或者甩客；
（十）搭载与旅游团队无关的人员；
（十一）将行业管理信息平台的授权账号转借他人使用；
（十二）其他扰乱旅游市场秩序或者侵害旅游者合法权益的行为。
禁止行为 · 「旅游经营者或者旅游从业人员不得有下列行为：」
-/
def check_16951e37d460_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_16951e37d460_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_16951e37d460_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_16951e37d460_21, and_assoc]
example : (check_16951e37d460_21 false false false false false false false false false false false false, check_16951e37d460_21 false false false false false false false false false false false true, check_16951e37d460_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第二十二条　旅游客运经营者和驾驶人员在承运旅游团队时，不得有下列行为：
（一）未经车船所在公司委派承揽旅游客运业务；
（二）无故变更旅游客运线路或者更换客运车辆、船舶。
禁止行为 · 「旅游客运经营者和驾驶人员在承运旅游团队时，不得有下列行为：」
-/
def check_16951e37d460_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_16951e37d460_22 (x1 x2 : Bool) :
    check_16951e37d460_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_16951e37d460_22]
example : (check_16951e37d460_22 false false, check_16951e37d460_22 false true, check_16951e37d460_22 true false) =
    (false, true, true) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第二十八条　违反本条例第十七条、第十八条规定的，由旅游监察机构责令限期改正；逾期不改的，对旅游经营者处以5000元以上2万元以下罚款，对旅游从业人员处以1000元以上5000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_16951e37d460_28 := inBand 500000 2000000
theorem rule_16951e37d460_28 (fen : Nat) :
    check_16951e37d460_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_16951e37d460_28 499999, check_16951e37d460_28 500000, check_16951e37d460_28 2000000, check_16951e37d460_28 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第二十九条　违反本条例第十九条规定的，由旅游监察机构对旅行社处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_16951e37d460_29 := inBand 200000 1000000
theorem rule_16951e37d460_29 (fen : Nat) :
    check_16951e37d460_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_16951e37d460_29 199999, check_16951e37d460_29 200000, check_16951e37d460_29 1000000, check_16951e37d460_29 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十条　违反本条例第二十条第一款规定的，由人力资源和社会保障部门依法处理。
违反本条例第二十条第二款规定的，由旅游监察机构对旅行社处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_16951e37d460_30 := inBand 1000000 5000000
theorem rule_16951e37d460_30 (fen : Nat) :
    check_16951e37d460_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_16951e37d460_30 999999, check_16951e37d460_30 1000000, check_16951e37d460_30 5000000, check_16951e37d460_30 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十一条　违反本条例第二十一条第（一）项、第（二）项、第（三）项、第（五）项、第（九）项、第（十一）项规定的，由旅游监察机构没收违法所得，对旅游经营者并处1万元以上5万元以下罚款，对旅游从业人员并处2000元以上1万元以下罚款。
违反本条例第二十一条第（六）项规定的，由旅游监察机构对旅游经营者处以3万元以上15万元以下罚款；对旅游从业人员处以2000元以上1万元以下罚款。
违反本条例第二十一条第（四）项、第（七）项、第（八）项、第（十）项、第（十二）项规定的，由旅游监察机构对旅游经营者处以3000元以上1万元以下罚款；对旅游从业人员处以1000元以上5000元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_16951e37d460_31 := inBand 1000000 5000000
theorem rule_16951e37d460_31 (fen : Nat) :
    check_16951e37d460_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_16951e37d460_31 999999, check_16951e37d460_31 1000000, check_16951e37d460_31 5000000, check_16951e37d460_31 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十二条　违反本条例第二十二条规定情形之一的，由旅游监察机构处以3000元以上1万元以下罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_16951e37d460_32 := inBand 300000 1000000
theorem rule_16951e37d460_32 (fen : Nat) :
    check_16951e37d460_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_16951e37d460_32 299999, check_16951e37d460_32 300000, check_16951e37d460_32 1000000, check_16951e37d460_32 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十三条　违反本条例第二十三条规定的，由旅游监察机构没收违法所得，对单位并处5000元以上1万元以下罚款；对个人并处1000元罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_16951e37d460_33 := inBand 500000 1000000
theorem rule_16951e37d460_33 (fen : Nat) :
    check_16951e37d460_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_16951e37d460_33 499999, check_16951e37d460_33 500000, check_16951e37d460_33 1000000, check_16951e37d460_33 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十四条　违反本条例第二十四条、第二十五条规定的，由旅游监察机构责令限期改正；逾期不改的，处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_16951e37d460_34 := inBand 200000 1000000
theorem rule_16951e37d460_34 (fen : Nat) :
    check_16951e37d460_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_16951e37d460_34 199999, check_16951e37d460_34 200000, check_16951e37d460_34 1000000, check_16951e37d460_34 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第三十五条　违反本条例第二十六条规定的，由旅游监察机构处以3000元以上1万元以下罚款；违反有关法律、法规规定的，依法承担相应的法律责任。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_16951e37d460_35 := inBand 300000 1000000
theorem rule_16951e37d460_35 (fen : Nat) :
    check_16951e37d460_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_16951e37d460_35 299999, check_16951e37d460_35 300000, check_16951e37d460_35 1000000, check_16951e37d460_35 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文
第九条　有下列情形之一的，依法经相关部门批准后7日内到公安部门重新备案：
（一）变更单位名称或者法定代表人；
（二）增减经营网点；
（三）增减车辆或者改变车身颜色；
（四）车辆过户；
（五）变更联系地址或者营运路线；
（六）终止客运。
任一情形 · 「有下列情形之一的，依法经相关部门批准后7日内到公安部门重新备案：」
-/
def check_2ef9a32d987f_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2ef9a32d987f_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2ef9a32d987f_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2ef9a32d987f_9, and_assoc]
example : (check_2ef9a32d987f_9 false false false false false false, check_2ef9a32d987f_9 false false false false false true, check_2ef9a32d987f_9 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文
第十四条　村务公开监督小组和民主理财小组成员在村民委员会和村民小组换届选举完成后的20日内产生，产生后5日内报乡（镇）人民政府和街道办事处备案。
村务公开监督小组和民主理财小组成员出现缺额时，应当补选。
日数余量 · 「20日内」
-/
def check_b486ba50a4e7_14 := remaining .day 20
theorem rule_b486ba50a4e7_14 (used : Nat) :
    (∃ r : Int, check_b486ba50a4e7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b486ba50a4e7_14 .day 19, check_b486ba50a4e7_14 .day 20, check_b486ba50a4e7_14 .day 21, check_b486ba50a4e7_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第十一条　在三级保护区内禁止下列行为：
（一）新建、扩建直接或间接向水体排放污染物的建设项目；
（二）在禁止开垦区内开垦土地；
（三）盗伐滥伐林木，破坏水源涵养林、护岸林以及与保护水源有关的植被；
（四）破坏水库枢纽工程、堤防、护岸和防汛、水文、水质监测、环境监测等设施；
（五）使用对人体有害的鱼药；
（六）使用含磷洗涤用品及不可自然降解的泡沫塑料制品；
（七）移动、破坏界桩、界碑等警示标志；
（八）可能污染水源的其他行为。
禁止行为 · 「在三级保护区内禁止下列行为：」
-/
def check_846d07661d62_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_846d07661d62_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_846d07661d62_11 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_846d07661d62_11, and_assoc]
example : (check_846d07661d62_11 false false false false false false false false, check_846d07661d62_11 false false false false false false false true, check_846d07661d62_11 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第十二条　在二级保护区内除遵守第十一条规定外，还禁止下列行为：
（一）新建、扩建与供水设施、保护水源、改善水质无关的建设项目；
（二）新建、扩建排污口；
（三）设置畜禽养殖场；
（四）旅游、露营、野炊；
（五）设置有害化学物品的仓库或者堆栈；
（六）无防护措施运输强酸、强碱、毒性液体、有机溶剂、石油类、高毒高残留农药等危险物品的车辆进入；
（七）洗矿、挖沙、采石、取土等破坏水质的活动。
禁止行为 · 「在二级保护区内除遵守第十一条规定外，还禁止下列行为：」
-/
def check_846d07661d62_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_846d07661d62_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_846d07661d62_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_846d07661d62_12, and_assoc]
example : (check_846d07661d62_12 false false false false false false false, check_846d07661d62_12 false false false false false false true, check_846d07661d62_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第十三条　在一级保护区内除遵守第十一、第十二条规定外，还禁止下列行为：
（一）设置排污口，直接或间接向水体排放污水、废液；
（二）与水源保护无关和产生污染的船只下水；
（三）向水域、陆域倾倒、堆放、掩埋废液、废渣、病死畜禽及其他废弃物；
（四）在水域游泳，水上训练以及其他体育、娱乐活动；
（五）在水体内或临近水源的地方洗刷车辆、衣物和其他器具；
（六）毒鱼、炸鱼、电鱼、钓鱼、偷盗水生动物和猎捕水禽；
（七）围滩造田、围库造塘、网箱养殖和放养畜禽；
（八）设置商业、饮食、服务网点。
禁止行为 · 「在一级保护区内除遵守第十一、第十二条规定外，还禁止下列行为：」
-/
def check_846d07661d62_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_846d07661d62_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_846d07661d62_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_846d07661d62_13, and_assoc]
example : (check_846d07661d62_13 false false false false false false false false, check_846d07661d62_13 false false false false false false false true, check_846d07661d62_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第三十二条　违反本条例第十二条第（三）、（四）项和第十三条第（二）、（四）、（五）项规定的，分别由县级以上水行政主管部门、环境保护行政主管部门责令其停止违法行为，采取补救措施，并对责任单位处以5000元以上2万元以下的罚款，对责任人处以200元以上2000元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_846d07661d62_32 := inBand 500000 2000000
theorem rule_846d07661d62_32 (fen : Nat) :
    check_846d07661d62_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_846d07661d62_32 499999, check_846d07661d62_32 500000, check_846d07661d62_32 2000000, check_846d07661d62_32 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第三十四条　违反本条例第十一条第（七）项规定的，由县级以上水行政主管部门责令其停止违法行为，可以并处500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_846d07661d62_34 := inBand 50000 300000
theorem rule_846d07661d62_34 (fen : Nat) :
    check_846d07661d62_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_846d07661d62_34 49999, check_846d07661d62_34 50000, check_846d07661d62_34 300000, check_846d07661d62_34 300001) =
    (false, true, true, false) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文
第六条　有下列情形之一的单位和个人，由市、县（市、区）人民政府、档案行政主管部门或者有关主管部门给予表彰奖励：
（一）在档案的规范化管理、服务工作中作出显著成绩的；
（二）采用先进技术管理、保护、利用档案，在理论研究和科学应用方面作出重要贡献的；
（三）向国家捐赠重要、珍贵档案的；
（四）制止、举报违反档案法律、法规行为，表现突出的；
（五）其他在档案工作中成绩显著的。
任一情形 · 「有下列情形之一的单位和个人，由市、县（市、区）人民政府、档案行政主管部门或者有关主管部门给予表彰奖励：」
-/
def check_89fe06818301_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89fe06818301_6 (x1 x2 x3 x4 x5 : Bool) :
    check_89fe06818301_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89fe06818301_6, and_assoc]
example : (check_89fe06818301_6 false false false false false, check_89fe06818301_6 false false false false true, check_89fe06818301_6 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文
第十六条　有下列情形之一的，有关单位应当在工作开展前到同级的档案行政主管部门办理档案登记备案，并在档案行政主管部门监督、指导下开展档案材料的收集、整理和归档工作：
（一）行政区划的变动；
（二）机关、团体的建立、变更或者撤销；
（三）列入市、县（市、区）的重点建设工程、重大科技专项以及有关普查项目；
（四）举办或者承办的具有重大影响的活动；
（五）涉及本地区政治、经济、文化、社会等其他重大事项。
任一情形 · 「有下列情形之一的，有关单位应当在工作开展前到同级的档案行政主管部门办理档案登记备案，并在档案行政主管部门监督、指导下开展档案材料的收集、整理和归档工作：」
-/
def check_89fe06818301_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89fe06818301_16 (x1 x2 x3 x4 x5 : Bool) :
    check_89fe06818301_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89fe06818301_16, and_assoc]
example : (check_89fe06818301_16 false false false false false, check_89fe06818301_16 false false false false true, check_89fe06818301_16 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文
第二十三条　国家机关、社会团体、企业事业单位和其他组织应当按照下列规定向各类档案馆移交档案：
（一）属于市、县（市、区）国家综合档案馆接收范围的档案按国家规定定期向档案馆移交；
（二）城市建设项目在工程竣工验收合格后的6个月内向各级城建档案馆（室）移交档案原件；其他专业档案的报送、移交，国家另有规定的从其规定，没有规定的按照行业标准执行；
（三）开发区派驻机构、直属企业事业单位及托管乡、镇、街道办事处的档案，自形成之日起5年内向开发区档案馆（室）移交。开发区内建设项目、科研成果在项目验收合格后的6个月内向开发区档案馆（室）移交一套完整档案；
（四）列入各单位综合档案室接收范围的档案，在次年6月底前向本单位的档案室移交。其中会计档案在会计年度终了后，可暂由会计机构保管1年，期满之后，由会计机构编制移交清册，移交本单位档案机构统一保管。科研成果、试制产品、建设工程、设备更新等技术项目的档案，在该项目完成后移交；
（五）涉及本地区重大政治、经济、文化、社会等活动形成的档案，自活动（工作）结束之日起90日内向上级主管部门或所在地国家综合档案馆移交。
前款所列第（一）、（二）、（三）、（五）项，因故延长档案移交期限的，应当取得接收档案的档案馆同意。
日数余量 · 「自活动（工作）结束之日起90日内」
-/
def check_89fe06818301_23 := remaining .day 90
theorem rule_89fe06818301_23 (used : Nat) :
    (∃ r : Int, check_89fe06818301_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_89fe06818301_23 .day 89, check_89fe06818301_23 .day 90, check_89fe06818301_23 .day 91, check_89fe06818301_23 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文
第四十二条　违反本条例规定，有下列行为之一的，由市、县（市、区）档案行政主管部门根据档案的价值和数量，对单位处以2万元以上10万元以下的罚款；对主管人员和其他直接责任人员分别处以1000元以上5000元以下的罚款；没收违法所得；造成损失的，承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）损毁、丢失、窃取属于国家所有档案的；
（二）未采取有效管理措施，造成档案损失的；
（三）擅自出卖、赠送、交换、销毁属于国家所有的档案，造成严重后果的；
（四）违反规定向档案馆以外的单位和个人出卖、转让、赠送对国家和社会具有保存价值或者应当保密的非国家所有档案的；
（五）勾抹、描摹、涂改或者伪造、剪裁、抽取档案的；
（六）未经档案所有人同意，抄录、复制或者泄露档案内容的。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_89fe06818301_42 := inBand 2000000 10000000
theorem rule_89fe06818301_42 (fen : Nat) :
    check_89fe06818301_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_89fe06818301_42 1999999, check_89fe06818301_42 2000000, check_89fe06818301_42 10000000, check_89fe06818301_42 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第十一条　遗体应当在7日内火化，腐烂遗体立即火化。需要延期火化的，应当经县（市、区）民政行政主管部门或者司法机关批准。
患传染病死亡的，按照《中华人民共和国传染病防治法》有关规定实行火化。
日数余量 · 「7日内」
-/
def check_966939bbf22f_11 := remaining .day 7
theorem rule_966939bbf22f_11 (used : Nat) :
    (∃ r : Int, check_966939bbf22f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_966939bbf22f_11 .day 6, check_966939bbf22f_11 .day 7, check_966939bbf22f_11 .day 8, check_966939bbf22f_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第十九条　殡仪馆提供遗体运送、冷藏、火化保障性服务，应当按照省、市价格行政主管部门批准的标准收费。
殡仪服务单位不得强迫丧属接受丧葬服务。
殡仪服务人员应当遵守职业道德，不得利用工作之便索要或者收受财物。
丧属的合法权益受到侵害的，可以向民政行政主管部门所属的殡葬管理机构投诉，受理投诉的机构应当在10日内给予答复。
日数余量 · 「10日内」
-/
def check_966939bbf22f_19 := remaining .day 10
theorem rule_966939bbf22f_19 (used : Nat) :
    (∃ r : Int, check_966939bbf22f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_966939bbf22f_19 .day 9, check_966939bbf22f_19 .day 10, check_966939bbf22f_19 .day 11, check_966939bbf22f_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第二十六条　任何单位和个人不得有下列行为：
（一）转让、有奖销售、炒买炒卖公墓墓穴或者骨灰存放格位；
（二）恢复或者新建宗族墓地；
（三）在公墓以外出售墓地、修墓立碑；
（四）将骨灰装棺土葬。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_966939bbf22f_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_966939bbf22f_26 (x1 x2 x3 x4 : Bool) :
    check_966939bbf22f_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_966939bbf22f_26, and_assoc]
example : (check_966939bbf22f_26 false false false false, check_966939bbf22f_26 false false false true, check_966939bbf22f_26 true false false false) =
    (false, true, true) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第二十七条　违反本条例第八条第一款、第三款，第十一条第一款规定的，由县（市、区）民政行政主管部门责令限期火化，逾期不火化的，由县级人民政府依法强行火化，火化费用由丧属承担，并可对丧属或者责任人处以200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_966939bbf22f_27 := inBand 20000 100000
theorem rule_966939bbf22f_27 (fen : Nat) :
    check_966939bbf22f_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_966939bbf22f_27 19999, check_966939bbf22f_27 20000, check_966939bbf22f_27 100000, check_966939bbf22f_27 100001) =
    (false, true, true, false) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第二十八条　违反本条例第九条第一款、第二款规定的，由街道办事处或者乡（镇）人民政府责令限期改正，拒不改正的，依法强行搬迁，并对责任人处以100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_966939bbf22f_28 := inBand 10000 50000
theorem rule_966939bbf22f_28 (fen : Nat) :
    check_966939bbf22f_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_966939bbf22f_28 9999, check_966939bbf22f_28 10000, check_966939bbf22f_28 50000, check_966939bbf22f_28 50001) =
    (false, true, true, false) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第三十一条　违反本条例第十七条第一款、第二款规定的，由民政行政主管部门或者乡（镇）人民政府、街道办事处予以制止；违反市容和社会治安管理规定的，由城管、公安机关依法予以处罚；造成损失的，应当依法赔偿；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第三款规定，殡仪馆、骨灰寄存场所、公墓的管理者不按照要求设置使用明火地点的，由民政行政主管部门责令改正；拒不改正的，对单位处以1000元以上3000元以下的罚款；参加祭祀的单位和个人，不按照要求使用明火的，由林业、消防等行政管理部门依法处理。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_966939bbf22f_31 := inBand 100000 300000
theorem rule_966939bbf22f_31 (fen : Nat) :
    check_966939bbf22f_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_966939bbf22f_31 99999, check_966939bbf22f_31 100000, check_966939bbf22f_31 300000, check_966939bbf22f_31 300001) =
    (false, true, true, false) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第三十三条　违反本条例规定，非法建立公墓的，由民政行政主管部门会同规划、国土、林业等相关行政管理部门予以取缔，责令恢复原状；违反本条例第二十条，第二十一条，第二十三条第二款、第三款，第二十五条第三款规定的，由县（市、区）民政行政主管部门责令限期改正。有违法所得的，没收违法所得，并处违法所得1倍以上3倍以下的罚款；没有违法所得的，可处1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_966939bbf22f_33 := inBand 100000 300000
theorem rule_966939bbf22f_33 (fen : Nat) :
    check_966939bbf22f_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_966939bbf22f_33 99999, check_966939bbf22f_33 100000, check_966939bbf22f_33 300000, check_966939bbf22f_33 300001) =
    (false, true, true, false) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第三十五条　违反本条例第二十六条第（一）项规定，由工商行政管理部门责令停止违法行为，有违法所得的，没收违法所得，可并处违法所得1倍以上3倍以下的罚款；没有违法所得的，处以1000元以上3000以下的罚款。
违反本条例第二十六条第（二）项、第（三）项、第（四）项规定的，由县（市、区）民政行政主管部门责令限期拆除，没收违法所得；逾期不拆除的，由县级人民政府依法强行拆除，拆除费用由责任人承担。对违法提供墓地的责任人处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_966939bbf22f_35 := inBand 100000 300000
theorem rule_966939bbf22f_35 (fen : Nat) :
    check_966939bbf22f_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_966939bbf22f_35 99999, check_966939bbf22f_35 100000, check_966939bbf22f_35 300000, check_966939bbf22f_35 300001) =
    (false, true, true, false) := by decide

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文
第十七条　政府购买教育服务的民办学校，应当具备下列条件：
（一）非营利性民办学校或者承担义务教育的营利性民办学校；
（二）依法为教职工购买社会保险和住房公积金；
（三）教职工工资不低于当地最低工资标准；
（四）规范的财务管理制度；
（五）具有较好的办学质量和社会信誉。
全部条件 · 「政府购买教育服务的民办学校，应当具备下列条件：」
-/
def check_21dfa473474e_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_21dfa473474e_17 (x1 x2 x3 x4 x5 : Bool) :
    check_21dfa473474e_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_21dfa473474e_17, and_assoc]
example : (check_21dfa473474e_17 true true true true true, check_21dfa473474e_17 true true true true false, check_21dfa473474e_17 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第十条　流动人口应当自到达居住地之日起5个工作日内持本人居民身份证或者其他有效身份证明向公安派出所或者辖区流动人口服务管理中心（站）申报居住登记信息；不能出示居民身份证或者其他有效身份证明的，应当配合公安机关采集与其身份信息相关的信息。
工作日数余量 · 「自到达居住地之日起5个工作日内」
-/
def check_3ea0235e0099_10 := remaining .workday 5
theorem rule_3ea0235e0099_10 (used : Nat) :
    (∃ r : Int, check_3ea0235e0099_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3ea0235e0099_10 .workday 4, check_3ea0235e0099_10 .workday 5, check_3ea0235e0099_10 .workday 6, check_3ea0235e0099_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第十一条　以下单位及个人为申报义务人：
（一）流动人口居所为租赁房屋的，出租人为申报义务人；
（二）流动人口居所为用人单位宿舍的，用人单位为申报义务人；
（三）流动人口居所为旅馆业或者具有留宿功能的其他经营服务场所的，经营者为申报义务人；
（四）流动人口居所为自购（建）房屋的，本人为申报义务人；
（五）流动人口居所为受他人委托管理房屋的，实际管理人为申报义务人；
（六）流动人口为在医院住院、从事护理服务人员的，医院为申报义务人；
（七）流动人口为寄宿学生或者培训人员的，学校或者培训机构为申报义务人，中、小学和幼儿园在读学生除外；
（八）流动人口为在救助机构接受救助人员的，救助机构为申报义务人；
（九）流动人口居所为上述所列情形以外房屋的，居所提供者为申报义务人。
申报义务人应当在流动人口入住、搬离之日起5个工作日内申报流动人口居住登记信息。
工作日数余量 · 「5个工作日内」
-/
def check_3ea0235e0099_11 := remaining .workday 5
theorem rule_3ea0235e0099_11 (used : Nat) :
    (∃ r : Int, check_3ea0235e0099_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3ea0235e0099_11 .workday 4, check_3ea0235e0099_11 .workday 5, check_3ea0235e0099_11 .workday 6, check_3ea0235e0099_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第二十四条　申报义务人违反本条例第十一条第二款或者第十二条规定，未按照时限申报或者虚假申报居住登记信息的，由公安机关责令限期改正；逾期未改正的，处以200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_3ea0235e0099_24 := inBand 20000 50000
theorem rule_3ea0235e0099_24 (fen : Nat) :
    check_3ea0235e0099_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3ea0235e0099_24 19999, check_3ea0235e0099_24 20000, check_3ea0235e0099_24 50000, check_3ea0235e0099_24 50001) =
    (false, true, true, false) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第二十五条　违反本条例第二十一条规定骗领、转让、出租、出借《云南省居住证》的由公安机关责令改正，给予警告，处200元以下罚款，有违法所得的，没收违法所得。
伪造、变造或者买卖《云南省居住证》的，依照治安管理处罚法处罚；构成犯罪的，依法追究刑事责任。
冒用他人的《云南省居住证》或者使用骗领的《云南省居住证》，购买、出售、使用伪造或者变造的《云南省居住证》，由公安机关处200元以上1000元以下罚款，有违法所得的，没收违法所得。伪造、变造、骗领的《云南省居住证》，由公安机关予以收缴。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_3ea0235e0099_25 := inBand 20000 100000
theorem rule_3ea0235e0099_25 (fen : Nat) :
    check_3ea0235e0099_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3ea0235e0099_25 19999, check_3ea0235e0099_25 20000, check_3ea0235e0099_25 100000, check_3ea0235e0099_25 100001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十二条　违反本条例第十五条第一款规定的，责令限期改正；逾期不改正的，对单位处以5000元以上2万元以下罚款，对个人处以1000元以上5000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_30b2145e9465_52 := inBand 500000 2000000
theorem rule_30b2145e9465_52 (fen : Nat) :
    check_30b2145e9465_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30b2145e9465_52 499999, check_30b2145e9465_52 500000, check_30b2145e9465_52 2000000, check_30b2145e9465_52 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十三条　火灾高危单位未按规定开展消防安全评估的，责令限期改正；逾期不改正的，处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_30b2145e9465_53 := inBand 200000 1000000
theorem rule_30b2145e9465_53 (fen : Nat) :
    check_30b2145e9465_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_30b2145e9465_53 199999, check_30b2145e9465_53 200000, check_30b2145e9465_53 1000000, check_30b2145e9465_53 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十四条　违反本条例第十九条第一款规定的，责令立即改正；拒不改正的，对单位处以5000元以上2万元以下罚款，情节严重的，处以2万元以上5万元以下罚款；对个人处以50元以上200元以下罚款，情节严重的，处以200元以上500元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_30b2145e9465_54 := inBand 500000 2000000
theorem rule_30b2145e9465_54 (fen : Nat) :
    check_30b2145e9465_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30b2145e9465_54 499999, check_30b2145e9465_54 500000, check_30b2145e9465_54 2000000, check_30b2145e9465_54 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十五条　建设单位在竣工后未依照本条例规定报住房和城乡建设主管部门备案的，由城市管理部门责令限期改正，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_30b2145e9465_55 := inBand 100000 500000
theorem rule_30b2145e9465_55 (fen : Nat) :
    check_30b2145e9465_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_30b2145e9465_55 99999, check_30b2145e9465_55 100000, check_30b2145e9465_55 500000, check_30b2145e9465_55 500001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十六条　在工程建设中擅自变更经住房和城乡建设主管部门审核合格的建设工程消防设计的，由城市管理部门责令停止施工或者限期改正，对责任人处以3万元以上15万元以下罚款。
罚款区间 · 「3万元以上15万元以下罚款」
-/
def check_30b2145e9465_56 := inBand 3000000 15000000
theorem rule_30b2145e9465_56 (fen : Nat) :
    check_30b2145e9465_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_30b2145e9465_56 2999999, check_30b2145e9465_56 3000000, check_30b2145e9465_56 15000000, check_30b2145e9465_56 15000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十七条　违反本条例第二十五条规定的，由城市管理部门责令限期改正；逾期不改正的，责令停止施工，处以5000元以上2万元以下罚款，并对直接责任人处以1000元以上3000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_30b2145e9465_57 := inBand 500000 2000000
theorem rule_30b2145e9465_57 (fen : Nat) :
    check_30b2145e9465_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30b2145e9465_57 499999, check_30b2145e9465_57 500000, check_30b2145e9465_57 2000000, check_30b2145e9465_57 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十八条　设置影响登高消防车作业的障碍物，或者在高层、地下建筑内生产、经营、储存、使用易燃易爆危险品的，责令改正，对单位处以5000元以上2万元以下罚款。
个人有前款行为的，处以500元罚款。
高层建筑的管理人、使用人维修消防设施未采取有效措施的，责令改正，处以1万元以上3万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_30b2145e9465_58 := inBand 500000 2000000
theorem rule_30b2145e9465_58 (fen : Nat) :
    check_30b2145e9465_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30b2145e9465_58 499999, check_30b2145e9465_58 500000, check_30b2145e9465_58 2000000, check_30b2145e9465_58 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十九条　违反本条例第二十八条第二、三项规定的，责令改正，处以1000元以上5000元以下罚款。
违反本条例第二十八条第四项规定的，责令改正，处以警告或者500元以上2000元以下罚款。
个人有前款行为的，责令限期改正，逾期不改正的，处以500元罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_30b2145e9465_59 := inBand 100000 500000
theorem rule_30b2145e9465_59 (fen : Nat) :
    check_30b2145e9465_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_30b2145e9465_59 99999, check_30b2145e9465_59 100000, check_30b2145e9465_59 500000, check_30b2145e9465_59 500001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第六十条　消防控制室值班人员少于二人或者未实行二十四小时值班制度的，责令改正，对单位处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_30b2145e9465_60 := inBand 100000 500000
theorem rule_30b2145e9465_60 (fen : Nat) :
    check_30b2145e9465_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_30b2145e9465_60 99999, check_30b2145e9465_60 100000, check_30b2145e9465_60 500000, check_30b2145e9465_60 500001) =
    (false, true, true, false) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第六十一条　消防设施检测、消防安全培训等消防技术服务机构及其执业人员未取得相应资质、资格或者超范围执业的，责令改正，处以1万元以上3万元以下罚款，并对直接负责人处以2000元以上1万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_30b2145e9465_61 := inBand 1000000 3000000
theorem rule_30b2145e9465_61 (fen : Nat) :
    check_30b2145e9465_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_30b2145e9465_61 999999, check_30b2145e9465_61 1000000, check_30b2145e9465_61 3000000, check_30b2145e9465_61 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第十七条　在清水海输水工程设施保护范围内，禁止下列行为：
（一）挖砂、采石、取土、采矿、凿井、打桩、钻探、建窑、爆破等；
（二）倾倒垃圾、废渣、弃土；
（三）其他损害输水工程设施的行为。
禁止行为 · 「在清水海输水工程设施保护范围内，禁止下列行为：」
-/
def check_09c65fb6cccb_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_09c65fb6cccb_17 (x1 x2 x3 : Bool) :
    check_09c65fb6cccb_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_09c65fb6cccb_17, and_assoc]
example : (check_09c65fb6cccb_17 false false false, check_09c65fb6cccb_17 false false true, check_09c65fb6cccb_17 true false false) =
    (false, true, true) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第十八条　在清水海输水工程设施管理范围内除遵守本条例第十七条规定外，还禁止下列行为：
（一）建设影响输水设施安全运行的建筑物、构筑物及其他设施；
（二）占压或者堵塞输水管道及其设施，在隧洞、检修洞进出口设置障碍物；
（三）在输水工程设施上开口、凿洞；
（四）输水管道桥涵路面通过超高、超宽、超重的车辆。
禁止行为 · 「在清水海输水工程设施管理范围内除遵守本条例第十七条规定外，还禁止下列行为：」
-/
def check_09c65fb6cccb_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_09c65fb6cccb_18 (x1 x2 x3 x4 : Bool) :
    check_09c65fb6cccb_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_09c65fb6cccb_18, and_assoc]
example : (check_09c65fb6cccb_18 false false false false, check_09c65fb6cccb_18 false false false true, check_09c65fb6cccb_18 true false false false) =
    (false, true, true) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第三十条　违反本条例第十五条第（十二）、（十三）项，第十六条第（二）、（十一）项规定的，由清水海保护机构或者有关行政管理部门责令改正，处以2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_09c65fb6cccb_30 := inBand 2000000 10000000
theorem rule_09c65fb6cccb_30 (fen : Nat) :
    check_09c65fb6cccb_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_09c65fb6cccb_30 1999999, check_09c65fb6cccb_30 2000000, check_09c65fb6cccb_30 10000000, check_09c65fb6cccb_30 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第三十一条　违反本条例第十八条第（四）项规定的，由清水海保护机构或者有关行政管理部门责令改正；造成输水管道桥涵损坏的，应当限期修复或者赔偿损失；情节严重的，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_09c65fb6cccb_31 := inBand 1000000 5000000
theorem rule_09c65fb6cccb_31 (fen : Nat) :
    check_09c65fb6cccb_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_09c65fb6cccb_31 999999, check_09c65fb6cccb_31 1000000, check_09c65fb6cccb_31 5000000, check_09c65fb6cccb_31 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
