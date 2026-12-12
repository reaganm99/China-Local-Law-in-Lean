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

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文
第二十七条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《阜阳日报》上全文公布，并在《阜阳市人民代表大会常务委员会公报》上全文刊登。
在《阜阳市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_e41234da860d_27 := remaining .day 20
theorem rule_e41234da860d_27 (used : Nat) :
    (∃ r : Int, check_e41234da860d_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e41234da860d_27 .day 19, check_e41234da860d_27 .day 20, check_e41234da860d_27 .day 21, check_e41234da860d_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文
第三十四条　本规定自2016年6月1日起施行。
施行日 · 「本规定自2016年6月1日起施行。」
-/
def check_e41234da860d_34 := reached 20160601
theorem rule_e41234da860d_34 (d : Nat) (h : check_e41234da860d_34 d) (later : Nat) (le : d ≤ later) :
    check_e41234da860d_34 later := reached_later h le
example : ¬ check_e41234da860d_34 20160531 ∧ check_e41234da860d_34 20160601 := by
  unfold check_e41234da860d_34 reached
  decide

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文
第五十条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_3c6a2eefc720_50 := reached 20230901
theorem rule_3c6a2eefc720_50 (d : Nat) (h : check_3c6a2eefc720_50 d) (later : Nat) (le : d ≤ later) :
    check_3c6a2eefc720_50 later := reached_later h le
example : ¬ check_3c6a2eefc720_50 20230831 ∧ check_3c6a2eefc720_50 20230901 := by
  unfold check_3c6a2eefc720_50 reached
  decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第十条　首次业主大会会议的筹备经费由建设单位按照物业总建筑面积每平方米零点三元且总额不少于二万元，最高不超过十万元的标准承担。建设单位应当在住宅小区综合查验前，将筹备经费存入市、县（市）人民政府物业管理主管部门指定的银行账户。
筹备经费应当专款专用；首次业主大会会议召开后十日内，筹备组应当将筹备经费的支出明细公开，接受全体业主监督。
日数余量 · 「十日内」
-/
def check_abd2098a1b60_10 := remaining .day 10
theorem rule_abd2098a1b60_10 (used : Nat) :
    (∃ r : Int, check_abd2098a1b60_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_abd2098a1b60_10 .day 9, check_abd2098a1b60_10 .day 10, check_abd2098a1b60_10 .day 11, check_abd2098a1b60_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第十六条　业主委员会应当在物业管理区域内显著位置向业主公开下列信息：
（一）业主委员会委员姓名、任职、联系方式；
（二）管理规约、业主大会议事规则；
（三）业主大会和业主委员会的决定；
（四）物业服务合同；
（五）专项维修资金的筹集、使用情况；
（六）物业共有部分的收益和使用、分配情况；
（七）占用业主共有的道路或者其他场地用于停放机动车车位的处分情况；
（八）业主大会和业主委员会工作经费的收支情况；
（九）应当向业主公开的其他信息。
前款第一项至四项规定的内容应当自形成或者变更之日起七日内公开；第五项至八项规定的内容应当于每年三月底前公开上一年度的情况，公开期限不得少于三十日。未按照规定进行公开的，街道办事处、乡镇人民政府应当责令业主委员会限期公开，并通告全体业主。
业主有权查阅业主大会会议、业主委员会会议资料、记录，有权就涉及物业管理的事项向业主委员会提出询问，业主委员会应当予以解释、答复。业主要求书面答复的，业主委员会应当书面答复。
日数余量 · 「自形成或者变更之日起七日内」
-/
def check_abd2098a1b60_16 := remaining .day 7
theorem rule_abd2098a1b60_16 (used : Nat) :
    (∃ r : Int, check_abd2098a1b60_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_abd2098a1b60_16 .day 6, check_abd2098a1b60_16 .day 7, check_abd2098a1b60_16 .day 8, check_abd2098a1b60_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第十八条　有下列情形之一的，街道办事处、乡镇人民政府应当及时组建物业管理委员会：
（一）老旧小区不具备成立业主大会条件的；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
任一情形 · 「有下列情形之一的，街道办事处、乡镇人民政府应当及时组建物业管理委员会：」
-/
def check_abd2098a1b60_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_abd2098a1b60_18 (x1 x2 x3 : Bool) :
    check_abd2098a1b60_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_abd2098a1b60_18, and_assoc]
example : (check_abd2098a1b60_18 false false false, check_abd2098a1b60_18 false false true, check_abd2098a1b60_18 true false false) =
    (false, true, true) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第二十六条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定减少服务内容、降低服务标准；
（二）擅自设置收费项目、提高收费标准；
（三）擅自改变按照规划建设的公共建筑和共用设施设备的用途；
（四）擅自利用物业共用部位、共用设施设备开展经营活动；
（五）挪用、侵占、隐瞒利用物业共用部位、共用设施设备用于经营活动的收益；
（六）与业主委员会委员串通，损害业主合法权益；
（七）采取中断、限时限量供水、供电、供气、供热或者限制业主及其车辆进出小区、限制使用电梯等方式催交物业费；
（八）强制业主通过指纹、人脸识别等生物信息方式进出物业管理区域、使用共用设施设备；
（九）泄露业主信息；
（十）阻扰、干预业主大会成立或者换届；
（十一）物业服务合同到期后，以业主欠交物业费、对业主共同决定的事项有异议等为由，拒绝办理交接，阻挠、干扰、妨碍新选聘的物业服务企业进行服务；
（十二）侵犯业主合法权益的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_abd2098a1b60_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_abd2098a1b60_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_abd2098a1b60_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_abd2098a1b60_26, and_assoc]
example : (check_abd2098a1b60_26 false false false false false false false false false false false false, check_abd2098a1b60_26 false false false false false false false false false false false true, check_abd2098a1b60_26 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第三十七条　违反本条例第二十七条第一款第四项规定，物业服务企业不公开利用物业共用部位和共用设施设备从事经营活动的收支明细、电梯维护保养和公共水电费支出情况的，由物业管理主管部门责令限期改正；逾期不改正的，由城管执法部门处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_abd2098a1b60_37 := inBand 500000 2000000
theorem rule_abd2098a1b60_37 (fen : Nat) :
    check_abd2098a1b60_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_abd2098a1b60_37 499999, check_abd2098a1b60_37 500000, check_abd2098a1b60_37 2000000, check_abd2098a1b60_37 2000001) =
    (false, true, true, false) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第四十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_abd2098a1b60_42 := reached 20240101
theorem rule_abd2098a1b60_42 (d : Nat) (h : check_abd2098a1b60_42 d) (later : Nat) (le : d ≤ later) :
    check_abd2098a1b60_42 later := reached_later h le
example : ¬ check_abd2098a1b60_42 20231231 ∧ check_abd2098a1b60_42 20240101 := by
  unfold check_abd2098a1b60_42 reached
  decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第十三条　个人申请养犬登记的，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得合法有效的犬只狂犬病免疫证明；
（四）法律、法规规定的其他条件。
全部条件 · 「个人申请养犬登记的，应当符合下列条件：」
-/
def check_4f3fb5581378_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_4f3fb5581378_13 (x1 x2 x3 x4 : Bool) :
    check_4f3fb5581378_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_4f3fb5581378_13, and_assoc]
