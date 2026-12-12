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

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第二十二条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_661ebb005e7d_22 := remaining .day 15
theorem rule_661ebb005e7d_22 (used : Nat) :
    (∃ r : Int, check_661ebb005e7d_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_661ebb005e7d_22 .day 14, check_661ebb005e7d_22 .day 15, check_661ebb005e7d_22 .day 16, check_661ebb005e7d_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第四十六条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起三十日内」
-/
def check_661ebb005e7d_46 := remaining .day 30
theorem rule_661ebb005e7d_46 (used : Nat) :
    (∃ r : Int, check_661ebb005e7d_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_661ebb005e7d_46 .day 29, check_661ebb005e7d_46 .day 30, check_661ebb005e7d_46 .day 31, check_661ebb005e7d_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第五十五条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起十日内由常务委员会报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「自公布之日起十日内」
-/
def check_661ebb005e7d_55 := remaining .day 10
theorem rule_661ebb005e7d_55 (used : Nat) :
    (∃ r : Int, check_661ebb005e7d_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_661ebb005e7d_55 .day 9, check_661ebb005e7d_55 .day 10, check_661ebb005e7d_55 .day 11, check_661ebb005e7d_55 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十一条　符合首次业主大会会议召开法定条件的，建设单位应当书面报告住房和城乡建设主管部门；业主也可以向住房和城乡建设主管部门提出召开首次业主大会会议的书面报告；住房和城乡建设主管部门应当书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当在收到通知之日起三十日内组织成立业主大会会议筹备组。
业主大会会议筹备组由街道党工委、办事处或者乡镇党委、人民政府和业主、居（村）民委员会、建设单位的代表组成，其中业主代表人数比例不低于二分之一，人数应当为单数，组长由街道党工委、办事处或者乡镇党委、人民政府的代表担任，业主代表的产生方式由街道办事处、乡镇人民政府征求业主意见后确定。
日数余量 · 「三十日内」
-/
def check_e2d60c21cc54_11 := remaining .day 30
theorem rule_e2d60c21cc54_11 (used : Nat) :
    (∃ r : Int, check_e2d60c21cc54_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2d60c21cc54_11 .day 29, check_e2d60c21cc54_11 .day 30, check_e2d60c21cc54_11 .day 31, check_e2d60c21cc54_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十九条　业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会主任和副主任。
业主委员会应当自选举产生之日起三十日内，持相关资料向街道办事处、乡镇人民政府以及住房和城乡建设主管部门备案。
业主委员会办理备案后，可以申请刻制业主大会印章和业主委员会印章，相关印章管理和使用办法由业主大会议事规则规定。
业主委员会任期内，上述备案内容发生变更的，应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起七日内」
-/
def check_e2d60c21cc54_19 := remaining .day 7
theorem rule_e2d60c21cc54_19 (used : Nat) :
    (∃ r : Int, check_e2d60c21cc54_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e2d60c21cc54_19 .day 6, check_e2d60c21cc54_19 .day 7, check_e2d60c21cc54_19 .day 8, check_e2d60c21cc54_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十一条　业主委员会委员、候补委员有下列情形之一的，其委员、候补委员资格自情形发生之日起自行终止，由业主委员会向业主公布，并向业主大会报告：
（一）以书面形式向业主大会、业主委员会或者居（村）民委员会提出辞职的；
（二）不再具备业主身份的；
（三）不再具备履行职责能力的；
（四）任职期间被依法追究刑事责任的；
（五）法律、法规和管理规约规定的其他情形。
任一情形 · 「业主委员会委员、候补委员有下列情形之一的，其委员、候补委员资格自情形发生之日起自行终止，由业主委员会向业主公布，并向业主大会报告：」
-/
def check_e2d60c21cc54_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e2d60c21cc54_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e2d60c21cc54_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e2d60c21cc54_21, and_assoc]
example : (check_e2d60c21cc54_21 false false false false false, check_e2d60c21cc54_21 false false false false true, check_e2d60c21cc54_21 true false false false false) =
    (false, true, true) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十三条　业主大会、业主委员会作出的决定应当自作出之日起三日内在住宅小区内显著位置公布，公布期限不少于一个月，对业主具有约束力。
业主有权查阅业主大会会议、业主委员会会议资料、记录，有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以解释、答复。业主认为业主大会、业主委员会作出的决定侵害自己合法权益的，可以请求人民法院予以撤销。
业主大会、业主委员会作出的决定违反法律、法规的，住房和城乡建设主管部门、街道办事处、乡镇人民政府应当责令其限期改正或者予以撤销。
日数余量 · 「自作出之日起三日内」
-/
def check_e2d60c21cc54_23 := remaining .day 3
theorem rule_e2d60c21cc54_23 (used : Nat) :
    (∃ r : Int, check_e2d60c21cc54_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e2d60c21cc54_23 .day 2, check_e2d60c21cc54_23 .day 3, check_e2d60c21cc54_23 .day 4, check_e2d60c21cc54_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十八条　建设单位应当依法与前期物业服务人对住宅共用部位、共用设施设备进行查验，并向前期物业服务人移交物业管理所必需的材料。街道办事处、乡镇人民政府应当派代表参加承接查验。
承接查验后，建设单位应当与前期物业服务人签订承接查验协议，并向业主公布承接查验的结果。对于承接查验发现的问题，建设单位应当在签订承接查验协议之日起三十日内自行或者委托前期物业服务人整改。
前期物业服务人应当自承接查验完成之日起三十日内，依法向住房和城乡建设主管部门备案承接查验相关资料。
日数余量 · 「自承接查验完成之日起三十日内」
-/
def check_e2d60c21cc54_28 := remaining .day 30
theorem rule_e2d60c21cc54_28 (used : Nat) :
    (∃ r : Int, check_e2d60c21cc54_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2d60c21cc54_28 .day 29, check_e2d60c21cc54_28 .day 30, check_e2d60c21cc54_28 .day 31, check_e2d60c21cc54_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第三十二条　鼓励业主大会采用招标投标方式选聘物业服务人。一个住宅小区应当由一个物业服务人实施物业管理。
业主委员会应当与业主大会决定选聘的物业服务人签订物业服务合同。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报住房和城乡建设主管部门备案。
由政府财政性资金支付物业费的物业服务项目，按照政府采购的有关规定执行。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_e2d60c21cc54_32 := remaining .day 15
theorem rule_e2d60c21cc54_32 (used : Nat) :
    (∃ r : Int, check_e2d60c21cc54_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2d60c21cc54_32 .day 14, check_e2d60c21cc54_32 .day 15, check_e2d60c21cc54_32 .day 16, check_e2d60c21cc54_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第五十三条　违反本条例第四十条规定，物业服务合同终止后原物业服务人不按照规定办理交接手续、拒不退出的，由县级以上人民政府城市管理执法部门或者住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款，并录入物业服务企业信用档案；逾期未改正的，按照原处罚数额按日连续处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e2d60c21cc54_53 := inBand 5000000 10000000
theorem rule_e2d60c21cc54_53 (fen : Nat) :
    check_e2d60c21cc54_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e2d60c21cc54_53 4999999, check_e2d60c21cc54_53 5000000, check_e2d60c21cc54_53 10000000, check_e2d60c21cc54_53 10000001) =
    (false, true, true, false) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第五十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_e2d60c21cc54_56 := reached 20220301
theorem rule_e2d60c21cc54_56 (d : Nat) (h : check_e2d60c21cc54_56 d) (later : Nat) (le : d ≤ later) :
    check_e2d60c21cc54_56 later := reached_later h le
example : ¬ check_e2d60c21cc54_56 20220228 ∧ check_e2d60c21cc54_56 20220301 := by
  unfold check_e2d60c21cc54_56 reached
  decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第十五条　养犬登记机构应当自收到申请材料之日起五个工作日内进行审核，对符合条件的，予以登记并发放养犬登记证和犬牌，并为犬只植入电子标识；对不符合条件的，不予登记并说明理由。
养犬登记证、犬牌、免疫证明或者电子标识损毁、遗失的，养犬人应当及时补办或者补植。
养犬人姓名、住址发生变化的，应当及时办理变更登记手续；登记的犬只转让、没收、失踪、死亡或者放弃饲养并将犬只送交犬只收容场所的，养犬人应当及时办理注销登记手续。
工作日数余量 · 「自收到申请材料之日起五个工作日内」
-/
def check_6274aa828133_15 := remaining .workday 5
theorem rule_6274aa828133_15 (used : Nat) :
    (∃ r : Int, check_6274aa828133_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6274aa828133_15 .workday 4, check_6274aa828133_15 .workday 5, check_6274aa828133_15 .workday 6, check_6274aa828133_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第二十一条　重点管理区内个人饲养犬只生育幼犬的，养犬人应当自幼犬出生之日起六十日内将超过规定数量的犬只转让他人或者送交犬只收容场所。
放弃饲养犬只或者因不符合条件无法办理养犬登记的，养犬人应当在十日内将犬只依法送交符合本条例规定条件的个人、单位饲养或者送交犬只收容场所。
日数余量 · 「自幼犬出生之日起六十日内」
-/
def check_6274aa828133_21 := remaining .day 60
theorem rule_6274aa828133_21 (used : Nat) :
    (∃ r : Int, check_6274aa828133_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6274aa828133_21 .day 59, check_6274aa828133_21 .day 60, check_6274aa828133_21 .day 61, check_6274aa828133_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十二条　违反本条例第十条规定，违法违规饲养烈性犬或者大型犬的，由公安机关没收犬只，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6274aa828133_32 := inBand 500000 1000000
theorem rule_6274aa828133_32 (fen : Nat) :
    check_6274aa828133_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6274aa828133_32 499999, check_6274aa828133_32 500000, check_6274aa828133_32 1000000, check_6274aa828133_32 1000001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十三条　违反本条例第十一条第一款规定，饲养犬只不遵守接种狂犬病疫苗规定的，由县级以上人民政府农业农村部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由县级以上人民政府农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_6274aa828133_33 := inBand 20000 100000
theorem rule_6274aa828133_33 (fen : Nat) :
    check_6274aa828133_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6274aa828133_33 19999, check_6274aa828133_33 20000, check_6274aa828133_33 100000, check_6274aa828133_33 100001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十四条　违反本条例第十二条第一款规定，重点管理区内未按照规定办理养犬登记的，由公安机关责令限期改正；逾期不改正的，对个人养犬的，处五百元以上一千元以下罚款；对单位养犬的，处一千元以上三千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6274aa828133_34 := inBand 50000 100000
theorem rule_6274aa828133_34 (fen : Nat) :
    check_6274aa828133_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6274aa828133_34 49999, check_6274aa828133_34 50000, check_6274aa828133_34 100000, check_6274aa828133_34 100001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十五条　违反本条例第十三条规定，重点管理区内每户饲养犬只超过规定数量的，由公安机关责令限期改正；逾期不改正的，每超养一只处五百元以上一千元以下罚款，并没收其超过规定数量的犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6274aa828133_35 := inBand 50000 100000
theorem rule_6274aa828133_35 (fen : Nat) :
    check_6274aa828133_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6274aa828133_35 49999, check_6274aa828133_35 50000, check_6274aa828133_35 100000, check_6274aa828133_35 100001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十七条　违反本条例第十八条规定，遗弃犬只的，由公安机关收容犬只，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6274aa828133_37 := inBand 100000 500000
theorem rule_6274aa828133_37 (fen : Nat) :
    check_6274aa828133_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6274aa828133_37 99999, check_6274aa828133_37 100000, check_6274aa828133_37 500000, check_6274aa828133_37 500001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十八条　违反本条例第十九条规定，饲养犬只干扰他人正常生活的，由公安机关责令改正，予以警告；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_6274aa828133_38 := inBand 20000 50000
theorem rule_6274aa828133_38 (fen : Nat) :
    check_6274aa828133_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_6274aa828133_38 19999, check_6274aa828133_38 20000, check_6274aa828133_38 50000, check_6274aa828133_38 50001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第三十九条　违反本条例第二十条第一款第一项、第四项规定，重点管理区内携犬只外出未束犬链（绳）牵引、戴嘴套或者装入犬袋（笼）的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。
违反本条例第二十条第一款第二项、第三项规定，重点管理区内携犬只进入公共场所、公共交通工具的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第二十条第一款第五项规定，重点管理区内对犬只排泄物未即时清除的，由城市管理执法部门责令予以清理或者清除，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6274aa828133_39 := inBand 50000 100000
theorem rule_6274aa828133_39 (fen : Nat) :
    check_6274aa828133_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6274aa828133_39 49999, check_6274aa828133_39 50000, check_6274aa828133_39 100000, check_6274aa828133_39 100001) =
    (false, true, true, false) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第四十一条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_6274aa828133_41 := reached 20230301
theorem rule_6274aa828133_41 (d : Nat) (h : check_6274aa828133_41 d) (later : Nat) (le : d ≤ later) :
    check_6274aa828133_41 later := reached_later h le
example : ¬ check_6274aa828133_41 20230228 ∧ check_6274aa828133_41 20230301 := by
  unfold check_6274aa828133_41 reached
  decide

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文
第二十条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_7972b8d2b3c5_20 := reached 20170701
theorem rule_7972b8d2b3c5_20 (d : Nat) (h : check_7972b8d2b3c5_20 d) (later : Nat) (le : d ≤ later) :
    check_7972b8d2b3c5_20 later := reached_later h le
example : ¬ check_7972b8d2b3c5_20 20170630 ∧ check_7972b8d2b3c5_20 20170701 := by
  unfold check_7972b8d2b3c5_20 reached
  decide

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文
第十五条　城区重点绿地范围内禁止下列行为：
（一）损坏树木；
（二）损坏花卉、草坪等植被；
（三）采石、挖砂、取土；
（四）倾倒、堆放、焚烧废弃物，排放污水，填埋、侵占水域；
（五）损毁护栏、雕塑、座椅、标志牌等设施；
（六）违反规定驾驶或者停放车辆、用火、宿营；
（七）擅自修建建筑物、构筑物或者违反规定进行临时建设；
（八）其他损坏重点绿地及其设施的行为。
禁止行为 · 「城区重点绿地范围内禁止下列行为：」
-/
def check_b0a44e93ee50_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b0a44e93ee50_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b0a44e93ee50_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b0a44e93ee50_15, and_assoc]
example : (check_b0a44e93ee50_15 false false false false false false false false, check_b0a44e93ee50_15 false false false false false false false true, check_b0a44e93ee50_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第二十四条　违反本条例第十二条规定，施工单位在建设工程、建（构）筑物装修以及拆除工程作业中，有下列情形之一的，由自然资源和城乡建设、住房和城市更新、城市管理执法等主管部门按照各自职责，责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）未依照第一项规定设置围挡的；
（二）未依照第三项规定采取喷淋洒水等措施的；
（三）未依照第六项规定及时清运建筑土方，或者建筑土方、建筑垃圾在场地内堆存时未采用密闭式防尘网遮盖的。
未依照第六项规定及时清运工程施工过程中产生的建筑垃圾的，由城市管理执法主管部门责令改正，没收违法所得，处十万元以上一百万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_31de57e66cc9_24 := inBand 1000000 5000000
theorem rule_31de57e66cc9_24 (fen : Nat) :
    check_31de57e66cc9_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_31de57e66cc9_24 999999, check_31de57e66cc9_24 1000000, check_31de57e66cc9_24 5000000, check_31de57e66cc9_24 5000001) =
    (false, true, true, false) := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第二十六条　违反本条例第十四条第一款规定，在贮存或者装卸矿石、矿渣、矿粉、石灰、水泥、混凝土、砂石等容易产生扬尘污染的物料过程中，有下列情形之一的，由生态环境主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治：
（一）未依照第二项规定密闭贮存或者设置严密围挡的；
（二）未依照第三项、第四项规定进行装卸作业的；
（三）未依照第五项规定处置废弃物料的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_31de57e66cc9_26 := inBand 1000000 5000000
theorem rule_31de57e66cc9_26 (fen : Nat) :
    check_31de57e66cc9_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_31de57e66cc9_26 999999, check_31de57e66cc9_26 1000000, check_31de57e66cc9_26 5000000, check_31de57e66cc9_26 5000001) =
    (false, true, true, false) := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第二十七条　违反本条例第十七条第二款规定，未对裸露地面采取遮盖、绿化、铺装等扬尘污染防治措施的，由自然资源和城乡建设、住房和城市更新等主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_31de57e66cc9_27 := inBand 1000000 5000000
theorem rule_31de57e66cc9_27 (fen : Nat) :
    check_31de57e66cc9_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_31de57e66cc9_27 999999, check_31de57e66cc9_27 1000000, check_31de57e66cc9_27 5000000, check_31de57e66cc9_27 5000001) =
    (false, true, true, false) := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第四十四条　违反本条例第二十条第一项规定，随地吐痰、随处便溺的，由城市管理主管部门责令予以清理或者清除，可以并处警告或者五十元以上二百元以下罚款。
违反本条例第二十条第三项规定，在室内公共场所、公共交通工具内等禁止吸烟场所吸烟的，由场所经营者、管理者予以劝阻；拒不改正的，由卫生健康主管部门处警告或者五十元以上一百元以下罚款。
违反本条例第二十条第四项规定，在树木、地面、建筑物、构筑物或者其他公共设施设备上刻画、涂写、张贴的，由城市管理主管部门责令予以清理或者清除，可以并处警告或者一百元以上二百元以下罚款；构成故意损毁公私财物的违法行为，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ac409b269bea_44 := inBand 5000 20000
theorem rule_ac409b269bea_44 (fen : Nat) :
    check_ac409b269bea_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ac409b269bea_44 4999, check_ac409b269bea_44 5000, check_ac409b269bea_44 20000, check_ac409b269bea_44 20001) =
    (false, true, true, false) := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第四十六条　违反本条例第二十五条第一项规定，在楼道等公共区域堆放杂物的，由城市管理主管部门责令改正，给予警告。
违反本条例第二十五条第三项规定，在公共区域内擅自设置地桩、地锁或者其他障碍物，阻碍机动车停放和通行的，由城市管理主管部门、公安机关等有关部门按照职责分工责令改正，给予警告。
违反本条例第二十五条第六项规定，占用、堵塞、封闭消防通道或者疏散通道的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款；拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ac409b269bea_46 := inBand 500000 5000000
theorem rule_ac409b269bea_46 (fen : Nat) :
    check_ac409b269bea_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ac409b269bea_46 499999, check_ac409b269bea_46 500000, check_ac409b269bea_46 5000000, check_ac409b269bea_46 5000001) =
    (false, true, true, false) := by decide

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文
第五十条　违反本条例第十五条第二款规定，水利工程管理者未将生态用水调度纳入日常运行调度规程的，由水行政主管部门责令停止违法行为，给予警告，并处一万元以上十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5322ac292f95_50 := inBand 1000000 10000000
theorem rule_5322ac292f95_50 (fen : Nat) :
    check_5322ac292f95_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5322ac292f95_50 999999, check_5322ac292f95_50 1000000, check_5322ac292f95_50 10000000, check_5322ac292f95_50 10000001) =
    (false, true, true, false) := by decide

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文
第五十二条　违反本条例第三十条第三款规定，在沮漳河流域生产、销售含磷洗涤用品的，由市场监督管理主管部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额等值以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门责令停止使用，给予警告，并处二千元以上一万元以下罚款；情节严重的，并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5322ac292f95_52 := inBand 200000 1000000
theorem rule_5322ac292f95_52 (fen : Nat) :
    check_5322ac292f95_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5322ac292f95_52 199999, check_5322ac292f95_52 200000, check_5322ac292f95_52 1000000, check_5322ac292f95_52 1000001) =
    (false, true, true, false) := by decide

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文
第三十五条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_1c53010df2f2_35 := reached 20240601
theorem rule_1c53010df2f2_35 (d : Nat) (h : check_1c53010df2f2_35 d) (later : Nat) (le : d ≤ later) :
    check_1c53010df2f2_35 later := reached_later h le
