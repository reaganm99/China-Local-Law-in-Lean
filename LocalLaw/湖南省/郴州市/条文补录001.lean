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

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第三十五条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《郴州日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《郴州市人民代表大会常务委员会公报》和郴州人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_a4f0c10d137c_35 := remaining .day 30
theorem rule_a4f0c10d137c_35 (used : Nat) :
    (∃ r : Int, check_a4f0c10d137c_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a4f0c10d137c_35 .day 29, check_a4f0c10d137c_35 .day 30, check_a4f0c10d137c_35 .day 31, check_a4f0c10d137c_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第三十八条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_a4f0c10d137c_38 := remaining .day 30
theorem rule_a4f0c10d137c_38 (used : Nat) :
    (∃ r : Int, check_a4f0c10d137c_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a4f0c10d137c_38 .day 29, check_a4f0c10d137c_38 .day 30, check_a4f0c10d137c_38 .day 31, check_a4f0c10d137c_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第五十一条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_a4f0c10d137c_51 := reached 20200501
theorem rule_a4f0c10d137c_51 (d : Nat) (h : check_a4f0c10d137c_51 d) (later : Nat) (le : d ≤ later) :
    check_a4f0c10d137c_51 later := reached_later h le
example : ¬ check_a4f0c10d137c_51 20200430 ∧ check_a4f0c10d137c_51 20200501 := by
  unfold check_a4f0c10d137c_51 reached
  decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第十六条　村民申请住房建设，有下列情形之一的，不予批准：
（一）不是本集体经济组织成员的；
（二）不符合国土空间规划和村庄规划的；
（三）不符合一户一宅规定的；
（四）原有住房出卖、出租、赠与他人等，或者改作生产经营用途的；
（五）所申请的宅基地存在权属争议的；
（六）法律、法规规定的其他不予批准的情形。
任一情形 · 「村民申请住房建设，有下列情形之一的，不予批准：」
-/
def check_52d8074c8eb8_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52d8074c8eb8_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52d8074c8eb8_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52d8074c8eb8_16, and_assoc]
example : (check_52d8074c8eb8_16 false false false false false false, check_52d8074c8eb8_16 false false false false false true, check_52d8074c8eb8_16 true false false false false false) =
    (false, true, true) := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第十九条　乡镇人民政府、街道办事处应当整合村民住房建设规划许可和用地审批服务流程，建立由一个窗口对外受理、多部门内部联动运行的村民住房建设联审联办制度。推行一次申请一次办结。
乡镇人民政府、街道办事处自收到村民住房建设申请相关材料之日起五个工作日内，组织有关单位和人员进行现场核查。经核查符合批准条件的，乡镇人民政府、街道办事处应当在五个工作日内依法办理规划许可、用地审批手续；不予批准的，应当书面说明理由并退回申请材料。
涉及农用地转用或者占用林地的以及位于自然生态保护区、风景名胜区、水资源保护区等区域的，应当依法办理相关审批手续。
不得违反规定增设审批条件，不得要求村民提交没有法律、法规依据的申请材料。
工作日数余量 · 「自收到村民住房建设申请相关材料之日起五个工作日内」
-/
def check_52d8074c8eb8_19 := remaining .workday 5
theorem rule_52d8074c8eb8_19 (used : Nat) :
    (∃ r : Int, check_52d8074c8eb8_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_52d8074c8eb8_19 .workday 4, check_52d8074c8eb8_19 .workday 5, check_52d8074c8eb8_19 .workday 6, check_52d8074c8eb8_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第二十条　乡镇人民政府、街道办事处应当在住房建设申请人办理完毕建设规划和用地审批手续后五个工作日内，会同村民委员会到现场进行免费定位放线并设置公示牌。定位放线后，村民住房建设方可开工。
工作日数余量 · 「五个工作日内」
-/
def check_52d8074c8eb8_20 := remaining .workday 5
theorem rule_52d8074c8eb8_20 (used : Nat) :
    (∃ r : Int, check_52d8074c8eb8_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_52d8074c8eb8_20 .workday 4, check_52d8074c8eb8_20 .workday 5, check_52d8074c8eb8_20 .workday 6, check_52d8074c8eb8_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第二十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_52d8074c8eb8_28 := reached 20210101
theorem rule_52d8074c8eb8_28 (d : Nat) (h : check_52d8074c8eb8_28 d) (later : Nat) (le : d ≤ later) :
    check_52d8074c8eb8_28 later := reached_later h le
example : ¬ check_52d8074c8eb8_28 20201231 ∧ check_52d8074c8eb8_28 20210101 := by
  unfold check_52d8074c8eb8_28 reached
  decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文
第十三条　预保护对象确定后，县（市、区）人民政府住房和城乡建设行政主管部门应当在五个工作日内向预保护对象所有权人、占有人或者使用权人发出预保护通知，并在预保护对象所在地居（村）民委员会的公示栏上公布。
预保护通知发出之日起两年内不得拆除预保护对象，法律、法规另有规定的除外。
两年期限届满，预保护对象仍未被纳入历史文化名城、名镇、名村、街区保护范围的，预保护决定自行失效。
工作日数余量 · 「五个工作日内」
-/
def check_4b5aa0d8d87f_13 := remaining .workday 5
theorem rule_4b5aa0d8d87f_13 (used : Nat) :
    (∃ r : Int, check_4b5aa0d8d87f_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4b5aa0d8d87f_13 .workday 4, check_4b5aa0d8d87f_13 .workday 5, check_4b5aa0d8d87f_13 .workday 6, check_4b5aa0d8d87f_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文
第三十九条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_4b5aa0d8d87f_39 := reached 20190301
theorem rule_4b5aa0d8d87f_39 (d : Nat) (h : check_4b5aa0d8d87f_39 d) (later : Nat) (le : d ≤ later) :
    check_4b5aa0d8d87f_39 later := reached_later h le
example : ¬ check_4b5aa0d8d87f_39 20190228 ∧ check_4b5aa0d8d87f_39 20190301 := by
  unfold check_4b5aa0d8d87f_39 reached
  decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第九条　养犬人应当履行犬只狂犬病强制免疫义务，按照下列规定对犬只实施狂犬病疫苗接种，领取动物免疫证明：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
经过强制免疫的犬只方可上市交易。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_72061826798d_9 := remaining .day 15
theorem rule_72061826798d_9 (used : Nat) :
    (∃ r : Int, check_72061826798d_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_72061826798d_9 .day 14, check_72061826798d_9 .day 15, check_72061826798d_9 .day 16, check_72061826798d_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第十条　养犬人应当具有完全民事行为能力，实名申请养犬登记，申领智能犬牌、识别标识。智能犬牌和识别标识的费用由养犬人承担。
养犬人应当自取得犬只狂犬病免疫证明之日起三十日内申请办理养犬登记。
日数余量 · 「自取得犬只狂犬病免疫证明之日起三十日内」
-/
def check_72061826798d_10 := remaining .day 30
theorem rule_72061826798d_10 (used : Nat) :
    (∃ r : Int, check_72061826798d_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_72061826798d_10 .day 29, check_72061826798d_10 .day 30, check_72061826798d_10 .day 31, check_72061826798d_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第十三条　养犬人住所、联系方式等信息变更的，应当自变更之日起三十日内办理变更手续。
饲养的犬只出售或者赠予他人的，购买人或者受赠人应当自购买或者受赠之日起三十日内办理变更手续。
养犬人放弃所饲养犬只的，应当将犬只送交犬只留检场所并于送交之日起三十日内办理注销手续。
犬只死亡或者丢失的，养犬人应当自犬只死亡或者丢失之日起三十日内办理注销手续。丢失的犬只办理注销手续后找回的，应当重新申请养犬登记。
日数余量 · 「自变更之日起三十日内」
-/
def check_72061826798d_13 := remaining .day 30
theorem rule_72061826798d_13 (used : Nat) :
    (∃ r : Int, check_72061826798d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_72061826798d_13 .day 29, check_72061826798d_13 .day 30, check_72061826798d_13 .day 31, check_72061826798d_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第十七条　市、县（市、区）人民政府应当通过建设、购买服务或者其他方式提供符合动物防疫条件要求的犬只留检场所。犬只留检场所应当制定相关制度，负责接收、检验和处理没收、弃养、无主等犬只。
犬只留检场所应当建立犬只档案。对接收留检的犬只，自接收之日起十五日内能查明养犬人的，应当立即通知养犬人认领，养犬人应当承担犬只留检期间所产生的相关费用；无法查明或者逾期无人认领的，视为弃养犬只；符合领养条件的，可以由单位或者个人领养；不符合领养条件的，按照相关规定处理。
任何单位和个人发现丢失、流浪的犬只，可以将犬只送至犬只留检场所，或者告知公安机关进行处理。
日数余量 · 「自接收之日起十五日内」
-/
def check_72061826798d_17 := remaining .day 15
theorem rule_72061826798d_17 (used : Nat) :
    (∃ r : Int, check_72061826798d_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_72061826798d_17 .day 14, check_72061826798d_17 .day 15, check_72061826798d_17 .day 16, check_72061826798d_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十条　违反本条例第八条第一款规定，饲养禁养犬只的，由公安机关责令改正；拒不改正的，处每只五百元以上二千元以下罚款，可以并处没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_72061826798d_20 := inBand 50000 200000
theorem rule_72061826798d_20 (fen : Nat) :
    check_72061826798d_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_72061826798d_20 49999, check_72061826798d_20 50000, check_72061826798d_20 200000, check_72061826798d_20 200001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十一条　违反本条例第九条规定，养犬人未按规定对犬只实施狂犬病疫苗接种的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，并依法委托相关机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_72061826798d_21 := inBand 100000 500000
theorem rule_72061826798d_21 (fen : Nat) :
    check_72061826798d_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_72061826798d_21 99999, check_72061826798d_21 100000, check_72061826798d_21 500000, check_72061826798d_21 500001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十二条　违反本条例第十条第二款规定，未实名办理养犬登记的，由公安机关责令改正；拒不改正的，处每只二百元以上五百元以下罚款，可以并处没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_72061826798d_22 := inBand 20000 50000
theorem rule_72061826798d_22 (fen : Nat) :
    check_72061826798d_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_72061826798d_22 19999, check_72061826798d_22 20000, check_72061826798d_22 50000, check_72061826798d_22 50001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十三条　违反本条例第十三条规定，未按规定时间办理养犬登记变更、注销手续的，由公安机关责令改正；拒不改正的，处每只二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_72061826798d_23 := inBand 20000 50000
theorem rule_72061826798d_23 (fen : Nat) :
    check_72061826798d_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_72061826798d_23 19999, check_72061826798d_23 20000, check_72061826798d_23 50000, check_72061826798d_23 50001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十四条　违反本条例第十五条第（一）、（二）、（三）、（五）项规定之一，犬吠干扰他人正常生活、携犬出户未按照规定为犬只佩戴智能犬牌、携犬出户未使用约束绳（链）或者使用长度超过1.5米的约束绳（链）牵领犬只、占用公共区域饲养犬只的，由公安机关给予警告，责令改正；拒不改正的，处二百元以上五百元以下罚款：
违反本条例第十五条第（四）项规定，携犬出户不清理犬只粪便的，由城市管理行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_72061826798d_24 := inBand 20000 50000
theorem rule_72061826798d_24 (fen : Nat) :
    check_72061826798d_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_72061826798d_24 19999, check_72061826798d_24 20000, check_72061826798d_24 50000, check_72061826798d_24 50001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第二十五条　违反本条例第十六条规定，携犬进入禁止场所的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_72061826798d_25 := inBand 20000 50000
theorem rule_72061826798d_25 (fen : Nat) :
    check_72061826798d_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_72061826798d_25 19999, check_72061826798d_25 20000, check_72061826798d_25 50000, check_72061826798d_25 50001) =
    (false, true, true, false) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第三十条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_72061826798d_30 := reached 20220301
theorem rule_72061826798d_30 (d : Nat) (h : check_72061826798d_30 d) (later : Nat) (le : d ≤ later) :
    check_72061826798d_30 later := reached_later h le
example : ¬ check_72061826798d_30 20220228 ∧ check_72061826798d_30 20220301 := by
  unfold check_72061826798d_30 reached
  decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第三十条　违反本条例规定，农贸市场开办者未设置公示栏或者未及时公布信息的，由市场监督管理部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c4557adc36ee_30 := inBand 500000 2000000
theorem rule_c4557adc36ee_30 (fen : Nat) :
    check_c4557adc36ee_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c4557adc36ee_30 499999, check_c4557adc36ee_30 500000, check_c4557adc36ee_30 2000000, check_c4557adc36ee_30 2000001) =
    (false, true, true, false) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第三十一条　违反本条例规定，场内经营者不在划定的区域内经营的，由市场监督管理部门责令限期改正；逾期不改正的，可以处一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_c4557adc36ee_31 := inBand 10000 30000
theorem rule_c4557adc36ee_31 (fen : Nat) :
    check_c4557adc36ee_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_c4557adc36ee_31 9999, check_c4557adc36ee_31 10000, check_c4557adc36ee_31 30000, check_c4557adc36ee_31 30001) =
    (false, true, true, false) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第三十二条　违反本条例规定，农贸市场开办者有下列情形之一的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处五千元以上三万元以下罚款：
（一）未查验并保存场内经营者的相关信息以及食用农产品产地证明或者购货凭证、合格证明文件的；
（二）未进行抽样检验或者快速检测合格，允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c4557adc36ee_32 := inBand 500000 3000000
theorem rule_c4557adc36ee_32 (fen : Nat) :
    check_c4557adc36ee_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c4557adc36ee_32 499999, check_c4557adc36ee_32 500000, check_c4557adc36ee_32 3000000, check_c4557adc36ee_32 3000001) =
    (false, true, true, false) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第三十三条　违反本条例规定，场内经营者未如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，未保存相关凭证，或者记录和凭证保存期限少于六个月的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c4557adc36ee_33 := inBand 500000 1000000
theorem rule_c4557adc36ee_33 (fen : Nat) :
    check_c4557adc36ee_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c4557adc36ee_33 499999, check_c4557adc36ee_33 500000, check_c4557adc36ee_33 1000000, check_c4557adc36ee_33 1000001) =
    (false, true, true, false) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第四十条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_c4557adc36ee_40 := reached 20200301
theorem rule_c4557adc36ee_40 (d : Nat) (h : check_c4557adc36ee_40 d) (later : Nat) (le : d ≤ later) :
    check_c4557adc36ee_40 later := reached_later h le
example : ¬ check_c4557adc36ee_40 20200229 ∧ check_c4557adc36ee_40 20200301 := by
  unfold check_c4557adc36ee_40 reached
  decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十一条　责任区的市容环境卫生应当符合下列标准：
（一）保持市容整洁。无乱设摊点、乱搭建、乱堆放、乱张贴、乱涂写、乱刻画、乱吊挂、乱停放等行为；
（二）保持环境卫生。无暴露垃圾、渣土、杂物，无异味，无污迹、污水、粪便和蚊蝇孳生地；
（三）保持公共设施完好。不得损毁市政、环卫、园林、电力、照明、供气、供水、排水、通信、交通、治安等设施；
（四）法律、法规规定的其他市容环境卫生责任。
责任人应当按照标准履行责任，劝阻、制止责任区内发生的影响市容环境卫生、损坏环境卫生设施的行为，报告并协助市容环境卫生行政主管部门进行查处。违反规定，责任人不履行责任的，给予警告，可以并处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_0b8f22303edb_11 := inBand 20000 200000
theorem rule_0b8f22303edb_11 (fen : Nat) :
    check_0b8f22303edb_11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0b8f22303edb_11 19999, check_0b8f22303edb_11 20000, check_0b8f22303edb_11 200000, check_0b8f22303edb_11 200001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十四条　建（构）筑物和设施应当定期维护，保持完好、整洁、美观，不得影响市容和公共安全。
建（构）筑物的内外排水设施应当接入地下管网，不得擅自将自来水龙头设置在街道和公共场地。油烟排放对建（构）筑物外立面或者公共场地造成污染的，应当及时清除，并逐步改造排油烟设施。违反规定的，责令限期改正；拒不改正的，组织强制拆除，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0b8f22303edb_14 := inBand 20000 100000
theorem rule_0b8f22303edb_14 (fen : Nat) :
    check_0b8f22303edb_14 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0b8f22303edb_14 19999, check_0b8f22303edb_14 20000, check_0b8f22303edb_14 100000, check_0b8f22303edb_14 100001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十五条　临街建（构）筑物外立面装饰装修、搭建遮阳（雨）棚或者安装空调外机、防护网、窗栏等设施设备，应当符合城市容貌标准。不得擅自在屋顶及其两侧搭建构筑物，不得在地面设置空调外机以及凌空排放空调冷凝水。
临街建（构）筑物的门窗、阳台、平台、外走廊不得吊挂、晾晒、搁置有碍市容的物品。
违反第一款规定的，责令限期改正；拒不改正的，组织强制拆除，可以并处二百元以上一千元以下的罚款。违反第二款规定的，责令限期改正；拒不改正的，可以处五十元以上一百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0b8f22303edb_15 := inBand 20000 100000
theorem rule_0b8f22303edb_15 (fen : Nat) :
    check_0b8f22303edb_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0b8f22303edb_15 19999, check_0b8f22303edb_15 20000, check_0b8f22303edb_15 100000, check_0b8f22303edb_15 100001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十八条　挖掘城市道路不得影响市容、污染环境，并应当遵守下列规定：
（一）设置符合城市容貌标准的围挡以及安全警示标志、安全防护设施，及时修复或者更换破损的围挡；
（二）现场公示项目名称、建设单位、施工单位、许可证号、施工工期、占用或者挖掘面积、现场监管人、联系电话等信息；
（三）采取顶管施工技术作业的，施工前应当勘察地下管线情况，制定施工方案。施工过程中应当按照技术规范要求避开其他管线，确保施工安全；
（四）施工时，不得有直接在路面搅拌水泥等损毁城市道路的行为；竣工前，应当由专业施工单位按照标准恢复原状，清理现场，报市容环境卫生行政主管部门检查验收。
紧急抢修抢险的，可以先行占用、挖掘城市道路，同时告知市容环境卫生行政主管部门，并在二十四小时内补办审批手续。
违反第一款第一项规定，未设置符合城市容貌标准的围挡以及安全警示标志、安全防护设施的，责令改正；拒不改正的，可以处一千元以上一万元以下的罚款。违反第一款第四项规定，有直接在路面搅拌水泥等损毁城市道路行为的，责令改正；拒不改正的，可以处二万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_0b8f22303edb_18 := inBand 100000 1000000
theorem rule_0b8f22303edb_18 (fen : Nat) :
    check_0b8f22303edb_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0b8f22303edb_18 99999, check_0b8f22303edb_18 100000, check_0b8f22303edb_18 1000000, check_0b8f22303edb_18 1000001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十九条　占用城市道路或者城市绿化用地设置变电箱、通信信号箱、道路标牌等设施的，应当经相关部门现场勘察后按程序批准，并符合城市规划的要求，与城市景观相协调。
道路、路缘石、井（沟）盖、雨箅、公交站台、变电箱、通信信号箱、道路标牌等设施的责任单位应当定期进行巡查，保持相关设施完好、整洁、安全，及时清洗、维修、更换或者拆除破损的设施。
任何单位和个人不得在道路路缘石设置踏步、接坡。
违反第一款规定，未经批准占用城市道路或者城市绿化用地设置变电箱、通信信号箱、道路标牌等设施的，责令限期改正；拒不改正的，由市容环境卫生行政主管部门采取措施恢复原状，费用由违法者承担，可以处二万元以下的罚款。违反第二款规定的，责令限期改正；未维修或者更换破损设施且拒不改正的，可以处二万元以下的罚款。违反第三款规定的，责令其停止违法行为，限期清理、拆除、恢复原状；拒不恢复原状的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_0b8f22303edb_19 := inBand 20000 200000
theorem rule_0b8f22303edb_19 (fen : Nat) :
    check_0b8f22303edb_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0b8f22303edb_19 19999, check_0b8f22303edb_19 20000, check_0b8f22303edb_19 200000, check_0b8f22303edb_19 200001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第二十条　市、县（市、区）人民政府应当根据实际需要，合理设置早市、夜市、摊点、本地瓜果临时销售区等场所。经营者应当按照规定的区域、时段有序经营，保持场地整洁，不得妨碍交通、消防安全，不得占用、损毁公共设施。
不得违反规定在城市道路及两侧、桥梁、地下通道、广场和其他公共场所从事摆摊设点、兜售物品、招工揽活等经营活动。
临街经营场所的经营者不得超出门、窗进行店外经营。
违反第二款、第三款规定的，责令改正，可以并处一百元以上三千元以下的罚款。
罚款区间 · 「一百元以上三千元以下的罚款」
-/
def check_0b8f22303edb_20 := inBand 10000 300000
theorem rule_0b8f22303edb_20 (fen : Nat) :
    check_0b8f22303edb_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 290000 :=
  offset_iff 10000 300000 fen (by decide)
example : (check_0b8f22303edb_20 9999, check_0b8f22303edb_20 10000, check_0b8f22303edb_20 300000, check_0b8f22303edb_20 300001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第二十一条　建筑工地、待建工地、储备土地应当设置符合城市容貌标准的实体围墙以及公示牌，工程竣工后及时拆除围墙、恢复原状。
实体围墙的设置不得擅自占用人行道，确需占用的，应当经相关部门审批。实体围墙的高度应当符合国家相关标准，外观与周边环境相协调，保持整洁、美观。
临街建筑工地因运输渣土、建筑材料等，损毁城市道路、绿地等公共设施的，工程完工后，应当及时恢复原状。
拆迁工地的管理应当符合相关规定。
违反第一款、第二款规定，不按规定或者擅自占用人行道设置实体围墙的，责令限期改正；拒不改正的，可以并处一千元以上一万元以下罚款。违反第三款规定，工程完工后未及时恢复原状的，责令限期改正；拒不改正的，由市容环境卫生行政主管部门采取措施恢复原状，费用由违法者承担。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_0b8f22303edb_21 := inBand 100000 1000000
theorem rule_0b8f22303edb_21 (fen : Nat) :
    check_0b8f22303edb_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0b8f22303edb_21 99999, check_0b8f22303edb_21 100000, check_0b8f22303edb_21 1000000, check_0b8f22303edb_21 1000001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第二十三条　市、县（市）人民政府规划行政主管部门应当会同住房和城乡建设、环境卫生等部门编制户外广告设施专项规划，经本级人民政府批准后公布实施。
门店招牌、电子显示屏、发光字、指示牌等户外广告设施应当按照规定设置并确保安全，符合户外广告专项规划或者城市容貌标准。
大型户外广告的设置应当经环境卫生主管部门同意后，按照有关规定办理审批手续。
专门用于发布户外广告的车辆发布广告应当按照有关规定办理审批手续。
户外广告设置者，应当负责日常维护保养，对图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损等影响市容的，及时维修或者更换；存在安全隐患的，及时拆除。
违反第二款、第三款、第四款、第五款规定的，责令限期改正，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0b8f22303edb_23 := inBand 100000 500000
theorem rule_0b8f22303edb_23 (fen : Nat) :
    check_0b8f22303edb_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0b8f22303edb_23 99999, check_0b8f22303edb_23 100000, check_0b8f22303edb_23 500000, check_0b8f22303edb_23 500001) =
    (false, true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第二十五条　环境卫生主管部门和公安机关交通管理部门应当合理划定公共停车泊位。机动车、非机动车应当在划定的停车泊位有序停放，不得占用消防救援通道，不得影响市容和公共通行。
任何单位和个人不得擅自设置地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位，不得在公共场地私划停车泊位。
机动车、非机动车在城市道路、公共场地划定的公共停车泊位连续停放超过十五日，且无法找到车辆所有人、使用人，或者车辆所有人、使用人拒绝驶离的，公安机关交通管理部门应当依法将车辆拖移至指定场所。
鼓励国家机关、企事业单位的停车场所对外开放。
违反第一款规定，机动车、非机动车不按规定停放，驾驶人在现场的，责令其立即驶离；驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，可以将车辆拖移至指定场所，并应当及时告知车辆所有人，对机动车驾驶人处一百元以上二百元以下的罚款，对非机动车驾驶人处五十元的罚款。违反第二款规定，擅自设置障碍物阻挠、妨碍他人正常使用公共停车泊位或者在公共场地私划停车泊位的，责令限期改正，处每车位五百元以上一千元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_0b8f22303edb_25 := inBand 10000 20000
theorem rule_0b8f22303edb_25 (fen : Nat) :
    check_0b8f22303edb_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0b8f22303edb_25 9999, check_0b8f22303edb_25 10000, check_0b8f22303edb_25 20000, check_0b8f22303edb_25 20001) =
    (false, true, true, false) := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文
第三十一条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_422c45febc0c_31 := reached 20230301
theorem rule_422c45febc0c_31 (d : Nat) (h : check_422c45febc0c_31 d) (later : Nat) (le : d ≤ later) :
    check_422c45febc0c_31 later := reached_later h le
example : ¬ check_422c45febc0c_31 20230228 ∧ check_422c45febc0c_31 20230301 := by
  unfold check_422c45febc0c_31 reached
  decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第十四条　禁止实施危害房屋安全的下列行为：
（一）擅自超过设计标准或者规范增大房屋荷载；
（二）擅自变动建筑主体和承重结构；
（三）擅自拆改具有房屋抗震、防火整体功能的非承重结构；
（四）擅自安装影响房屋结构安全的设施设备；
（五）违规搭建或者擅自开挖房屋地面和地下室；
（六）违反国家规定，储存爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物品；
（七）损坏、挪用或者擅自拆除、停用消防、人防设施、器材；
（八）其他影响房屋安全的行为。
禁止行为 · 「禁止实施危害房屋安全的下列行为：」
-/
def check_f75dcba1fc6f_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f75dcba1fc6f_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f75dcba1fc6f_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f75dcba1fc6f_14, and_assoc]
example : (check_f75dcba1fc6f_14 false false false false false false false false, check_f75dcba1fc6f_14 false false false false false false false true, check_f75dcba1fc6f_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第十七条　城市住宅室内装饰装修活动有下列行为之一的，必须委托具有相应建筑业企业资质的企业承担：
（一）经城乡规划行政主管部门批准搭建建筑物、构筑物或者改变住宅外立面，在非承重外墙上开门、窗的；
（二）经燃气管理单位批准拆改燃气管道和设施的；
（三）超过设计标准或者规范增加楼面荷载并经原设计单位或者具有相应资质等级的设计单位提出设计方案的；
（四）按照防水标准制订施工方案并做闭水试验对卫生间、厨房间防水层进行改动的；
（五）经原设计单位或者具有相应资质等级的设计单位提出设计方案变动建筑主体和承重结构的。
任一情形 · 「城市住宅室内装饰装修活动有下列行为之一的，必须委托具有相应建筑业企业资质的企业承担：」
-/
def check_f75dcba1fc6f_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f75dcba1fc6f_17 (x1 x2 x3 x4 x5 : Bool) :
    check_f75dcba1fc6f_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f75dcba1fc6f_17, and_assoc]
example : (check_f75dcba1fc6f_17 false false false false false, check_f75dcba1fc6f_17 false false false false true, check_f75dcba1fc6f_17 true false false false false) =
    (false, true, true) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第二十条　房屋有下列情形之一且需要继续使用的，房屋安全责任人应当委托房屋安全鉴定单位进行房屋安全鉴定：
（一）自然灾害以及爆炸、火灾等事故造成房屋主体结构损坏的；
（二）房屋地基基础、主体结构有明显下沉、裂缝、变形、腐蚀等现象的；
（三）房屋超过设计合理使用年限的；
（四）其他影响公共安全需要鉴定的情形。
任一情形 · 「房屋有下列情形之一且需要继续使用的，房屋安全责任人应当委托房屋安全鉴定单位进行房屋安全鉴定：」
-/
def check_f75dcba1fc6f_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f75dcba1fc6f_20 (x1 x2 x3 x4 : Bool) :
    check_f75dcba1fc6f_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f75dcba1fc6f_20, and_assoc]
example : (check_f75dcba1fc6f_20 false false false false, check_f75dcba1fc6f_20 false false false true, check_f75dcba1fc6f_20 true false false false) =
    (false, true, true) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第二十一条　建筑幕墙竣工验收交付使用后，原则上应当每十年进行一次安全鉴定。有下列情形之一的，其安全责任人应当委托具有建筑幕墙检测与设计能力的单位进行安全鉴定：
（一）面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂现象；
（二）遭受台风、地震、雷击、火灾、爆炸等自然灾害或者突发事故而造成损坏；
（三）相关建筑主体结构经检测、鉴定存在安全隐患。
任一情形 · 「有下列情形之一的，其安全责任人应当委托具有建筑幕墙检测与设计能力的单位进行安全鉴定：」
-/
def check_f75dcba1fc6f_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f75dcba1fc6f_21 (x1 x2 x3 : Bool) :
    check_f75dcba1fc6f_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f75dcba1fc6f_21, and_assoc]