example : (check_4f3fb5581378_13 true true true true, check_4f3fb5581378_13 true true true false, check_4f3fb5581378_13 false true true true) =
    (true, false, false) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第十四条　单位申请养犬登记的，应当符合下列条件：
（一）具有健全的养犬管理制度，配备专门的管理人员；
（二）具有犬笼、犬舍等圈养设施；
（三）取得合法有效的犬只狂犬病免疫证明；
（四）法律、法规规定的其他条件。
全部条件 · 「单位申请养犬登记的，应当符合下列条件：」
-/
def check_4f3fb5581378_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_4f3fb5581378_14 (x1 x2 x3 x4 : Bool) :
    check_4f3fb5581378_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_4f3fb5581378_14, and_assoc]
example : (check_4f3fb5581378_14 true true true true, check_4f3fb5581378_14 true true true false, check_4f3fb5581378_14 false true true true) =
    (true, false, false) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第十五条　公安机关应当自收到养犬申请之日起三个工作日内作出是否准予登记的决定。符合登记条件的，应当予以登记，发放养犬登记证和犬牌；不符合登记条件的，不予登记并书面说明理由，告知申请人十日内将犬只自行处理或者送交犬只收容场所。
养犬登记证、犬牌毁损或者遗失的，养犬人应当在十日内补办。
养犬登记证有效期一年，届满前，养犬人应当凭有效的犬只狂犬病免疫证明办理延续登记。
工作日数余量 · 「自收到养犬申请之日起三个工作日内」
-/
def check_4f3fb5581378_15 := remaining .workday 3
theorem rule_4f3fb5581378_15 (used : Nat) :
    (∃ r : Int, check_4f3fb5581378_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4f3fb5581378_15 .workday 2, check_4f3fb5581378_15 .workday 3, check_4f3fb5581378_15 .workday 4, check_4f3fb5581378_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第十七条　养犬人应当依法养犬、文明养犬，不得有下列行为：
（一）在居民区楼道、露台、楼顶等公共区域饲养犬只；
（二）饲养犬只干扰他人正常生活；
（三）放任、驱使犬只恐吓、伤害他人；
（四）影响公共环境卫生；
（五）虐待、遗弃犬只；
（六）伪造、变造、买卖养犬有关证件、犬牌；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「养犬人应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_4f3fb5581378_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4f3fb5581378_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4f3fb5581378_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4f3fb5581378_17, and_assoc]
example : (check_4f3fb5581378_17 false false false false false false false, check_4f3fb5581378_17 false false false false false false true, check_4f3fb5581378_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第二十七条　违反本条例规定，有下列情形之一的，由公安机关予以处罚：
（一）违反本条例第十一条第一款规定，每户养犬超过限养数量的，责令限期改正；逾期不改正的，处二百元以上五百元以下罚款；
（二）违反本条例第十一条第二款规定，饲养禁养犬只的，责令限期改正；逾期不改正的，没收禁养犬只，处五百元以上一千元以下罚款；
（三）违反本条例第十二条第一款、第十五条第三款规定，未办理养犬登记或者延续登记的，责令限期改正；逾期不改正的，处二百元以上五百元以下罚款；
（四）违反本条例第十七条第二项、第三项规定，饲养犬只干扰他人正常生活或者放任、驱使犬只恐吓、伤害他人的，依照《中华人民共和国治安管理处罚法》的规定处罚；
（五）违反本条例第十八条第一项、第四项规定，携带犬只外出未为犬只佩戴犬牌、系犬绳或者在楼道、电梯及其他人员密集场所未为犬只佩戴嘴套的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关予以处罚：」
-/
def check_4f3fb5581378_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f3fb5581378_27 (x1 x2 x3 x4 x5 : Bool) :
    check_4f3fb5581378_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f3fb5581378_27, and_assoc]
