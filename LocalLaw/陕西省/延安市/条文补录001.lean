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

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第十条　本市重点管理区实行养犬登记管理制度。养犬人、养犬单位应当自取得免疫证明之日起十五日内，到所在地公安机关申请办理养犬登记。未经登记，任何单位和个人不得饲养犬只。
个人申请养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所；
（三）有合法有效的免疫证明。
单位申请养犬登记，应当符合下列条件：
（一）因防护或者安全等特殊工作需要；
（二）有犬笼、犬舍或者围墙等圈养设施，设置明显的养犬标识；
（三）有看管犬只的专门人员；
（四）有健全的养犬安全管理制度；
（五）有合法有效的免疫证明。
日数余量 · 「自取得免疫证明之日起十五日内」
-/
def check_72b2bba249e7_10 := remaining .day 15
theorem rule_72b2bba249e7_10 (used : Nat) :
    (∃ r : Int, check_72b2bba249e7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_72b2bba249e7_10 .day 14, check_72b2bba249e7_10 .day 15, check_72b2bba249e7_10 .day 16, check_72b2bba249e7_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十一条　对收容留检的犬只，收容留检场所可以通过公安机关核查犬只信息，能够查明的，及时通知养犬人、养犬单位认领。养犬人、养犬单位应当在收到通知之日起五日内凭养犬登记证认领犬只，并承担收容期间的饲养、医疗等费用；逾期不认领或者无法查明犬只信息的，按照无主犬只处理。
日数余量 · 「五日内」
-/
def check_72b2bba249e7_21 := remaining .day 5
theorem rule_72b2bba249e7_21 (used : Nat) :
    (∃ r : Int, check_72b2bba249e7_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_72b2bba249e7_21 .day 4, check_72b2bba249e7_21 .day 5, check_72b2bba249e7_21 .day 6, check_72b2bba249e7_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十四条　违反本条例第八条规定，未按照规定定期进行狂犬病免疫接种的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_72b2bba249e7_24 := inBand 100000 500000
theorem rule_72b2bba249e7_24 (fen : Nat) :
    check_72b2bba249e7_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_72b2bba249e7_24 99999, check_72b2bba249e7_24 100000, check_72b2bba249e7_24 500000, check_72b2bba249e7_24 500001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十五条　违反本条例第九条规定，重点管理区内个人饲养的犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，每只犬处二百元以上一千元以下的罚款，并没收超过限养数量的犬只。
违反本条例第九条规定，重点管理区内饲养烈性犬、大型犬的，由公安机关责令限期改正；逾期不改正的，每只犬处五百元以上两千元以下的罚款，并没收犬只。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_72b2bba249e7_25 := inBand 20000 100000
theorem rule_72b2bba249e7_25 (fen : Nat) :
    check_72b2bba249e7_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_72b2bba249e7_25 19999, check_72b2bba249e7_25 20000, check_72b2bba249e7_25 100000, check_72b2bba249e7_25 100001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十六条　违反本条例第十条、第十三条规定，重点管理区内饲养犬只未进行登记或者年检的，由公安机关责令限期改正；逾期不改正的，每只犬处五百元以上一千元以下罚款，并没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_72b2bba249e7_26 := inBand 50000 100000
theorem rule_72b2bba249e7_26 (fen : Nat) :
    check_72b2bba249e7_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_72b2bba249e7_26 49999, check_72b2bba249e7_26 50000, check_72b2bba249e7_26 100000, check_72b2bba249e7_26 100001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十七条　违反本条例第十六条第八项、第九项、第十一项规定，重点管理区内携带犬只出户未使用牵引带或者牵引带不符合规定，乘坐电梯未按规定约束犬只，因犬吠等干扰他人正常生活未采取有效措施予以处理的，由公安机关处警告；警告后不改正的，或者违反第十六条第一项规定放任犬只恐吓他人的，处二百元以上五百元以下罚款。
违反本条例第十六条第二项规定，驱使犬只伤害他人的，由公安机关处五日以上十日以下拘留，并处二百元以上五百元以下罚款；情节较轻的，处五日以下拘留或者五百元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第三项规定，遗弃、虐待犬只的，由公安机关处二百元以上五百元以下罚款，并吊销养犬登记证，收容犬只。养犬人五年内不得申请办理养犬登记证。
违反本条例第十六条第七项规定，在城市公共区域饲养犬只的，由城市管理行政执法部门责令改正；拒不改正的，处五百元以上一千元以下罚款，并没收犬只。
违反本条例第十六条第十项规定，未及时清除犬只排泄物的，由城市管理行政执法部门责令改正、采取补救措施、予以清理或者清除；不予清理的，由城市管理行政执法部门给予警告，可处二十元以上一百元以下的罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_72b2bba249e7_27 := inBand 50000 100000
theorem rule_72b2bba249e7_27 (fen : Nat) :
    check_72b2bba249e7_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_72b2bba249e7_27 49999, check_72b2bba249e7_27 50000, check_72b2bba249e7_27 100000, check_72b2bba249e7_27 100001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十八条　违反本条例第十七条规定，场所管理者或者经营者应当对养犬人进行制止、劝阻，有权拒绝提供服务；不听劝阻的，管理者或者经营者有权向公安机关报告，由公安机关予以警告，可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_72b2bba249e7_28 := inBand 10000 50000
theorem rule_72b2bba249e7_28 (fen : Nat) :
    check_72b2bba249e7_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_72b2bba249e7_28 9999, check_72b2bba249e7_28 10000, check_72b2bba249e7_28 50000, check_72b2bba249e7_28 50001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第二十九条　违反本条例第二十三条第一款规定，未经执业兽医备案从事经营性犬只诊疗活动的，由农业农村主管部门责令停止诊疗活动，没收违法所得，并处三千元以上三万元以下罚款；对其所在的动物诊疗机构处一万元以上五万元以下罚款。
违反本条例第二十三条第二款规定，经营犬只干扰他人正常生活的，由公安机关依照本条例第二十七条第一款从重处罚；经营犬只污染环境的，由城市管理行政执法部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_72b2bba249e7_29 := inBand 300000 3000000
theorem rule_72b2bba249e7_29 (fen : Nat) :
    check_72b2bba249e7_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_72b2bba249e7_29 299999, check_72b2bba249e7_29 300000, check_72b2bba249e7_29 3000000, check_72b2bba249e7_29 3000001) =
    (false, true, true, false) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第三十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_72b2bba249e7_34 := reached 20240701
theorem rule_72b2bba249e7_34 (d : Nat) (h : check_72b2bba249e7_34 d) (later : Nat) (le : d ≤ later) :
    check_72b2bba249e7_34 later := reached_later h le
example : ¬ check_72b2bba249e7_34 20240630 ∧ check_72b2bba249e7_34 20240701 := by
  unfold check_72b2bba249e7_34 reached
  decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二十六条　违反本条例第十四条第二款规定，在农村供水工程保护范围内，从事影响供水工程运行和危害供水工程安全的爆破、打井、采石、取土等活动的，构成犯罪的，依法追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由市、县（市、区）水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0f646405c291_26 := inBand 1000000 5000000
theorem rule_0f646405c291_26 (fen : Nat) :
    check_0f646405c291_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0f646405c291_26 999999, check_0f646405c291_26 1000000, check_0f646405c291_26 5000000, check_0f646405c291_26 5000001) =
    (false, true, true, false) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二十七条　违反本条例第十六条第三款规定，擅自改装、拆除、迁移农村供水设施的，由市、县（市、区）水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，对单位可以处五万元以下的罚款，对个人可以处一万元以下的罚款；拒不改正或者情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一万元以上五万元以下的罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0f646405c291_27 := inBand 5000000 50000000
