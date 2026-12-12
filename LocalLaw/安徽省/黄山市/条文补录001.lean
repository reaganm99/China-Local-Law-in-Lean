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

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第二十七条　徽州古城核心保护区内禁止下列行为：
（一）临街建筑擅自新开门窗；
（二）临街搭晾衣物、吊挂以及堆放有碍市容的其他物品；
（三）违反规定开设产生噪声、粉尘、污水等污染环境的作坊；
（四）燃放烟花爆竹。
禁止行为 · 「徽州古城核心保护区内禁止下列行为：」
-/
def check_e00c3f7fa86a_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e00c3f7fa86a_27 (x1 x2 x3 x4 : Bool) :
    check_e00c3f7fa86a_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e00c3f7fa86a_27, and_assoc]
example : (check_e00c3f7fa86a_27 false false false false, check_e00c3f7fa86a_27 false false false true, check_e00c3f7fa86a_27 true false false false) =
    (false, true, true) := by decide

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第三十七条　违反本条例第三十条第（六）项规定的，由歙县城管执法机构责令停止违法行为，限期恢复原状，可以并处二百元以上二千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_e00c3f7fa86a_37 := inBand 20000 200000
theorem rule_e00c3f7fa86a_37 (fen : Nat) :
    check_e00c3f7fa86a_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e00c3f7fa86a_37 19999, check_e00c3f7fa86a_37 20000, check_e00c3f7fa86a_37 200000, check_e00c3f7fa86a_37 200001) =
    (false, true, true, false) := by decide

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第三十九条　违反本条例第二十七条第（三）项规定的，由歙县人民政府确定的监督管理部门责令改正；拒不改正的，予以关闭，可以并处五百元以上二万元以下的罚款。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def check_e00c3f7fa86a_39 := inBand 50000 2000000
theorem rule_e00c3f7fa86a_39 (fen : Nat) :
    check_e00c3f7fa86a_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_e00c3f7fa86a_39 49999, check_e00c3f7fa86a_39 50000, check_e00c3f7fa86a_39 2000000, check_e00c3f7fa86a_39 2000001) =
    (false, true, true, false) := by decide

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第四十条　违反本条例第二十九条规定的，由歙县人民政府确定的监督管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_e00c3f7fa86a_40 := inBand 5000000 10000000
theorem rule_e00c3f7fa86a_40 (fen : Nat) :
    check_e00c3f7fa86a_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e00c3f7fa86a_40 4999999, check_e00c3f7fa86a_40 5000000, check_e00c3f7fa86a_40 10000000, check_e00c3f7fa86a_40 10000001) =
    (false, true, true, false) := by decide

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第四十二条　本条例自2016 年11月21日起施行。
施行日 · 「本条例自2016年11月21日起施行。」
-/
def check_e00c3f7fa86a_42 := reached 20161121
theorem rule_e00c3f7fa86a_42 (d : Nat) (h : check_e00c3f7fa86a_42 d) (later : Nat) (le : d ≤ later) :
    check_e00c3f7fa86a_42 later := reached_later h le
