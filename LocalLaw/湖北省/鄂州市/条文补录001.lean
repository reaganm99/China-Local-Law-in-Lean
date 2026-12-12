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

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第三十条　市人民代表大会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_0e62c40738f6_30 := remaining .day 15
theorem rule_0e62c40738f6_30 (used : Nat) :
    (∃ r : Int, check_0e62c40738f6_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0e62c40738f6_30 .day 14, check_0e62c40738f6_30 .day 15, check_0e62c40738f6_30 .day 16, check_0e62c40738f6_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第五十四条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起七日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起七日内」
-/
def check_0e62c40738f6_54 := remaining .day 7
theorem rule_0e62c40738f6_54 (used : Nat) :
    (∃ r : Int, check_0e62c40738f6_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0e62c40738f6_54 .day 6, check_0e62c40738f6_54 .day 7, check_0e62c40738f6_54 .day 8, check_0e62c40738f6_54 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第六十四条　市人民代表大会及其常务委员会制定的法规，应当自公布之日起七日内，由常务委员会将有关备案材料报省人民代表大会常务委员会。
日数余量 · 「自公布之日起七日内」
-/
def check_0e62c40738f6_64 := remaining .day 7
theorem rule_0e62c40738f6_64 (used : Nat) :
    (∃ r : Int, check_0e62c40738f6_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0e62c40738f6_64 .day 6, check_0e62c40738f6_64 .day 7, check_0e62c40738f6_64 .day 8, check_0e62c40738f6_64 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第十一条　重点管理区实行养犬登记制度。养犬人应当自取得犬只初次免疫证明之日起十五日内向公安机关申请养犬初始登记。登记有效期为一年。养犬人应当在登记有效期满前三十日内申请办理年度登记。
公安机关应当自收到养犬登记申请材料之日起三日内完成审核。符合条件的，予以登记，核发养犬登记证、犬牌,并由委托的动物诊疗机构为犬只植入电子标识。不符合条件的，不予登记，并告知申请人十日内将犬只依规定处理或者送交犬类留检场所。
公安机关应当向社会公布养犬登记办理地点，建立养犬管理信息系统，实现养犬免疫、登记、监督、管理等信息互联共享。公安机关利用养犬管理信息系统开展便民服务，推进移动端、窗口服务端、自助端融合，逐步实现养犬登记手续网上办理、掌上办理，并会同农业农村主管部门提供免疫、登记一站式便捷服务。
日数余量 · 「自取得犬只初次免疫证明之日起十五日内」
-/
def check_ed78a2cbabdc_11 := remaining .day 15
theorem rule_ed78a2cbabdc_11 (used : Nat) :
    (∃ r : Int, check_ed78a2cbabdc_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed78a2cbabdc_11 .day 14, check_ed78a2cbabdc_11 .day 15, check_ed78a2cbabdc_11 .day 16, check_ed78a2cbabdc_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第十二条　重点管理区内，个人申请办理养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得合法有效的犬只免疫证明；
（四）所养犬只符合本条例有关犬只数量、品种等规定；
（五）法律、法规规定的其他条件。
全部条件 · 「重点管理区内，个人申请办理养犬登记，应当符合下列条件：」
-/
def check_ed78a2cbabdc_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ed78a2cbabdc_12 (x1 x2 x3 x4 x5 : Bool) :
    check_ed78a2cbabdc_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ed78a2cbabdc_12, and_assoc]
example : (check_ed78a2cbabdc_12 true true true true true, check_ed78a2cbabdc_12 true true true true false, check_ed78a2cbabdc_12 false true true true true) =
    (true, false, false) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第十三条　重点管理区内，单位申请办理养犬登记，应当符合下列条件：
（一）保安等工作需要或者用于重点仓储等地的看护；
（二）专人负责管理，管理人员应当具有专业知识和技能，犬只应当经过训练；
（三）取得合法有效的犬只免疫证明；
（四）所养犬只符合本条例有关犬只数量、品种等规定；
（五）具有犬笼、犬舍、围墙等圈养设施和封闭条件；
（六）具有健全的养犬安全管理制度；
（七）法律、法规规定的其他条件。
全部条件 · 「重点管理区内，单位申请办理养犬登记，应当符合下列条件：」
-/
def check_ed78a2cbabdc_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_ed78a2cbabdc_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ed78a2cbabdc_13 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_ed78a2cbabdc_13, and_assoc]
example : (check_ed78a2cbabdc_13 true true true true true true true, check_ed78a2cbabdc_13 true true true true true true false, check_ed78a2cbabdc_13 false true true true true true true) =
    (true, false, false) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第十九条　重点管理区内，饲养或者携带犬只外出应当遵守下列规定：
（一）个人养犬的，每户限养一只；
（二）携带犬只临时进入重点管理区的，应当持有犬只免疫证明，并遵守重点管理区的养犬管理规定，连续逗留时间超过三个月的，应当办理养犬登记；
（三）犬只产幼犬的，养犬人应当在六十日内将幼犬依规定处理或者送交犬类留检场所；
（四）法律、法规的其他规定。
日数余量 · 「六十日内」
-/
def check_ed78a2cbabdc_19 := remaining .day 60
theorem rule_ed78a2cbabdc_19 (used : Nat) :
    (∃ r : Int, check_ed78a2cbabdc_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ed78a2cbabdc_19 .day 59, check_ed78a2cbabdc_19 .day 60, check_ed78a2cbabdc_19 .day 61, check_ed78a2cbabdc_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第三十三条　违反本条例第十一条第一款、第二款和第十九条第一项规定，养犬人在重点管理区未办理养犬登记、未由委托的动物诊疗机构为犬只植入电子标识或者个人在重点管理区饲养犬只超过限养数量的，由公安机关责令限期改正；拒不改正的，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_ed78a2cbabdc_33 := inBand 20000 50000
theorem rule_ed78a2cbabdc_33 (fen : Nat) :
    check_ed78a2cbabdc_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ed78a2cbabdc_33 19999, check_ed78a2cbabdc_33 20000, check_ed78a2cbabdc_33 50000, check_ed78a2cbabdc_33 50001) =
    (false, true, true, false) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第三十五条　违反本条例第十七条第一项、第五项规定，未束犬链（绳）牵领、戴嘴套或者装入犬袋犬笼的，由公安机关责令改正；拒不改正的，处500元以上1千元以下罚款。
违反本条例第十七条第四项规定，携带犬只未经驾驶人、同乘人员同意乘坐出租汽车或者乘坐其他公共交通工具的，由交通运输部门责令改正，予以通报批评，可以并处500元以上1千元以下罚款。
违反本条例第十七条第六项规定，携带犬只外出不即时清理犬只粪便的，由城市管理执法部门责令纠正违法行为、采取补救措施予以清理或者清除外，可以对相关责任人予以警告，并处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_ed78a2cbabdc_35 := inBand 5000 20000
theorem rule_ed78a2cbabdc_35 (fen : Nat) :
    check_ed78a2cbabdc_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ed78a2cbabdc_35 4999, check_ed78a2cbabdc_35 5000, check_ed78a2cbabdc_35 20000, check_ed78a2cbabdc_35 20001) =
    (false, true, true, false) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第三十九条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_ed78a2cbabdc_39 := reached 20220901
theorem rule_ed78a2cbabdc_39 (d : Nat) (h : check_ed78a2cbabdc_39 d) (later : Nat) (le : d ≤ later) :
    check_ed78a2cbabdc_39 later := reached_later h le
example : ¬ check_ed78a2cbabdc_39 20220831 ∧ check_ed78a2cbabdc_39 20220901 := by
  unfold check_ed78a2cbabdc_39 reached
  decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文
第十四条　建筑工程施工单位在施工进入下一分部工程前应当完成建筑垃圾清运，但是施工现场监督管理部门认为需要立即清运的除外。
施工单位进行管线铺设、道路开挖、管道清污、绿化等施工作业的，应当在施工完成后二十四小时内将建筑垃圾清运完毕，并清洁路面。
建筑物、构筑物拆除后，施工单位应当在二十日内将建筑垃圾清运完毕。
日数余量 · 「二十日内」
-/
def check_e953b6735b21_14 := remaining .day 20
theorem rule_e953b6735b21_14 (used : Nat) :
    (∃ r : Int, check_e953b6735b21_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e953b6735b21_14 .day 19, check_e953b6735b21_14 .day 20, check_e953b6735b21_14 .day 21, check_e953b6735b21_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第十一条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志使用的；
（三）影响消防救援以及其他应急救援的；
（四）在国家机关、文物保护单位、历史文化街区和风景名胜区（点）的建筑控制地带内的；
（五）在幼儿园、学校和医院用地范围内的；
（六）妨碍生产或者居民正常生活，损害城市容貌或者建（构）筑物形象的；
（七）危及建（构）筑物安全的；
（八）利用居民楼屋顶的；
（九）利用行道树或者损毁绿地的；
（十）法律、法规禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_4cf09c1a358b_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4cf09c1a358b_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4cf09c1a358b_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4cf09c1a358b_11, and_assoc]
example : (check_4cf09c1a358b_11 false false false false false false false false false false, check_4cf09c1a358b_11 false false false false false false false false false true, check_4cf09c1a358b_11 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第十七条　户外广告设置审批按照下列程序进行：
（一）审批部门统一受理户外广告设置申请；
（二）依法须经相关部门同意的，审批部门应当于受理之日起五个工作日内将申请材料转送相关部门，相关部门应当自收到转送材料之日起三个工作日内向审批部门反馈书面意见，逾期不反馈的，视为同意；
（三）对申请材料不齐或者不符合法定形式的，应当当场或者在三个工作日内一次性告知申请人需要补正的全部材料，在规定时间内申请人未补正材料的，视为撤回申请；
（四）对材料齐全且符合法定形式的，应当在七个工作日内作出许可或者不予许可的书面决定，作出不予许可决定的，应当同时书面说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_4cf09c1a358b_17 := remaining .workday 5
theorem rule_4cf09c1a358b_17 (used : Nat) :
    (∃ r : Int, check_4cf09c1a358b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4cf09c1a358b_17 .workday 4, check_4cf09c1a358b_17 .workday 5, check_4cf09c1a358b_17 .workday 6, check_4cf09c1a358b_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第二十条　申请设置临时户外广告的，审批部门应当自收到临时户外广告设置申请之日起三个工作日内作出许可或者不予许可的书面决定，作出不予许可决定的，应当同时书面说明理由。
临时户外广告设置期限应当与经批准的活动期限一致。
工作日数余量 · 「自收到临时户外广告设置申请之日起三个工作日内」
-/
def check_4cf09c1a358b_20 := remaining .workday 3
theorem rule_4cf09c1a358b_20 (used : Nat) :
    (∃ r : Int, check_4cf09c1a358b_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4cf09c1a358b_20 .workday 2, check_4cf09c1a358b_20 .workday 3, check_4cf09c1a358b_20 .workday 4, check_4cf09c1a358b_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第二十四条　户外广告设置期限届满，不再设置或者未取得延期设置许可的，设置人应当在期满之日起二十日内自行拆除户外广告及其设施，并将载体恢复原状。
临时户外广告设置期限届满，设置人应当在设置期满后三日内自行拆除，并将载体恢复原状。
日数余量 · 「二十日内」
-/
def check_4cf09c1a358b_24 := remaining .day 20
theorem rule_4cf09c1a358b_24 (used : Nat) :
    (∃ r : Int, check_4cf09c1a358b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4cf09c1a358b_24 .day 19, check_4cf09c1a358b_24 .day 20, check_4cf09c1a358b_24 .day 21, check_4cf09c1a358b_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第二十八条　城市管理部门应当编制招牌设置技术规范，并向设置人提供查询服务。
设置人应当按照设置技术规范进行设置。招牌设置完成后三个工作日内，应当报设置地城市管理部门备案。
工作日数余量 · 「三个工作日内」
-/
def check_4cf09c1a358b_28 := remaining .workday 3
theorem rule_4cf09c1a358b_28 (used : Nat) :
    (∃ r : Int, check_4cf09c1a358b_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4cf09c1a358b_28 .workday 2, check_4cf09c1a358b_28 .workday 3, check_4cf09c1a358b_28 .workday 4, check_4cf09c1a358b_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十二条　违反本条例第十三条规定，未经许可擅自设置户外广告的，由城市管理部门责令限期改正，处3000元以上2万元以下罚款。
违反本条例第十九条规定，未经许可擅自设置临时户外广告的，由城市管理部门责令限期改正，处1000元以上3000元以下罚款。
罚款区间 · 「3000元以上2万元以下罚款」
-/
def check_4cf09c1a358b_32 := inBand 300000 2000000
theorem rule_4cf09c1a358b_32 (fen : Nat) :
    check_4cf09c1a358b_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_4cf09c1a358b_32 299999, check_4cf09c1a358b_32 300000, check_4cf09c1a358b_32 2000000, check_4cf09c1a358b_32 2000001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十三条　违反本条例第二十一条规定，户外广告设置不符合批准的位置、形式、规格等要求的，由城市管理部门责令限期改正，处1000元以上2万元以下罚款。
罚款区间 · 「1000元以上2万元以下罚款」
-/
def check_4cf09c1a358b_33 := inBand 100000 2000000
theorem rule_4cf09c1a358b_33 (fen : Nat) :
    check_4cf09c1a358b_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_4cf09c1a358b_33 99999, check_4cf09c1a358b_33 100000, check_4cf09c1a358b_33 2000000, check_4cf09c1a358b_33 2000001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十四条　违反本条例第二十二条规定，户外广告中公益广告所占时间、面积低于百分之二十或者设施空置时间超过十五日未发布公益广告的，由城市管理部门责令限期改正，逾期不改正的，处500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_4cf09c1a358b_34 := inBand 50000 300000
theorem rule_4cf09c1a358b_34 (fen : Nat) :
    check_4cf09c1a358b_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_4cf09c1a358b_34 49999, check_4cf09c1a358b_34 50000, check_4cf09c1a358b_34 300000, check_4cf09c1a358b_34 300001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十五条　违反本条例第二十三条规定，户外广告破损严重，影响城市容貌的，由城市管理部门责令限期改正，处1000元以上5000元以下罚款；户外广告破损严重，存在重大安全隐患的，由城市管理部门责令限期改正，处1万元以上2万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_4cf09c1a358b_35 := inBand 100000 500000
theorem rule_4cf09c1a358b_35 (fen : Nat) :
    check_4cf09c1a358b_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4cf09c1a358b_35 99999, check_4cf09c1a358b_35 100000, check_4cf09c1a358b_35 500000, check_4cf09c1a358b_35 500001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十六条　违反本条例第二十四条规定，设置人逾期未自行拆除并恢复原状的，由城市管理部门责令限期改正，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_4cf09c1a358b_36 := inBand 100000 500000
theorem rule_4cf09c1a358b_36 (fen : Nat) :
    check_4cf09c1a358b_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4cf09c1a358b_36 99999, check_4cf09c1a358b_36 100000, check_4cf09c1a358b_36 500000, check_4cf09c1a358b_36 500001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十七条　违反本条例第二十九条规定，招牌残缺破损、污渍明显，未及时修复或者更换的，由城市管理部门责令限期改正，逾期不改正的，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_4cf09c1a358b_37 := inBand 5000 50000
theorem rule_4cf09c1a358b_37 (fen : Nat) :
    check_4cf09c1a358b_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4cf09c1a358b_37 4999, check_4cf09c1a358b_37 5000, check_4cf09c1a358b_37 50000, check_4cf09c1a358b_37 50001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十八条　违反本条例规定，有下列情形之一的，由城市管理部门责令限期改正，逾期不改正的，处500元以上1000元以下罚款：
（一）未按照招牌设置技术规范设置招牌的；
（二）招牌设置完成后逾期未登记备案的；
（三）设置人逾期未自行拆除原设置招牌，并恢复原状的。
任一情形 · 「违反本条例规定，有下列情形之一的，由城市管理部门责令限期改正，逾期不改正的，处500元以上1000元以下罚款：」
-/
def check_4cf09c1a358b_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4cf09c1a358b_38 (x1 x2 x3 : Bool) :
    check_4cf09c1a358b_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4cf09c1a358b_38, and_assoc]
example : (check_4cf09c1a358b_38 false false false, check_4cf09c1a358b_38 false false true, check_4cf09c1a358b_38 true false false) =
    (false, true, true) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第四十三条　本条例自2017年6月1日起施行。
施行日 · 「本条例自2017年6月1日起施行。」
-/
def check_4cf09c1a358b_43 := reached 20170601
theorem rule_4cf09c1a358b_43 (d : Nat) (h : check_4cf09c1a358b_43 d) (later : Nat) (le : d ≤ later) :
    check_4cf09c1a358b_43 later := reached_later h le
example : ¬ check_4cf09c1a358b_43 20170531 ∧ check_4cf09c1a358b_43 20170601 := by
  unfold check_4cf09c1a358b_43 reached
  decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文
第二十五条　违反本条例第七条规定，建设单位未将扬尘污染防治费用作为不可竞争费用列入工程造价的，由生态环境主管部门责令改正，处2万元以上10万元以下罚款；拒不改正的，处10万元以上100万元以下罚款，责令停产整治。
违反本条例第八条规定，施工单位未制定施工现场扬尘污染防治方案的，或者未将扬尘污染防治费用专款专用的，由自然资源和城乡建设、住房和城市更新、城市管理、交通运输、水行政等主管部门按照职责责令改正；拒不改正的，处5千元以上2万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_07c1cb5ad336_25 := inBand 2000000 10000000
theorem rule_07c1cb5ad336_25 (fen : Nat) :
    check_07c1cb5ad336_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_07c1cb5ad336_25 1999999, check_07c1cb5ad336_25 2000000, check_07c1cb5ad336_25 10000000, check_07c1cb5ad336_25 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文
第二十六条　违反本条例第十条、第十一条、第十二条规定，施工单位未采取扬尘污染防治措施、有下列行为之一的，由自然资源和城乡建设、住房和城市更新、城市管理等主管部门按照职责责令改正，处1万元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；拒不改正的，责令停工整治：
（一）施工工地周边未按照规定和标准设置硬质围挡并进行维护的；
（二）实施路面切割、破碎等作业时，未采取洒水、喷淋等防尘措施的；
（三）拆除施工完成后对裸露地面或者未及时清运的建筑垃圾等未覆盖防尘网或者防尘布的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_07c1cb5ad336_26 := inBand 1000000 5000000
theorem rule_07c1cb5ad336_26 (fen : Nat) :
    check_07c1cb5ad336_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_07c1cb5ad336_26 999999, check_07c1cb5ad336_26 1000000, check_07c1cb5ad336_26 5000000, check_07c1cb5ad336_26 5000001) =
    (false, true, true, false) := by decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文
第二十七条　违反本条例第十三条第三项规定，预拌混凝土和预拌砂浆生产企业未在生产场地出入口设置车辆冲洗专用设施并保持正常使用的，由自然资源和城乡建设等主管部门按照职责责令改正，处1万元以上5万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_07c1cb5ad336_27 := inBand 1000000 5000000
theorem rule_07c1cb5ad336_27 (fen : Nat) :
    check_07c1cb5ad336_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_07c1cb5ad336_27 999999, check_07c1cb5ad336_27 1000000, check_07c1cb5ad336_27 5000000, check_07c1cb5ad336_27 5000001) =
    (false, true, true, false) := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文
第三十二条　违反本条例第八条第一款第(四)项规定，在法律法规规定的医疗服务场所、教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的公共场所内吸烟的，由卫生计生行政主管部门责令改正，拒不改正的，处50元以上200元以下罚款。
违反本条例第八条第二款规定，公共场所的经营、管理单位对违反规定的吸烟行为不予劝阻、制止，由卫生计生行政主管部门予以警告，可以并处200元以上2000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_abfb1bdaf2ed_32 := inBand 5000 20000
theorem rule_abfb1bdaf2ed_32 (fen : Nat) :
    check_abfb1bdaf2ed_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_abfb1bdaf2ed_32 4999, check_abfb1bdaf2ed_32 5000, check_abfb1bdaf2ed_32 20000, check_abfb1bdaf2ed_32 20001) =
    (false, true, true, false) := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文
第三十八条　本条例自2017年12月20日起施行。
施行日 · 「本条例自2017年12月20日起施行。」
-/
def check_abfb1bdaf2ed_38 := reached 20171220
theorem rule_abfb1bdaf2ed_38 (d : Nat) (h : check_abfb1bdaf2ed_38 d) (later : Nat) (le : d ≤ later) :
    check_abfb1bdaf2ed_38 later := reached_later h le
example : ¬ check_abfb1bdaf2ed_38 20171219 ∧ check_abfb1bdaf2ed_38 20171220 := by
  unfold check_abfb1bdaf2ed_38 reached
  decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第四十二条　市、区人民政府应当建立湖泊保护工作问责制度。有下列行为之一的，应当问责：
（一）湖泊保护检查考核中问题突出的；
（二）投诉、举报监督渠道不畅，造成不良社会影响的；
（三）未按照时限要求受理、处理群众举报、投诉，反馈处理结果的；
（四）在开展湖泊联合执法中，履行工作职责不到位，影响执法效果的；
（五）未按照要求通报工作信息或者收到通报的工作信息后未及时协助处理，造成不良影响的；
（六）未按照规定进行湖泊巡查的；
（七）其他责任不落实、工作不到位、相互推诿的。
任一情形 · 「有下列行为之一的，应当问责：」
-/
def check_2def3514f422_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2def3514f422_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2def3514f422_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2def3514f422_42, and_assoc]
example : (check_2def3514f422_42 false false false false false false false, check_2def3514f422_42 false false false false false false true, check_2def3514f422_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第四十九条　违反本条例第十七条第二款规定，在湖泊保护区内实施畜禽养殖或者在湖泊控制区内实施畜禽规模养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报区级以上人民政府责令拆除或者关闭。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_2def3514f422_49 := inBand 3000000 10000000
theorem rule_2def3514f422_49 (fen : Nat) :
    check_2def3514f422_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2def3514f422_49 2999999, check_2def3514f422_49 3000000, check_2def3514f422_49 10000000, check_2def3514f422_49 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第五十条　违反本条例第十九条第二款规定，污水处理设施未按照规定安装自动监测设备，或者未与市生态环境主管部门的监控设备联网，或者未保持监测设备正常运行的，由生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，可以责令限制生产、停产整治。
违反本条例第十九条第三款规定，污水经过处理后不达标排放的，由生态环境主管部门责令改正，处10万元以上100万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_2def3514f422_50 := inBand 2000000 20000000
theorem rule_2def3514f422_50 (fen : Nat) :
    check_2def3514f422_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2def3514f422_50 1999999, check_2def3514f422_50 2000000, check_2def3514f422_50 20000000, check_2def3514f422_50 20000001) =
    (false, true, true, false) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第五十一条　违反本条例第二十九条第二款规定，擅自对湖泊保护范围内的山体实施采石、采矿、取土行为的，由自然资源和城乡建设主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足10万元的，并处10万元以上100万元以下罚款；拒不停止违法行为的，可以责令停业整顿。未经许可采伐林木的，由自然资源和城乡建设主管部门依照有关法律、法规的规定处罚。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_2def3514f422_51 := inBand 10000000 100000000
theorem rule_2def3514f422_51 (fen : Nat) :
    check_2def3514f422_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2def3514f422_51 9999999, check_2def3514f422_51 10000000, check_2def3514f422_51 100000000, check_2def3514f422_51 100000001) =
    (false, true, true, false) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第五十二条　违反本条例第三十七条规定，在梁子湖、花马湖、洋澜湖保护范围内设置排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处2万元以上10万元以下罚款；情节严重的，处10万元以上50万元以下罚款，责令限制生产、停产整治。在梁子湖、花马湖、洋澜湖违反规定捕捞的，由渔业执法机构依照有关法律、法规的规定处罚。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_2def3514f422_52 := inBand 2000000 10000000