theorem rule_0f646405c291_27 (fen : Nat) :
    check_0f646405c291_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0f646405c291_27 4999999, check_0f646405c291_27 5000000, check_0f646405c291_27 50000000, check_0f646405c291_27 50000001) =
    (false, true, true, false) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二十九条　供水单位违反第十九条规定，擅自停止供水或者未履行停水通知义务的，由市、县（市、区）水行政主管部门责令限期改正，可处五千元以上五万元以下罚款；拒不改正或者造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0f646405c291_29 := inBand 500000 5000000
theorem rule_0f646405c291_29 (fen : Nat) :
    check_0f646405c291_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0f646405c291_29 499999, check_0f646405c291_29 500000, check_0f646405c291_29 5000000, check_0f646405c291_29 5000001) =
    (false, true, true, false) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第三十三条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_0f646405c291_33 := reached 20261201
theorem rule_0f646405c291_33 (d : Nat) (h : check_0f646405c291_33 d) (later : Nat) (le : d ≤ later) :
    check_0f646405c291_33 later := reached_later h le
example : ¬ check_0f646405c291_33 20261130 ∧ check_0f646405c291_33 20261201 := by
  unfold check_0f646405c291_33 reached
  decide

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文
第八条　流动餐车实行备案登记管理制度。流动餐车经营者应当向所在地县（市、区）市场监督管理部门办理流动餐车备案登记，取得登记卡。登记卡有效期为三年，逾期应当重新备案登记。
备案登记的流动餐车应当符合下列条件：
（一）流动餐车加工区与驾驶区隔离并符合食品卫生条件；
（二）具有符合食品卫生条件的生产、加工、贮存、清洗、消毒、加热、冷藏等设施设备；
（三）接触食品的器具、工作台面符合食品安全要求；
（四）加工制作直接入口食品的，应当具有防雨、防尘、防蝇等设施。
全部条件 · 「备案登记的流动餐车应当符合下列条件：」
-/
def check_0cfe4cb3aca7_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0cfe4cb3aca7_8 (x1 x2 x3 x4 : Bool) :
    check_0cfe4cb3aca7_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0cfe4cb3aca7_8, and_assoc]