example : ¬ check_e00c3f7fa86a_42 20161120 ∧ check_e00c3f7fa86a_42 20161121 := by
  unfold check_e00c3f7fa86a_42 reached
  decide

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文
第二十七条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《黄山市人民代表大会常务委员会公报》上全文刊登，并在《黄山日报》和黄山市人大常委会网站上全文公布。
在《黄山市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_22728c35aecf_27 := remaining .day 20
theorem rule_22728c35aecf_27 (used : Nat) :
    (∃ r : Int, check_22728c35aecf_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_22728c35aecf_27 .day 19, check_22728c35aecf_27 .day 20, check_22728c35aecf_27 .day 21, check_22728c35aecf_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文
第十二条　按照国家规定推进证照分离改革，禁止违法设置市场主体登记前置许可条件。
拓展企业开办平台功能，实行企业名称自主申报、设立登记、公章刻制、发票申领、员工社保登记、住房公积金缴存登记、医保开户、银行预约开户等事项“一网通办”。除涉及前置许可外，对申请材料符合法定要求的，市场主体开办手续应当在一个工作日内办结。
市场监管和相关部门应当优化市场主体注销、变更登记办理流程。
工作日数余量 · 「一个工作日内」
-/
def check_8c9207a71c16_12 := remaining .workday 1
theorem rule_8c9207a71c16_12 (used : Nat) :
    (∃ r : Int, check_8c9207a71c16_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_8c9207a71c16_12 .workday 0, check_8c9207a71c16_12 .workday 1, check_8c9207a71c16_12 .workday 2, check_8c9207a71c16_12 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文
第三十六条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_8c9207a71c16_36 := reached 20231101
theorem rule_8c9207a71c16_36 (d : Nat) (h : check_8c9207a71c16_36 d) (later : Nat) (le : d ≤ later) :
    check_8c9207a71c16_36 later := reached_later h le
example : ¬ check_8c9207a71c16_36 20231031 ∧ check_8c9207a71c16_36 20231101 := by
  unfold check_8c9207a71c16_36 reached
  decide

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文
第二十一条　生产经营者在黄山传统名茶生产经营过程中使用国家禁止使用的农业投入品或者其他有毒有害物质的，由市、县（区）农业农村管理部门责令停止生产经营、追回已经销售的农产品，对违法生产经营的农产品进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的农产品货值金额不足一万元的，并处十万元以上十五万元以下罚款，货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；对农户，并处一千元以上一万元以下罚款；情节严重的，有许可证的吊销许可证。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_804c3d8efeb6_21 := inBand 10000000 15000000
theorem rule_804c3d8efeb6_21 (fen : Nat) :
    check_804c3d8efeb6_21 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_804c3d8efeb6_21 9999999, check_804c3d8efeb6_21 10000000, check_804c3d8efeb6_21 15000000, check_804c3d8efeb6_21 15000001) =
    (false, true, true, false) := by decide

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文
第二十二条　违反本条例第十九条规定，将黄山传统名茶专用标识转让、赠与、借给他人使用的，由市、县（区）农业农村管理部门责令改正，对单位处一万元以上五万元以下罚款，对个人处两千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_804c3d8efeb6_22 := inBand 1000000 5000000
theorem rule_804c3d8efeb6_22 (fen : Nat) :
    check_804c3d8efeb6_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_804c3d8efeb6_22 999999, check_804c3d8efeb6_22 1000000, check_804c3d8efeb6_22 5000000, check_804c3d8efeb6_22 5000001) =
    (false, true, true, false) := by decide

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文
第二十三条　违反本条例第十九条规定，伪造、擅自制造黄山传统名茶专用标识或者销售伪造、擅自制造的黄山传统名茶专用标识的，由市、县（区）农业农村管理部门责令停止违法行为，没收伪造、擅自制造的黄山传统名茶专用标识，违法所得一万元以上的，处违法所得三倍以上五倍以下罚款，没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_804c3d8efeb6_23 := inBand 1000000 3000000
theorem rule_804c3d8efeb6_23 (fen : Nat) :
    check_804c3d8efeb6_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_804c3d8efeb6_23 999999, check_804c3d8efeb6_23 1000000, check_804c3d8efeb6_23 3000000, check_804c3d8efeb6_23 3000001) =
    (false, true, true, false) := by decide

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文
第二十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_804c3d8efeb6_26 := reached 20250101
theorem rule_804c3d8efeb6_26 (d : Nat) (h : check_804c3d8efeb6_26 d) (later : Nat) (le : d ≤ later) :
    check_804c3d8efeb6_26 later := reached_later h le
example : ¬ check_804c3d8efeb6_26 20241231 ∧ check_804c3d8efeb6_26 20250101 := by
  unfold check_804c3d8efeb6_26 reached
  decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第十条　单位申请养犬登记应当符合下列条件：
