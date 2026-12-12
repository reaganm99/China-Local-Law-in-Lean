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

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文
第四十二条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_1135e221887c_42 := reached 20230901
theorem rule_1135e221887c_42 (d : Nat) (h : check_1135e221887c_42 d) (later : Nat) (le : d ≤ later) :
    check_1135e221887c_42 later := reached_later h le
example : ¬ check_1135e221887c_42 20230831 ∧ check_1135e221887c_42 20230901 := by
  unfold check_1135e221887c_42 reached
  decide

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文
第二十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_d7957285c5c0_20 := reached 20260501
theorem rule_d7957285c5c0_20 (d : Nat) (h : check_d7957285c5c0_20 d) (later : Nat) (le : d ≤ later) :
    check_d7957285c5c0_20 later := reached_later h le
example : ¬ check_d7957285c5c0_20 20260430 ∧ check_d7957285c5c0_20 20260501 := by
  unfold check_d7957285c5c0_20 reached
  decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《马鞍山日报》、市人民代表大会网站全文公布，并在《马鞍山市人民代表大会常务委员会公报》上全文刊登。
在《马鞍山市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_314279e63fed_25 := remaining .day 20
theorem rule_314279e63fed_25 (used : Nat) :
    (∃ r : Int, check_314279e63fed_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_314279e63fed_25 .day 19, check_314279e63fed_25 .day 20, check_314279e63fed_25 .day 21, check_314279e63fed_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文
第十八条　有关部门和单位未依照本条例规定开展健康影响评估的，由卫生健康主管部门督促整改，并在三十日内反馈整改情况。
日数余量 · 「三十日内」
-/
def check_7ec458a6a509_18 := remaining .day 30
theorem rule_7ec458a6a509_18 (used : Nat) :
    (∃ r : Int, check_7ec458a6a509_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ec458a6a509_18 .day 29, check_7ec458a6a509_18 .day 30, check_7ec458a6a509_18 .day 31, check_7ec458a6a509_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十条　实行养犬登记制度，未经登记，任何单位和个人不得饲养犬只。
养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，携带犬只到公安机关确定的场所办理养犬登记。
养犬人未在犬只免疫间隔期满前对犬只进行狂犬病疫苗免疫接种，经农业农村部门责令改正后拒不改正的，由公安机关注销养犬登记。
养犬登记与犬只狂犬病疫苗免疫接种应当在同一场所办理。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_816d71ce1a18_10 := remaining .day 15
theorem rule_816d71ce1a18_10 (used : Nat) :
    (∃ r : Int, check_816d71ce1a18_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_816d71ce1a18_10 .day 14, check_816d71ce1a18_10 .day 15, check_816d71ce1a18_10 .day 16, check_816d71ce1a18_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十一条　重点管理区内个人申请办理养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定的住所；
（三）取得犬只狂犬病免疫证明。
全部条件 · 「重点管理区内个人申请办理养犬登记，应当符合下列条件：」
-/
def check_816d71ce1a18_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_816d71ce1a18_11 (x1 x2 x3 : Bool) :
    check_816d71ce1a18_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_816d71ce1a18_11, and_assoc]
example : (check_816d71ce1a18_11 true true true, check_816d71ce1a18_11 true true false, check_816d71ce1a18_11 false true true) =
    (true, false, false) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十二条　重点管理区内单位申请养犬登记，应当符合下列条件：
（一）因护卫工作需要；
（二）有犬笼、犬舍或者围墙等圈养设施以及养犬标志；
（三）有看管犬只的专门人员；
（四）护卫场所在住宅楼、商住楼、办公楼等场所以外；
（五）取得犬只狂犬病免疫证明。
全部条件 · 「重点管理区内单位申请养犬登记，应当符合下列条件：」
-/
def check_816d71ce1a18_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_816d71ce1a18_12 (x1 x2 x3 x4 x5 : Bool) :
    check_816d71ce1a18_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_816d71ce1a18_12, and_assoc]
example : (check_816d71ce1a18_12 true true true true true, check_816d71ce1a18_12 true true true true false, check_816d71ce1a18_12 false true true true true) =
    (true, false, false) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十四条　养犬人变更住所、犬只变更护卫场所的，养犬人应当在三十日内办理变更登记。
犬只死亡、遗失、转让他人或者送交收留场所的，养犬人应当在三十日内办理注销登记。
养犬登记证、犬牌、电子标识遗失或者损毁的，养犬人应当在十五日内申请补发、补植。
日数余量 · 「十五日内」
-/
def check_816d71ce1a18_14 := remaining .day 15
theorem rule_816d71ce1a18_14 (used : Nat) :
    (∃ r : Int, check_816d71ce1a18_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_816d71ce1a18_14 .day 14, check_816d71ce1a18_14 .day 15, check_816d71ce1a18_14 .day 16, check_816d71ce1a18_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第二十二条　公安机关应当及时通知养犬人认领走失的犬只，养犬人应当自收到通知之日起七日内到犬只留检所认领。
无主犬只、养犬人送交的犬只和逾期不认领的走失犬只，经检疫合格的，可以由符合条件的单位和个人领养，或者按照有关规定处理。
日数余量 · 「自收到通知之日起七日内」
-/
def check_816d71ce1a18_22 := remaining .day 7
theorem rule_816d71ce1a18_22 (used : Nat) :
    (∃ r : Int, check_816d71ce1a18_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_816d71ce1a18_22 .day 6, check_816d71ce1a18_22 .day 7, check_816d71ce1a18_22 .day 8, check_816d71ce1a18_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第二十五条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）在重点管理区内，个人饲养烈性犬只、禁养的大型犬只的，责令在十五日内处置，可处五百元以上二千元以下罚款；逾期不处置的，没收犬只；
携带烈性犬只、禁养的大型犬只进入重点管理区遛犬的，责令立即改正；拒不改正的，处五百元以上二千元以下罚款；
在重点管理区内，单位饲养的烈性犬只、大型犬只非因免疫、诊疗等原因离开护卫场所的，或者离开护卫场所未装入犬袋犬笼的，责令改正，处五百元以上二千元以下罚款。
（二）在重点管理区内，未办理登记饲养犬只的，责令在十五日内补办手续；逾期未补办的，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款；
在重点管理区内，个人超过规定数量饲养犬只的，责令在十五日内处置；逾期不处置的，处五百元以上二千元以下罚款。
（三）在重点管理区内，未按本条例规定办理变更登记、注销登记的，责令在十五日内补办手续；逾期未补办的，对个人处一百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款。
（四）饲养犬只干扰他人正常生活的，给予警告；警告后仍不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款。
（五）在重点管理区从事犬只经营性养殖活动的，予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款。
阻碍执法人员依法执行养犬管理公务的，依法予以治安处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_816d71ce1a18_25 := inBand 20000 100000
theorem rule_816d71ce1a18_25 (fen : Nat) :
    check_816d71ce1a18_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_816d71ce1a18_25 19999, check_816d71ce1a18_25 20000, check_816d71ce1a18_25 100000, check_816d71ce1a18_25 100001) =
    (false, true, true, false) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第二十六条　违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定处理：
（一）占用楼顶、楼道、公共场地等业主共有部位饲养犬只的，责令改正、恢复原状；拒不改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
（二）在重点管理区内，携带犬只出户，没有为犬只挂犬牌的，或者未束犬绳牵领的，责令立即改正；拒不改正的，处五十元以上二百元以下罚款。
（三）在重点管理区内，未能即时清除犬只粪便，影响市容环境卫生的，处五十元以上二百元以下罚款。
（四）携带犬只乘坐公共交通工具、进入室内公共场所或者设有禁入标志的室外公共场所的，处五十元以上一百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_816d71ce1a18_26 := inBand 10000 50000
theorem rule_816d71ce1a18_26 (fen : Nat) :
    check_816d71ce1a18_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_816d71ce1a18_26 9999, check_816d71ce1a18_26 10000, check_816d71ce1a18_26 50000, check_816d71ce1a18_26 50001) =
    (false, true, true, false) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第二十七条　违反本条例规定，养犬人未对犬龄满三个月或者免疫间隔期满的犬只进行狂犬病疫苗免疫接种的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_816d71ce1a18_27 := inBand 100000 500000
theorem rule_816d71ce1a18_27 (fen : Nat) :
    check_816d71ce1a18_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_816d71ce1a18_27 99999, check_816d71ce1a18_27 100000, check_816d71ce1a18_27 500000, check_816d71ce1a18_27 500001) =
    (false, true, true, false) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第三十一条　本条例实施前重点管理区内超过限养数量的犬只，在本条例实施之日起三十日内取得犬只狂犬病免疫证明，并依法补办养犬登记后，可以继续饲养。