theorem rule_2def3514f422_52 (fen : Nat) :
    check_2def3514f422_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2def3514f422_52 1999999, check_2def3514f422_52 2000000, check_2def3514f422_52 10000000, check_2def3514f422_52 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文
第三十二条　违反本条例第二十三条规定，使用列入国务院有关部门公布的淘汰名录的技术、工艺、设备和材料的，由发展改革部门责令停止使用，没收违法使用的设备、材料，并处5万元以上20万元以下罚款；情节严重的，由发展改革部门提出意见，报请本级人民政府按照国务院规定的权限责令停业或者关闭。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_f56d63836b01_32 := inBand 5000000 20000000
theorem rule_f56d63836b01_32 (fen : Nat) :
    check_f56d63836b01_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f56d63836b01_32 4999999, check_f56d63836b01_32 5000000, check_f56d63836b01_32 20000000, check_f56d63836b01_32 20000001) =
    (false, true, true, false) := by decide

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文
第三十三条　违反本条例第二十六条规定，非法占用物流仓储用地的，由自然资源和城乡建设部门责令退还非法占用的土地，没收在非法占用的土地上新建的建筑物和其他设施，可以并处非法占用土地每平方米100元以上1000元以下罚款。对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
未经批准，擅自变更物流仓储用地用途的，由自然资源和城乡建设部门责令交还土地，处以非法占用土地每平方米100元以上500元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_f56d63836b01_33 := inBand 10000 100000
theorem rule_f56d63836b01_33 (fen : Nat) :
    check_f56d63836b01_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f56d63836b01_33 9999, check_f56d63836b01_33 10000, check_f56d63836b01_33 100000, check_f56d63836b01_33 100001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第十八条　在长港河管理范围内，禁止下列行为：