（一）文物保护、重要仓储护卫等工作需要；
（二）有看管犬只的专门人员；
（三）有安全牢固的犬笼、犬舍或者围墙等圈养设施以及养犬标识；
（四）有健全的养犬安全管理制度。
全部条件 · 「单位申请养犬登记应当符合下列条件：」
-/
def check_1697c28ebab5_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_1697c28ebab5_10 (x1 x2 x3 x4 : Bool) :
    check_1697c28ebab5_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_1697c28ebab5_10, and_assoc]
example : (check_1697c28ebab5_10 true true true true, check_1697c28ebab5_10 true true true false, check_1697c28ebab5_10 false true true true) =
    (true, false, false) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第十一条　城市管理部门应当自收到养犬登记申请材料之日起七个工作日内进行审核。符合条件的，应当予以登记，核发养犬登记证，为犬只植入电子标识；不符合条件的，不予登记并书面说明理由。
工作日数余量 · 「自收到养犬登记申请材料之日起七个工作日内」
-/
def check_1697c28ebab5_11 := remaining .workday 7
theorem rule_1697c28ebab5_11 (used : Nat) :
    (∃ r : Int, check_1697c28ebab5_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1697c28ebab5_11 .workday 6, check_1697c28ebab5_11 .workday 7, check_1697c28ebab5_11 .workday 8, check_1697c28ebab5_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第十二条　养犬登记证有效期一年。养犬人应当在登记证有效期满前三十日内，凭狂犬病免疫证和养犬登记证，办理养犬延续手续。
养犬人变更住址、饲养场所的，应当在三十日内申请办理养犬变更登记。
犬只死亡、走失、转让他人或者送交收容的，养犬人应当在三十日内办理养犬登记注销手续。
养犬登记证、电子标识遗失或者损毁的，养犬人应当在十五日内向原发放部门申请补发、补植。
日数余量 · 「十五日内」
-/
def check_1697c28ebab5_12 := remaining .day 15
theorem rule_1697c28ebab5_12 (used : Nat) :
    (∃ r : Int, check_1697c28ebab5_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1697c28ebab5_12 .day 14, check_1697c28ebab5_12 .day 15, check_1697c28ebab5_12 .day 16, check_1697c28ebab5_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第十四条　个人饲养犬只的，每户限养一只。
本条例施行前超过限养数量的犬只，在本条例实施之日起三十日内接种狂犬病疫苗，取得狂犬病免疫证，并依法补办养犬登记证后，可以继续饲养。
限制养犬区内禁止从事犬类经营性养殖活动。
日数余量 · 「三十日内」
-/
def check_1697c28ebab5_14 := remaining .day 30
theorem rule_1697c28ebab5_14 (used : Nat) :
    (∃ r : Int, check_1697c28ebab5_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1697c28ebab5_14 .day 29, check_1697c28ebab5_14 .day 30, check_1697c28ebab5_14 .day 31, check_1697c28ebab5_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第二十四条　收容场所收到有电子标识的已登记犬只，应当自犬只被收容之日起三个工作日内通知养犬人领回。
养犬人应当自收到通知之日起五个工作日内到犬只收容场所领回并承担相关费用。逾期未领回的，按照无主犬只处理。
工作日数余量 · 「自犬只被收容之日起三个工作日内」
-/
def check_1697c28ebab5_24 := remaining .workday 3
theorem rule_1697c28ebab5_24 (used : Nat) :
    (∃ r : Int, check_1697c28ebab5_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1697c28ebab5_24 .workday 2, check_1697c28ebab5_24 .workday 3, check_1697c28ebab5_24 .workday 4, check_1697c28ebab5_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第三十条　违反本条例第八条规定，养犬未经登记的，由城市管理部门责令养犬人在三个工作日内补办手续；逾期未补办的，对个人处二百元以上一千元以下罚款，对单位处一千元以上一万元以下罚款。
违反本条例第十二条第一款、第二款规定，未办理养犬延续、变更手续的，由城市管理部门责令养犬人在三个工作日内补办手续；逾期未补办的，对个人处一百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1697c28ebab5_30 := inBand 20000 100000
theorem rule_1697c28ebab5_30 (fen : Nat) :
    check_1697c28ebab5_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1697c28ebab5_30 19999, check_1697c28ebab5_30 20000, check_1697c28ebab5_30 100000, check_1697c28ebab5_30 100001) =
    (false, true, true, false) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第三十三条　违反本条例第十八条规定，携带犬只外出未束犬绳，未能即时清除犬只粪便、影响环境卫生，携带犬只乘坐公共交通工具、进入公共场所，单位饲养犬只离开饲养场所未装入犬笼的，由城市管理部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_1697c28ebab5_33 := inBand 5000 10000
theorem rule_1697c28ebab5_33 (fen : Nat) :
    check_1697c28ebab5_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_1697c28ebab5_33 4999, check_1697c28ebab5_33 5000, check_1697c28ebab5_33 10000, check_1697c28ebab5_33 10001) =
    (false, true, true, false) := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二十三条　违反本条例第十六条规定，农药经营者在农药中添加物质的，由市、县（区）人民政府农业行政主管部门责令停止经营，没收违法所得、违法经营的农药和用于违法经营的工具、设备等，违法经营的农药货值金额不足一万元的，并处五千元以上五万元以下罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。情节严重的，还应当由发证机关吊销农药经营许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d8cbff785e51_23 := inBand 500000 5000000
theorem rule_d8cbff785e51_23 (fen : Nat) :
    check_d8cbff785e51_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d8cbff785e51_23 499999, check_d8cbff785e51_23 500000, check_d8cbff785e51_23 5000000, check_d8cbff785e51_23 5000001) =
    (false, true, true, false) := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二十四条　违反本条例第十七条第一款规定，不按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期使用农药的，由县（区）人民政府农业行政主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d8cbff785e51_24 := inBand 5000000 10000000
theorem rule_d8cbff785e51_24 (fen : Nat) :
    check_d8cbff785e51_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d8cbff785e51_24 4999999, check_d8cbff785e51_24 5000000, check_d8cbff785e51_24 10000000, check_d8cbff785e51_24 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二十五条　违反本条例第十八条规定的，由县（区）人民政府农业行政主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d8cbff785e51_25 := inBand 5000000 10000000
theorem rule_d8cbff785e51_25 (fen : Nat) :
    check_d8cbff785e51_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d8cbff785e51_25 4999999, check_d8cbff785e51_25 5000000, check_d8cbff785e51_25 10000000, check_d8cbff785e51_25 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二十六条　违反本条例第十九条规定，农药经营者、使用者未及时回收农药包装废弃物，或者未将农药包装废弃物交由专门的机构或者组织进行无害化处理的，由农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农药使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d8cbff785e51_26 := inBand 1000000 10000000
theorem rule_d8cbff785e51_26 (fen : Nat) :
    check_d8cbff785e51_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d8cbff785e51_26 999999, check_d8cbff785e51_26 1000000, check_d8cbff785e51_26 10000000, check_d8cbff785e51_26 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十二条　违反本条例第九条规定的，由管委会责令停止建设、限期拆除，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_11481a4da9fc_22 := inBand 2000000 5000000
theorem rule_11481a4da9fc_22 (fen : Nat) :
    check_11481a4da9fc_22 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_11481a4da9fc_22 1999999, check_11481a4da9fc_22 2000000, check_11481a4da9fc_22 5000000, check_11481a4da9fc_22 5000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十三条　违反本条例第十条规定，对景物、水体、林草植被、野生动物资源和地形地貌构成破坏的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，由管委会责令停止施工。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_11481a4da9fc_23 := inBand 2000000 10000000
theorem rule_11481a4da9fc_23 (fen : Nat) :
    check_11481a4da9fc_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_11481a4da9fc_23 1999999, check_11481a4da9fc_23 2000000, check_11481a4da9fc_23 10000000, check_11481a4da9fc_23 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十四条　违反第十三条第一项规定中的开荒、修坟立碑等破坏景观、植被和地形地貌的活动，属个人行为的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。
违反本条例第十三条第一项规定中的开山、采石、开矿等破坏景观、植被和地形地貌的活动或者第二项规定的，由管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
违反本条例第十三条第三项规定的，由管委会责令恢复原状或者采取其他补救措施，处五十元的罚款。
违反本条例第十三条第四项规定的，由管委会责令改正，处一百元以上一千元以下的罚款。
违反本条例第十三条第七项规定非法猎捕受保护野生动物的，由管委会责令停止违法行为，没收猎获物、猎捕工具和违法所得，并处猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处一千元以下罚款。
违反本条例第十三条第八项规定非法采集受保护野生植物的，由管委会没收所采集的野生植物和违法所得，可以并处违法所得十倍以下的罚款。
违反本条例第十三条第九项规定在风景区水域新建、扩建围网、围栏养殖的，由管委会责令停止违法行为、限期拆除，并处二万元以上五万元以下罚款。
违反本条例第十三条第十一项规定在防火期内，未经批准擅自在野外用火的，由管委会责令停止违法行为，对个人处三百元以上五千元以下罚款，对单位处二万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_11481a4da9fc_24 := inBand 100000 1000000
theorem rule_11481a4da9fc_24 (fen : Nat) :
    check_11481a4da9fc_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_11481a4da9fc_24 99999, check_11481a4da9fc_24 100000, check_11481a4da9fc_24 1000000, check_11481a4da9fc_24 1000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十五条　违反本条例第十四条规定，未经管委会审核的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_11481a4da9fc_25 := inBand 5000000 10000000
theorem rule_11481a4da9fc_25 (fen : Nat) :
    check_11481a4da9fc_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11481a4da9fc_25 4999999, check_11481a4da9fc_25 5000000, check_11481a4da9fc_25 10000000, check_11481a4da9fc_25 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十七条　违反本条例第二十条第二款规定，非经营性自用船舶从事旅游、客运、揽客垂钓等经营活动的，由管委会责令停止经营，没收违法所得，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_11481a4da9fc_27 := inBand 200000 1000000
theorem rule_11481a4da9fc_27 (fen : Nat) :
    check_11481a4da9fc_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_11481a4da9fc_27 199999, check_11481a4da9fc_27 200000, check_11481a4da9fc_27 1000000, check_11481a4da9fc_27 1000001) =
    (false, true, true, false) := by decide

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文
第二十七条　市、县（区）人民政府文化和旅游主管部门、其他有关部门及其工作人员，违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行管理职责的；
（二）在代表性项目和代表性传承人的评审认定过程中徇私舞弊的；
（三）对列入抢救性保护清单的非物质文化遗产未及时采取抢救性保护措施的；
（四）截留、挪用、挤占非物质文化遗产保护、保存经费的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「市、县（区）人民政府文化和旅游主管部门、其他有关部门及其工作人员，违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d51081f77de1_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d51081f77de1_27 (x1 x2 x3 x4 x5 : Bool) :
    check_d51081f77de1_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d51081f77de1_27, and_assoc]