example : (check_4f3fb5581378_27 false false false false false, check_4f3fb5581378_27 false false false false true, check_4f3fb5581378_27 true false false false false) =
    (false, true, true) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第二十八条　违反本条例规定，有下列情形之一的，由城管执法部门予以处罚：
（一）违反本条例第十七条第一项规定，在公共区域饲养犬只的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款；
（二）违反本条例第十八条第五项规定，未即时清除犬只在公共场所遗留粪便，影响环境卫生的，处二百元罚款；
（三）违反本条例第十九条第一款规定，携带犬只进入禁止进入场所的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由城管执法部门予以处罚：」
-/
def check_4f3fb5581378_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f3fb5581378_28 (x1 x2 x3 : Bool) :
    check_4f3fb5581378_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f3fb5581378_28, and_assoc]
example : (check_4f3fb5581378_28 false false false, check_4f3fb5581378_28 false false true, check_4f3fb5581378_28 true false false) =
    (false, true, true) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第二十九条　违反本条例第十二条第一款规定，对饲养的犬只未按照规定定期进行狂犬病免疫接种的，由农业农村部门责令限期改正，可以处五百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4f3fb5581378_29 := inBand 50000 100000
theorem rule_4f3fb5581378_29 (fen : Nat) :
    check_4f3fb5581378_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4f3fb5581378_29 49999, check_4f3fb5581378_29 50000, check_4f3fb5581378_29 100000, check_4f3fb5581378_29 100001) =
    (false, true, true, false) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十一条　市、县（市、区）水行政主管部门、有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不执行地下水保护和利用规划的；
（二）不依法核发许可证，签署审查意见的；
（三）对符合法定条件的申请故意刁难、拖延，未在规定的期限内核发许可证、签署审查意见的；
（四）对法定的水资源费、城市污水处理费擅自减免或者违反规定收缴的；
（五）贪污、截留、挪用水资源费或者城市污水处理费的；
（六）拒不执行取用水总量控制方案的；
（七）对有关投诉、举报的违法行为不予调查处理的；
（八）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「市、县（市、区）水行政主管部门、有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_399ec06182be_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_399ec06182be_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_399ec06182be_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_399ec06182be_31, and_assoc]
example : (check_399ec06182be_31 false false false false false false false false, check_399ec06182be_31 false false false false false false false true, check_399ec06182be_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十二条　违反本条例第十一条规定，在地下水禁止开采区、限制开采区范围内擅自取用地下水的，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_399ec06182be_32 := inBand 5000000 50000000
theorem rule_399ec06182be_32 (fen : Nat) :
    check_399ec06182be_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_399ec06182be_32 4999999, check_399ec06182be_32 5000000, check_399ec06182be_32 50000000, check_399ec06182be_32 50000001) =
    (false, true, true, false) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十四条　违反本条例第十六条规定，有下列行为之一的，由县级以上水行政主管部门责令限期关闭地下水源热泵系统取水井和回灌井，处以五万元以上十万元以下的罚款：
（一）将深层地下水作为地源热泵水源的；
（二）在地下水饮用水水源保护区、地下水禁止开采区利用地下水源热泵系统取用地下水的；
（三）取水没有全部回灌到同一含水层或者对地下水造成污染的。
任一情形 · 「违反本条例第十六条规定，有下列行为之一的，由县级以上水行政主管部门责令限期关闭地下水源热泵系统取水井和回灌井，处以五万元以上十万元以下的罚款：」
-/
def check_399ec06182be_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_399ec06182be_34 (x1 x2 x3 : Bool) :
    check_399ec06182be_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_399ec06182be_34, and_assoc]
example : (check_399ec06182be_34 false false false, check_399ec06182be_34 false false true, check_399ec06182be_34 true false false) =
    (false, true, true) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十五条　违反本条例第十九条规定，建设项目的节水设施没有建成或者未经验收、验收不合格，擅自投产使用的，由县级以上人民政府有关部门责令停止使用，限期改正，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_399ec06182be_35 := inBand 5000000 10000000
theorem rule_399ec06182be_35 (fen : Nat) :
    check_399ec06182be_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_399ec06182be_35 4999999, check_399ec06182be_35 5000000, check_399ec06182be_35 10000000, check_399ec06182be_35 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十七条　违反本条例第二十四条规定，在再生水输配管线覆盖区域内，工业生产用水未使用符合用水水质要求的再生水，或者园林绿化、环境卫生和住宅小区、单位内部景观绿化以及施工、洗车等未使用再生水的，由县级以上人民政府有关部门责令限期改正，处以一万元以上五万元以下的罚款；拒不改正的，责令停止取水或者吊销取水许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_399ec06182be_37 := inBand 1000000 5000000
theorem rule_399ec06182be_37 (fen : Nat) :
    check_399ec06182be_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_399ec06182be_37 999999, check_399ec06182be_37 1000000, check_399ec06182be_37 5000000, check_399ec06182be_37 5000001) =
    (false, true, true, false) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文