日数余量 · 「三十日内」
-/
def check_816d71ce1a18_31 := remaining .day 30
theorem rule_816d71ce1a18_31 (used : Nat) :
    (∃ r : Int, check_816d71ce1a18_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_816d71ce1a18_31 .day 29, check_816d71ce1a18_31 .day 30, check_816d71ce1a18_31 .day 31, check_816d71ce1a18_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_3c89a3d34a41_23 := reached 20260101
theorem rule_3c89a3d34a41_23 (d : Nat) (h : check_3c89a3d34a41_23 d) (later : Nat) (le : d ≤ later) :
    check_3c89a3d34a41_23 later := reached_later h le
example : ¬ check_3c89a3d34a41_23 20251231 ∧ check_3c89a3d34a41_23 20260101 := by
  unfold check_3c89a3d34a41_23 reached
  decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文
第三十七条　违反本条例第十五条第一款规定，在禁止吸烟场所吸烟的，由卫生健康管理部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
违反本条例第十五条第二款规定，禁止吸烟场所的经营管理单位对违反规定的吸烟行为不劝阻或者不及时报告的，由卫生健康管理部门责令改正，给予警告，或处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7a374cbff06e_37 := inBand 5000 20000
theorem rule_7a374cbff06e_37 (fen : Nat) :
    check_7a374cbff06e_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7a374cbff06e_37 4999, check_7a374cbff06e_37 5000, check_7a374cbff06e_37 20000, check_7a374cbff06e_37 20001) =
    (false, true, true, false) := by decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文