example : (check_d51081f77de1_27 false false false false false, check_d51081f77de1_27 false false false false true, check_d51081f77de1_27 true false false false false) =
    (false, true, true) := by decide

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文
第二十九条　本办法自2023年1月1日起施行。
施行日 · 「本办法自2023年1月1日起施行。」
-/
def check_d51081f77de1_29 := reached 20230101
theorem rule_d51081f77de1_29 (d : Nat) (h : check_d51081f77de1_29 d) (later : Nat) (le : d ≤ later) :
    check_d51081f77de1_29 later := reached_later h le
example : ¬ check_d51081f77de1_29 20221231 ∧ check_d51081f77de1_29 20230101 := by
  unfold check_d51081f77de1_29 reached
  decide

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文
第二十四条　违反本条例第十三条第一款规定，未经住房城乡建设主管部门会同自然资源和规划、文物主管部门批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的，由区城市管理行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0a4f9a15755d_24 := inBand 5000000 10000000
theorem rule_0a4f9a15755d_24 (fen : Nat) :
    check_0a4f9a15755d_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0a4f9a15755d_24 4999999, check_0a4f9a15755d_24 5000000, check_0a4f9a15755d_24 10000000, check_0a4f9a15755d_24 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文
第二十五条　违反本条例第十三条第二款规定，损坏或者擅自迁移、拆除历史建筑的，由区城市管理行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_0a4f9a15755d_25 := inBand 20000000 50000000
theorem rule_0a4f9a15755d_25 (fen : Nat) :
    check_0a4f9a15755d_25 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_0a4f9a15755d_25 19999999, check_0a4f9a15755d_25 20000000, check_0a4f9a15755d_25 50000000, check_0a4f9a15755d_25 50000001) =
    (false, true, true, false) := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文