（一）倾倒、堆放、贮存固体废物和其他污染物；
（二）倾倒、排放农药及其他有毒有害物质；
（三）排放未经处理或者处理未达标的工业废水、医疗废水、生活污水；
（四）建设畜禽养殖场；
（五）建设与防洪抗旱、改善水环境、生态保护、交通等公共设施无关的建（构）筑物；
（六）挖塘开沟，围垦河道，修建阻水道路、阻水渠道等；
（七）损毁护岸、闸站等水工程建（构）筑物，以及防汛、水文、地质、水质监测、通信照明、输电线路等设施；
（八）侵占、移动、损毁长港河管理范围内里程碑、界碑、界桩、标示牌等设施；
（九）非法砍伐林木；
（十）其他侵占破坏堤防、影响生态环境的行为。
禁止行为 · 「在长港河管理范围内，禁止下列行为：」
-/
def check_749cfb72197b_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_749cfb72197b_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_749cfb72197b_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_749cfb72197b_18, and_assoc]
example : (check_749cfb72197b_18 false false false false false false false false false false, check_749cfb72197b_18 false false false false false false false false false true, check_749cfb72197b_18 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第十九条　在长港河两岸河口线之间的沙洲、岸坡、滩地等区域内，禁止下列行为：
（一）种植农作物；
（二）晾晒粮食、堆放物料；
（三）违法新设、改设、扩大入河排污口；
（四）其他危害行洪安全、影响污染防治的行为。
禁止行为 · 「在长港河两岸河口线之间的沙洲、岸坡、滩地等区域内，禁止下列行为：」
-/
def check_749cfb72197b_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_749cfb72197b_19 (x1 x2 x3 x4 : Bool) :
    check_749cfb72197b_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_749cfb72197b_19, and_assoc]