第三十八条　违反本条例第二十八条第二款规定，未安装计量设施的，责令限期安装，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处以五千元以上二万元以下的罚款；情节严重的，吊销取水许可证。
计量设施不合格或者运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处以一千元以上一万元以下的罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_399ec06182be_38 := inBand 500000 2000000
theorem rule_399ec06182be_38 (fen : Nat) :
    check_399ec06182be_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_399ec06182be_38 499999, check_399ec06182be_38 500000, check_399ec06182be_38 2000000, check_399ec06182be_38 2000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文
第三十九条　有下列行为之一的，由城管执法部门责令其停止违法行为，限期改正、拆除或者采取其他补救措施，可以给予警告，并可以按照下列规定处以罚款：
（一）违反第十五条规定，责任人不履行卫生责任区清扫保洁义务或者不按规定清运、处理垃圾和粪便的，处二百元以上一千元以下罚款；
（二）违反第十八条第二款规定，在主要道路两侧和重点地区临街建筑物、构筑物的阳台外、窗外吊挂、晾晒和堆放影响市容的物品，拒不改正的，处五十元罚款；
（三）违反第二十条规定，未按照城市容貌标准在城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器，拒不改正的，处二百元罚款；
（四）违反第二十二条规定，在城市道路上空及楼宇之间设置的架空管线不符合城市容貌标准的，处五百元以上一千元以下罚款。
任一情形 · 「有下列行为之一的，由城管执法部门责令其停止违法行为，限期改正、拆除或者采取其他补救措施，可以给予警告，并可以按照下列规定处以罚款：」
-/
def check_9747cfaed074_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9747cfaed074_39 (x1 x2 x3 x4 : Bool) :
    check_9747cfaed074_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9747cfaed074_39, and_assoc]
example : (check_9747cfaed074_39 false false false false, check_9747cfaed074_39 false false false true, check_9747cfaed074_39 true false false false) =
    (false, true, true) := by decide

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文
第四十条　有下列行为之一的，由城管执法部门责令其停止违法行为，限期清理改正、拆除或者采取其他补救措施，可以给予警告，并可以按照下列规定处以罚款：
（一）违反第二十三条第一款规定，未经批准在街道两侧和公共场地摆摊设点、出店经营、堆放物料，影响市容的，处二百元以上五百元以下罚款；未经批准搭建建筑物、构筑物或者其他设施，影响市容的，处五百元以上两千五百元以下罚款；
（二）违反第二十四条第一款规定，占用城市道路、街巷经营机动车辆修理、装饰、清洗业务，影响环境卫生的，处二百元以上一千元以下罚款；
（三）违反第二十七条规定，在城市建筑物、构筑物、其他设施以及树木上涂写、刻画或者未经批准悬挂、张贴宣传品等的，处二百元以上五百元以下罚款；
（四）违反第二十九条第一款规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，处二千元以上二万元以下罚款。拒不改正的，车辆不得上道路行驶；
（五）违反第三十三条规定，随地吐痰、乱扔果皮、烟头和纸屑的，处二十元罚款；随地便溺、乱扔其他废弃物的，处五十元罚款；未按照规定的地点、方式倾倒污水、粪便的，对个人处五十元罚款，对单位处一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9747cfaed074_40 := inBand 20000 100000
theorem rule_9747cfaed074_40 (fen : Nat) :
    check_9747cfaed074_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9747cfaed074_40 19999, check_9747cfaed074_40 20000, check_9747cfaed074_40 100000, check_9747cfaed074_40 100001) =
    (false, true, true, false) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文
第二十四条　各级人民政府应当鼓励污水处理再生利用。在再生水输配管线覆盖区域内，再生水水质符合用水标准，有下列情形之一的，应当使用再生水：
（一）环境卫生、车辆冲洗、建筑施工等用水；
（二）冷却、洗涤等工业生产用水；
（三）绿化、人工湿地、观赏性景观等环境用水；
（四）其他符合使用再生水条件的用水。
任一情形 · 「在再生水输配管线覆盖区域内，再生水水质符合用水标准，有下列情形之一的，应当使用再生水：」
-/
def check_7cad9ed62e72_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7cad9ed62e72_24 (x1 x2 x3 x4 : Bool) :
    check_7cad9ed62e72_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7cad9ed62e72_24, and_assoc]
example : (check_7cad9ed62e72_24 false false false false, check_7cad9ed62e72_24 false false false true, check_7cad9ed62e72_24 true false false false) =
    (false, true, true) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文
第三十五条　违反本条例规定，建设单位未在住宅阳台（露台）、地下车库等用水部位设置污水管道的，由排水主管部门责令限期改正；逾期不改正或者造成严重后果的，对建设单位处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_7cad9ed62e72_35 := inBand 10000000 20000000
theorem rule_7cad9ed62e72_35 (fen : Nat) :
    check_7cad9ed62e72_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_7cad9ed62e72_35 9999999, check_7cad9ed62e72_35 10000000, check_7cad9ed62e72_35 20000000, check_7cad9ed62e72_35 20000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文
第三十六条　违反本条例规定，对具有转输功能的自建排水设施，擅自缩小断面、改变设计功能和高程的，由排水主管部门责令限期改正，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7cad9ed62e72_36 := inBand 5000000 10000000
theorem rule_7cad9ed62e72_36 (fen : Nat) :
    check_7cad9ed62e72_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7cad9ed62e72_36 4999999, check_7cad9ed62e72_36 5000000, check_7cad9ed62e72_36 10000000, check_7cad9ed62e72_36 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文