第十八条　禁止下列危害和影响古建筑安全和景观的行为：
（一）外墙上增设、拆改门窗等擅自改变古建筑外观和风貌；
（二）擅自拆卸古建筑构件；
（三）损坏古建筑承重结构；
（四）违法搭建建筑物；
（五）古建筑内生产、经营、储存、堆放易燃、易爆、剧毒、放射性和腐蚀性等危险物品；
（六）对古井或者古水系填埋、覆压、截断等；
（七）对古道挖毁截断、盗取石材、覆盖路面、改造硬化等；
（八）其他危害和影响古建筑安全的行为。
禁止行为 · 「禁止下列危害和影响古建筑安全和景观的行为：」
-/
def check_3fbcb742542d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3fbcb742542d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3fbcb742542d_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3fbcb742542d_18, and_assoc]
example : (check_3fbcb742542d_18 false false false false false false false false, check_3fbcb742542d_18 false false false false false false false true, check_3fbcb742542d_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文
第二十四条　违反本条例第十三条第二款规定，擅自迁移古建筑的，由市、县（区）人民政府文物主管部门责令改正、限期恢复原状；造成严重后果的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3fbcb742542d_24 := inBand 1000000 10000000
theorem rule_3fbcb742542d_24 (fen : Nat) :
    check_3fbcb742542d_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3fbcb742542d_24 999999, check_3fbcb742542d_24 1000000, check_3fbcb742542d_24 10000000, check_3fbcb742542d_24 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文
第二十五条　违反本条例第十八条第一项、第二项、第三项、第四项、第六项、第七项规定的，由古建筑所在地文物主管部门责令其停止违法行为、限期恢复原状；造成严重后果的，对单位并处一万元以上五万元以下的罚款，对个人并处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3fbcb742542d_25 := inBand 1000000 5000000
theorem rule_3fbcb742542d_25 (fen : Nat) :
    check_3fbcb742542d_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3fbcb742542d_25 999999, check_3fbcb742542d_25 1000000, check_3fbcb742542d_25 5000000, check_3fbcb742542d_25 5000001) =
    (false, true, true, false) := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第十二条　行人不得有下列行为：