第三十九条　违反本条例第二十条规定，出租车驾驶员拒载、议价、途中甩客、故意绕道行驶、未经乘客同意搭载其他乘客、不按照规定出具相应车费票据的，由出租汽车行政主管部门责令改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7a374cbff06e_39 := inBand 20000 200000
theorem rule_7a374cbff06e_39 (fen : Nat) :
    check_7a374cbff06e_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7a374cbff06e_39 19999, check_7a374cbff06e_39 20000, check_7a374cbff06e_39 200000, check_7a374cbff06e_39 200001) =
    (false, true, true, false) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第十四条　在文物保护单位的保护范围内，禁止下列行为：
（一）种植危害文物安全的植物；
（二）设置危害文物安全的户外广告设施；
（三）擅自修建人造景点；
（四）取土、打井、挖建沟渠池塘、深翻土地、建坟、修墓等可能危害文物安全的行为；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在文物保护单位的保护范围内，禁止下列行为：」
-/
def check_ca0e308ea003_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca0e308ea003_14 (x1 x2 x3 x4 x5 : Bool) :
    check_ca0e308ea003_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca0e308ea003_14, and_assoc]
example : (check_ca0e308ea003_14 false false false false false, check_ca0e308ea003_14 false false false false true, check_ca0e308ea003_14 true false false false false) =
    (false, true, true) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第十五条　在文物保护单位的建设控制地带内，禁止下列行为：
（一）建设易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的工程；
（二）经营易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的项目；
（三）生产、存储易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的物品；
（四）可能危及文物保护单位安全的地下开采；
（五）其他可能影响文物保护单位安全、历史风貌及其环境的行为。
禁止行为 · 「在文物保护单位的建设控制地带内，禁止下列行为：」
-/
def check_ca0e308ea003_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca0e308ea003_15 (x1 x2 x3 x4 x5 : Bool) :
    check_ca0e308ea003_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca0e308ea003_15, and_assoc]