example : (check_f75dcba1fc6f_21 false false false, check_f75dcba1fc6f_21 false false true, check_f75dcba1fc6f_21 true false false) =
    (false, true, true) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十条　房产主管部门应当通过设立专门的举报投诉电话等多种途径，受理公民、法人或者其他组织对房屋安全行为的投诉、举报，并在受理之日起十个工作日内作出处理，答复投诉、举报人。
对影响房屋安全的同一行为，可能同时违反城乡规划、建设、城市管理等方面的法律、法规的，由最先受理投诉、举报的部门处理。处理过程中发现不属本部门职责范围的，应当在受理之日起五个工作日内移送有关部门处理，并告知投诉举报人。
工作日数余量 · 「十个工作日内」
-/
def check_f75dcba1fc6f_40 := remaining .workday 10
theorem rule_f75dcba1fc6f_40 (used : Nat) :
    (∃ r : Int, check_f75dcba1fc6f_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f75dcba1fc6f_40 .workday 9, check_f75dcba1fc6f_40 .workday 10, check_f75dcba1fc6f_40 .workday 11, check_f75dcba1fc6f_40 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十二条　违反本条例第十三条规定，建设单位未移交房屋质量保证书、房屋使用说明书等有关资料的，由房屋所在地县级以上房产主管部门责令限期改正；逾期不移交有关资料的，对建设单位予以通报，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f75dcba1fc6f_42 := inBand 1000000 5000000
theorem rule_f75dcba1fc6f_42 (fen : Nat) :
    check_f75dcba1fc6f_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f75dcba1fc6f_42 999999, check_f75dcba1fc6f_42 1000000, check_f75dcba1fc6f_42 5000000, check_f75dcba1fc6f_42 5000001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十三条　违反本条例第十四条第一项规定，未经原设计单位或者具有相应资质等级的设计单位提出设计方案，擅自超过设计标准或者规范增大房屋荷载的，由房屋所在地县级以上房产主管部门责令改正，对房屋安全责任人处五百元以上一千元以下的罚款，对装饰装修企业处二千元以上一万元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_f75dcba1fc6f_43 := inBand 50000 100000
theorem rule_f75dcba1fc6f_43 (fen : Nat) :
    check_f75dcba1fc6f_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f75dcba1fc6f_43 49999, check_f75dcba1fc6f_43 50000, check_f75dcba1fc6f_43 100000, check_f75dcba1fc6f_43 100001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十四条　违反本条例第十四条第二项规定，涉及建筑主体或者承重结构变动的装修工程，建设单位没有委托原设计单位或者具有相应资质等级的设计单位提出设计方案擅自施工的，由县级以上建设主管部门责令改正，处五十万元以上一百万元以下的罚款；房屋建筑使用者在装修过程中擅自变动房屋建筑主体和承重结构的，由房屋所在地县级以上房产主管部门责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_f75dcba1fc6f_44 := inBand 50000000 100000000
theorem rule_f75dcba1fc6f_44 (fen : Nat) :
    check_f75dcba1fc6f_44 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f75dcba1fc6f_44 49999999, check_f75dcba1fc6f_44 50000000, check_f75dcba1fc6f_44 100000000, check_f75dcba1fc6f_44 100000001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十五条　违反本条例第十四条第三项至第八项规定，实施损害房屋安全行为的，由房屋所在地县级以上房产主管部门责令采取改正措施，排除危害，可以处一千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任；涉及违法建设的，按照《中华人民共和国城乡规划法》等有关法律法规予以处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f75dcba1fc6f_45 := inBand 100000 500000
theorem rule_f75dcba1fc6f_45 (fen : Nat) :
    check_f75dcba1fc6f_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f75dcba1fc6f_45 99999, check_f75dcba1fc6f_45 100000, check_f75dcba1fc6f_45 500000, check_f75dcba1fc6f_45 500001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十六条　违反本条例第十六条规定，装饰装修企业不按规定张贴装饰装修告示的，由房屋所在地县级以上房产主管部门责令限期改正；拒不改正的，处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_f75dcba1fc6f_46 := inBand 100000 200000
theorem rule_f75dcba1fc6f_46 (fen : Nat) :
    check_f75dcba1fc6f_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_f75dcba1fc6f_46 99999, check_f75dcba1fc6f_46 100000, check_f75dcba1fc6f_46 200000, check_f75dcba1fc6f_46 200001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十七条　违反本条例第十七条规定，房屋安全责任人将住宅室内装饰装修工程委托给不具有相应建筑业企业资质等级企业的，由房屋所在地县级以上房产主管部门责令改正，处五百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_f75dcba1fc6f_47 := inBand 50000 100000
theorem rule_f75dcba1fc6f_47 (fen : Nat) :
    check_f75dcba1fc6f_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f75dcba1fc6f_47 49999, check_f75dcba1fc6f_47 50000, check_f75dcba1fc6f_47 100000, check_f75dcba1fc6f_47 100001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第四十九条　违反本条例第二十二条规定，公共建筑房屋安全责任人未及时进行房屋安全鉴定的，由房屋所在地县级以上房产主管部门责令限期进行鉴定；逾期不鉴定的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f75dcba1fc6f_49 := inBand 5000000 10000000
theorem rule_f75dcba1fc6f_49 (fen : Nat) :
    check_f75dcba1fc6f_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f75dcba1fc6f_49 4999999, check_f75dcba1fc6f_49 5000000, check_f75dcba1fc6f_49 10000000, check_f75dcba1fc6f_49 10000001) =
    (false, true, true, false) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文