example : (check_749cfb72197b_19 false false false false, check_749cfb72197b_19 false false false true, check_749cfb72197b_19 true false false false) =
    (false, true, true) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第二十条　在长港河水域范围内，禁止下列行为：
（一）倾倒船舶的残油、废油以及船舶垃圾等；
（二）清洗装贮过油类或者有毒有害污染物的容器；
（三）网箱养殖、拦网养殖、投肥（粪）养殖以及养殖珍珠；
（四）擅自引进、释放或者丢弃外来物种；
（五）电鱼、毒鱼、炸鱼，使用渔船抽吸、拖网捕捞螺蛳和蚌类等；
（六）其他污染水体、侵害水生生物资源的行为。
禁止行为 · 「在长港河水域范围内，禁止下列行为：」
-/
def check_749cfb72197b_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_749cfb72197b_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_749cfb72197b_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_749cfb72197b_20, and_assoc]
example : (check_749cfb72197b_20 false false false false false false, check_749cfb72197b_20 false false false false false true, check_749cfb72197b_20 true false false false false false) =
    (false, true, true) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第三十六条　违反本条例第十八条第一项规定，在长港河管理范围内倾倒、堆放、贮存固体废物或者其他污染物的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处10万元以上100万元以下罚款；可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_749cfb72197b_36 := inBand 10000000 100000000
