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

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文
第二十五条　违反本条例第十三条规定，破坏、擅自拆卸供电设施的器材、标志，损坏其建筑物、构筑物的，或者实施危害架空电力线路设施安全行为的，由电力行政主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8f5ab9f310b9_25 := inBand 100000 1000000
theorem rule_8f5ab9f310b9_25 (fen : Nat) :
    check_8f5ab9f310b9_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8f5ab9f310b9_25 99999, check_8f5ab9f310b9_25 100000, check_8f5ab9f310b9_25 1000000, check_8f5ab9f310b9_25 1000001) =
    (false, true, true, false) := by decide

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文
第二十八条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_8f5ab9f310b9_28 := reached 20250401
theorem rule_8f5ab9f310b9_28 (d : Nat) (h : check_8f5ab9f310b9_28 d) (later : Nat) (le : d ≤ later) :
    check_8f5ab9f310b9_28 later := reached_later h le
example : ¬ check_8f5ab9f310b9_28 20250331 ∧ check_8f5ab9f310b9_28 20250401 := by
  unfold check_8f5ab9f310b9_28 reached
  decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第十一条　养犬人应当按照规定为其饲养的犬只定期接种狂犬病疫苗；已经登记养犬的，应当在犬只每次接种狂犬病疫苗之日起三个工作日内，通过养犬管理服务系统或者犬只狂犬病疫苗接种点更新免疫信息。
农业农村部门应当公布犬只狂犬病免疫指引和犬只狂犬病疫苗接种点名单，并对疫苗接种点使用狂犬病疫苗的情况进行监督检查。
犬只狂犬病疫苗接种点应当妥善保管狂犬病疫苗来源的证明文件，记录狂犬病疫苗流向，并协助养犬人更新犬只免疫信息。
工作日数余量 · 「三个工作日内」
-/
def check_88a671645e71_11 := remaining .workday 3
theorem rule_88a671645e71_11 (used : Nat) :
    (∃ r : Int, check_88a671645e71_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_88a671645e71_11 .workday 2, check_88a671645e71_11 .workday 3, check_88a671645e71_11 .workday 4, check_88a671645e71_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第十三条　城乡管理和综合执法部门收到养犬登记申请后应当进行审核。符合养犬登记条件的，应当在二十日内予以登记，为犬只编制唯一序列号并发放智能犬牌。不符合养犬登记条件的，不予登记并说明理由。经养犬人同意，可以为犬只植入电子身份标志或者采集生物识别信息。
日数余量 · 「二十日内」
-/
def check_88a671645e71_13 := remaining .day 20
theorem rule_88a671645e71_13 (used : Nat) :
    (∃ r : Int, check_88a671645e71_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_88a671645e71_13 .day 19, check_88a671645e71_13 .day 20, check_88a671645e71_13 .day 21, check_88a671645e71_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十条　各县（区）城乡管理和综合执法部门应当会同农业农村部门，通过投资建设或者购买服务等方式设置犬只收容场所。
犬只收容场所负责接收和处理流浪、遗弃、没收的犬只，建立犬只接收档案。
单位和个人发现流浪犬只的，可以告知乡镇人民政府、街道办事处处理，或者将犬只送至收容场所。
犬只收容场所收到流浪犬只，能查明养犬人的，应当通知养犬人认领，养犬人应当自收到认领通知之日起十个工作日内到犬只收容场所认领。犬只在收容场所发生的饲养、免疫、诊疗等费用由养犬人承担。
符合饲养条件的流浪、遗弃、没收犬只，可以由符合养犬条件的单位和个人领养。
收容场所发现疑似或者确认患有狂犬病的犬只应当及时依法予以处理。
工作日数余量 · 「自收到认领通知之日起十个工作日内」
-/
def check_88a671645e71_20 := remaining .workday 10
theorem rule_88a671645e71_20 (used : Nat) :
    (∃ r : Int, check_88a671645e71_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_88a671645e71_20 .workday 9, check_88a671645e71_20 .workday 10, check_88a671645e71_20 .workday 11, check_88a671645e71_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十三条　违反本条例第十一条第一款规定，养犬人对饲养的犬只未按照规定定期进行狂犬病疫苗接种的，由农业农村部门按照《中华人民共和国动物防疫法》的规定处理。养犬人未按照规定通过养犬管理服务系统或者登记办理点更新免疫信息的，由城乡管理和综合执法部门责令限期改正；逾期不改正的，处一百元以上两百元以下罚款。
罚款区间 · 「一百元以上两百元以下罚款」
-/
def check_88a671645e71_23 := inBand 10000 20000
theorem rule_88a671645e71_23 (fen : Nat) :
    check_88a671645e71_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_88a671645e71_23 9999, check_88a671645e71_23 10000, check_88a671645e71_23 20000, check_88a671645e71_23 20001) =
    (false, true, true, false) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十四条　违反本条例第十二条第一款规定，未经登记在重点管理区饲养三月龄以上犬只，由城乡管理和综合执法部门责令限期改正；逾期不改正的，对个人处五百元以上一千元以下罚款，对单位处一千元以上二千元以下罚款，并可以没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_88a671645e71_24 := inBand 50000 100000
theorem rule_88a671645e71_24 (fen : Nat) :
    check_88a671645e71_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_88a671645e71_24 49999, check_88a671645e71_24 50000, check_88a671645e71_24 100000, check_88a671645e71_24 100001) =
    (false, true, true, false) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十五条　违反本条例第十五条第一款规定，在重点管理区饲养烈性犬的，由城乡管理和综合执法部门责令限期改正；逾期不改正的，处一千元以上二千元以下罚款并没收犬只。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_88a671645e71_25 := inBand 100000 200000
theorem rule_88a671645e71_25 (fen : Nat) :
    check_88a671645e71_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_88a671645e71_25 99999, check_88a671645e71_25 100000, check_88a671645e71_25 200000, check_88a671645e71_25 200001) =
    (false, true, true, false) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十七条　违反本条例第十七条第一款规定，携带犬只进入禁止进入的公共场所，由城乡管理和综合执法部门责令改正，处一百元以上二百元以下罚款，法律法规另有规定的除外。