第三十七条　违反本条例规定，排水户提供虚假资料的，由排水主管部门责令限期改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_7cad9ed62e72_37 := inBand 2000000 5000000
theorem rule_7cad9ed62e72_37 (fen : Nat) :
    check_7cad9ed62e72_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7cad9ed62e72_37 1999999, check_7cad9ed62e72_37 2000000, check_7cad9ed62e72_37 5000000, check_7cad9ed62e72_37 5000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文
第二十四条　城市绿化工程和建设工程项目配套绿化工程完成后，建设单位应当依法组织竣工验收，并在验收合格之日起十五个工作日内，将绿化工程的竣工验收资料报送城市绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_a46551985046_24 := remaining .workday 15
theorem rule_a46551985046_24 (used : Nat) :
    (∃ r : Int, check_a46551985046_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a46551985046_24 .workday 14, check_a46551985046_24 .workday 15, check_a46551985046_24 .workday 16, check_a46551985046_24 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文
第三十一条　禁止下列损坏城市绿化及其设施的行为：
（一）倚树建房、搭棚、立牌，刻划树木，围圈树木以及利用树木、护栏搭晒衣物和其他物品；
（二）攀折树枝，采摘花卉、果实；
（三）在草坪、绿篱和树木旁焚烧杂物垃圾；
（四）污损雕塑、建筑小品、灯光设备等园林设施；
（五）向树木、花草倾倒污水、热水、垃圾以及腐蚀性液体等影响植物生长有毒有害物质；
（六）在距绿地、行道树、绿篱二米范围内设置带有炉灶以及火源营业摊点；
（七） 跨越绿化带、践踏草坪，损坏草坪、花木、绿篱；
（八）其他损坏城市园林绿化以及设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_a46551985046_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a46551985046_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a46551985046_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a46551985046_31, and_assoc]
example : (check_a46551985046_31 false false false false false false false false, check_a46551985046_31 false false false false false false false true, check_a46551985046_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第十条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报燃气管理部门备案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_20b1da958355_10 := remaining .day 15
theorem rule_20b1da958355_10 (used : Nat) :
    (∃ r : Int, check_20b1da958355_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_20b1da958355_10 .day 14, check_20b1da958355_10 .day 15, check_20b1da958355_10 .day 16, check_20b1da958355_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第二十一条　燃气经营企业不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的有偿服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）法律、法规禁止的其他行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_20b1da958355_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_20b1da958355_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_20b1da958355_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_20b1da958355_21, and_assoc]
example : (check_20b1da958355_21 false false false false false false false false false false, check_20b1da958355_21 false false false false false false false false false true, check_20b1da958355_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第二十七条　燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起三个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向有关部门投诉。相关部门应当自收到投诉之日起十个工作日内予以处理，并答复投诉者；对不属于本部门职责的，应当及时转送有关部门，并告知投诉者。
价格、燃气管理部门和其他有关部门应当公开投诉电话、信箱或者电子邮箱，建立投诉处理制度。
工作日数余量 · 「自收到查询申请之日起三个工作日内」
-/
def check_20b1da958355_27 := remaining .workday 3
theorem rule_20b1da958355_27 (used : Nat) :
    (∃ r : Int, check_20b1da958355_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_20b1da958355_27 .workday 2, check_20b1da958355_27 .workday 3, check_20b1da958355_27 .workday 4, check_20b1da958355_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第二十八条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气；
（八）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_20b1da958355_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_20b1da958355_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_20b1da958355_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_20b1da958355_28, and_assoc]
example : (check_20b1da958355_28 false false false false false false false false, check_20b1da958355_28 false false false false false false false true, check_20b1da958355_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第三十五条　新建、扩建、改建建设工程，不得影响燃气设施安全。
建设单位在开工前，应当向燃气经营企业或者城建档案管理机构查明地下燃气设施的有关情况，燃气经营企业或者城建档案管理机构应当在接到查询后三日内提供相关资料。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全，管道燃气经营企业应当派专业人员进行现场指导。法律、法规另有规定的，依照有关法律、法规的规定执行。
日数余量 · 「三日内」
-/
def check_20b1da958355_35 := remaining .day 3
theorem rule_20b1da958355_35 (used : Nat) :
    (∃ r : Int, check_20b1da958355_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_20b1da958355_35 .day 2, check_20b1da958355_35 .day 3, check_20b1da958355_35 .day 4, check_20b1da958355_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第四十一条　违反本条例第八条第二款规定，在管道燃气供气规划区域内，新建瓶组站、小区气化站的，由城管执法部门责令停止建设、限期拆除，对建设单位处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_20b1da958355_41 := inBand 10000000 20000000
theorem rule_20b1da958355_41 (fen : Nat) :
    check_20b1da958355_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_20b1da958355_41 9999999, check_20b1da958355_41 10000000, check_20b1da958355_41 20000000, check_20b1da958355_41 20000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第四十二条　违反本条例第十五条第二款规定，经营瓶装燃气未取得燃气经营许可证的，由城管执法部门责令停止违法行为，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_20b1da958355_42 := inBand 10000000 50000000
theorem rule_20b1da958355_42 (fen : Nat) :
    check_20b1da958355_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_20b1da958355_42 9999999, check_20b1da958355_42 10000000, check_20b1da958355_42 50000000, check_20b1da958355_42 50000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第四十三条　违反本条例第二十条第五项规定，未实行瓶装燃气配送经营的，由城管执法部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第二十条第五项规定，配送车辆未设有明显的燃气警示标志的，由城管执法部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_20b1da958355_43 := inBand 1000000 5000000
theorem rule_20b1da958355_43 (fen : Nat) :
    check_20b1da958355_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_20b1da958355_43 999999, check_20b1da958355_43 1000000, check_20b1da958355_43 5000000, check_20b1da958355_43 5000001) =
    (false, true, true, false) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第四十四条　违反本条例第二十一条第一项至第六项规定，有下列情形之一的，由城管执法部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的有偿服务。
违反本条例第二十一条第七项规定，燃气经营企业擅自为非自有气瓶充装燃气的，由市场监管部门责令改正，处一万元以上三万元以下罚款；情形严重的，暂停充装，并可以吊销燃气经营许可证。
违反本条例第二十一条第八项规定，燃气经营企业销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气的，由城管执法部门责令改正，可以处二千元以上一万元以下罚款。
违反本条例第二十一条第九项规定，燃气经营企业冒用其他企业名称或者标识从事燃气经营、服务活动的，依照有关反不正当竞争的法律规定进行处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_20b1da958355_44 := inBand 2000000 10000000
theorem rule_20b1da958355_44 (fen : Nat) :
    check_20b1da958355_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_20b1da958355_44 1999999, check_20b1da958355_44 2000000, check_20b1da958355_44 10000000, check_20b1da958355_44 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文
第二十二条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_d5d737dec897_22 := reached 20251001
theorem rule_d5d737dec897_22 (d : Nat) (h : check_d5d737dec897_22 d) (later : Nat) (le : d ≤ later) :
    check_d5d737dec897_22 later := reached_later h le
example : ¬ check_d5d737dec897_22 20250930 ∧ check_d5d737dec897_22 20251001 := by
  unfold check_d5d737dec897_22 reached
  decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第十四条　单位和个人对违反本条例规定的行为有权进行劝阻、举报。
公安、城管执法、安全监管、工商（市场监管）等部门应当建立烟花爆竹和大盘香燃放管理举报反馈制度，在接到举报之日起五个工作日内向举报人反馈查处结果，并为举报人保密。对查证属实的，给予举报人奖励，奖励办法由市人民政府制定。
对在烟花爆竹和大盘香燃放管理工作中做出突出成绩的单位和个人，各级人民政府应当按照规定给予表彰和奖励。
工作日数余量 · 「五个工作日内」
-/
def check_deec2c884fd2_14 := remaining .workday 5
theorem rule_deec2c884fd2_14 (used : Nat) :
    (∃ r : Int, check_deec2c884fd2_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_deec2c884fd2_14 .workday 4, check_deec2c884fd2_14 .workday 5, check_deec2c884fd2_14 .workday 6, check_deec2c884fd2_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第十五条　违反本条例第四条第一款、第五条、第六条第一款、第十一条规定，在禁止燃放区域、场所或者重污染天气预警期间燃放烟花爆竹的，或者违反燃放烟花爆竹安全规定的，由公安部门责令改正，处五百元的罚款；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例第四条第二款、第六条第一款规定，在露天或者公共区域内燃烧大盘香的，或者在重污染天气预警期间燃烧大盘香的，由城管执法部门责令改正，处五百元以上二千元以下的罚款；违反治安管理规定的，由公安部门依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
燃放烟花爆竹和大盘香，造成国家、集体财产损失或者他人人身伤害、财产损失的，依法承担民事责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_deec2c884fd2_15 := inBand 50000 200000
theorem rule_deec2c884fd2_15 (fen : Nat) :
    check_deec2c884fd2_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_deec2c884fd2_15 49999, check_deec2c884fd2_15 50000, check_deec2c884fd2_15 200000, check_deec2c884fd2_15 200001) =
    (false, true, true, false) := by decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第十六条　违反本条例第十三条规定，在禁止燃放烟花爆竹区域销售烟花爆竹的，由安全监管部门责令停止违法行为，对批发企业处二万元以上十万元以下的罚款，对零售经营者处一千元以上五千元以下的罚款，并没收烟花爆竹及违法所得。
违反本条例第十三条规定，非法经营大盘香的，由工商（市场监管）部门责令停止违法行为，处二千元以上一万元以下的罚款，并没收大盘香及违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_deec2c884fd2_16 := inBand 2000000 10000000
theorem rule_deec2c884fd2_16 (fen : Nat) :
    check_deec2c884fd2_16 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_deec2c884fd2_16 1999999, check_deec2c884fd2_16 2000000, check_deec2c884fd2_16 10000000, check_deec2c884fd2_16 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第十八条　在烟花爆竹和大盘香燃放管理工作中负有职责的部门及其工作人员，有下列情形之一的，依法给予处分：
（一）不履行烟花爆竹和大盘香燃放管理职责的；
（二）对举报人的举报不受理、不及时调查处理的；
（三）泄露举报人身份及举报信息的；
（四）对不符合法定条件的许可申请予以许可的；
（五）对依法应予处罚的违法行为不处罚的；
（六）违法实施行政处罚的；
（七）其他滥用职权、玩忽职守、徇私舞弊等情形。
任一情形 · 「在烟花爆竹和大盘香燃放管理工作中负有职责的部门及其工作人员，有下列情形之一的，依法给予处分：」
-/
def check_deec2c884fd2_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_deec2c884fd2_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_deec2c884fd2_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_deec2c884fd2_18, and_assoc]
example : (check_deec2c884fd2_18 false false false false false false false, check_deec2c884fd2_18 false false false false false false true, check_deec2c884fd2_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第三十六条　生活垃圾分类管理责任人违反本条例第二十二条第二项规定，未按要求设置、清洁维护生活垃圾收集容器的，由城管执法部门责令限期改正，处二百元以上一千元以下的罚款；违反第二十二条第四项规定，未将生活垃圾交由具备相应条件的单位收集、运输的，由城管执法部门责令限期改正，处一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_3e9bab3be2d2_36 := inBand 20000 100000
theorem rule_3e9bab3be2d2_36 (fen : Nat) :
    check_3e9bab3be2d2_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e9bab3be2d2_36 19999, check_3e9bab3be2d2_36 20000, check_3e9bab3be2d2_36 100000, check_3e9bab3be2d2_36 100001) =
    (false, true, true, false) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第三十七条　违反本条例第二十三条规定，随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由城管执法部门责令限期改正，对个人处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_3e9bab3be2d2_37 := inBand 10000 100000
theorem rule_3e9bab3be2d2_37 (fen : Nat) :
    check_3e9bab3be2d2_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e9bab3be2d2_37 9999, check_3e9bab3be2d2_37 10000, check_3e9bab3be2d2_37 100000, check_3e9bab3be2d2_37 100001) =
    (false, true, true, false) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第三十八条　生活垃圾收集、运输单位违反本条例第二十八条规定的，由城管执法部门责令限期改正，可以处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_3e9bab3be2d2_38 := inBand 500000 3000000
theorem rule_3e9bab3be2d2_38 (fen : Nat) :
    check_3e9bab3be2d2_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3e9bab3be2d2_38 499999, check_3e9bab3be2d2_38 500000, check_3e9bab3be2d2_38 3000000, check_3e9bab3be2d2_38 3000001) =
    (false, true, true, false) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第四十条　违反本条例第三十三条规定，从事城市生活垃圾经营性清扫、收集、运输的企业，未经批准擅自停业、歇业的，由城管执法部门责令限期改正，可以处一万元以上三万元以下的罚款；从事城市生活垃圾经营性处置的企业，未经批准擅自停业、歇业的，由城管执法部门责令限期改正，可以处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_3e9bab3be2d2_40 := inBand 1000000 3000000