example : (check_0cfe4cb3aca7_8 true true true true, check_0cfe4cb3aca7_8 true true true false, check_0cfe4cb3aca7_8 false true true true) =
    (true, false, false) := by decide

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文
第十七条　举办者和承办者不得有下列行为：
（一）不按照规定履行报告义务；
（二）在不符合规定的场所加工制作食品；
（三）利用不合格食品原辅材料加工制作食品；
（四）使用回流食品作为原料，再次加工制作食品；
（五）不按照国家标准和规定使用食品添加剂；使用亚硝酸盐、非食用物质加工制作食品；
（六）在加工制作场所内宰杀畜禽；
（七）使用无合法来源的散装酒；
（八）使用不符合国家卫生标准的饮用水；
（九）其他违反规定的行为。
禁止行为 · 「举办者和承办者不得有下列行为：」
-/
def check_0cfe4cb3aca7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_0cfe4cb3aca7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_0cfe4cb3aca7_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_0cfe4cb3aca7_17, and_assoc]
example : (check_0cfe4cb3aca7_17 false false false false false false false false false, check_0cfe4cb3aca7_17 false false false false false false false false true, check_0cfe4cb3aca7_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文
第二十六条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_0cfe4cb3aca7_26 := reached 20230601
theorem rule_0cfe4cb3aca7_26 (d : Nat) (h : check_0cfe4cb3aca7_26 d) (later : Nat) (le : d ≤ later) :
    check_0cfe4cb3aca7_26 later := reached_later h le
example : ¬ check_0cfe4cb3aca7_26 20230531 ∧ check_0cfe4cb3aca7_26 20230601 := by
  unfold check_0cfe4cb3aca7_26 reached
  decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第七十一条　市人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「五日内」
-/
def check_eda75d09a9c1_71 := remaining .day 5
theorem rule_eda75d09a9c1_71 (used : Nat) :
    (∃ r : Int, check_eda75d09a9c1_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_eda75d09a9c1_71 .day 4, check_eda75d09a9c1_71 .day 5, check_eda75d09a9c1_71 .day 6, check_eda75d09a9c1_71 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第七十二条　市人民政府应当在规章公布后三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_eda75d09a9c1_72 := remaining .day 30
theorem rule_eda75d09a9c1_72 (used : Nat) :
    (∃ r : Int, check_eda75d09a9c1_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eda75d09a9c1_72 .day 29, check_eda75d09a9c1_72 .day 30, check_eda75d09a9c1_72 .day 31, check_eda75d09a9c1_72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第七十三条　市人民政府规章有下列情形之一的，由市人民代表大会及其常务委员会予以改变或者撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章规定的；
（三）违背法定程序的；
（四）规章的规定被认为不适当，应当予以改变或者撤销的。
任一情形 · 「市人民政府规章有下列情形之一的，由市人民代表大会及其常务委员会予以改变或者撤销：」
-/
def check_eda75d09a9c1_73 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eda75d09a9c1_73 (x1 x2 x3 x4 : Bool) :
    check_eda75d09a9c1_73 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eda75d09a9c1_73, and_assoc]
example : (check_eda75d09a9c1_73 false false false false, check_eda75d09a9c1_73 false false false true, check_eda75d09a9c1_73 true false false false) =
    (false, true, true) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第十六条　城市道路及其附属设施的所有权人或者管理人，应当确保路面、道沿石、无障碍设施、桥涵、地下通道、隔离栅栏、防护栏、隔音板、水箅等公用设施整洁、完好，出现破损、空缺、移位、歪倒、污秽的，应当在七日内修复和清理。
日数余量 · 「七日内」
-/
def check_acb4bdf41d93_16 := remaining .day 7
theorem rule_acb4bdf41d93_16 (used : Nat) :
    (∃ r : Int, check_acb4bdf41d93_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_acb4bdf41d93_16 .day 6, check_acb4bdf41d93_16 .day 7, check_acb4bdf41d93_16 .day 8, check_acb4bdf41d93_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第三十六条　有下列情形之一的，不得设置户外广告设施：
（一）利用行道树或者绿地的；
（二）利用出入口闸门、道路隔离带的；
（三）公共空间、建（构）筑物及其他设施未规划户外广告设施的；
（四）法律法规和容貌标准、技术规范、设置指引规定禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_acb4bdf41d93_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_acb4bdf41d93_36 (x1 x2 x3 x4 : Bool) :
    check_acb4bdf41d93_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_acb4bdf41d93_36, and_assoc]
example : (check_acb4bdf41d93_36 false false false false, check_acb4bdf41d93_36 false false false true, check_acb4bdf41d93_36 true false false false) =
    (false, true, true) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第四十五条　禁止在城市园林绿地从事下列行为：
（一）钉、刻、划、攀折、围圈树木或者损坏花草；
（二）放牧、饲养禽畜，摆卖、晾晒、吊挂物品；
（三）挖坑、取土、焚烧；
（四）倾倒垃圾、有害液体或者堆放杂物；
（五）擅自设置建（构）筑物及其他设施；
（六）其他损坏城市绿化及设施的行为。
禁止行为 · 「禁止在城市园林绿地从事下列行为：」
-/
def check_acb4bdf41d93_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_acb4bdf41d93_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_acb4bdf41d93_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_acb4bdf41d93_45, and_assoc]
example : (check_acb4bdf41d93_45 false false false false false false, check_acb4bdf41d93_45 false false false false false true, check_acb4bdf41d93_45 true false false false false false) =
    (false, true, true) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第五十三条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）散发小广告，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料包装袋等废弃物；
（三）在城市公共景观水系对水环境造成影响的冲洗行为；
（四）乱倒垃圾、污水、污油、粪便等废弃物；
（五）在露天场所和垃圾收集容器内焚烧树叶、垃圾、塑料制品或者其他废弃物；
（六）将泔水排入城市下水道、河道、公共厕所和垃圾收集设施的；
（七）抛撒、焚烧纸钱、冥币；
（八）机动车驾驶人及乘车人不得向车外抛洒物品；
（九）在河道范围内存放物料，倾倒垃圾、矿渣、煤灰、废弃土石料和其他废弃物；
（十）其他影响市容环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_acb4bdf41d93_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_acb4bdf41d93_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_acb4bdf41d93_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_acb4bdf41d93_53, and_assoc]
example : (check_acb4bdf41d93_53 false false false false false false false false false false, check_acb4bdf41d93_53 false false false false false false false false false true, check_acb4bdf41d93_53 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十三条　违反本条例第十二条第三款规定的，由市容市貌主管部门责令限期改正；逾期未改正的，处三十元以上五十元以下罚款。违反第四款规定的，由市容市貌主管部门责令限期改正；逾期未改正的，处五十元以上二百元以下罚款。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def check_acb4bdf41d93_63 := inBand 3000 5000
theorem rule_acb4bdf41d93_63 (fen : Nat) :
    check_acb4bdf41d93_63 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_acb4bdf41d93_63 2999, check_acb4bdf41d93_63 3000, check_acb4bdf41d93_63 5000, check_acb4bdf41d93_63 5001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十五条　违反本条例第二十一条规定，擅自占用城市道路、立交桥、过街桥、人行地下通道、河道以及其他公共场所摆摊设点的，由市容市貌主管部门责令停止违法行为；拒不改正的，可以暂扣其兜售的物品及其装盛器具，并处以二十元以上二百元以下罚款。实施暂扣的，应当出具暂扣清单，并通知违法行为人按照规定时间到指定地点接受处理；逾期不到指定地点接受处理造成损失的，由违法行为人承担。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_acb4bdf41d93_65 := inBand 2000 20000
theorem rule_acb4bdf41d93_65 (fen : Nat) :
    check_acb4bdf41d93_65 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_acb4bdf41d93_65 1999, check_acb4bdf41d93_65 2000, check_acb4bdf41d93_65 20000, check_acb4bdf41d93_65 20001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十六条　违反本条例第三十四条第二款规定的，由户外广告设施行政主管部门责令限期改正；逾期未改正的，处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_acb4bdf41d93_66 := inBand 100000 3000000
theorem rule_acb4bdf41d93_66 (fen : Nat) :
    check_acb4bdf41d93_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_acb4bdf41d93_66 99999, check_acb4bdf41d93_66 100000, check_acb4bdf41d93_66 3000000, check_acb4bdf41d93_66 3000001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十七条　违反本条例第三十六条规定的，由户外广告设施行政主管部门责令限期改正，可以并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_acb4bdf41d93_67 := inBand 100000 3000000
theorem rule_acb4bdf41d93_67 (fen : Nat) :
    check_acb4bdf41d93_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_acb4bdf41d93_67 99999, check_acb4bdf41d93_67 100000, check_acb4bdf41d93_67 3000000, check_acb4bdf41d93_67 3000001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十八条　违反本条例第三十七条规定的，由市容市貌主管部门责令限期改正，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_acb4bdf41d93_68 := inBand 10000 50000
theorem rule_acb4bdf41d93_68 (fen : Nat) :
    check_acb4bdf41d93_68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_acb4bdf41d93_68 9999, check_acb4bdf41d93_68 10000, check_acb4bdf41d93_68 50000, check_acb4bdf41d93_68 50001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第六十九条　违反本条例第四十三条规定的，由城镇绿化主管部门责令限期归还、恢复原状；逾期仍未归还或者不恢复原状的，按照占用面积每平方米每天处十元以上二十元以下罚款。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_acb4bdf41d93_69 := inBand 1000 2000
theorem rule_acb4bdf41d93_69 (fen : Nat) :
    check_acb4bdf41d93_69 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_acb4bdf41d93_69 999, check_acb4bdf41d93_69 1000, check_acb4bdf41d93_69 2000, check_acb4bdf41d93_69 2001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第七十条　违反本条例第四十五条规定的，由城镇绿化主管部门责令停止违法行为，并按照下列规定予以处罚：违反第一项、第二项规定的，处一百元以上四百元以下罚款；违反第五项规定的，处五千元以上五万元以下罚款。
罚款区间 · 「一百元以上四百元以下罚款」
-/
def check_acb4bdf41d93_70 := inBand 10000 40000
theorem rule_acb4bdf41d93_70 (fen : Nat) :
    check_acb4bdf41d93_70 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 30000 :=
  offset_iff 10000 40000 fen (by decide)
example : (check_acb4bdf41d93_70 9999, check_acb4bdf41d93_70 10000, check_acb4bdf41d93_70 40000, check_acb4bdf41d93_70 40001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第七十一条　违反本条例第四十八条第一款规定的，由市容市貌主管部门责令限期改正，并对施工单位处二千元以上一万元以下罚款；违反第二款规定，遗撒、滴漏建筑垃圾、工程渣土的，由市容市貌主管部门责令清除，并对承运人处一百元以上五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_acb4bdf41d93_71 := inBand 200000 1000000
theorem rule_acb4bdf41d93_71 (fen : Nat) :
    check_acb4bdf41d93_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_acb4bdf41d93_71 199999, check_acb4bdf41d93_71 200000, check_acb4bdf41d93_71 1000000, check_acb4bdf41d93_71 1000001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第七十三条　违反本条例第五十七条第一款规定的，由市容市貌主管部门责令限期处理；逾期不处理的，予以没收，处三十元以上五十元以下罚款。违反第二款规定，饲养人未及时清除宠物排泄物的，由市容市貌主管部门给予警告，可处二十元以上一百元以下罚款。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def check_acb4bdf41d93_73 := inBand 3000 5000
theorem rule_acb4bdf41d93_73 (fen : Nat) :
    check_acb4bdf41d93_73 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_acb4bdf41d93_73 2999, check_acb4bdf41d93_73 3000, check_acb4bdf41d93_73 5000, check_acb4bdf41d93_73 5001) =
    (false, true, true, false) := by decide

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文
第五十条　违反本条例规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。其中，污染物为工业噪声的，罚款数额为二万元以上二十万元以下。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留；情节较轻的，处五日以上十日以下拘留。
违反本条例规定，超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。其中，污染物为工业噪声的，罚款数额为二万元以上二十万元以下。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_9baf11b4df71_50 := inBand 20000000 100000000
theorem rule_9baf11b4df71_50 (fen : Nat) :
    check_9baf11b4df71_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_9baf11b4df71_50 19999999, check_9baf11b4df71_50 20000000, check_9baf11b4df71_50 100000000, check_9baf11b4df71_50 100000001) =
    (false, true, true, false) := by decide

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文
第二十一条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_dc808ef86621_21 := reached 20251101
theorem rule_dc808ef86621_21 (d : Nat) (h : check_dc808ef86621_21 d) (later : Nat) (le : d ≤ later) :
    check_dc808ef86621_21 later := reached_later h le