example : (check_ca0e308ea003_15 false false false false false, check_ca0e308ea003_15 false false false false true, check_ca0e308ea003_15 true false false false false) =
    (false, true, true) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第二十条　在建设工程和农业生产等活动中，任何组织或者个人发现文物或者疑似文物，应当保护现场，并立即报告当地文物主管部门。
市、县（区）文物主管部门接到报告后，应当在二十四小时内赶到现场，依法采取保护措施，并在五日内提出处理意见，必要时可以报请当地人民政府通知公安机关协助保护现场；需要进行考古勘探、发掘的，依法向上级文物主管部门报告。
在建设工程和农业生产等活动中发现重要文物的，应当立即上报省和国家文物主管部门。
发现文物或者疑似文物需要认定的，市、县文物主管部门应当在二十个工作日内完成认定工作。文物认定发生争议的，市、县文物主管部门应当在三个工作日内报省文物主管部门裁定。
日数余量 · 「五日内」
-/
def check_ca0e308ea003_20 := remaining .day 5
theorem rule_ca0e308ea003_20 (used : Nat) :
    (∃ r : Int, check_ca0e308ea003_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ca0e308ea003_20 .day 4, check_ca0e308ea003_20 .day 5, check_ca0e308ea003_20 .day 6, check_ca0e308ea003_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第三十二条　违反本条例第十四条第一款规定，由文物主管部门责令改正、恢复原状，并按照以下规定处以罚款：
（一）种植危害文物安全的植物的，处二百元以上一千元以下罚款；
（二）设置危害文物安全的户外广告设施的，处五百元以上二千五百元以下罚款；
（三）取土、打井、挖建沟渠池塘、深翻土地、建坟、修墓等可能危害文物安全的，可以处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ca0e308ea003_32 := inBand 20000 100000
theorem rule_ca0e308ea003_32 (fen : Nat) :
    check_ca0e308ea003_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ca0e308ea003_32 19999, check_ca0e308ea003_32 20000, check_ca0e308ea003_32 100000, check_ca0e308ea003_32 100001) =
    (false, true, true, false) := by decide

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文
第二十条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_c77c1758e643_20 := reached 20260501
theorem rule_c77c1758e643_20 (d : Nat) (h : check_c77c1758e643_20 d) (later : Nat) (le : d ≤ later) :
    check_c77c1758e643_20 later := reached_later h le
example : ¬ check_c77c1758e643_20 20260430 ∧ check_c77c1758e643_20 20260501 := by
  unfold check_c77c1758e643_20 reached
  decide

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文
第十七条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_b17968234f49_17 := reached 20250501
theorem rule_b17968234f49_17 (d : Nat) (h : check_b17968234f49_17 d) (later : Nat) (le : d ≤ later) :
    check_b17968234f49_17 later := reached_later h le
example : ¬ check_b17968234f49_17 20250430 ∧ check_b17968234f49_17 20250501 := by
  unfold check_b17968234f49_17 reached
  decide

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文
第三十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_b3a2da714978_30 := reached 20240101
theorem rule_b3a2da714978_30 (d : Nat) (h : check_b3a2da714978_30 d) (later : Nat) (le : d ≤ later) :
    check_b3a2da714978_30 later := reached_later h le
example : ¬ check_b3a2da714978_30 20231231 ∧ check_b3a2da714978_30 20240101 := by
  unfold check_b3a2da714978_30 reached
  decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第十五条　违反本条例第六条规定，在禁止燃放烟花爆竹区域和场所销售烟花爆竹的，由安全生产监督管理部门责令停止违法行为，处二万元以上十万元以下罚款，并没收烟花爆竹及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_84c167969dd8_15 := inBand 2000000 10000000