theorem rule_3e9bab3be2d2_40 (fen : Nat) :
    check_3e9bab3be2d2_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3e9bab3be2d2_40 999999, check_3e9bab3be2d2_40 1000000, check_3e9bab3be2d2_40 3000000, check_3e9bab3be2d2_40 3000001) =
    (false, true, true, false) := by decide

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文
第十四条　电梯使用单位应当履行下列义务：
（一）建立电梯安全管理制度和电梯安全技术档案；
（二）按照规定设置电梯安全管理机构或者配备电梯安全管理人员，并在管理区域内公开；
（三）在电梯轿厢内显著位置张贴有效的特种设备使用标志、安全使用说明、安全注意事项和警示标志；
（四）保持电梯底坑、井道、机房等干燥、无渗漏水，满足电梯安全运行的温度、湿度、照度等环境要求；
（五）按照规定定期提出电梯检验申请、开展电梯自行检测，对电梯维护保养、检验检测活动进行现场监督和确认，配合做好现场安全工作，并将确认资料存入电梯安全技术档案；
（六）电梯出现故障时，做好警戒工作，故障排除后方可继续使用；电梯需要停止运行超过二十四小时的，应当公告停止运行的原因和所需时间；
（七）对电梯使用情况进行日常巡查，保持电梯厅、电梯门和轿厢内干净整洁，引导和监督乘用人安全使用电梯，及时劝阻非正常使用电梯的行为；
（八）保持电梯应急救援通道畅通、紧急报警装置有效应答；
（九）保持电梯视频监控设施有效使用，视频图像信息保存期限不得少于三十日，视频监控图像信息的采集、使用和管理应当依法进行，不得侵犯他人合法权益；
（十）在电梯轿厢内设置广告不得遮挡特种设备使用标志等电梯安全相关信息，不得影响电梯安全运行；
（十一）法律、法规和安全技术规范规定的其他义务。
违反第一款第五项规定，电梯使用单位未按照规定开展电梯自行检测的，由市场监管部门责令限期改正；逾期不改正的，责令停止使用有关电梯，处一万元以上十万元以下罚款。
违反第一款第八项规定，电梯使用单位未保持电梯应急救援通道畅通、紧急报警装置有效应答的，由市场监管部门责令限期改正；逾期不改正的，责令停止使用有关电梯，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c3bd49e4f748_14 := inBand 1000000 10000000
theorem rule_c3bd49e4f748_14 (fen : Nat) :
    check_c3bd49e4f748_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3bd49e4f748_14 999999, check_c3bd49e4f748_14 1000000, check_c3bd49e4f748_14 10000000, check_c3bd49e4f748_14 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文