违反本条例第十七条第三款规定，在住宅小区、写字楼的公共区域饲养犬只的，由城乡管理和综合执法部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_88a671645e71_27 := inBand 10000 20000
theorem rule_88a671645e71_27 (fen : Nat) :
    check_88a671645e71_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_88a671645e71_27 9999, check_88a671645e71_27 10000, check_88a671645e71_27 20000, check_88a671645e71_27 20001) =
    (false, true, true, false) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十八条　违反本条例第十八条第四款规定，公共场所的经营者、管理者在其经营、管理的场所内发现违反本条例第十五条第一、第二款，第十六条第一款和第二款第（一）至（三）项规定，第十七条第一、第三款规定的行为，未劝阻、制止或者劝阻、制止无效未报告相关部门，情节严重的，由城乡管理和综合执法部门处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_88a671645e71_28 := inBand 10000 50000
theorem rule_88a671645e71_28 (fen : Nat) :
    check_88a671645e71_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_88a671645e71_28 9999, check_88a671645e71_28 10000, check_88a671645e71_28 50000, check_88a671645e71_28 50001) =
    (false, true, true, false) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第三十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_88a671645e71_31 := reached 20241001
theorem rule_88a671645e71_31 (d : Nat) (h : check_88a671645e71_31 d) (later : Nat) (le : d ≤ later) :
    check_88a671645e71_31 later := reached_later h le
example : ¬ check_88a671645e71_31 20240930 ∧ check_88a671645e71_31 20241001 := by
  unfold check_88a671645e71_31 reached
  decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文