theorem rule_749cfb72197b_36 (fen : Nat) :
    check_749cfb72197b_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_749cfb72197b_36 9999999, check_749cfb72197b_36 10000000, check_749cfb72197b_36 100000000, check_749cfb72197b_36 100000001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第三十八条　违反本条例第十八条第五项规定，在长港河管理范围内建设与防洪抗旱、改善水环境、生态保护、交通等公共设施无关的建（构）筑物的，由水行政主管部门责令停止违法行为，限期拆除违法建（构）筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人承担，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_749cfb72197b_38 := inBand 1000000 10000000
theorem rule_749cfb72197b_38 (fen : Nat) :
    check_749cfb72197b_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_749cfb72197b_38 999999, check_749cfb72197b_38 1000000, check_749cfb72197b_38 10000000, check_749cfb72197b_38 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第四十条　违反本条例第十九条第三项规定，在长港河两岸河口线之间的沙洲、岸坡、滩地等区域内违法新设、改设、扩大入河排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处2万元以上10万元以下罚款；情节严重的，处10万元以上50万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_749cfb72197b_40 := inBand 2000000 10000000
theorem rule_749cfb72197b_40 (fen : Nat) :
    check_749cfb72197b_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_749cfb72197b_40 1999999, check_749cfb72197b_40 2000000, check_749cfb72197b_40 10000000, check_749cfb72197b_40 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第四十一条　违反本条例第二十条第三项规定，在长港河水域范围内进行网箱养殖、拦网养殖的，由农业农村主管部门责令限期拆除养殖设施，没收违法所得；逾期不拆除的，由农业农村主管部门依法确定有关单位代为拆除，所需费用由违法者承担，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_749cfb72197b_41 := inBand 1000000 5000000