第十七条　电梯有下列情形之一的，电梯使用单位应当按照安全技术规范的要求通过检验或者安全评估，并办理使用登记证书变更，允许继续使用的，应当采取加强检验检测和维护保养等措施，确保使用安全：
（一）整机使用年限超过十五年或者主要零部件达到设计使用年限的；
（二）因故障导致人员伤亡的；
（三）曾遭受水灾、火灾、地震等灾害影响的；
（四）故障频率高影响正常使用的；
（五）其他需要安全评估的情形。
任一情形 · 「电梯有下列情形之一的，电梯使用单位应当按照安全技术规范的要求通过检验或者安全评估，并办理使用登记证书变更，允许继续使用的，应当采取加强检验检测和维护保养等措施，确保使用安全：」
-/
def check_c3bd49e4f748_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c3bd49e4f748_17 (x1 x2 x3 x4 x5 : Bool) :
    check_c3bd49e4f748_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c3bd49e4f748_17, and_assoc]
example : (check_c3bd49e4f748_17 false false false false false, check_c3bd49e4f748_17 false false false false true, check_c3bd49e4f748_17 true false false false false) =
    (false, true, true) := by decide

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文
第二十一条　本规定自2024年12月1日起施行。
施行日 · 「本规定自2024年12月1日起施行。」
-/
def check_c3bd49e4f748_21 := reached 20241201
theorem rule_c3bd49e4f748_21 (d : Nat) (h : check_c3bd49e4f748_21 d) (later : Nat) (le : d ≤ later) :
    check_c3bd49e4f748_21 later := reached_later h le