example : ¬ check_dc808ef86621_21 20251031 ∧ check_dc808ef86621_21 20251101 := by
  unfold check_dc808ef86621_21 reached
  decide

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文
第二十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_f598022aefb8_28 := reached 20250501
theorem rule_f598022aefb8_28 (d : Nat) (h : check_f598022aefb8_28 d) (later : Nat) (le : d ≤ later) :
    check_f598022aefb8_28 later := reached_later h le
example : ¬ check_f598022aefb8_28 20250430 ∧ check_f598022aefb8_28 20250501 := by
  unfold check_f598022aefb8_28 reached
  decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文
第三十八条　任何组织和个人不得从事有损革命旧址环境和氛围的活动。
拍摄电影、电视、广告和其他音像资料或者举办大型活动等需要使用革命旧址的，应当与革命旧址管理部门签订使用协议。对影响到革命旧址安全和风貌的行为，革命旧址管理部门或者保护管理责任人有权予以制止，并依法追究其法律责任。
革命旧址管理部门应当自拍摄工作完成后十日内，将拍摄情况向文物主管部门报告。文物主管部门应当对拍摄单位和举办者的活动进行监督。
日数余量 · 「十日内」
-/
def check_424ec1f04578_38 := remaining .day 10
theorem rule_424ec1f04578_38 (used : Nat) :
    (∃ r : Int, check_424ec1f04578_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_424ec1f04578_38 .day 9, check_424ec1f04578_38 .day 10, check_424ec1f04578_38 .day 11, check_424ec1f04578_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文
第四十六条　本办法自2020年10月1日起施行。
施行日 · 「本办法自2020年10月1日起施行。」
-/
def check_424ec1f04578_46 := reached 20201001
theorem rule_424ec1f04578_46 (d : Nat) (h : check_424ec1f04578_46 d) (later : Nat) (le : d ≤ later) :
    check_424ec1f04578_46 later := reached_later h le
example : ¬ check_424ec1f04578_46 20200930 ∧ check_424ec1f04578_46 20201001 := by
  unfold check_424ec1f04578_46 reached
  decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文
第二十九条　延河流域禁止下列行为：
（一）向水体或者河道抛洒遗弃生活垃圾、建筑垃圾、动物尸体等废弃物；
（二）向水体或者河道直接排放粪便、生活污水、洗车污水、洗涤废水、畜禽养殖和屠宰污水；
（三）在河道清洗车辆、违法取水或者乱建、乱堆、乱占、乱采、乱种；
（四）法律、法规规定的其他行为。
禁止行为 · 「延河流域禁止下列行为：」
-/
def check_58458c5574c3_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_58458c5574c3_29 (x1 x2 x3 x4 : Bool) :
    check_58458c5574c3_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_58458c5574c3_29, and_assoc]