example : ¬ check_1c53010df2f2_35 20240531 ∧ check_1c53010df2f2_35 20240601 := by
  unfold check_1c53010df2f2_35 reached
  decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第八条　任何单位或者个人不得生产、销售不符合国家安全技术标准的电动自行车，并禁止下列行为：
（一）拼装电动自行车；
（二）在电动自行车上改装动力装置或者拆除、改动限速装置等更改技术参数影响行驶安全的行为；
（三）在电动自行车上搭篷、安装挂架、加装音响、加装或者改装座位等改变外形结构影响行驶安全的行为。
禁止行为 · 「任何单位或者个人不得生产、销售不符合国家安全技术标准的电动自行车，并禁止下列行为：」
-/
def check_86e94c4effaf_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_86e94c4effaf_8 (x1 x2 x3 : Bool) :
    check_86e94c4effaf_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_86e94c4effaf_8, and_assoc]
example : (check_86e94c4effaf_8 false false false, check_86e94c4effaf_8 false false true, check_86e94c4effaf_8 true false false) =
    (false, true, true) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第十九条　驾驶电动自行车，不得有下列行为：
（一）在城市快速路行驶；
（二）饮酒后驾驶；
（三）在机动车之间穿行；
（四）闯红灯、逆向行驶或者不按照规定掉头；
（五）牵引、攀扶车辆或者被其他车辆牵引；
（六）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_86e94c4effaf_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_86e94c4effaf_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_86e94c4effaf_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_86e94c4effaf_19, and_assoc]
example : (check_86e94c4effaf_19 false false false false false false, check_86e94c4effaf_19 false false false false false true, check_86e94c4effaf_19 true false false false false false) =
    (false, true, true) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第二十七条　违反本条例第十三条第二款规定，伪造、变造、挪用或者使用伪造、变造的电动自行车号牌、行驶证的，由公安机关交通管理部门予以收缴，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_86e94c4effaf_27 := inBand 20000 50000