第四十三条　市人民代表大会及其常务委员会制定的地方性法规，应当在通过后三十日内报送省人民代表大会常务委员会批准。
报请批准地方性法规应当提交报告、法规文本及其说明。修改地方性法规的，还应当提交修改前后的对照文本。
日数余量 · 「三十日内」
-/
def check_7ec086671e9d_43 := remaining .day 30
theorem rule_7ec086671e9d_43 (used : Nat) :
    (∃ r : Int, check_7ec086671e9d_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ec086671e9d_43 .day 29, check_7ec086671e9d_43 .day 30, check_7ec086671e9d_43 .day 31, check_7ec086671e9d_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文
第四十五条　法规应当在公布后的十五日内将常务委员会公布该法规的公告、法规正式文本和说明及其电子文本报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_7ec086671e9d_45 := remaining .day 15
theorem rule_7ec086671e9d_45 (used : Nat) :
    (∃ r : Int, check_7ec086671e9d_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7ec086671e9d_45 .day 14, check_7ec086671e9d_45 .day 15, check_7ec086671e9d_45 .day 16, check_7ec086671e9d_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文
第四十八条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规解释作出后，由常务委员会发布公告予以公布，并在十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_7ec086671e9d_48 := remaining .day 15
theorem rule_7ec086671e9d_48 (used : Nat) :
    (∃ r : Int, check_7ec086671e9d_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7ec086671e9d_48 .day 14, check_7ec086671e9d_48 .day 15, check_7ec086671e9d_48 .day 16, check_7ec086671e9d_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第三十五条　各级人民政府及有关主管部门有下列行为之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定建立、管理历史文化名城保护名录的；
（二）未按照规定采取预先保护措施的；
（三）未按照规定组织编制、修改、公布保护规划的；
（四）未按照规定保留、恢复传统地名，或者擅自更改传统地名的；
（五）未按照规定设置保护标志的；
（六）未按照规定制定相关道路、供水、排水、供电、环卫、消防等专项措施的；
（七）不履行监督管理职责或者发现违法行为不予查处的；
（八）有法律法规规定的其他违法行为的。
任一情形 · 「各级人民政府及有关主管部门有下列行为之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_635bac02ae35_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_635bac02ae35_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_635bac02ae35_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_635bac02ae35_35, and_assoc]
example : (check_635bac02ae35_35 false false false false false false false false, check_635bac02ae35_35 false false false false false false false true, check_635bac02ae35_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第三十七条　违反本条例规定，有下列行为之一的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处二万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）违反本条例第二十二条第二项规定，未经批准，拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）违反本条例第二十二条第四项规定，设置户外广告、招牌等外部设施破坏历史文化街区、历史建筑外观风貌的；
（三）其他影响传统格局、历史风貌或者历史建筑的。
有关单位或者个人经批准进行上述活动，但是在活动过程中对传统格局、历史风貌或者历史建筑造成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_635bac02ae35_37 := inBand 5000000 10000000
theorem rule_635bac02ae35_37 (fen : Nat) :
    check_635bac02ae35_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_635bac02ae35_37 4999999, check_635bac02ae35_37 5000000, check_635bac02ae35_37 10000000, check_635bac02ae35_37 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第三十八条　违反本条例第二十二条第六项规定，在历史建筑核心保护范围内堆放易燃、易爆、腐蚀性等危害历史建筑物品的，由公安机关责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_635bac02ae35_38 := inBand 1000000 5000000
theorem rule_635bac02ae35_38 (fen : Nat) :
    check_635bac02ae35_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_635bac02ae35_38 999999, check_635bac02ae35_38 1000000, check_635bac02ae35_38 5000000, check_635bac02ae35_38 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第三十九条　违反本条例第二十九条规定，擅自设置、移动、遮挡、涂改或者损毁历史文化名城保护对象标志的，由城市管理主管部门责令限期改正；逾期不改正的，对单位处三万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_635bac02ae35_39 := inBand 3000000 5000000
theorem rule_635bac02ae35_39 (fen : Nat) :
    check_635bac02ae35_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_635bac02ae35_39 2999999, check_635bac02ae35_39 3000000, check_635bac02ae35_39 5000000, check_635bac02ae35_39 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十条　市容和环境卫生责任区应当符合以下要求：
（一）保持市容整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等情形；
（二）保持环境卫生整洁，无垃圾、粪便、污水、渣土暴露等情形，无鼠蝇蚊蟑等病媒生物孳生地；
（三）环境卫生设施保持正常使用。
责任区不符合前款要求的，责任人应当及时修复、清洁或者清理。违反规定的，责令限期改正；逾期未改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7ad360d7d3af_10 := inBand 100000 500000
theorem rule_7ad360d7d3af_10 (fen : Nat) :
    check_7ad360d7d3af_10 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7ad360d7d3af_10 99999, check_7ad360d7d3af_10 100000, check_7ad360d7d3af_10 500000, check_7ad360d7d3af_10 500001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十一条　建（构）筑物和设施应当符合城市容貌标准。违反规定的，责令限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城乡管理和综合执法部门依法组织强制拆除，并可处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7ad360d7d3af_11 := inBand 200000 2000000
theorem rule_7ad360d7d3af_11 (fen : Nat) :
    check_7ad360d7d3af_11 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7ad360d7d3af_11 199999, check_7ad360d7d3af_11 200000, check_7ad360d7d3af_11 2000000, check_7ad360d7d3af_11 2000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十二条　主要街道两侧的建（构）筑物外立面应当保持整洁、完好，出现残缺污损的，建（构）筑物所有权人或者管理人应当及时修复或者清洁。
主要街道两侧建（构）筑物的顶部、阳台外和窗外不得吊挂或者摆放影响市容的物品。违反规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
临街空调器的冷却水不得凌空排放。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7ad360d7d3af_12 := inBand 5000 20000
theorem rule_7ad360d7d3af_12 (fen : Nat) :
    check_7ad360d7d3af_12 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7ad360d7d3af_12 4999, check_7ad360d7d3af_12 5000, check_7ad360d7d3af_12 20000, check_7ad360d7d3af_12 20001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十三条　通信、电力、有线电视、供水、燃气等管线和立杆应当规范设置。
已有的架空管线应当逐步改造入地铺设或者采取隐蔽措施。
废弃的架空管线和立杆应当及时清理。违反规定的，责令所有权人或者管理人限期改正；逾期未改正的，对单位处五千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7ad360d7d3af_13 := inBand 500000 2000000
theorem rule_7ad360d7d3af_13 (fen : Nat) :
    check_7ad360d7d3af_13 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7ad360d7d3af_13 499999, check_7ad360d7d3af_13 500000, check_7ad360d7d3af_13 2000000, check_7ad360d7d3af_13 2000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十四条　电线杆、路灯、路牌、站牌等应当逐步实行集约化整合。
电线杆、交通护栏、路灯、路牌、站牌（亭）、消防栓、废物箱等市政公用设施应当保持整洁、完好，出现残缺污损的，所有权人或者管理人应当及时修复、清洁或者更换。违反规定的，责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
维修、清疏排水管道或者沟渠，安装、维修、更换路灯等公用设施的，作业完成后应当及时清理产生的废弃物，恢复环境整洁。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款。法律法规另有规定的，依照其规定处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7ad360d7d3af_14 := inBand 50000 500000
theorem rule_7ad360d7d3af_14 (fen : Nat) :
    check_7ad360d7d3af_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7ad360d7d3af_14 49999, check_7ad360d7d3af_14 50000, check_7ad360d7d3af_14 500000, check_7ad360d7d3af_14 500001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十五条　城市雕塑和其他景观设施应当保持整洁、完好，出现残缺污损的，所有权人或者管理人应当及时修复、清洁或者清理。违反规定的，责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7ad360d7d3af_15 := inBand 50000 500000
theorem rule_7ad360d7d3af_15 (fen : Nat) :
    check_7ad360d7d3af_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7ad360d7d3af_15 49999, check_7ad360d7d3af_15 50000, check_7ad360d7d3af_15 500000, check_7ad360d7d3af_15 500001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十六条　中心城区范围内以电子显示屏形式设置的大型户外广告不得在每日二十三时至次日七时开启。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
因重大节日活动需要延长开启时间的，以城乡管理和综合执法部门的公告为准。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_16 := inBand 50000 200000
theorem rule_7ad360d7d3af_16 (fen : Nat) :
    check_7ad360d7d3af_16 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7ad360d7d3af_16 49999, check_7ad360d7d3af_16 50000, check_7ad360d7d3af_16 200000, check_7ad360d7d3af_16 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十八条　建设工地、待建地块的围墙或者围挡应当保持整洁、完好，出现残缺污损的，应当及时修复、清洁或者更换。违反规定的，责令限期改正；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7ad360d7d3af_18 := inBand 100000 1000000
theorem rule_7ad360d7d3af_18 (fen : Nat) :
    check_7ad360d7d3af_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7ad360d7d3af_18 99999, check_7ad360d7d3af_18 100000, check_7ad360d7d3af_18 1000000, check_7ad360d7d3af_18 1000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第十九条　临街和广场周边门店不得擅自超出门、窗、外墙摆放商品、桌椅、广告牌、灯箱和扬声器等物品。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_19 := inBand 20000 200000
theorem rule_7ad360d7d3af_19 (fen : Nat) :
    check_7ad360d7d3af_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ad360d7d3af_19 19999, check_7ad360d7d3af_19 20000, check_7ad360d7d3af_19 200000, check_7ad360d7d3af_19 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十条　镇人民政府、街道办事处可以根据流动摊贩就地发展和集中管理的需求，在不影响安全、交通、市容环保等情况下，在城市非主干道临时指定一定路段、时段供流动摊贩集中经营。
经批准经营的流动摊贩应当保持经营场地及其周围环境卫生整洁。违反规定的，责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7ad360d7d3af_20 := inBand 10000 100000
theorem rule_7ad360d7d3af_20 (fen : Nat) :
    check_7ad360d7d3af_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7ad360d7d3af_20 9999, check_7ad360d7d3af_20 10000, check_7ad360d7d3af_20 100000, check_7ad360d7d3af_20 100001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十一条　禁止擅自占用街道及其两侧、公共场地摆摊设点、兜售物品。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
禁止占用街道及其两侧、公共场地进行经营性车辆清洗。违反规定的，责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_21 := inBand 20000 200000
theorem rule_7ad360d7d3af_21 (fen : Nat) :
    check_7ad360d7d3af_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ad360d7d3af_21 19999, check_7ad360d7d3af_21 20000, check_7ad360d7d3af_21 200000, check_7ad360d7d3af_21 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十二条　禁止擅自占用街道及其两侧、公共场地堆放物料（品）。违反规定的，责令改正；拒不改正的，处五百元以上五千元以下罚款。
禁止擅自占用街道及其两侧、公共场地设置非永久性建（构）筑物或者其他设施。违反规定的，责令改正；拒不改正的，处二千元以上二万元以下罚款。
经批准临时占用街道及其两侧、公共场地堆放物料（品）、设置非永久性建（构）筑物或者其他设施的，应当保持周围环境卫生整洁，并在占用结束后及时清理产生的废弃物。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7ad360d7d3af_22 := inBand 50000 500000
theorem rule_7ad360d7d3af_22 (fen : Nat) :
    check_7ad360d7d3af_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7ad360d7d3af_22 49999, check_7ad360d7d3af_22 50000, check_7ad360d7d3af_22 500000, check_7ad360d7d3af_22 500001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十三条　镇人民政府、街道办事处应当选择适当地点设置方便群众张贴宣传品的公共信息栏，并定时清理维护。
在户外以张挂、张贴等形式设置条幅、空飘物、彩旗、纸质广告等宣传品，应当经城乡管理和综合执法部门同意。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_23 := inBand 20000 200000
theorem rule_7ad360d7d3af_23 (fen : Nat) :
    check_7ad360d7d3af_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ad360d7d3af_23 19999, check_7ad360d7d3af_23 20000, check_7ad360d7d3af_23 200000, check_7ad360d7d3af_23 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十四条　禁止在建（构）筑物外墙、户外设施、公共地面和树木上涂写、刻画。违反规定的，责令清理干净，可处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_24 := inBand 20000 200000
theorem rule_7ad360d7d3af_24 (fen : Nat) :
    check_7ad360d7d3af_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ad360d7d3af_24 19999, check_7ad360d7d3af_24 20000, check_7ad360d7d3af_24 200000, check_7ad360d7d3af_24 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十五条　从事环境卫生经营性作业应当符合环境卫生作业标准。违反规定的，责令环境卫生经营性作业单位改正，可处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_7ad360d7d3af_25 := inBand 300000 3000000
theorem rule_7ad360d7d3af_25 (fen : Nat) :
    check_7ad360d7d3af_25 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_7ad360d7d3af_25 299999, check_7ad360d7d3af_25 300000, check_7ad360d7d3af_25 3000000, check_7ad360d7d3af_25 3000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十六条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、口香糖、玻璃瓶以及各种食品包装物等废弃物；
（三）使用粪便、粪水浇灌露天植物；
（四）乱倒粪便、污水；
（五）乱扔动物尸体。
违反前款规定的，责令改正，处一百元以上一千元以下罚款。法律法规另有规定的，依照其规定处理。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7ad360d7d3af_26 := inBand 10000 100000
theorem rule_7ad360d7d3af_26 (fen : Nat) :
    check_7ad360d7d3af_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7ad360d7d3af_26 9999, check_7ad360d7d3af_26 10000, check_7ad360d7d3af_26 100000, check_7ad360d7d3af_26 100001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十七条　从事再生资源回收作业应当保持作业场地及周围环境卫生整洁，物品不得堆放在作业场地外，作业场地位于居住区内的不得接收带有刺激性异味的物品。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ad360d7d3af_27 := inBand 20000 200000
theorem rule_7ad360d7d3af_27 (fen : Nat) :
    check_7ad360d7d3af_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ad360d7d3af_27 19999, check_7ad360d7d3af_27 20000, check_7ad360d7d3af_27 200000, check_7ad360d7d3af_27 200001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十八条　禁止擅自将建筑垃圾、生活垃圾从外市转移至本市行政区域倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。违反规定的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_7ad360d7d3af_28 := inBand 10000000 100000000
theorem rule_7ad360d7d3af_28 (fen : Nat) :
    check_7ad360d7d3af_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7ad360d7d3af_28 9999999, check_7ad360d7d3af_28 10000000, check_7ad360d7d3af_28 100000000, check_7ad360d7d3af_28 100000001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第二十九条　公共环境卫生设施的管理人应当对公共环境卫生设施及其附属设施及时进行维护，出现损坏的，应当及时进行修复或者更换，保持正常使用。违反规定的，责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
任何单位和个人不得擅自占用、闲置或者关闭公共环境卫生设施。违反规定的，责令限期改正；逾期未改正的，处一千元以上一万元以下罚款。法律法规另有规定的，依照其规定处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7ad360d7d3af_29 := inBand 50000 500000
theorem rule_7ad360d7d3af_29 (fen : Nat) :
    check_7ad360d7d3af_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7ad360d7d3af_29 49999, check_7ad360d7d3af_29 50000, check_7ad360d7d3af_29 500000, check_7ad360d7d3af_29 500001) =
    (false, true, true, false) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第三十一条　任何单位和个人不得擅自拆除、迁移、改建公共厕所。违反规定的，责令恢复原状或者采取其他补救措施，可处一万元以上十万元以下罚款。
确因旧城改造、道路拓宽等需要拆除公共厕所的，应当遵循拆一补一、就近建设原则，不得减少现有公共厕所数量和建筑面积。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7ad360d7d3af_31 := inBand 1000000 10000000
theorem rule_7ad360d7d3af_31 (fen : Nat) :
    check_7ad360d7d3af_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7ad360d7d3af_31 999999, check_7ad360d7d3af_31 1000000, check_7ad360d7d3af_31 10000000, check_7ad360d7d3af_31 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文
第十七条　违反本条例第五条第二至九项、第六条、第七条规定，施工单位未按照要求采取扬尘污染防治措施的，由城乡管理和综合执法、交通运输、水行政等部门按照职责分工责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_48f6f62d7d98_17 := inBand 5000000 10000000
theorem rule_48f6f62d7d98_17 (fen : Nat) :
    check_48f6f62d7d98_17 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_48f6f62d7d98_17 4999999, check_48f6f62d7d98_17 5000000, check_48f6f62d7d98_17 10000000, check_48f6f62d7d98_17 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文
第十九条　违反本条例第九条规定，贮存砂土、水泥、石灰、石膏、煤炭、煤矸石、煤渣、煤灰、铁矿石等易产生扬尘的物料、装卸物料以及物料堆场未按照要求采取扬尘污染防治措施的，由生态环境、城乡管理和综合执法、交通运输、水行政等部门按照职责分工责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工或者停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_48f6f62d7d98_19 := inBand 1000000 5000000
theorem rule_48f6f62d7d98_19 (fen : Nat) :
    check_48f6f62d7d98_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48f6f62d7d98_19 999999, check_48f6f62d7d98_19 1000000, check_48f6f62d7d98_19 5000000, check_48f6f62d7d98_19 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文
第二十一条　违反本条例第十二条规定，从事水泥、砂石、预拌混凝土及预拌砂浆生产经营和矿产开采等易产生扬尘污染的企业未按照要求采取扬尘污染防治措施的，由生态环境、城乡管理和综合执法、自然资源等部门按照职责分工责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工或者停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_48f6f62d7d98_21 := inBand 1000000 5000000
theorem rule_48f6f62d7d98_21 (fen : Nat) :
    check_48f6f62d7d98_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48f6f62d7d98_21 999999, check_48f6f62d7d98_21 1000000, check_48f6f62d7d98_21 5000000, check_48f6f62d7d98_21 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文
第二十七条　本条例自2022年10月20日起施行。
施行日 · 「本条例自2022年10月20日起施行。」
-/
def check_43dc1652ebf3_27 := reached 20221020
theorem rule_43dc1652ebf3_27 (d : Nat) (h : check_43dc1652ebf3_27 d) (later : Nat) (le : d ≤ later) :
    check_43dc1652ebf3_27 later := reached_later h le
example : ¬ check_43dc1652ebf3_27 20221019 ∧ check_43dc1652ebf3_27 20221020 := by
  unfold check_43dc1652ebf3_27 reached
  decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第十九条　在罗浮山风景名胜区内从事本条例第十八条禁止范围以外的建设活动，应当向风景名胜区管理机构提出申请并经审核后，依照有关法律、法规的规定办理审批手续。
单位和个人提出有关建设活动的申请，应当提交申请报告、建设项目基本情况说明、图纸及相关文件。罗浮山风景名胜区管理机构受理申请后，应当依据风景名胜区规划和有关法律、法规对建设项目进行审核，并在十个工作日内出具审核意见。
工作日数余量 · 「十个工作日内」
-/
def check_2f0eb137315d_19 := remaining .workday 10
theorem rule_2f0eb137315d_19 (used : Nat) :
    (∃ r : Int, check_2f0eb137315d_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2f0eb137315d_19 .workday 9, check_2f0eb137315d_19 .workday 10, check_2f0eb137315d_19 .workday 11, check_2f0eb137315d_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第三十六条　违反本条例规定，有下列行为之一的，由罗浮山风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款：
（一）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物的。
市人民政府和博罗县人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_2f0eb137315d_36 := inBand 50000000 100000000
theorem rule_2f0eb137315d_36 (fen : Nat) :
    check_2f0eb137315d_36 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_2f0eb137315d_36 49999999, check_2f0eb137315d_36 50000000, check_2f0eb137315d_36 100000000, check_2f0eb137315d_36 100000001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第三十七条　违反本条例规定，个人在罗浮山风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处两千元以上一万元以下的罚款。
违反本条例规定，在罗浮山风景名胜区内进行挖砂、取土、围垦、填塘等破坏景观、植被、地形地貌活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，对个人并处两千元以上一万元以下的罚款，对单位并处两万元以上二十万元以下的罚款。
罚款区间 · 「两万元以上二十万元以下的罚款」
-/
def check_2f0eb137315d_37 := inBand 2000000 20000000
theorem rule_2f0eb137315d_37 (fen : Nat) :
    check_2f0eb137315d_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2f0eb137315d_37 1999999, check_2f0eb137315d_37 2000000, check_2f0eb137315d_37 20000000, check_2f0eb137315d_37 20000001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第三十九条　违反本条例规定，未按照罗浮山风景名胜区管理机构指定的地点和方式倾倒、堆放垃圾的，由风景名胜区管理机构责令停止违法行为，对个人并处五十元以上二百元以下的罚款，对单位并处五千元以上五万元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_2f0eb137315d_39 := inBand 5000 20000
theorem rule_2f0eb137315d_39 (fen : Nat) :
    check_2f0eb137315d_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2f0eb137315d_39 4999, check_2f0eb137315d_39 5000, check_2f0eb137315d_39 20000, check_2f0eb137315d_39 20001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第四十条　违反本条例规定，在森林防火区和罗浮山风景名胜区管理机构划定的禁火区内燃香、野炊、燃放孔明灯、烧纸、点烛、吸烟，未引起森林火灾的，由风景名胜区管理机构责令停止违法行为，给予警告，对个人并处两百元以上两千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处两千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_2f0eb137315d_40 := inBand 20000 200000
theorem rule_2f0eb137315d_40 (fen : Nat) :
    check_2f0eb137315d_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_2f0eb137315d_40 19999, check_2f0eb137315d_40 20000, check_2f0eb137315d_40 200000, check_2f0eb137315d_40 200001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第四十一条　违反本条例规定，在罗浮山风景名胜区内占道或者在主要景点摆卖，擅自张贴广告的，由风景名胜区管理机构责令停止违法活动，可以处一千元以上三千元以下罚款。
擅自设置和张贴商业广告的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2f0eb137315d_41 := inBand 100000 300000
theorem rule_2f0eb137315d_41 (fen : Nat) :
    check_2f0eb137315d_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2f0eb137315d_41 99999, check_2f0eb137315d_41 100000, check_2f0eb137315d_41 300000, check_2f0eb137315d_41 300001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第四十二条　违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由罗浮山风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处两万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，由风景名胜区管理机构责令停止施工。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_2f0eb137315d_42 := inBand 2000000 10000000
theorem rule_2f0eb137315d_42 (fen : Nat) :
    check_2f0eb137315d_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2f0eb137315d_42 1999999, check_2f0eb137315d_42 2000000, check_2f0eb137315d_42 10000000, check_2f0eb137315d_42 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第四十三条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_2f0eb137315d_43 := reached 20180501
theorem rule_2f0eb137315d_43 (d : Nat) (h : check_2f0eb137315d_43 d) (later : Nat) (le : d ≤ later) :
    check_2f0eb137315d_43 later := reached_later h le
example : ¬ check_2f0eb137315d_43 20180430 ∧ check_2f0eb137315d_43 20180501 := by
  unfold check_2f0eb137315d_43 reached
  decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第八条　西枝江流域县级以上人民政府负有生态环境监督管理职责的部门发现不属于本部门管辖的违法行为，应当立即通报或者移送有管辖权的部门。有管辖权的部门应当依法处理，并在处理完毕后五个工作日内向通报或者移送的部门反馈处理情况。
前款违法行为的处理需要其他部门参与或者提供协助的，其他有关部门应当在职责范围内参与处理或者提供协助。对管辖权有异议的，报请同级或者共同的上一级人民政府确定办理部门或者组织开展联合执法行动。
工作日数余量 · 「五个工作日内」
-/
def check_0faa1de155e8_8 := remaining .workday 5
theorem rule_0faa1de155e8_8 (used : Nat) :
    (∃ r : Int, check_0faa1de155e8_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0faa1de155e8_8 .workday 4, check_0faa1de155e8_8 .workday 5, check_0faa1de155e8_8 .workday 6, check_0faa1de155e8_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第十三条　公民、法人或者其他组织发现任何单位或者个人有污染西枝江水质等破坏生态环境行为的，有权向生态环境主管部门及其他负有生态环境监督管理职责的部门举报；发现生态环境主管部门及其他负有生态环境监督管理职责的部门及其工作人员不依法履行职责的，有权向其上级机关或者监察机关举报。
接受举报的部门应当依法核查处理举报事项，并在处理完毕后五个工作日内回复举报人。有关部门应当对举报人的相关信息予以保密。举报事项经查证属实的，应当对举报人予以奖励。
工作日数余量 · 「五个工作日内」
-/
def check_0faa1de155e8_13 := remaining .workday 5
theorem rule_0faa1de155e8_13 (used : Nat) :
    (∃ r : Int, check_0faa1de155e8_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0faa1de155e8_13 .workday 4, check_0faa1de155e8_13 .workday 5, check_0faa1de155e8_13 .workday 6, check_0faa1de155e8_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第二十五条　违反本条例第十五条第二款规定，种植外来速生用材树种纯林的，由县级以上人民政府林业主管部门责令限期改正，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0faa1de155e8_25 := inBand 1000000 5000000
theorem rule_0faa1de155e8_25 (fen : Nat) :
    check_0faa1de155e8_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0faa1de155e8_25 999999, check_0faa1de155e8_25 1000000, check_0faa1de155e8_25 5000000, check_0faa1de155e8_25 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第二十七条　违反本条例第十九条规定，使用高毒、高残留农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0faa1de155e8_27 := inBand 5000000 10000000
theorem rule_0faa1de155e8_27 (fen : Nat) :
    check_0faa1de155e8_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0faa1de155e8_27 4999999, check_0faa1de155e8_27 5000000, check_0faa1de155e8_27 10000000, check_0faa1de155e8_27 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第二十九条　违反本条例第二十一条规定，通过暗管、渗井、渗坑、灌注、裂隙、溶洞，篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的，由县级以上人民政府生态环境主管部门按照《中华人民共和国生态环境法典》的规定处理。实施强制性清洁生产审核不报告或者不如实报告审核结果的，由县级以上人民政府生态环境主管部门责令限期改正；拒不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0faa1de155e8_29 := inBand 10000000 50000000
theorem rule_0faa1de155e8_29 (fen : Nat) :
    check_0faa1de155e8_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0faa1de155e8_29 9999999, check_0faa1de155e8_29 10000000, check_0faa1de155e8_29 50000000, check_0faa1de155e8_29 50000001) =
    (false, true, true, false) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第三十条　违反本条例第二十二条第二款规定，城镇污水集中处理设施的运营单位未按照有关规定检测进出水水质的，由县级以上人民政府生态环境主管部门责令改正，处一万元以上五万元以下罚款。城镇污水集中处理设施的运营单位擅自停运污水处理设施的，由县级以上人民政府城镇排水与污水处理主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处二十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0faa1de155e8_30 := inBand 1000000 5000000
theorem rule_0faa1de155e8_30 (fen : Nat) :
    check_0faa1de155e8_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0faa1de155e8_30 999999, check_0faa1de155e8_30 1000000, check_0faa1de155e8_30 5000000, check_0faa1de155e8_30 5000001) =
    (false, true, true, false) := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第九条　城市建成区禁止下列野外用火行为：
（一）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（二）露天焚烧落叶、残枝、杂草等产生烟尘污染的物质；
（三）其他容易引起火灾或者大气污染的用火行为。
禁止行为 · 「城市建成区禁止下列野外用火行为：」
-/
def check_7d65edd5e64d_9 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7d65edd5e64d_9 (x1 x2 x3 : Bool) :
    check_7d65edd5e64d_9 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7d65edd5e64d_9, and_assoc]
example : (check_7d65edd5e64d_9 false false false, check_7d65edd5e64d_9 false false true, check_7d65edd5e64d_9 true false false) =
    (false, true, true) := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第十三条　违反本条例第八条规定，未引起森林火灾的，由市、县（区）林业主管部门责令停止违法行为，给予警告，对个人并处五百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处二千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7d65edd5e64d_13 := inBand 50000 200000
theorem rule_7d65edd5e64d_13 (fen : Nat) :
    check_7d65edd5e64d_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7d65edd5e64d_13 49999, check_7d65edd5e64d_13 50000, check_7d65edd5e64d_13 200000, check_7d65edd5e64d_13 200001) =
    (false, true, true, false) := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第十四条　违反本条例第九条第一项规定，由市、县（区）城乡管理和综合执法部门责令改正，对个人处五百元以上二千元以下的罚款，对单位处一万元以上十万元以下的罚款。
违反本条例第九条第二项规定，由市、县（区）城乡管理和综合执法部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7d65edd5e64d_14 := inBand 1000000 10000000
theorem rule_7d65edd5e64d_14 (fen : Nat) :
    check_7d65edd5e64d_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7d65edd5e64d_14 999999, check_7d65edd5e64d_14 1000000, check_7d65edd5e64d_14 10000000, check_7d65edd5e64d_14 10000001) =
    (false, true, true, false) := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_7d65edd5e64d_16 := reached 20231001