theorem rule_84c167969dd8_15 (fen : Nat) :
    check_84c167969dd8_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_84c167969dd8_15 1999999, check_84c167969dd8_15 2000000, check_84c167969dd8_15 10000000, check_84c167969dd8_15 10000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第十六条　违反本条例第七条规定，携带烟花爆竹搭乘公共交通工具，或者邮寄烟花爆竹以及在托运的行李、包裹、邮件中夹带烟花爆竹的，由公安部门没收非法携带、邮寄、夹带的烟花爆竹，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_84c167969dd8_16 := inBand 20000 100000
theorem rule_84c167969dd8_16 (fen : Nat) :
    check_84c167969dd8_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_84c167969dd8_16 19999, check_84c167969dd8_16 20000, check_84c167969dd8_16 100000, check_84c167969dd8_16 100001) =
    (false, true, true, false) := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第十七条　违反本条例第十一条规定，从事物业服务、婚丧喜庆服务以及宾馆、酒店的经营者，对服务对象或者服务区域范围内违法燃放烟花爆竹行为不劝阻或劝阻无效不举报的，由公安部门处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_84c167969dd8_17 := inBand 100000 200000
theorem rule_84c167969dd8_17 (fen : Nat) :
    check_84c167969dd8_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_84c167969dd8_17 99999, check_84c167969dd8_17 100000, check_84c167969dd8_17 200000, check_84c167969dd8_17 200001) =
    (false, true, true, false) := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第十八条　违反本条例第十三条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_84c167969dd8_18 := inBand 1000000 5000000
theorem rule_84c167969dd8_18 (fen : Nat) :
    check_84c167969dd8_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_84c167969dd8_18 999999, check_84c167969dd8_18 1000000, check_84c167969dd8_18 5000000, check_84c167969dd8_18 5000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文
第三十六条　违反本条例第十九条规定，未在指定的地点分类投放生活垃圾的，由城市管理行政执法部门责令改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处五万元以上五十万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_4bf8addc7eae_36 := inBand 10000 100000
theorem rule_4bf8addc7eae_36 (fen : Nat) :
    check_4bf8addc7eae_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_4bf8addc7eae_36 9999, check_4bf8addc7eae_36 10000, check_4bf8addc7eae_36 100000, check_4bf8addc7eae_36 100001) =
    (false, true, true, false) := by decide

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文
第三十八条　违反本条例规定，从事生活垃圾分类收集、运输的单位有下列行为之一的，由城市管理行政执法部门按照下列规定处理：
（一）违反本条例第二十六条第二款规定，未按照城市管理行政主管部门规定的路线运输的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
（二）违反本条例第二十七条第二项规定，将已经分类交付的生活垃圾随意倾倒的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治。
（三）违反本条例第二十七条第三项规定，收集运输车辆未保持密闭等措施防止抛撒滴漏的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4bf8addc7eae_38 := inBand 10000000 100000000
theorem rule_4bf8addc7eae_38 (fen : Nat) :
    check_4bf8addc7eae_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4bf8addc7eae_38 9999999, check_4bf8addc7eae_38 10000000, check_4bf8addc7eae_38 100000000, check_4bf8addc7eae_38 100000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文
第三十九条　违反本条例第二十九条规定，生活垃圾处理单位有下列行为之一的，由城市管理行政执法部门按照下列规定处理：
（一）未按照规定配置生活垃圾处理设施设备或者管理人员和操作人员，造成设施设备不能正常运行的，责令限期改正，逾期未改正的，处三万元以上十万元以下罚款。
（二）未按照规定建立处理台帐的，责令限期改正，逾期未改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_4bf8addc7eae_39 := inBand 3000000 10000000
theorem rule_4bf8addc7eae_39 (fen : Nat) :
    check_4bf8addc7eae_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4bf8addc7eae_39 2999999, check_4bf8addc7eae_39 3000000, check_4bf8addc7eae_39 10000000, check_4bf8addc7eae_39 10000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第二十一条　在本市行政区域内开展电梯维护保养业务的单位，应当将单位名称、负责人、固定的办公场所、配备的作业人员、仪器设备等信息向市场监督管理部门备案。信息发生变更的，应当在变更之日起十日内，告知市场监督管理部门。