example : (check_58458c5574c3_29 false false false false, check_58458c5574c3_29 false false false true, check_58458c5574c3_29 true false false false) =
    (false, true, true) := by decide

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文
第四十二条　违反本条例规定，对饲养的犬只未按照规定定期进行狂犬病免疫接种的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ba56def81081_42 := inBand 100000 500000
theorem rule_ba56def81081_42 (fen : Nat) :
    check_ba56def81081_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ba56def81081_42 99999, check_ba56def81081_42 100000, check_ba56def81081_42 500000, check_ba56def81081_42 500001) =
    (false, true, true, false) := by decide

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文
第二十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_4c81fa3ef5d0_28 := reached 20241201
theorem rule_4c81fa3ef5d0_28 (d : Nat) (h : check_4c81fa3ef5d0_28 d) (later : Nat) (le : d ≤ later) :
    check_4c81fa3ef5d0_28 later := reached_later h le
example : ¬ check_4c81fa3ef5d0_28 20241130 ∧ check_4c81fa3ef5d0_28 20241201 := by
  unfold check_4c81fa3ef5d0_28 reached
  decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文
第十六条　公民、法人和其他组织不得有下列行为：
（一）生产、销售、使用假（劣）苹果种子苗木；
（二）销售、使用未经检疫或者检疫不合格的苹果种子苗木；
（三）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期和休药期使用农药；
（四）将剧毒、高毒农药用于病虫害防治；
（五）在苹果生产过程中使用国家禁止的农业投入品和其他有毒有害物质；
（六）向果园排放或者倾倒废水、废气、固体废物或者其他有毒有害物质；
（七）法律法规禁止的其他行为。
禁止行为 · 「公民、法人和其他组织不得有下列行为：」
-/
def check_3cef652fa6bf_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3cef652fa6bf_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3cef652fa6bf_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3cef652fa6bf_16, and_assoc]
example : (check_3cef652fa6bf_16 false false false false false false false, check_3cef652fa6bf_16 false false false false false false true, check_3cef652fa6bf_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_3cef652fa6bf_45 := reached 20260101
theorem rule_3cef652fa6bf_45 (d : Nat) (h : check_3cef652fa6bf_45 d) (later : Nat) (le : d ≤ later) :
    check_3cef652fa6bf_45 later := reached_later h le
example : ¬ check_3cef652fa6bf_45 20251231 ∧ check_3cef652fa6bf_45 20260101 := by
  unfold check_3cef652fa6bf_45 reached
  decide

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文
第十六条　行政机关及其工作人员违反本规定，有下列情形之一的，依法追究相关责任：
（一）违规增设中介服务事项或强制市场主体接受非法定中介服务；
（二）将政府委托中介服务费用转嫁给中介服务机构或者市场主体；
（三）设定区域性、行业性、部门间中介服务机构执业限制；
（四）非法限制中介服务机构数量、服务范围、服务区域；
（五）限定、变相指定中介服务机构或者附加不合理条件；
（六）委托与自身职能、人员、财务等有利害关系的中介服务机构开展中介服务；
（七）未依法公开中介服务事项清单或者动态调整信息；
（八）对中介服务投诉举报未在法定期限内调查处理；
（九）对申请人已委托中介服务机构开展的服务事项，又委托同一机构及其从业人员开展该事项的技术性审查；
（十）其他未依法履行职责的行为。
任一情形 · 「行政机关及其工作人员违反本规定，有下列情形之一的，依法追究相关责任：」
-/
def check_46148f3ee559_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_46148f3ee559_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_46148f3ee559_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_46148f3ee559_16, and_assoc]
example : (check_46148f3ee559_16 false false false false false false false false false false, check_46148f3ee559_16 false false false false false false false false false true, check_46148f3ee559_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文
第十八条　本规定自2025年11月1日起施行。
施行日 · 「本规定自2025年11月1日起施行。」
-/
def check_46148f3ee559_18 := reached 20251101
theorem rule_46148f3ee559_18 (d : Nat) (h : check_46148f3ee559_18 d) (later : Nat) (le : d ≤ later) :
    check_46148f3ee559_18 later := reached_later h le
example : ¬ check_46148f3ee559_18 20251031 ∧ check_46148f3ee559_18 20251101 := by
  unfold check_46148f3ee559_18 reached
  decide

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文
第三十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b33a8b7e0bf3_32 := reached 20260101
theorem rule_b33a8b7e0bf3_32 (d : Nat) (h : check_b33a8b7e0bf3_32 d) (later : Nat) (le : d ≤ later) :
    check_b33a8b7e0bf3_32 later := reached_later h le
example : ¬ check_b33a8b7e0bf3_32 20251231 ∧ check_b33a8b7e0bf3_32 20260101 := by
  unfold check_b33a8b7e0bf3_32 reached
  decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第十六条　从事集中供热经营的企业，应当取得供热经营许可证；未取得供热经营许可证的，不得开展供热经营业务。
申请集中供热经营许可证，应当符合下列条件：
（一）符合集中供热专项规划的要求；
（二）具有稳定的热源；
（三）具有与供热规模相适应且符合国家节能环保要求的供热设施；
（四）具有供热专业技术人员和安全管理人员；
（五）具有固定的经营场所、完善的管理体系和安全责任制度；
（六）具有健全的供热事故抢险预案和应急保障措施；
（七）法律法规规定的其他条件。
全部条件 · 「申请集中供热经营许可证，应当符合下列条件：」
-/
def check_670cafe70ca9_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_670cafe70ca9_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_670cafe70ca9_16 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_670cafe70ca9_16, and_assoc]
example : (check_670cafe70ca9_16 true true true true true true true, check_670cafe70ca9_16 true true true true true true false, check_670cafe70ca9_16 false true true true true true true) =
    (true, false, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第十八条　新建、改建、扩建以及既有民用建筑需要实行集中供热的，应当向建设工程所在区域的供热企业提出申请，供热企业在收到申请之日起十日内作出答复。
具备集中供热条件的新建、改建、扩建民用建筑，申请用热单体建筑户数达到百分之五十以上的，供热企业应当供热。申请用户未达到上述比例的，由供热用热双方协商达成一致供用热意见后，供热企业应当供热。
日数余量 · 「十日内」
-/
def check_670cafe70ca9_18 := remaining .day 10
theorem rule_670cafe70ca9_18 (used : Nat) :
    (∃ r : Int, check_670cafe70ca9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_670cafe70ca9_18 .day 9, check_670cafe70ca9_18 .day 10, check_670cafe70ca9_18 .day 11, check_670cafe70ca9_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二十四条　供热企业收取热费或者委托物业服务人代收热费不得有下列行为：
（一）实行与物业费、水电费、停车费等其他费用捆绑收费或者限制用热；
（二）向用户收取手续费等额外费用；
（三）向用户收取二次加压费用；
（四）不得因部分用户欠交热费停止向其他用户供热。
禁止行为 · 「供热企业收取热费或者委托物业服务人代收热费不得有下列行为：」
-/
def check_670cafe70ca9_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_670cafe70ca9_24 (x1 x2 x3 x4 : Bool) :
    check_670cafe70ca9_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_670cafe70ca9_24, and_assoc]
example : (check_670cafe70ca9_24 false false false false, check_670cafe70ca9_24 false false false true, check_670cafe70ca9_24 true false false false) =
    (false, true, true) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二十五条　用户停止用热或者恢复用热，应当于当年集中供热开始之日的三十日前向供热企业提出申请，供热企业在收到申请之日起十五日内作出答复。
具备分户用热计量条件的用户停止用热的，供热企业按照基本热价收取热费；不具备分户用热计量条件的用户停止用热的，按照房屋建筑面积计费总额的百分之三十收取热费。
日数余量 · 「十五日内」
-/
def check_670cafe70ca9_25 := remaining .day 15
theorem rule_670cafe70ca9_25 (used : Nat) :
    (∃ r : Int, check_670cafe70ca9_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_670cafe70ca9_25 .day 14, check_670cafe70ca9_25 .day 15, check_670cafe70ca9_25 .day 16, check_670cafe70ca9_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二十七条　供热企业不得有下列行为：
（一）擅自停业、歇业；
（二）擅自转让供热经营许可证；
（三）擅自停热、推迟供热或者提前停热；
（四）超出供热经营许可范围供热；
（五）法律法规禁止的其他行为。
禁止行为 · 「供热企业不得有下列行为：」
-/
def check_670cafe70ca9_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_670cafe70ca9_27 (x1 x2 x3 x4 x5 : Bool) :
    check_670cafe70ca9_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_670cafe70ca9_27, and_assoc]
example : (check_670cafe70ca9_27 false false false false false, check_670cafe70ca9_27 false false false false true, check_670cafe70ca9_27 true false false false false) =
    (false, true, true) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二十八条　供热企业确需停业、歇业的，应当于当年集中供热开始之日的六个月前向集中供热行政主管部门提出申请。集中供热行政主管部门应当在收到申请之日起十日内作出是否批准的决定。
经批准停业、歇业的供热企业应当对其供热范围内的用户、热费和供热设施管护等事宜作出妥善安排，在收到批准决定之日起二十日内与承接的供热企业完成供热设施及技术档案、用户资料、热费等事项的交接工作，并书面报告集中供热行政主管部门。
日数余量 · 「二十日内」
-/
def check_670cafe70ca9_28 := remaining .day 20
theorem rule_670cafe70ca9_28 (used : Nat) :
    (∃ r : Int, check_670cafe70ca9_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_670cafe70ca9_28 .day 19, check_670cafe70ca9_28 .day 20, check_670cafe70ca9_28 .day 21, check_670cafe70ca9_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第三十七条　禁止下列危害供热设施安全的行为：
（一）盗窃、损坏供热设施的管道、井盖、阀门；
（二）非管理人员私自启闭供热管道的井盖、阀门；
（三）在供热设施的保护范围内采砂、取石、爆破、堆放物料、存放易燃易爆物品和擅自修筑建筑物、构筑物；
（四）利用或依附供热管道拉绳挂物或牵拉、吊装作业；
（五）向供热管道的控制设施中排放雨水、污水、工业废液和易燃易爆残液或倾倒垃圾和其他杂物；
（六）擅自改装、拆除、迁移、连接供热管道及附属设施；
（七）其他危害供热设施安全的行为。
禁止行为 · 「禁止下列危害供热设施安全的行为：」
-/
def check_670cafe70ca9_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_670cafe70ca9_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_670cafe70ca9_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_670cafe70ca9_37, and_assoc]
example : (check_670cafe70ca9_37 false false false false false false false, check_670cafe70ca9_37 false false false false false false true, check_670cafe70ca9_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第三十八条　市、县（市、区）集中供热行政主管部门应当建立供热用热投诉举报制度，公开受理方式。受理投诉举报后，应当及时调查处理，并在接到投诉、举报之日起五个工作日内将受理情况告知当事人。
工作日数余量 · 「五个工作日内」
-/
def check_670cafe70ca9_38 := remaining .workday 5
theorem rule_670cafe70ca9_38 (used : Nat) :
    (∃ r : Int, check_670cafe70ca9_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_670cafe70ca9_38 .workday 4, check_670cafe70ca9_38 .workday 5, check_670cafe70ca9_38 .workday 6, check_670cafe70ca9_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第三十九条　违反本条例第十六条规定，未取得集中供热经营许可证从事集中供热经营的，由集中供热行政主管部门责令停止违法行为，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_670cafe70ca9_39 := inBand 10000000 50000000
theorem rule_670cafe70ca9_39 (fen : Nat) :
    check_670cafe70ca9_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_670cafe70ca9_39 9999999, check_670cafe70ca9_39 10000000, check_670cafe70ca9_39 50000000, check_670cafe70ca9_39 50000001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四十条　供热企业违反本条例第二十七条第一项、第二项规定的，由集中供热主管部门给予警告，责令限期改正，并处十万元以上五十万元以下罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
供热企业违反本条例第二十七条第三项、第四项规定的，由集中供热主管部门给予警告，责令限期改正；逾期未改正的，对供热企业处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_670cafe70ca9_40 := inBand 10000000 50000000
theorem rule_670cafe70ca9_40 (fen : Nat) :
    check_670cafe70ca9_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_670cafe70ca9_40 9999999, check_670cafe70ca9_40 10000000, check_670cafe70ca9_40 50000000, check_670cafe70ca9_40 50000001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四十一条　违反本条例第三十条规定，供热企业因供热设施故障或者突发事件导致停热后未及时采取抢修措施和通知用户、报告主管部门的，由集中供热行政主管部门责令限期改正，并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_670cafe70ca9_41 := inBand 5000000 10000000
theorem rule_670cafe70ca9_41 (fen : Nat) :
    check_670cafe70ca9_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_670cafe70ca9_41 4999999, check_670cafe70ca9_41 5000000, check_670cafe70ca9_41 10000000, check_670cafe70ca9_41 10000001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四十二条　用户违反本条例第三十二条规定，影响供热设施正常运行的，由集中供热行政主管部门责令限期改正；逾期未改正或者拒不改正的，对单位用户处一万元以上五万元以下罚款，对个人用户处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_670cafe70ca9_42 := inBand 1000000 5000000
theorem rule_670cafe70ca9_42 (fen : Nat) :
    check_670cafe70ca9_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_670cafe70ca9_42 999999, check_670cafe70ca9_42 1000000, check_670cafe70ca9_42 5000000, check_670cafe70ca9_42 5000001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四十三条　违反本条例第三十七条第一项规定的，处以五十元以上五百元以下罚款；情节严重的处以五百元以上五千元以下罚款；造成重大危害后果的处以五千元以上二万元以下罚款。
违反本条例第三十七条第二项、第四项规定的，责令停止违法行为，处以警告，并可处以五十元以上五百元以下的罚款；情节严重的处以五百元以上五千元以下的罚款。
违反本条例第三十七条第三项、第五项、第六项规定的，责令停止违法行为，处以警告，并可处以五十元以上一千元以下罚款；情节严重的处以一千元以上一万元以下罚款；造成重大危害后果的处以一万元以上二万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_670cafe70ca9_43 := inBand 5000 50000
theorem rule_670cafe70ca9_43 (fen : Nat) :
    check_670cafe70ca9_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_670cafe70ca9_43 4999, check_670cafe70ca9_43 5000, check_670cafe70ca9_43 50000, check_670cafe70ca9_43 50001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_670cafe70ca9_47 := reached 20250501
theorem rule_670cafe70ca9_47 (d : Nat) (h : check_670cafe70ca9_47 d) (later : Nat) (le : d ≤ later) :
    check_670cafe70ca9_47 later := reached_later h le
example : ¬ check_670cafe70ca9_47 20250430 ∧ check_670cafe70ca9_47 20250501 := by
  unfold check_670cafe70ca9_47 reached
  decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第二十一条　有下列情形之一的，原认定部门应当取消代表性传承人资格：
（一）丧失中华人民共和国国籍的；
（二）采取弄虚作假等不正当手段取得资格的；
（三）无正当理由不履行义务，累计两年评估不合格的；
（四）违反法律法规或者违背社会公德，造成重大不良社会影响的；
（五）自愿放弃或者其他应当取消非物质文化遗产代表性传承人资格的。
任一情形 · 「有下列情形之一的，原认定部门应当取消代表性传承人资格：」
-/
def check_1a8d9de1585a_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a8d9de1585a_21 (x1 x2 x3 x4 x5 : Bool) :
    check_1a8d9de1585a_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a8d9de1585a_21, and_assoc]
example : (check_1a8d9de1585a_21 false false false false false, check_1a8d9de1585a_21 false false false false true, check_1a8d9de1585a_21 true false false false false) =
    (false, true, true) := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第四十五条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_1a8d9de1585a_45 := reached 20211001
theorem rule_1a8d9de1585a_45 (d : Nat) (h : check_1a8d9de1585a_45 d) (later : Nat) (le : d ≤ later) :
    check_1a8d9de1585a_45 later := reached_later h le
example : ¬ check_1a8d9de1585a_45 20210930 ∧ check_1a8d9de1585a_45 20211001 := by
  unfold check_1a8d9de1585a_45 reached
  decide

end LocalLaw.Supplement