theorem rule_7d65edd5e64d_16 (d : Nat) (h : check_7d65edd5e64d_16 d) (later : Nat) (le : d ≤ later) :
    check_7d65edd5e64d_16 later := reached_later h le
example : ¬ check_7d65edd5e64d_16 20230930 ∧ check_7d65edd5e64d_16 20231001 := by
  unfold check_7d65edd5e64d_16 reached
  decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第二十八条　违反本条例第十四条第四项规定，在禁火区内吸烟、生火、燃放孔明灯，未引起森林火灾的，由林业主管部门责令停止违法行为，给予警告，对个人处两百元以上两千元以下罚款，对单位处一万元以上三万元以下罚款；引起森林火灾的，对个人处两千元以上三千元以下罚款，对单位处三万元以上五万元以下罚款；造成损失的，依法承担民事赔偿责任。引起其他火灾的，由有关主管部门依法处理。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_ac2da1bd71ad_28 := inBand 20000 200000
theorem rule_ac2da1bd71ad_28 (fen : Nat) :
    check_ac2da1bd71ad_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ac2da1bd71ad_28 19999, check_ac2da1bd71ad_28 20000, check_ac2da1bd71ad_28 200000, check_ac2da1bd71ad_28 200001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第二十九条　违反本条例第十四条第五项规定，在惠州西湖风景名胜区内放生的，由农业农村主管部门或者林业主管部门责令停止违法行为，处五十元以上两百元以下罚款；造成严重后果的，由农业农村主管部门或者林业主管部门责令采取补救措施，并处一千元以上三千元以下罚款；造成损失的，依法承担民事赔偿责任。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def check_ac2da1bd71ad_29 := inBand 5000 20000