theorem rule_749cfb72197b_41 (fen : Nat) :
    check_749cfb72197b_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_749cfb72197b_41 999999, check_749cfb72197b_41 1000000, check_749cfb72197b_41 5000000, check_749cfb72197b_41 5000001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第四十二条　违反本条例第二十条第五项规定，在长港河水域范围内电鱼、毒鱼、炸鱼，使用渔船抽吸、拖网捕捞螺蛳和蚌类等的，由渔业执法机构没收装置、器具、有毒物质、渔获物和违法所得，并处20万元以下罚款；情节严重的，并处20万元以上200万元以下罚款，吊销捕捞许可证，可以没收船舶。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_749cfb72197b_42 := inBand 20000000 200000000
theorem rule_749cfb72197b_42 (fen : Nat) :
    check_749cfb72197b_42 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_749cfb72197b_42 19999999, check_749cfb72197b_42 20000000, check_749cfb72197b_42 200000000, check_749cfb72197b_42 200000001) =
    (false, true, true, false) := by decide

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文
第二十六条　违反本条例第十九条规定，餐饮服务业经营者向城市市政雨水或者污水管道等设施排放油烟的，由城市管理主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处10万元以上30万元以下罚款，对个人处2万元以上10万元以下罚款。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_641d34ee6e63_26 := inBand 10000000 30000000
theorem rule_641d34ee6e63_26 (fen : Nat) :
    check_641d34ee6e63_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_641d34ee6e63_26 9999999, check_641d34ee6e63_26 10000000, check_641d34ee6e63_26 30000000, check_641d34ee6e63_26 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