日数余量 · 「十日内」
-/
def check_65c545c4f346_21 := remaining .day 10
theorem rule_65c545c4f346_21 (used : Nat) :
    (∃ r : Int, check_65c545c4f346_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_65c545c4f346_21 .day 9, check_65c545c4f346_21 .day 10, check_65c545c4f346_21 .day 11, check_65c545c4f346_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第二十三条　电梯检验检测机构依法进行电梯监督检验、定期检验和检测服务。
电梯检验检测机构应当自接到检验检测申请之日起十个工作日内进行检验检测，并在检验检测完成后十个工作日内出具检验检测报告，同时将检验检测信息传输更新至特种设备安全监督管理系统。
电梯检验检测机构及其工作人员在检验检测中发现不合格项目和不符合要求项目，应当及时提出检验检测意见；发现电梯存在严重事故隐患时，应当及时告知相关单位，并立即向市场监督管理部门报告。
工作日数余量 · 「自接到检验检测申请之日起十个工作日内」
-/
def check_65c545c4f346_23 := remaining .workday 10
theorem rule_65c545c4f346_23 (used : Nat) :
    (∃ r : Int, check_65c545c4f346_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_65c545c4f346_23 .workday 9, check_65c545c4f346_23 .workday 10, check_65c545c4f346_23 .workday 11, check_65c545c4f346_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第二十五条　电梯安全评估机构应当按照约定出具评估报告，并在出具评估报告之日起三个工作日内，向办理使用登记的市场监督管理部门报送评估结果。
电梯安全评估机构不得出具虚假的评估结果。
工作日数余量 · 「三个工作日内」
-/
def check_65c545c4f346_25 := remaining .workday 3
theorem rule_65c545c4f346_25 (used : Nat) :
    (∃ r : Int, check_65c545c4f346_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_65c545c4f346_25 .workday 2, check_65c545c4f346_25 .workday 3, check_65c545c4f346_25 .workday 4, check_65c545c4f346_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第三十五条　建设单位违反本条例第十条规定，新安装的垂直电梯机房内未安装空气温度调节器的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_65c545c4f346_35 := inBand 1000000 5000000
theorem rule_65c545c4f346_35 (fen : Nat) :
    check_65c545c4f346_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65c545c4f346_35 999999, check_65c545c4f346_35 1000000, check_65c545c4f346_35 5000000, check_65c545c4f346_35 5000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第三十六条　电梯使用单位违反本条例第十六条规定，有下列情形之一的，由市场监督管理部门按照下列规定处理：
（一）未按照规定设置电梯安全管理机构或者配备电梯安全管理人员的，责令限期改正；逾期未改正的，责令停止使用有关电梯，处二万元以上十万元以下罚款；
（二）未保持应急救援通道畅通的，或者未确保紧急报警装置和通话装置有效应答的，责令限期改正；逾期未改正的，责令停止使用有关电梯，处一万元以上三万元以下罚款。
任一情形 · 「电梯使用单位违反本条例第十六条规定，有下列情形之一的，由市场监督管理部门按照下列规定处理：」
-/
def check_65c545c4f346_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_65c545c4f346_36 (x1 x2 : Bool) :
    check_65c545c4f346_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_65c545c4f346_36]
example : (check_65c545c4f346_36 false false, check_65c545c4f346_36 false true, check_65c545c4f346_36 true false) =
    (false, true, true) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第三十七条　电梯维护保养单位违反本条例第十九条、二十二条规定，有下列情形之一的，由市场监督管理部门按照下列规定处理：
（一）在电梯控制系统中设置限制电梯安全运行技术障碍的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；
（二）未真实记录维护保养情况的，责令限期改正，并处一万元以上三万元以下罚款；
（三）发现故障或者接到故障通知后故障暂时难以排除时，未告知电梯使用单位在故障排除前停用电梯的，责令限期改正，并处一万元以上三万元以下罚款。
任一情形 · 「电梯维护保养单位违反本条例第十九条、二十二条规定，有下列情形之一的，由市场监督管理部门按照下列规定处理：」
-/
def check_65c545c4f346_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_65c545c4f346_37 (x1 x2 x3 : Bool) :
    check_65c545c4f346_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_65c545c4f346_37, and_assoc]
example : (check_65c545c4f346_37 false false false, check_65c545c4f346_37 false false true, check_65c545c4f346_37 true false false) =
    (false, true, true) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第三十八条　电梯安全评估机构违反本条例第二十五条规定，出具虚假评估结果的，由市场监督管理部门责令改正，并处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_65c545c4f346_38 := inBand 5000000 20000000
theorem rule_65c545c4f346_38 (fen : Nat) :
    check_65c545c4f346_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_65c545c4f346_38 4999999, check_65c545c4f346_38 5000000, check_65c545c4f346_38 20000000, check_65c545c4f346_38 20000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文
第十八条　风景名胜区内禁止下列行为：
（一）开山、采石、采砂、开矿、开荒、修坟立碑等破坏景观、植被、水体和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）倾倒、抛撒、堆放垃圾和工程渣土，或者其它固体废弃物；
（四）燃放烟花爆竹；
（五）损毁园林建筑、雕塑以及界桩、标牌、座椅、垃圾箱等公共设施；
（六）攀折树木，损坏绿地、草坪，擅自铲挖竹笋、树根或者采摘花果；
（七）烧荒、野炊、丢弃火种、燃放孔明灯；
（八）在核心景区和其他禁止区域内饲养家畜家禽；
（九）在禁止区域内携犬、游泳、垂钓、吸烟、焚烧香蜡纸烛；
（十）在景物或者设施上刻划、涂污，悬挂、张贴影响景观的物品；
（十一）乱扔瓜果皮核、食品包装物和其他杂物；
（十二）其他破坏风景名胜资源和公共设施的行为。
禁止行为 · 「风景名胜区内禁止下列行为：」
-/
def check_0d0b2a2ed124_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_0d0b2a2ed124_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_0d0b2a2ed124_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_0d0b2a2ed124_18, and_assoc]
example : (check_0d0b2a2ed124_18 false false false false false false false false false false false false, check_0d0b2a2ed124_18 false false false false false false false false false false false true, check_0d0b2a2ed124_18 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文
第三十条　违反本条例第十八条下列规定的，由风景区管委会责令停止违法行为，恢复原状或者采取其他补救措施，并按照以下规定处罚：
（一）违反第五项规定，在风景名胜区内损毁界桩、标牌、座椅、垃圾箱等公共设施的，处五十元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款；
（二）违反第六项规定，在风景名胜区内攀折树木，损坏绿地、草坪，擅自铲挖竹笋、树根或者采摘花果的，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（三）违反第七项规定，在风景名胜区内烧荒、野炊、丢弃火种、燃放孔明灯的，处一百元以上五百元以下罚款；
（四）违反第八项、第九项规定，在风景名胜区核心景区或者其他禁止区域内饲养家畜家禽的，或者在风景名胜区禁止区域内携犬、游泳、垂钓、吸烟、焚烧香蜡纸烛的，处五十元以上二百元以下罚款；
（五）违反第十项、第十一项规定，在风景名胜区内的景物或者设施上刻划、涂污的，或者在风景名胜区内悬挂、张贴影响景观的物品的，或者在风景名胜区内乱扔瓜果皮核、食品包装物和其他杂物的，处五十元罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_0d0b2a2ed124_30 := inBand 5000 50000
theorem rule_0d0b2a2ed124_30 (fen : Nat) :
    check_0d0b2a2ed124_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_0d0b2a2ed124_30 4999, check_0d0b2a2ed124_30 5000, check_0d0b2a2ed124_30 50000, check_0d0b2a2ed124_30 50001) =
    (false, true, true, false) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文