theorem rule_ac2da1bd71ad_29 (fen : Nat) :
    check_ac2da1bd71ad_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ac2da1bd71ad_29 4999, check_ac2da1bd71ad_29 5000, check_ac2da1bd71ad_29 20000, check_ac2da1bd71ad_29 20001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第三十条　违反本条例第十四条第五项规定，在惠州西湖风景名胜区内游泳的，由城市管理综合执法部门责令停止违法行为，处五十元以上两百元以下罚款。
违反本条例第十四条第五项规定，在惠州西湖风景名胜区内垂钓、非法捕捞水生动植物的，由城市管理综合执法部门责令停止违法行为，处两百元以上一千元以下罚款。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def check_ac2da1bd71ad_30 := inBand 5000 20000
theorem rule_ac2da1bd71ad_30 (fen : Nat) :
    check_ac2da1bd71ad_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ac2da1bd71ad_30 4999, check_ac2da1bd71ad_30 5000, check_ac2da1bd71ad_30 20000, check_ac2da1bd71ad_30 20001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第三十一条　违反本条例第十九条规定，在惠州西湖风景名胜区内使用高音广播喇叭的，或者组织娱乐、集会等活动使用音响器材，产生干扰周围生活环境的过大音量的，由公安机关给予警告，可以并处两百元以上一千元以下罚款。