第五十条　违反本条例第二十三条规定，建设单位未及时进行房屋安全鉴定的，由房屋所在地县级以上房产主管部门责令限期进行鉴定；逾期不鉴定的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
施工单位不采取安全防范措施施工，或者造成房屋损坏不予修复的，由房屋所在地县级以上房产主管部门责令限期改正；拒不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f75dcba1fc6f_50 := inBand 5000000 10000000
theorem rule_f75dcba1fc6f_50 (fen : Nat) :
    check_f75dcba1fc6f_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f75dcba1fc6f_50 4999999, check_f75dcba1fc6f_50 5000000, check_f75dcba1fc6f_50 10000000, check_f75dcba1fc6f_50 10000001) =
    (false, true, true, false) := by decide

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文
第三十二条　违反本条例第九条第四项规定，携犬出户未使用约束绳（链）牵领的，由公安机关给予警告，责令改正；拒不改正的，处二百元以上五百元以下罚款。
携犬出户不清理粪便的，由城市管理行政主管部门责令改正；拒不改正的，处五十元以上两百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d2315485ce1c_32 := inBand 20000 50000
theorem rule_d2315485ce1c_32 (fen : Nat) :
    check_d2315485ce1c_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d2315485ce1c_32 19999, check_d2315485ce1c_32 20000, check_d2315485ce1c_32 50000, check_d2315485ce1c_32 50001) =
    (false, true, true, false) := by decide

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文
第六条　在核心保护区，禁止下列行为：
（一）新建除第五条第二款以外的其他项目；
（二）现有工业企业新增建设用地或者新增污染物排放总量；
（三）新增水面设施养殖企业或者养殖面积；
（四）经营水上餐饮；
（五）侵占翠江水域或者违法利用、占用河岸线；
（六）融合发展区禁止的行为。
禁止行为 · 「在核心保护区，禁止下列行为：」
-/
def check_9e0419f1ab68_6 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e0419f1ab68_6 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e0419f1ab68_6 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e0419f1ab68_6, and_assoc]
example : (check_9e0419f1ab68_6 false false false false false false, check_9e0419f1ab68_6 false false false false false true, check_9e0419f1ab68_6 true false false false false false) =
    (false, true, true) := by decide

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文
第七条　在融合发展区，禁止下列行为：
（一）新建化工、冶炼、采选等高污染工业企业；现有前述类型工业企业新增污染物排放总量；
（二）新建、扩建规模畜禽养殖场；
（三）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（四）随意堆放、焚烧垃圾；向岸坡、水体倾倒垃圾或者其他废弃物；
（五）擅自对丹霞山体及其附着植被、悬棺遗址实施刻划、涂污、爆破、取土等破坏性活动；
（六）损坏或者擅自迁移、拆除文物保护单位、历史建筑以及具有历史文化价值的其他建筑物、构筑物或者设施；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在融合发展区，禁止下列行为：」
-/
def check_9e0419f1ab68_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9e0419f1ab68_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9e0419f1ab68_7 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9e0419f1ab68_7, and_assoc]
example : (check_9e0419f1ab68_7 false false false false false false false, check_9e0419f1ab68_7 false false false false false false true, check_9e0419f1ab68_7 true false false false false false false) =
    (false, true, true) := by decide

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文
第十二条　违反第六条第四项规定的，责令停业；拒不停业的，由县级以上人民政府组织生态环境、水利等部门没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下的罚款。
违反第七条第三项规定的，由县级以上人民政府农业农村主管部门没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
国家机关及其工作人员在翠江保护和监督管理中有玩忽职守、滥用职权、徇私舞弊等行为的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
违反本规定的其他行为，法律法规已经规定法律责任的，从其规定。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_9e0419f1ab68_12 := inBand 2000000 10000000
theorem rule_9e0419f1ab68_12 (fen : Nat) :
    check_9e0419f1ab68_12 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9e0419f1ab68_12 1999999, check_9e0419f1ab68_12 2000000, check_9e0419f1ab68_12 10000000, check_9e0419f1ab68_12 10000001) =
    (false, true, true, false) := by decide

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文
第二十一条　除本条例第十九条、第二十条规定的禁止行为外，在苏仙岭―万华岩风景名胜区一级保护区、二级保护区内，还禁止下列行为：
（一）人为毁损溶洞资源的；
（二）在石刻碑刻上粘贴、涂写、刻划、践踏和擅自拓印的；
（三）攀、折、钉、拴树和竹，践踏、采摘花草，采挖竹笋的；
（四）在禁止区域内携犬、垂钓、游泳、露营的；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「除本条例第十九条、第二十条规定的禁止行为外，在苏仙岭―万华岩风景名胜区一级保护区、二级保护区内，还禁止下列行为：」
-/
def check_2e11101802d3_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2e11101802d3_21 (x1 x2 x3 x4 x5 : Bool) :
    check_2e11101802d3_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2e11101802d3_21, and_assoc]
example : (check_2e11101802d3_21 false false false false false, check_2e11101802d3_21 false false false false true, check_2e11101802d3_21 true false false false false) =
    (false, true, true) := by decide

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文
第七条　本规定自2023年10月1日起施行。
施行日 · 「本规定自2023年10月1日起施行。」
-/
def check_195b8d762a95_7 := reached 20231001
theorem rule_195b8d762a95_7 (d : Nat) (h : check_195b8d762a95_7 d) (later : Nat) (le : d ≤ later) :
    check_195b8d762a95_7 later := reached_later h le
example : ¬ check_195b8d762a95_7 20230930 ∧ check_195b8d762a95_7 20231001 := by
  unfold check_195b8d762a95_7 reached
  decide

end LocalLaw.Supplement