example : ¬ check_c3bd49e4f748_21 20241130 ∧ check_c3bd49e4f748_21 20241201 := by
  unfold check_c3bd49e4f748_21 reached
  decide

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文
第九条　本规定自2024年2月1日起施行。
施行日 · 「本规定自2024年2月1日起施行。」
-/
def check_b8af5bcee49b_9 := reached 20240201
theorem rule_b8af5bcee49b_9 (d : Nat) (h : check_b8af5bcee49b_9 d) (later : Nat) (le : d ≤ later) :
    check_b8af5bcee49b_9 later := reached_later h le
example : ¬ check_b8af5bcee49b_9 20240131 ∧ check_b8af5bcee49b_9 20240201 := by
  unfold check_b8af5bcee49b_9 reached
  decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十条　违反本条例规定，损毁、擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施和视频监控设备的，由生态环境主管部门责令停止违法行为，限期恢复原状；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_52420e97313a_30 := inBand 200000 1000000
theorem rule_52420e97313a_30 (fen : Nat) :
    check_52420e97313a_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_52420e97313a_30 199999, check_52420e97313a_30 200000, check_52420e97313a_30 1000000, check_52420e97313a_30 1000001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十二条　违反本条例规定，在饮用水水源保护区内设置排污口的，由市、县（市、区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_52420e97313a_32 := inBand 10000000 50000000
theorem rule_52420e97313a_32 (fen : Nat) :
    check_52420e97313a_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52420e97313a_32 9999999, check_52420e97313a_32 10000000, check_52420e97313a_32 50000000, check_52420e97313a_32 50000001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十三条　违反本条例规定，在饮用水水源保护区内使用农药，丢弃农药、农药包装物或者清洗施药器械的，由农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下的罚款，农药使用者为个人的，处一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_52420e97313a_33 := inBand 5000000 10000000
theorem rule_52420e97313a_33 (fen : Nat) :
    check_52420e97313a_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_52420e97313a_33 4999999, check_52420e97313a_33 5000000, check_52420e97313a_33 10000000, check_52420e97313a_33 10000001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十四条　违反本条例规定，在饮用水水源保护区内建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_52420e97313a_34 := inBand 10000000 50000000
theorem rule_52420e97313a_34 (fen : Nat) :
    check_52420e97313a_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52420e97313a_34 9999999, check_52420e97313a_34 10000000, check_52420e97313a_34 50000000, check_52420e97313a_34 50000001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十五条　违反本条例规定，在饮用水水源保护区内燃放烟花爆竹的，由公安机关责令改正，处五百元的罚款；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定，在饮用水水源保护区内燃烧大盘香的，由城管执法部门责令改正，处五百元以上二千元以下的罚款；违反治安管理规定的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_52420e97313a_35 := inBand 50000 200000
theorem rule_52420e97313a_35 (fen : Nat) :
    check_52420e97313a_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_52420e97313a_35 49999, check_52420e97313a_35 50000, check_52420e97313a_35 200000, check_52420e97313a_35 200001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
违反本条例规定，在饮用水水源一级保护区内从事网箱养殖，或者组织进行旅游、游泳、垂钓、餐饮、水上训练、露营或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_52420e97313a_36 := inBand 10000000 50000000
theorem rule_52420e97313a_36 (fen : Nat) :
    check_52420e97313a_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52420e97313a_36 9999999, check_52420e97313a_36 10000000, check_52420e97313a_36 50000000, check_52420e97313a_36 50000001) =
    (false, true, true, false) := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第三十七条　违反本条例规定，市、县（市、区）人民政府、生态环境主管部门和其他有关部门、机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未依法划定或者调整饮用水水源保护区的；
（二）未按照规定设置地理界标、警示标志、隔离防护设施和视频监控设备的；
（三）未按照规定开展饮用水水源巡查、水质监测和评估的；
（四）未按照规定处置饮用水水源污染事故，造成严重后果的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，市、县（市、区）人民政府、生态环境主管部门和其他有关部门、机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_52420e97313a_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52420e97313a_37 (x1 x2 x3 x4 x5 : Bool) :
    check_52420e97313a_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52420e97313a_37, and_assoc]
example : (check_52420e97313a_37 false false false false false, check_52420e97313a_37 false false false false true, check_52420e97313a_37 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