第三十二条　违反本条例第二十四条第二款规定，在风景名胜区内从事经营活动的单位和个人，未按照规定地点、区域经营，擅自摆摊设点、扩面经营、店外经营的，由风景区管委会责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_0d0b2a2ed124_32 := inBand 10000 50000
theorem rule_0d0b2a2ed124_32 (fen : Nat) :
    check_0d0b2a2ed124_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0d0b2a2ed124_32 9999, check_0d0b2a2ed124_32 10000, check_0d0b2a2ed124_32 50000, check_0d0b2a2ed124_32 50001) =
    (false, true, true, false) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文
第三十三条　违反本条例第二十八条第二款规定，擅自进入风景名胜区未开发开放区域进行游览、探险等影响风景名胜区资源安全和人身安全活动的，由风景区管委会责令改正；拒不改正的，给予警告或者一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0d0b2a2ed124_33 := inBand 100000 300000
theorem rule_0d0b2a2ed124_33 (fen : Nat) :
    check_0d0b2a2ed124_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0d0b2a2ed124_33 99999, check_0d0b2a2ed124_33 100000, check_0d0b2a2ed124_33 300000, check_0d0b2a2ed124_33 300001) =
    (false, true, true, false) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第二十二条　院前医疗急救人员应当按照就近、就急、满足专业治疗需要以及兼顾患者及其家属意愿的原则，将患者送往相应的医疗机构进行救治。