theorem rule_86e94c4effaf_27 (fen : Nat) :
    check_86e94c4effaf_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_86e94c4effaf_27 19999, check_86e94c4effaf_27 20000, check_86e94c4effaf_27 50000, check_86e94c4effaf_27 50001) =
    (false, true, true, false) := by decide

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文
第二十八条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_66c0ca4d7260_28 := reached 20190601
theorem rule_66c0ca4d7260_28 (d : Nat) (h : check_66c0ca4d7260_28 d) (later : Nat) (le : d ≤ later) :
    check_66c0ca4d7260_28 later := reached_later h le
example : ¬ check_66c0ca4d7260_28 20190531 ∧ check_66c0ca4d7260_28 20190601 := by
  unfold check_66c0ca4d7260_28 reached
  decide

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文
第三十六条　违反本条例第二十九条规定，按照以下规定处罚：
（一）在流域内新建引水式水电站的，责令限期拆除，可以处一万元以上十万元以下罚款；
（二）在流域内使用剧毒、高毒、高残留农药（含除草剂）等对水土有害的农业投入品的，责令改正，给予警告；造成严重后果的，对农业生产经营组织可以并处一万元以上三万元以下罚款；
（三）在经批准的渣场以外的区域堆放、存贮、弃置固体废弃物或者其他污染物的，按照《中华人民共和国生态环境法典》等有关法律法规规定予以处罚；
（四）未依法取得许可，或者在禁止采砂区和禁止采砂期从事采砂、采石、取土等活动的，责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，依法吊销河道采砂许可证；
（五）向水体丢弃畜禽尸体的，责令无害化处理，禽类每只处一百元罚款，畜类每头处一千元罚款；
（六）从事网箱养殖的，责令停止违法行为，限期拆除，没收违法所得，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_97c124674c42_36 := inBand 1000000 10000000
theorem rule_97c124674c42_36 (fen : Nat) :
    check_97c124674c42_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_97c124674c42_36 999999, check_97c124674c42_36 1000000, check_97c124674c42_36 10000000, check_97c124674c42_36 10000001) =
    (false, true, true, false) := by decide

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文
第三十七条　违反本条例第三十条规定，在核心区、控制区内建设畜禽养殖场，建设化学选矿、化工项目，或者改建、扩建项目增加水污染物排放量的，责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
在核心区、控制区内建设化学选矿、化工项目，且在长江干支流岸线一公里范围内的，按照《中华人民共和国长江保护法》等有关法律法规规定予以处罚。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_97c124674c42_37 := inBand 10000000 50000000
theorem rule_97c124674c42_37 (fen : Nat) :
    check_97c124674c42_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_97c124674c42_37 9999999, check_97c124674c42_37 10000000, check_97c124674c42_37 50000000, check_97c124674c42_37 50000001) =
    (false, true, true, false) := by decide

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文
第三十八条　违反本条例第三十一条规定，按照以下规定处罚：
（一）在核心区内修建垃圾填埋场的，责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（二）在核心区内新建、扩建物理选矿项目的，责令停止违法行为，处一万元以上十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（三）在核心区内开发建设水上旅游、水上娱乐、水上餐饮等项目的，责令停止违法行为，限期拆除，处二万元以上十万元以下罚款；
（四）在核心区水库库区游泳、垂钓、野炊、水上旅游或者从事其他可能污染水体活动的，责令停止违法行为，组织进行以上活动的，处二万元以上十万元以下罚款；个人从事以上活动的，可以处五百元以下罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_97c124674c42_38 := inBand 10000000 100000000
theorem rule_97c124674c42_38 (fen : Nat) :
    check_97c124674c42_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_97c124674c42_38 9999999, check_97c124674c42_38 10000000, check_97c124674c42_38 100000000, check_97c124674c42_38 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