（一）乱穿马路、不按照交通信号灯通行、跨越道路隔离设施；
（二）在车行道内招呼停车、等车、发放广告、兜售物品等；
（三）在通过路口或者横穿道路时低头看手机、滞留、嬉闹。
禁止行为 · 「行人不得有下列行为：」
-/
def check_96bf4bd3dc1d_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_96bf4bd3dc1d_12 (x1 x2 x3 : Bool) :
    check_96bf4bd3dc1d_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_96bf4bd3dc1d_12, and_assoc]
example : (check_96bf4bd3dc1d_12 false false false, check_96bf4bd3dc1d_12 false false true, check_96bf4bd3dc1d_12 true false false) =
    (false, true, true) := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第十四条　机动车驾驶人不得有下列行为：
（一）通过没有交通信号灯、交通标志或者交通警察指挥的路口时，不减速慢行或者不让行人和优先通行的车辆先行；
（二）行经人行横道时，不减速行驶，遇行人正在通过人行横道时，不停车让行；
（三）行经积水路段时，不减速慢行；
（四）机动车驾驶人和乘车人向车外抛物、吐痰；
（五）违反规定使用远光灯、鸣喇叭或者变道；
（六）未按照交通标志、标线停放车辆。
禁止行为 · 「机动车驾驶人不得有下列行为：」
-/
def check_96bf4bd3dc1d_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_96bf4bd3dc1d_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_96bf4bd3dc1d_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_96bf4bd3dc1d_14, and_assoc]
example : (check_96bf4bd3dc1d_14 false false false false false false, check_96bf4bd3dc1d_14 false false false false false true, check_96bf4bd3dc1d_14 true false false false false false) =
    (false, true, true) := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第二十九条　违反本条例第十五条第四项规定，在城区河道、湖泊等禁止和限制水体内洗涤、游泳、垂钓的，由城市管理部门警告并责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_96bf4bd3dc1d_29 := inBand 5000 20000