罚款区间 · 「两百元以上一千元以下罚款」
-/
def check_ac2da1bd71ad_31 := inBand 20000 100000
theorem rule_ac2da1bd71ad_31 (fen : Nat) :
    check_ac2da1bd71ad_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ac2da1bd71ad_31 19999, check_ac2da1bd71ad_31 20000, check_ac2da1bd71ad_31 100000, check_ac2da1bd71ad_31 100001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第三十二条　违反本条例第二十一条规定，在惠州西湖风景名胜区内携带犬只进入禁入区域的，由风景名胜区管理机构予以劝阻；拒不改正的，由城市管理综合执法部门处五十元以上两百元以下罚款。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def check_ac2da1bd71ad_32 := inBand 5000 20000
theorem rule_ac2da1bd71ad_32 (fen : Nat) :
    check_ac2da1bd71ad_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ac2da1bd71ad_32 4999, check_ac2da1bd71ad_32 5000, check_ac2da1bd71ad_32 20000, check_ac2da1bd71ad_32 20001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第三十五条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_ac2da1bd71ad_35 := reached 20200301
theorem rule_ac2da1bd71ad_35 (d : Nat) (h : check_ac2da1bd71ad_35 d) (later : Nat) (le : d ≤ later) :
    check_ac2da1bd71ad_35 later := reached_later h le
example : ¬ check_ac2da1bd71ad_35 20200229 ∧ check_ac2da1bd71ad_35 20200301 := by
  unfold check_ac2da1bd71ad_35 reached
  decide

end LocalLaw.Supplement