患者或者其家属要求送往指定医疗机构的，院前医疗急救人员应当告知可能存在的风险，并采取书面或者音视频等方式记录。
患者有下列情形之一的，应当由急救医师决定送往相应的医疗机构进行救治：
（一）病情危急有生命危险的；
（二）疑似突发传染病的；
（三）严重精神障碍的；
（四）不能自主表达意愿且无家属陪同的；
（五）法律、法规有特别规定的。
任一情形 · 「患者有下列情形之一的，应当由急救医师决定送往相应的医疗机构进行救治：」
-/
def check_c13008f716c7_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c13008f716c7_22 (x1 x2 x3 x4 x5 : Bool) :
    check_c13008f716c7_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c13008f716c7_22, and_assoc]
example : (check_c13008f716c7_22 false false false false false, check_c13008f716c7_22 false false false false true, check_c13008f716c7_22 true false false false false) =
    (false, true, true) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十条　违反本条例第九条规定，急救网络医院不服从市紧急救援中心指挥调度的，由卫生健康管理部门处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c13008f716c7_30 := inBand 500000 2000000
theorem rule_c13008f716c7_30 (fen : Nat) :
    check_c13008f716c7_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c13008f716c7_30 499999, check_c13008f716c7_30 500000, check_c13008f716c7_30 2000000, check_c13008f716c7_30 2000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十二条　违反本条例第十一条规定，接诊医疗机构拒绝、推诿、拖延救治患者的，由卫生健康管理部门处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c13008f716c7_32 := inBand 500000 2000000
theorem rule_c13008f716c7_32 (fen : Nat) :
    check_c13008f716c7_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c13008f716c7_32 499999, check_c13008f716c7_32 500000, check_c13008f716c7_32 2000000, check_c13008f716c7_32 2000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十三条　违反本条例第十九条规定，市紧急救援中心、急救网络医院、急救站将救护车挪作他用的，由卫生健康管理部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c13008f716c7_33 := inBand 500000 2000000
theorem rule_c13008f716c7_33 (fen : Nat) :
    check_c13008f716c7_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c13008f716c7_33 499999, check_c13008f716c7_33 500000, check_c13008f716c7_33 2000000, check_c13008f716c7_33 2000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c13008f716c7_35 := reached 20240501
theorem rule_c13008f716c7_35 (d : Nat) (h : check_c13008f716c7_35 d) (later : Nat) (le : d ≤ later) :
    check_c13008f716c7_35 later := reached_later h le
example : ¬ check_c13008f716c7_35 20240430 ∧ check_c13008f716c7_35 20240501 := by
  unfold check_c13008f716c7_35 reached
  decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文
第二十八条　公民、法人或者其他组织侵占、破坏与非物质文化遗产直接关联的建筑物、场所、遗迹及其附属物的，由文化主管部门责令限期改正，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_db93bfc20414_28 := inBand 1000000 5000000
theorem rule_db93bfc20414_28 (fen : Nat) :
    check_db93bfc20414_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_db93bfc20414_28 999999, check_db93bfc20414_28 1000000, check_db93bfc20414_28 5000000, check_db93bfc20414_28 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