theorem rule_96bf4bd3dc1d_29 (fen : Nat) :
    check_96bf4bd3dc1d_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_96bf4bd3dc1d_29 4999, check_96bf4bd3dc1d_29 5000, check_96bf4bd3dc1d_29 20000, check_96bf4bd3dc1d_29 20001) =
    (false, true, true, false) := by decide

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文
第二十一条　违反本条例第十五条第一款规定，调入单位或者个人未向当地林检机构申报批准，擅自调入松科植物及其制品的，由县级以上林业行政主管部门所属的林检机构封存、没收、销毁，并处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_664bf67f0ee1_21 := inBand 500000 1000000
theorem rule_664bf67f0ee1_21 (fen : Nat) :
    check_664bf67f0ee1_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_664bf67f0ee1_21 499999, check_664bf67f0ee1_21 500000, check_664bf67f0ee1_21 1000000, check_664bf67f0ee1_21 1000001) =
    (false, true, true, false) := by decide

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文
第二十二条　违反本条例第十六条第二款规定，未取得《植物检疫证书》或者货证不符运递应检物品的，由县级以上林业行政主管部门所属的林检机构责令承运人改正，可以处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_664bf67f0ee1_22 := inBand 300000 500000
theorem rule_664bf67f0ee1_22 (fen : Nat) :
    check_664bf67f0ee1_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_664bf67f0ee1_22 299999, check_664bf67f0ee1_22 300000, check_664bf67f0ee1_22 500000, check_664bf67f0ee1_22 500001) =
    (false, true, true, false) := by decide

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文
第三十一条　民宿经营者发现住客有下列情形之一的，应当立即报告公安机关：
（一）冒用他人身份证件或者使用伪造、变造的身份证件；
（二）携带危险物品、违禁物品、公安机关通报寻查的赃物或者其他可疑物品；
（三）从事“黄赌毒”等违法犯罪活动；
（四）被公安机关通缉的犯罪嫌疑人；
（五）法律、法规规定的其他情形。
任一情形 · 「民宿经营者发现住客有下列情形之一的，应当立即报告公安机关：」
-/
def check_2b9aee0fd7bf_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b9aee0fd7bf_31 (x1 x2 x3 x4 x5 : Bool) :
    check_2b9aee0fd7bf_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b9aee0fd7bf_31, and_assoc]
example : (check_2b9aee0fd7bf_31 false false false false false, check_2b9aee0fd7bf_31 false false false false true, check_2b9aee0fd7bf_31 true false false false false) =
    (false, true, true) := by decide

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文
第三十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_2b9aee0fd7bf_32 := reached 20240501
theorem rule_2b9aee0fd7bf_32 (d : Nat) (h : check_2b9aee0fd7bf_32 d) (later : Nat) (le : d ≤ later) :
    check_2b9aee0fd7bf_32 later := reached_later h le
example : ¬ check_2b9aee0fd7bf_32 20240430 ∧ check_2b9aee0fd7bf_32 20240501 := by
  unfold check_2b9aee0fd7bf_32 reached
  decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第十八条　核心景区内禁止下列行为：
（一）开荒、开山、开矿、采石、淘沙和取土，烧制砖瓦，建坟立碑；
（二）猎捕野生动物；
（三）在景物或者设施上刻划、涂污；
（四）在非指定的时间、地点野炊或露天烧烤；
（五）燃放烟花爆竹；
（六）在非宗教活动场所室外燃烛烧香；
（七）乱扔乱倒垃圾、乱堆乱放杂物；
（八）占道经营，强行兜售商品、提供服务；
（九）其他有损景观、破坏生态的行为。
禁止行为 · 「核心景区内禁止下列行为：」
-/
def check_cd4986b2bce7_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cd4986b2bce7_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cd4986b2bce7_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cd4986b2bce7_18, and_assoc]
example : (check_cd4986b2bce7_18 false false false false false false false false false, check_cd4986b2bce7_18 false false false false false false false false true, check_cd4986b2bce7_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第十九条　月华街内禁止下列行为：
（一）临街建筑擅自新开门窗；
（二）临街搭晾衣物、吊挂以及堆放有碍观瞻的其他物品；
（三）建筑物、设施以及树木上随意悬挂、张贴宣传品；
（四）随意放养家犬。
禁止行为 · 「月华街内禁止下列行为：」
-/
def check_cd4986b2bce7_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd4986b2bce7_19 (x1 x2 x3 x4 : Bool) :
    check_cd4986b2bce7_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd4986b2bce7_19, and_assoc]
example : (check_cd4986b2bce7_19 false false false false, check_cd4986b2bce7_19 false false false true, check_cd4986b2bce7_19 true false false false) =
    (false, true, true) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第二十条　违反本条例第十三条第一项规定的，由管委会责令停止违法行为，处五十元以上二百元以下罚款；造成文物损坏构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cd4986b2bce7_20 := inBand 5000 20000
theorem rule_cd4986b2bce7_20 (fen : Nat) :
    check_cd4986b2bce7_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cd4986b2bce7_20 4999, check_cd4986b2bce7_20 5000, check_cd4986b2bce7_20 20000, check_cd4986b2bce7_20 20001) =
    (false, true, true, false) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第二十一条　违反本条例第十四条第二款规定的，由管委会责令拆除相关标识标牌、设施；拒不改正的，处二百元以下罚款。
违反本条例第十四条第三款规定，擅自拆除、迁移环境卫生设施的，由管委会责令恢复原状，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cd4986b2bce7_21 := inBand 20000 100000
theorem rule_cd4986b2bce7_21 (fen : Nat) :
    check_cd4986b2bce7_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cd4986b2bce7_21 19999, check_cd4986b2bce7_21 20000, check_cd4986b2bce7_21 100000, check_cd4986b2bce7_21 100001) =
    (false, true, true, false) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第二十二条　违反本条例第十五条第二款规定的，由管委会责令改正；拒不改正的，处一千元以上三千元以下的罚款；因违反规定发生旅游安全事故产生的救援费用，由旅游活动组织者及被救助人相应承担。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_cd4986b2bce7_22 := inBand 100000 300000
theorem rule_cd4986b2bce7_22 (fen : Nat) :
    check_cd4986b2bce7_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_cd4986b2bce7_22 99999, check_cd4986b2bce7_22 100000, check_cd4986b2bce7_22 300000, check_cd4986b2bce7_22 300001) =
    (false, true, true, false) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第二十四条　违反本条例第十八条第一项规定，在核心景区内烧制砖瓦的，由管委会责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。
违反本条例第十八条第四项的规定，由管委会责令改正，没收野炊、烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
违反本条例第十八条第八项规定占道经营的，由管委会责令停止违法行为；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_cd4986b2bce7_24 := inBand 100000 1000000
theorem rule_cd4986b2bce7_24 (fen : Nat) :
    check_cd4986b2bce7_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_cd4986b2bce7_24 99999, check_cd4986b2bce7_24 100000, check_cd4986b2bce7_24 1000000, check_cd4986b2bce7_24 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
