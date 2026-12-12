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

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文
第十八条　本办法自2019年12月1日起施行。
施行日 · 「本办法自2019年12月1日起施行。」
-/
def check_9e61bd5e16bb_18 := reached 20191201
theorem rule_9e61bd5e16bb_18 (d : Nat) (h : check_9e61bd5e16bb_18 d) (later : Nat) (le : d ≤ later) :
    check_9e61bd5e16bb_18 later := reached_later h le
example : ¬ check_9e61bd5e16bb_18 20191130 ∧ check_9e61bd5e16bb_18 20191201 := by
  unfold check_9e61bd5e16bb_18 reached
  decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第三十条　海事管理机构应当依法对水上交通事故进行调查、取证，在事故调查、取证结束后三十日内，依据调查事实和证据依法认定责任，作出调查结论，并书面告知水上交通事故当事人或者其近亲属。
水上交通事故成因无法查清的，应当出具水上交通事故证明，载明水上交通事故发生的时间、地点、当事人和调查事实，送达当事人或者其近亲属。
较大以上水上交通事故的调查和处理，还应当按照国务院和省有关规定执行。
日数余量 · 「三十日内」
-/
def check_2916068213cd_30 := remaining .day 30
theorem rule_2916068213cd_30 (used : Nat) :
    (∃ r : Int, check_2916068213cd_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2916068213cd_30 .day 29, check_2916068213cd_30 .day 30, check_2916068213cd_30 .day 31, check_2916068213cd_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第三十一条　当事人对海事管理机构作出的水上交通事故责任认定不服的，可以在接到事故调查结论后十五日内向上一级海事管理机构申请重新认定。
日数余量 · 「十五日内」
-/
def check_2916068213cd_31 := remaining .day 15
theorem rule_2916068213cd_31 (used : Nat) :
    (∃ r : Int, check_2916068213cd_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2916068213cd_31 .day 14, check_2916068213cd_31 .day 15, check_2916068213cd_31 .day 16, check_2916068213cd_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第四十条　违反本条例第十四条第一款第一项规定，擅自开航的，由海事管理机构责令改正，对渡船所有人或者经营人处一千元以上五千元以下罚款；违反第六项、第七项规定，擅自开航的，由海事管理机构责令改正，对渡船所有人或者经营人处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2916068213cd_40 := inBand 100000 500000
theorem rule_2916068213cd_40 (fen : Nat) :
    check_2916068213cd_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2916068213cd_40 99999, check_2916068213cd_40 100000, check_2916068213cd_40 500000, check_2916068213cd_40 500001) =
    (false, true, true, false) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第四十二条　违反本条例第二十五条第一款规定，农用船舶在航道中央停泊或者作业的，由海事管理机构责令改正，拒不改正的，对违法行为人处三百元以上一千元以下罚款；违反第二款规定，将农用船舶用于经营性客货运输的，由海事管理机构没收违法所得，并处违法所得一倍以上五倍以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_2916068213cd_42 := inBand 30000 100000
theorem rule_2916068213cd_42 (fen : Nat) :
    check_2916068213cd_42 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_2916068213cd_42 29999, check_2916068213cd_42 30000, check_2916068213cd_42 100000, check_2916068213cd_42 100001) =
    (false, true, true, false) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第四十三条　违反本条例第二十七条第一款规定，在航道内从事水上餐饮、漂流、游乐等经营活动的，由海事管理机构责令改正，拒不改正的，处一万元以上三万元以下罚款；违反第二款规定，从事水上漂流、游乐活动的经营者未设置边界标志或者超越边界标志经营游乐活动影响通航的，由海事管理机构责令改正；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2916068213cd_43 := inBand 1000000 3000000
theorem rule_2916068213cd_43 (fen : Nat) :
    check_2916068213cd_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2916068213cd_43 999999, check_2916068213cd_43 1000000, check_2916068213cd_43 3000000, check_2916068213cd_43 3000001) =
    (false, true, true, false) := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文
第六十条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_d2f6b02d9abf_60 := reached 20220301
theorem rule_d2f6b02d9abf_60 (d : Nat) (h : check_d2f6b02d9abf_60 d) (later : Nat) (le : d ≤ later) :
    check_d2f6b02d9abf_60 later := reached_later h le
example : ¬ check_d2f6b02d9abf_60 20220228 ∧ check_d2f6b02d9abf_60 20220301 := by
  unfold check_d2f6b02d9abf_60 reached
  decide

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文
第二十条　在乡村公路上禁止下列行为：
（一）设卡、收费；
（二）擅自占用、挖掘乡村公路；
（三）摆摊设点、堆放物品、倾倒渣土垃圾、焚烧废弃物；
（四）其他损坏乡村公路、危害乡村公路安全和影响乡村公路畅通的行为。
禁止行为 · 「在乡村公路上禁止下列行为：」
-/
def check_d40ee9839b61_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d40ee9839b61_20 (x1 x2 x3 x4 : Bool) :
    check_d40ee9839b61_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d40ee9839b61_20, and_assoc]
example : (check_d40ee9839b61_20 false false false false, check_d40ee9839b61_20 false false false true, check_d40ee9839b61_20 true false false false) =
    (false, true, true) := by decide

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文
第二十四条　县级以上人民政府及其有关部门和质安监管机构违反本条例规定，有下列情形之一的，对有关负责人和其他直接责任人员依法给予行政处分：
（一）明知转包、违法分包没有及时报告或者查处的；
（二）违法压缩交通建设工程合理工期的；
（三）发现交通建设工程质量缺陷、安全生产隐患、质量与生产安全事故或者接到有关检举投诉后，不依法及时调查处理的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府及其有关部门和质安监管机构违反本条例规定，有下列情形之一的，对有关负责人和其他直接责任人员依法给予行政处分：」
-/
def check_402b560b7c07_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_402b560b7c07_24 (x1 x2 x3 x4 : Bool) :
    check_402b560b7c07_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_402b560b7c07_24, and_assoc]
example : (check_402b560b7c07_24 false false false false, check_402b560b7c07_24 false false false true, check_402b560b7c07_24 true false false false) =
    (false, true, true) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第十六条　用人单位招用人员不得有下列行为：
（一）提供虚假招聘信息，发布虚假招聘广告；
（二）招用无合法身份证件的人员；
（三）招用未满十六周岁的未成年人和法律、行政法规规定不得招用的其他人员；
（四）扣押求职者的身份证、学历证或者职业资格证等证件；
（五）未经求职者书面同意，将求职者的个人信息、智力成果向第三方披露或者作其他商业性使用；
（六）以报名费、登记费、培训费、服装费、风险金、保证金、抵押金或者其他名义向求职者或者被录用人员收取财物，或者强迫被录用人员集资入股；
（七）要求求职者或者被录用人员提供担保；
（八）以招用人员为名牟取不正当利益；
（九）法律、法规禁止的其他行为。
禁止行为 · 「用人单位招用人员不得有下列行为：」
-/
def check_06004adb6b71_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_06004adb6b71_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_06004adb6b71_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_06004adb6b71_16, and_assoc]
example : (check_06004adb6b71_16 false false false false false false false false false, check_06004adb6b71_16 false false false false false false false false true, check_06004adb6b71_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第十九条　县级人民政府人力资源社会保障部门应当自受理申请之日起十个工作日内作出行政许可决定。对符合条件的，予以批准并颁发许可证；对不符合条件的，作出不予批准的书面决定并说明理由。
许可证登记的名称、地址、法定代表人等发生变更的，应当书面告知原许可机关，原许可机关应当及时将变更信息向社会公布。
核发许可证不得收取或者变相收取费用。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_06004adb6b71_19 := remaining .workday 10
theorem rule_06004adb6b71_19 (used : Nat) :
    (∃ r : Int, check_06004adb6b71_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_06004adb6b71_19 .workday 9, check_06004adb6b71_19 .workday 10, check_06004adb6b71_19 .workday 11, check_06004adb6b71_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第二十五条　人力资源服务机构从事人力资源服务，不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法身份证件的求职者提供职业介绍服务；
（三）为无合法证照的用人单位提供人员招聘服务；
（四）要求求职者提供担保或者扣押求职者的身份证、学历证、职业资格证等证件；
（五）向求职者收取或者变相收取风险金、保证金、抵押金；
（六）未经求职者书面同意，将求职者的个人信息、智力成果向第三方披露或者作其他商业性使用；
（七）介绍求职者从事法律、法规禁止从事的职业；
（八）以虚假承诺或者威胁、引诱等方式进行人力资源服务活动；
（九）侵害用人单位或者求职者的合法权益；
（十）以人力资源服务为名牟取不正当利益；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「人力资源服务机构从事人力资源服务，不得有下列行为：」
-/
def check_06004adb6b71_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_06004adb6b71_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_06004adb6b71_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_06004adb6b71_25, and_assoc]
example : (check_06004adb6b71_25 false false false false false false false false false false false, check_06004adb6b71_25 false false false false false false false false false false true, check_06004adb6b71_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第二十九条　违反本条例规定，未经许可擅自从事职业介绍服务的，由人力资源社会保障部门予以关闭或者责令停止职业介绍服务；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_06004adb6b71_29 := inBand 1000000 5000000
theorem rule_06004adb6b71_29 (fen : Nat) :
    check_06004adb6b71_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_06004adb6b71_29 999999, check_06004adb6b71_29 1000000, check_06004adb6b71_29 5000000, check_06004adb6b71_29 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第三十条　违反本条例规定，发布的招聘信息不真实、不合法，未依法开展人力资源服务业务的，由人力资源社会保障部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_06004adb6b71_30 := inBand 1000000 5000000
theorem rule_06004adb6b71_30 (fen : Nat) :
    check_06004adb6b71_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_06004adb6b71_30 999999, check_06004adb6b71_30 1000000, check_06004adb6b71_30 5000000, check_06004adb6b71_30 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第三十一条　人力资源服务机构违反本条例规定，为无合法身份证件的求职者提供职业介绍服务，或者介绍求职者从事法律、法规禁止从事的职业，或者以人力资源服务为名牟取不正当利益的，由人力资源社会保障部门责令改正，没收违法所得，并处一万元以上三万元以下的罚款；情节严重的，吊销许可证。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_06004adb6b71_31 := inBand 1000000 3000000
theorem rule_06004adb6b71_31 (fen : Nat) :
    check_06004adb6b71_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_06004adb6b71_31 999999, check_06004adb6b71_31 1000000, check_06004adb6b71_31 3000000, check_06004adb6b71_31 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文
第十二条　省人大常委会主任会议提出的有关重大事项的议案或者报告，由主任会议提请省人大常委会会议审议。
省人民政府、省人民代表大会各专门委员会提出的有关重大事项的议案或者报告，省监察委员会、省高级人民法院、省人民检察院提出的有关重大事项的报告，由主任会议决定提请省人大常委会会议审议；或者先交有关的专门委员会审议并提出报告，再由主任会议决定提请省人大常委会会议审议。
省人大常委会组成人员依法联名提出的有关重大事项的议案，由主任会议决定是否提请省人大常委会会议审议；或者先交有关的专门委员会审议并提出报告，再由主任会议决定是否提请省人大常委会会议审议。省人大有关专门委员会应当在接到省人大常委会主任会议交付审议的重大事项的议案、报告后三十日内审议完毕，并将审议意见向主任会议报告。
日数余量 · 「三十日内」
-/
def check_89b11d5aa2ba_12 := remaining .day 30
theorem rule_89b11d5aa2ba_12 (used : Nat) :
    (∃ r : Int, check_89b11d5aa2ba_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89b11d5aa2ba_12 .day 29, check_89b11d5aa2ba_12 .day 30, check_89b11d5aa2ba_12 .day 31, check_89b11d5aa2ba_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文
第二十三条　常务委员会组成人员审议各项专项工作报告以及开展专题询问的发言，由省人民代表大会相关专门委员会或者常务委员会有关工作机构于会议结束后七个工作日内整理并形成常务委员会组成人员的审议意见，经主任会议研究后，由常务委员会办事机构转交省人民政府、省监察委员会、省高级人民法院、省人民检察院研究处理。
工作日数余量 · 「七个工作日内」
-/
def check_6c4c3da238b9_23 := remaining .workday 7
theorem rule_6c4c3da238b9_23 (used : Nat) :
    (∃ r : Int, check_6c4c3da238b9_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_6c4c3da238b9_23 .workday 6, check_6c4c3da238b9_23 .workday 7, check_6c4c3da238b9_23 .workday 8, check_6c4c3da238b9_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文
第十三条　听证笔录、听证报告应当在听证会举行后十五日内提交定价机关。
定价机关作出定价决定时应当充分考虑听证会的意见，并将听证意见及其采纳情况向社会公布。
定价听证会的具体程序按照国家和省人民政府的有关规定执行。
日数余量 · 「十五日内」
-/
def check_44b241a4025d_13 := remaining .day 15
theorem rule_44b241a4025d_13 (used : Nat) :
    (∃ r : Int, check_44b241a4025d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_44b241a4025d_13 .day 14, check_44b241a4025d_13 .day 15, check_44b241a4025d_13 .day 16, check_44b241a4025d_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文
第十四条　对实行政府指导价、政府定价的商品和服务，应当进行价格跟踪调查和评估；有下列情形之一的，应当按照规定的定价权限和程序适时调整价格：
（一）社会平均成本、市场供求状况等定价依据发生重大变化的；
（二）按规定随价格附加收取的专用款项等定价情形发生重大变化的；
（三）商品功能、服务内容等发生重大变化的。
任一情形 · 「有下列情形之一的，应当按照规定的定价权限和程序适时调整价格：」
-/
def check_44b241a4025d_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_44b241a4025d_14 (x1 x2 x3 : Bool) :
    check_44b241a4025d_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_44b241a4025d_14, and_assoc]
example : (check_44b241a4025d_14 false false false, check_44b241a4025d_14 false false true, check_44b241a4025d_14 true false false) =
    (false, true, true) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文
第四十条　违反本条例第十七条第（二）项规定，拒绝提供价格监督检查所需资料或者提供虚假资料的，由县级以上人民政府价格主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_44b241a4025d_40 := inBand 200000 2000000
theorem rule_44b241a4025d_40 (fen : Nat) :
    check_44b241a4025d_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_44b241a4025d_40 199999, check_44b241a4025d_40 200000, check_44b241a4025d_40 2000000, check_44b241a4025d_40 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文
第六十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_383ee5cc2574_60 := reached 20250101
theorem rule_383ee5cc2574_60 (d : Nat) (h : check_383ee5cc2574_60 d) (later : Nat) (le : d ≤ later) :
    check_383ee5cc2574_60 later := reached_later h le
example : ¬ check_383ee5cc2574_60 20241231 ∧ check_383ee5cc2574_60 20250101 := by
  unfold check_383ee5cc2574_60 reached
  decide

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文
第二十六条　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处在传统村落保护传承利用中，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）因保护不力被责令退出传统村落名录；
（二）在传统村落保护传承利用工作中不履行监督管理职责，发现违法行为不予查处；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府及其有关部门、乡镇人民政府、街道办事处在传统村落保护传承利用中，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a313fc5eb6e1_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a313fc5eb6e1_26 (x1 x2 x3 : Bool) :
    check_a313fc5eb6e1_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a313fc5eb6e1_26, and_assoc]
example : (check_a313fc5eb6e1_26 false false false, check_a313fc5eb6e1_26 false false true, check_a313fc5eb6e1_26 true false false) =
    (false, true, true) := by decide

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文
第二十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a313fc5eb6e1_27 := reached 20260101
theorem rule_a313fc5eb6e1_27 (d : Nat) (h : check_a313fc5eb6e1_27 d) (later : Nat) (le : d ≤ later) :
    check_a313fc5eb6e1_27 later := reached_later h le
example : ¬ check_a313fc5eb6e1_27 20251231 ∧ check_a313fc5eb6e1_27 20260101 := by
  unfold check_a313fc5eb6e1_27 reached
  decide

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文
第二十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0014102361e9_25 := reached 20240301
theorem rule_0014102361e9_25 (d : Nat) (h : check_0014102361e9_25 d) (later : Nat) (le : d ≤ later) :
    check_0014102361e9_25 later := reached_later h le
example : ¬ check_0014102361e9_25 20240229 ∧ check_0014102361e9_25 20240301 := by
  unfold check_0014102361e9_25 reached
  decide

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文
第五条　从事体育经营活动，应当具备下列条件：
(一)有与经营的体育活动相适应的场所；
(二)有必要的资金和符合标准的体育设施、器材；
(三)有经过专门培训并取得资格证书的体育专业技术人员；
(四)有相应的安全保障条件；
(五)法律、法规规定的其他条件。
全部条件 · 「从事体育经营活动，应当具备下列条件：」
-/
def check_673dbdadd69f_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_673dbdadd69f_5 (x1 x2 x3 x4 x5 : Bool) :
    check_673dbdadd69f_5 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_673dbdadd69f_5, and_assoc]
example : (check_673dbdadd69f_5 true true true true true, check_673dbdadd69f_5 true true true true false, check_673dbdadd69f_5 false true true true true) =
    (true, false, false) := by decide

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文
第十六条　从事体育经营活动，有下列行为之一的，由县级以上人民政府体育管理机构责令改正：
(一)聘用未取得资格证书的人员从事体育专业技术工作的；
(二)超过核定数额出售体育竞赛、体育表演门票的。
任一情形 · 「从事体育经营活动，有下列行为之一的，由县级以上人民政府体育管理机构责令改正：」
-/
def check_673dbdadd69f_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_673dbdadd69f_16 (x1 x2 : Bool) :
    check_673dbdadd69f_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_673dbdadd69f_16]
example : (check_673dbdadd69f_16 false false, check_673dbdadd69f_16 false true, check_673dbdadd69f_16 true false) =
    (false, true, true) := by decide

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文
第十五条　本规定自2026年8月1日起施行。
施行日 · 「本规定自2026年8月1日起施行。」
-/
def check_62cbda9d1911_15 := reached 20260801
theorem rule_62cbda9d1911_15 (d : Nat) (h : check_62cbda9d1911_15 d) (later : Nat) (le : d ≤ later) :
    check_62cbda9d1911_15 later := reached_later h le
example : ¬ check_62cbda9d1911_15 20260731 ∧ check_62cbda9d1911_15 20260801 := by
  unfold check_62cbda9d1911_15 reached
  decide

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文
第十四条　本规定自2026年7月1日起施行。
施行日 · 「本规定自2026年7月1日起施行。」
-/
def check_3e930aa49a6e_14 := reached 20260701
theorem rule_3e930aa49a6e_14 (d : Nat) (h : check_3e930aa49a6e_14 d) (later : Nat) (le : d ≤ later) :
    check_3e930aa49a6e_14 later := reached_later h le
example : ¬ check_3e930aa49a6e_14 20260630 ∧ check_3e930aa49a6e_14 20260701 := by
  unfold check_3e930aa49a6e_14 reached
  decide

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文
第二十三条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_f33475c3527e_23 := reached 20250701
theorem rule_f33475c3527e_23 (d : Nat) (h : check_f33475c3527e_23 d) (later : Nat) (le : d ≤ later) :
    check_f33475c3527e_23 later := reached_later h le
example : ¬ check_f33475c3527e_23 20250630 ∧ check_f33475c3527e_23 20250701 := by
  unfold check_f33475c3527e_23 reached
  decide

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文
第十三条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_0fc39a930393_13 := reached 20240101
theorem rule_0fc39a930393_13 (d : Nat) (h : check_0fc39a930393_13 d) (later : Nat) (le : d ≤ later) :
    check_0fc39a930393_13 later := reached_later h le
example : ¬ check_0fc39a930393_13 20231231 ∧ check_0fc39a930393_13 20240101 := by
  unfold check_0fc39a930393_13 reached
  decide

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文
第十二条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_1e4949aef3e2_12 := reached 20250501
theorem rule_1e4949aef3e2_12 (d : Nat) (h : check_1e4949aef3e2_12 d) (later : Nat) (le : d ≤ later) :
    check_1e4949aef3e2_12 later := reached_later h le
example : ¬ check_1e4949aef3e2_12 20250430 ∧ check_1e4949aef3e2_12 20250501 := by
  unfold check_1e4949aef3e2_12 reached
  decide

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文
第二十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_c4e9f33397ec_26 := reached 20220301
theorem rule_c4e9f33397ec_26 (d : Nat) (h : check_c4e9f33397ec_26 d) (later : Nat) (le : d ≤ later) :
    check_c4e9f33397ec_26 later := reached_later h le
example : ¬ check_c4e9f33397ec_26 20220228 ∧ check_c4e9f33397ec_26 20220301 := by
  unfold check_c4e9f33397ec_26 reached
  decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文
第三十四条　违反本条例第二十二条、第二十三条、第二十五条、第二十六条规定的，由农业机械管理部门按以下规定处罚：
（一）未按照规定办理登记手续并取得相应的证书和牌照，擅自将拖拉机、联合收割机投入使用，或者未按照规定办理变更登记手续的，责令限期补办相关手续；逾期不补办的，责令停止使用；拒不停止使用的，扣押拖拉机、联合收割机，并处二百元以上二千元以下罚款。当事人补办相关手续的，应当及时退还扣押的拖拉机、联合收割机；
（二）未取得拖拉机、联合收割机操作证件而操作拖拉机、联合收割机的，处一百元以上五百元以下罚款；
（三）伪造、变造或者使用伪造、变造的拖拉机、联合收割机证书和牌照的，或者使用其他拖拉机、联合收割机的证书和牌照的，收缴伪造、变造或者使用的证书和牌照，对违法行为人予以批评教育，并处二百元以上五百元以下罚款；
（四）使用应当报废的拖拉机进行作业的，责令强制报废，处二百元以上五百元以下罚款；
（五）拖拉机所有人或者管理人未按规定投保机动车交通事故第三者责任强制保险的，责令按规定投保，并处依据规定投保最低责任限额应缴纳的保险费的二倍罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_45a90e957fdf_34 := inBand 20000 200000
theorem rule_45a90e957fdf_34 (fen : Nat) :
    check_45a90e957fdf_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_45a90e957fdf_34 19999, check_45a90e957fdf_34 20000, check_45a90e957fdf_34 200000, check_45a90e957fdf_34 200001) =
    (false, true, true, false) := by decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文
第三十五条　拖拉机、联合收割机驾驶人违反本条例第二十七条第二款规定，尚未构成犯罪的，由农业机械管理部门吊销农业机械驾驶证，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_45a90e957fdf_35 := inBand 20000 50000
theorem rule_45a90e957fdf_35 (fen : Nat) :
    check_45a90e957fdf_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_45a90e957fdf_35 19999, check_45a90e957fdf_35 20000, check_45a90e957fdf_35 50000, check_45a90e957fdf_35 50001) =
    (false, true, true, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第二十三条　人力资源和社会保障部门经过调查，认为不存在违反劳动保障法律法规行为或者违法行为情节轻微且已改正的，应当作出撤销立案的决定；认为存在违反劳动保障法律法规行为且未改正的，依法责令改正或者作出行政处理决定；应当受到行政处罚的，依法作出行政处罚决定。
人力资源和社会保障部门应当自作出撤销立案决定、责令改正决定、行政处理决定或者行政处罚决定之日起七日内，将书面决定送达被检查单位。
日数余量 · 「自作出撤销立案决定、责令改正决定、行政处理决定或者行政处罚决定之日起七日内」
-/
def check_869b89dc5a13_23 := remaining .day 7
theorem rule_869b89dc5a13_23 (used : Nat) :
    (∃ r : Int, check_869b89dc5a13_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_869b89dc5a13_23 .day 6, check_869b89dc5a13_23 .day 7, check_869b89dc5a13_23 .day 8, check_869b89dc5a13_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第二十六条　承办案件的劳动保障监察员有下列情形之一的，应当回避：
（一）系本案当事人近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）与本案当事人有其他关系可能影响案件公正处理的。
任一情形 · 「承办案件的劳动保障监察员有下列情形之一的，应当回避：」
-/
def check_869b89dc5a13_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_869b89dc5a13_26 (x1 x2 x3 : Bool) :
    check_869b89dc5a13_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_869b89dc5a13_26, and_assoc]
example : (check_869b89dc5a13_26 false false false, check_869b89dc5a13_26 false false true, check_869b89dc5a13_26 true false false) =
    (false, true, true) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第二十七条　劳动保障监察员应当忠于职守，秉公执法；在履行监督检查职责时，不得有下列行为：
（一）妨碍被检查单位正常的生产、经营活动；
（二）利用职务之便谋取私利；
（三）泄露案情或者被检查单位的商业秘密；
（四）参与被检查单位安排的有碍公正执法的活动；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
禁止行为 · 「在履行监督检查职责时，不得有下列行为：」
-/
def check_869b89dc5a13_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_869b89dc5a13_27 (x1 x2 x3 x4 x5 : Bool) :
    check_869b89dc5a13_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_869b89dc5a13_27, and_assoc]
example : (check_869b89dc5a13_27 false false false false false, check_869b89dc5a13_27 false false false false true, check_869b89dc5a13_27 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第三十二条　用人单位有本条例第九条第一项规定情形的，由人力资源和社会保障部门责令限期改正；逾期不改正的，对用人单位处应缴社会保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。用人单位有本条例第九条第三项规定情形的，由社会保险征收机构限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
用人单位向社会保险经办机构申报应缴纳的社会保险费数额时，瞒报工资总额或者职工人数的，由人力资源和社会保障部门责令改正，并处瞒报工资数额一倍以上三倍以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_869b89dc5a13_32 := inBand 50000 300000
theorem rule_869b89dc5a13_32 (fen : Nat) :
    check_869b89dc5a13_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_869b89dc5a13_32 49999, check_869b89dc5a13_32 50000, check_869b89dc5a13_32 300000, check_869b89dc5a13_32 300001) =
    (false, true, true, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第三十三条　职业介绍机构、职业技能培训机构、职业技能考核鉴定机构有本条例第十条、第十一条、第十二条所列情形之一的，由人力资源和社会保障部门责令改正，处一万元以上五万元以下的罚款；有违法所得的，没收违法所得；情节严重的，由人力资源和社会保障部门吊销许可证。
未经人力资源和社会保障部门许可从事职业介绍、职业技能培训或者职业技能考核鉴定活动的，由人力资源和社会保障部门或者市场监督管理部门依照国家有关规定查处取缔。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_869b89dc5a13_33 := inBand 1000000 5000000
theorem rule_869b89dc5a13_33 (fen : Nat) :
    check_869b89dc5a13_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_869b89dc5a13_33 999999, check_869b89dc5a13_33 1000000, check_869b89dc5a13_33 5000000, check_869b89dc5a13_33 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第三十五条　用人单位和就业服务机构违反本条例第二十二条第二款规定，无故抗拒、阻挠人力资源和社会保障部门依法实施劳动保障监察，不按照人力资源和社会保障部门的要求报送书面材料，隐瞒事实真相，出具伪证或者隐匿、毁灭证据的，由人力资源和社会保障部门责令改正，处二千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_869b89dc5a13_35 := inBand 200000 2000000
theorem rule_869b89dc5a13_35 (fen : Nat) :
    check_869b89dc5a13_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_869b89dc5a13_35 199999, check_869b89dc5a13_35 200000, check_869b89dc5a13_35 2000000, check_869b89dc5a13_35 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第三十六条　用人单位违反《中华人民共和国工会法》，有下列行为之一的，由人力资源和社会保障部门责令改正：
（一）阻挠劳动者依法参加和组织工会，或者阻挠上级工会帮助、指导劳动者筹建工会的；
（二）无正当理由调动依法履行职责的工会工作人员的工作岗位，进行打击报复的；
（三）劳动者因参加工会活动而被解除劳动合同的；
（四）工会工作人员因依法履行职责被解除劳动合同的。
任一情形 · 「用人单位违反《中华人民共和国工会法》，有下列行为之一的，由人力资源和社会保障部门责令改正：」
-/
def check_869b89dc5a13_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_869b89dc5a13_36 (x1 x2 x3 x4 : Bool) :
    check_869b89dc5a13_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_869b89dc5a13_36, and_assoc]
example : (check_869b89dc5a13_36 false false false false, check_869b89dc5a13_36 false false false true, check_869b89dc5a13_36 true false false false) =
    (false, true, true) := by decide

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文
第十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_40e638a27259_12 := reached 20231101
theorem rule_40e638a27259_12 (d : Nat) (h : check_40e638a27259_12 d) (later : Nat) (le : d ≤ later) :
    check_40e638a27259_12 later := reached_later h le
example : ¬ check_40e638a27259_12 20231031 ∧ check_40e638a27259_12 20231101 := by
  unfold check_40e638a27259_12 reached
  decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文
第二十二条　县级以上人民政府在实施国民经济和社会发展计划中，有下列情形之一的，由本级人民政府调整执行，并在本级人民代表大会下一次会议的国民经济和社会发展计划执行情况的报告中予以说明：
（一）国内外经济形势发生特别重大变化或者发生全球全国性重大公共事件等特殊情况导致年度计划指标难以完成且全国多数省、自治区、直辖市情况基本一致的；
（二）上级人民政府国民经济和社会发展计划调整而引起本行政区域国民经济和社会发展计划部分调整的。
任一情形 · 「县级以上人民政府在实施国民经济和社会发展计划中，有下列情形之一的，由本级人民政府调整执行，并在本级人民代表大会下一次会议的国民经济和社会发展计划执行情况的报告中予以说明：」
-/
def check_937e2cef25da_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_937e2cef25da_22 (x1 x2 : Bool) :
    check_937e2cef25da_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_937e2cef25da_22]
example : (check_937e2cef25da_22 false false, check_937e2cef25da_22 false true, check_937e2cef25da_22 true false) =
    (false, true, true) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第十一条　县级人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表；但是，代表总名额不得超过四百五十名。
乡级人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名。
县级或者乡级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为该级人民代表大会的代表总名额。
县级或者乡级人民代表大会代表的总名额确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额重新确定。
聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
依照本条第四款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_27397d0c188a_11 := remaining .day 30
theorem rule_27397d0c188a_11 (used : Nat) :
    (∃ r : Int, check_27397d0c188a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27397d0c188a_11 .day 29, check_27397d0c188a_11 .day 30, check_27397d0c188a_11 .day 31, check_27397d0c188a_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文
第五条　售出的商品有下列情形之一的，经营者应当对消费者承担修理、更换、退货责任：
（一）不具备商品应当具备的使用性能而事先未作说明的；
（二）不符合在商品或者包装上注明采用的产品标准的；
（三）不符合以商品说明书、实物样品等方式表明的质量状况的。
任一情形 · 「售出的商品有下列情形之一的，经营者应当对消费者承担修理、更换、退货责任：」
-/
def check_4ca434741c2d_5 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4ca434741c2d_5 (x1 x2 x3 : Bool) :
    check_4ca434741c2d_5 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4ca434741c2d_5, and_assoc]
example : (check_4ca434741c2d_5 false false false, check_4ca434741c2d_5 false false true, check_4ca434741c2d_5 true false false) =
    (false, true, true) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文
第十九条　土地管理部门发现土地违法行为或者接到土地违法行为的举报后，符合立案条件的，应当在七日内予以立案；不符合立案条件不立案的，应当将原因告知有关单位或者举报人。
土地管理部门对立案查处的案件应当组织土地监察人员及时进行调查，收集证据；必要时可以会同有关部门进行调查。
日数余量 · 「七日内」
-/
def check_5139f0d95453_19 := remaining .day 7
theorem rule_5139f0d95453_19 (used : Nat) :
    (∃ r : Int, check_5139f0d95453_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5139f0d95453_19 .day 6, check_5139f0d95453_19 .day 7, check_5139f0d95453_19 .day 8, check_5139f0d95453_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文
第二十一条　当事人接到责令停止土地违法行为的通知书后，应当立即停止违法行为；拒不停止的，土地管理部门有权予以制止。对违法修建的建筑物、构筑物和其他设施，由土地管理部门责令限期拆除；当事人对责令限期拆除的行政处罚决定不服的，可以在接到责令限期拆除决定之日起十五日内向人民法院起诉；期满不起诉又不自行拆除的，由作出处罚决定的土地管理部门依法申请人民法院强制执行。
日数余量 · 「十五日内」
-/
def check_5139f0d95453_21 := remaining .day 15
theorem rule_5139f0d95453_21 (used : Nat) :
    (∃ r : Int, check_5139f0d95453_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5139f0d95453_21 .day 14, check_5139f0d95453_21 .day 15, check_5139f0d95453_21 .day 16, check_5139f0d95453_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第四十五条　报请常务委员会批准的地方性法规和自治条例、单行条例，经常务委员会会议审查后，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。报请批准的地方性法规和自治条例、单行条例，没有合法性问题的，经常务委员会会议一次审查交付表决。
常务委员会办公厅应当在常务委员会表决报请批准的法规之日起十五日内，将表决结果函告报批机关。
日数余量 · 「十五日内」
-/
def check_fc8a9b27dd84_45 := remaining .day 15
theorem rule_fc8a9b27dd84_45 (used : Nat) :
    (∃ r : Int, check_fc8a9b27dd84_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fc8a9b27dd84_45 .day 14, check_fc8a9b27dd84_45 .day 15, check_fc8a9b27dd84_45 .day 16, check_fc8a9b27dd84_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第五十五条　省人民代表大会及其常务委员会通过的地方性法规，分别由大会主席团、常务委员会发布公告予以公布，于通过之日起七日内将法规文本以及草案的说明、审议结果报告等在《湖南日报》和湖南人大网全文刊载，并及时在《湖南省人民代表大会常务委员会公报》《湖南省人民政府公报》上刊载。
地方性法规修改后，应当及时公布新的法规文本。
在《湖南省人民代表大会常务委员会公报》上刊载的地方性法规文本为标准文本。
日数余量 · 「七日内」
-/
def check_fc8a9b27dd84_55 := remaining .day 7
theorem rule_fc8a9b27dd84_55 (used : Nat) :
    (∃ r : Int, check_fc8a9b27dd84_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fc8a9b27dd84_55 .day 6, check_fc8a9b27dd84_55 .day 7, check_fc8a9b27dd84_55 .day 8, check_fc8a9b27dd84_55 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第三十九条　违反本条例第八条规定，未经批准擅自设立地方金融组织、从事或者变相从事金融业务的，依法责令关闭或者责令停业，没收违法所得，并处违法所得一倍以上十倍以下罚款；没有违法所得或者违法所得不足五十万元的，处五十万元以上五百万元以下罚款。
擅自在名称或者经营范围中使用显示金融业务特征的字样的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上五百万元以下罚款」
-/
def check_3267d4dc36fb_39 := inBand 50000000 500000000
theorem rule_3267d4dc36fb_39 (fen : Nat) :
    check_3267d4dc36fb_39 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_3267d4dc36fb_39 49999999, check_3267d4dc36fb_39 50000000, check_3267d4dc36fb_39 500000000, check_3267d4dc36fb_39 500000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十条　违反本条例第九条规定，地方金融组织对相关事项未按照规定报经审批的，责令限期改正，处十万元以上五十万元以下罚款，有违法所得的，没收违法所得；逾期不改正的，责令停业整顿；情节严重的，依法吊销经营许可证或者相关审批文件。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_3267d4dc36fb_40 := inBand 10000000 50000000
theorem rule_3267d4dc36fb_40 (fen : Nat) :
    check_3267d4dc36fb_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3267d4dc36fb_40 9999999, check_3267d4dc36fb_40 10000000, check_3267d4dc36fb_40 50000000, check_3267d4dc36fb_40 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十一条　违反本条例第十条规定，地方金融组织对相关事项未按照规定备案的，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3267d4dc36fb_41 := inBand 5000000 20000000
theorem rule_3267d4dc36fb_41 (fen : Nat) :
    check_3267d4dc36fb_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3267d4dc36fb_41 4999999, check_3267d4dc36fb_41 5000000, check_3267d4dc36fb_41 20000000, check_3267d4dc36fb_41 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十二条　违反本条例第十二条第一款规定情形之一，地方金融组织未依法保障金融消费者权益的，责令限期改正，有违法所得的，没收违法所得；逾期不改正的，责令停业整顿，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3267d4dc36fb_42 := inBand 5000000 10000000
theorem rule_3267d4dc36fb_42 (fen : Nat) :
    check_3267d4dc36fb_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3267d4dc36fb_42 4999999, check_3267d4dc36fb_42 5000000, check_3267d4dc36fb_42 10000000, check_3267d4dc36fb_42 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十三条　违反本条例第十三条规定，地方金融组织实施禁止行为的，责令限期改正，处五十万元以上一百万元以下罚款，有违法所得的，没收违法所得；逾期不改正的，责令停业整顿；情节严重的，依法吊销经营许可证或者相关审批文件。
违反本条例第十四条规定，地方金融组织违反规定进行关联交易的，责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_3267d4dc36fb_43 := inBand 50000000 100000000
theorem rule_3267d4dc36fb_43 (fen : Nat) :
    check_3267d4dc36fb_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_3267d4dc36fb_43 49999999, check_3267d4dc36fb_43 50000000, check_3267d4dc36fb_43 100000000, check_3267d4dc36fb_43 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十四条　违反本条例第十五条、第十六条、第三十一条规定，地方金融组织未按照规定报送相关材料、统计信息或者报告重大风险事件的，责令限期改正，处五万元以上二十万元以下罚款；逾期不改正的，责令停业整顿。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3267d4dc36fb_44 := inBand 5000000 20000000
theorem rule_3267d4dc36fb_44 (fen : Nat) :
    check_3267d4dc36fb_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3267d4dc36fb_44 4999999, check_3267d4dc36fb_44 5000000, check_3267d4dc36fb_44 20000000, check_3267d4dc36fb_44 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十五条　违反本条例第十九条、第三十二条规定，地方金融组织拒绝、阻挠现场检查或者采取的风险处置措施，妨害地方金融监督管理部门依法履行职责的，责令限期改正，处二十万元以上五十万元以下罚款；逾期不改正的，责令停业整顿。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_3267d4dc36fb_45 := inBand 20000000 50000000
theorem rule_3267d4dc36fb_45 (fen : Nat) :
    check_3267d4dc36fb_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_3267d4dc36fb_45 19999999, check_3267d4dc36fb_45 20000000, check_3267d4dc36fb_45 50000000, check_3267d4dc36fb_45 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第四十六条　依照本条例规定对地方金融组织处以罚款的，可以对负有直接责任的董事、监事、高级管理人员以及其他人员给予警告，并处五万元以上五十万元以下罚款；情节严重的，省人民政府地方金融监督管理部门可以对其采取一定期限或者终身的从业禁止措施。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3267d4dc36fb_46 := inBand 5000000 50000000
theorem rule_3267d4dc36fb_46 (fen : Nat) :
    check_3267d4dc36fb_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3267d4dc36fb_46 4999999, check_3267d4dc36fb_46 5000000, check_3267d4dc36fb_46 50000000, check_3267d4dc36fb_46 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文
第三十七条　违反本条例第十四条、第十六条规定，未对造成地质环境问题进行治理恢复或者恢复治理达不到要求的，由县级以上人民政府地质环境主管部门责令限期恢复治理；逾期不恢复治理的，由县级以上人民政府地质环境主管部门按照职责权限组织恢复治理，所需经费由采矿权人、探矿权人承担；对采矿权人处十万元以上五十万元以下罚款，造成严重后果的，吊销采矿许可证；对探矿权人处十万元以上二十万元以下罚款，五年内不受理其新的探矿权、采矿权申请。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d18d4c4b1a83_37 := inBand 10000000 50000000
theorem rule_d18d4c4b1a83_37 (fen : Nat) :
    check_d18d4c4b1a83_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d18d4c4b1a83_37 9999999, check_d18d4c4b1a83_37 10000000, check_d18d4c4b1a83_37 50000000, check_d18d4c4b1a83_37 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文
第三十九条　违反本条例第二十条规定，非法采集地质遗迹标本和化石的，由县级以上人民政府地质环境主管部门责令停止违法活动，没收非法采集的地质遗迹标本和化石，有违法所得的，没收违法所得，可以并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d18d4c4b1a83_39 := inBand 50000 500000
theorem rule_d18d4c4b1a83_39 (fen : Nat) :
    check_d18d4c4b1a83_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d18d4c4b1a83_39 49999, check_d18d4c4b1a83_39 50000, check_d18d4c4b1a83_39 500000, check_d18d4c4b1a83_39 500001) =
    (false, true, true, false) := by decide

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文
第四十三条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_d18d4c4b1a83_43 := reached 20190101
theorem rule_d18d4c4b1a83_43 (d : Nat) (h : check_d18d4c4b1a83_43 d) (later : Nat) (le : d ≤ later) :
    check_d18d4c4b1a83_43 later := reached_later h le
example : ¬ check_d18d4c4b1a83_43 20181231 ∧ check_d18d4c4b1a83_43 20190101 := by
  unfold check_d18d4c4b1a83_43 reached
  decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第四十六条　城市综合执法人员在执法过程中应当着国家统一的制式服装，佩戴标志标识，出示执法证件，依照法定程序执法，并不得有下列行为：
（一）收缴罚款不出具专用收据；
（二）故意损坏、擅自处理或者侵占当事人财物；
（三）辱骂、殴打当事人；
（四）截留、挪用、私分罚没款物；
（五）其他违法行为。
禁止行为 · 「城市综合执法人员在执法过程中应当着国家统一的制式服装，佩戴标志标识，出示执法证件，依照法定程序执法，并不得有下列行为：」
-/
def check_c80f74b9c063_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c80f74b9c063_46 (x1 x2 x3 x4 x5 : Bool) :
    check_c80f74b9c063_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c80f74b9c063_46, and_assoc]
example : (check_c80f74b9c063_46 false false false false false, check_c80f74b9c063_46 false false false false true, check_c80f74b9c063_46 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文
第十一条　有下列情形之一的，土地使用者可以不办理土地使用权出让手续，但应当按照本条例的规定报经批准后，缴纳土地收益：
（一）以划拨土地使用权或者连同地上建筑物和其他附着物出租进行经营的；
（二）改变划拨土地的批准用途与性质，以划拨土地使用权或者连同地上建筑物和其他附着物由本单位进行经营的；
（三）在划拨土地的地下建筑物内进行经营的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，土地使用者可以不办理土地使用权出让手续，但应当按照本条例的规定报经批准后，缴纳土地收益：」
-/
def check_76d5e200440f_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_76d5e200440f_11 (x1 x2 x3 x4 : Bool) :
    check_76d5e200440f_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_76d5e200440f_11, and_assoc]
example : (check_76d5e200440f_11 false false false false, check_76d5e200440f_11 false false false true, check_76d5e200440f_11 true false false false) =
    (false, true, true) := by decide

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文
第十六条　有下列情形之一的，其划拨土地使用权不得转让、出租、抵押：
（一）社会公共利益建设需要的；
（二）转让后的土地用途不符合城镇规划的；
（三）县级以上人民政府依法决定收回的；
（四）司法机关和行政机关依法裁定、决定查封或者以其他形式限制土地使用权的；
（五）有权属争议的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，其划拨土地使用权不得转让、出租、抵押：」
-/
def check_76d5e200440f_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_76d5e200440f_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_76d5e200440f_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_76d5e200440f_16, and_assoc]
example : (check_76d5e200440f_16 false false false false false false, check_76d5e200440f_16 false false false false false true, check_76d5e200440f_16 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文
第十五条　本规定自2024年5月1日起施行。
施行日 · 「本规定自2024年5月1日起施行。」
-/
def check_7d0b331d56b6_15 := reached 20240501
theorem rule_7d0b331d56b6_15 (d : Nat) (h : check_7d0b331d56b6_15 d) (later : Nat) (le : d ≤ later) :
    check_7d0b331d56b6_15 later := reached_later h le
example : ¬ check_7d0b331d56b6_15 20240430 ∧ check_7d0b331d56b6_15 20240501 := by
  unfold check_7d0b331d56b6_15 reached
  decide

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文
第十二条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_461b81911116_12 := reached 20240301
theorem rule_461b81911116_12 (d : Nat) (h : check_461b81911116_12 d) (later : Nat) (le : d ≤ later) :
    check_461b81911116_12 later := reached_later h le
example : ¬ check_461b81911116_12 20240229 ∧ check_461b81911116_12 20240301 := by
  unfold check_461b81911116_12 reached
  decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文
第九条　引入外来物种应当符合国家和本省外来物种分类名录规定要求，并实行许可制度。
引入外来物种，法律、行政法规对许可有规定的，从其规定。没有规定的，按照以下规定申请许可：
（一）从境外引入外来物种的，应当根据引入目的向省人民政府农业农村、林业或者卫生健康行政主管部门提出申请，经审核后，由受理机关抄送省外来物种管理机构备案，并报国家有关主管部门申请许可。国家有关主管部门审查批准后，呈报机关应当在十个工作日内将审查批准结果抄送省外来物种管理机构。
（二）从省外引入外来物种的，应当根据引入目的向省人民政府农业农村、林业或者卫生健康行政主管部门提出申请，受理机关审查批准后，由省外来物种管理机构出具引入证明；省外来物种管理机构对批准有异议的，提请联席会议协调解决。
未经许可，任何单位和个人不得擅自引入外来物种。
工作日数余量 · 「十个工作日内」
-/
def check_a23e6517915b_9 := remaining .workday 10
theorem rule_a23e6517915b_9 (used : Nat) :
    (∃ r : Int, check_a23e6517915b_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a23e6517915b_9 .workday 9, check_a23e6517915b_9 .workday 10, check_a23e6517915b_9 .workday 11, check_a23e6517915b_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文
第三十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村、林业或者卫生健康行政主管部门按照各自职权责令改正，没收外来物种及其产品和违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下的罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）引入或者生产经营一类、二类外来物种的；
（二）引入者、生产经营者向野外扩散、放生或者丢弃一类、二类外来物种的；
（三）引入者、生产经营者造成一类、二类外来物种逃逸、扩散、外泄或者对前述行为不报告、不采取措施控制和清除的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a23e6517915b_31 := inBand 1000000 5000000
theorem rule_a23e6517915b_31 (fen : Nat) :
    check_a23e6517915b_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a23e6517915b_31 999999, check_a23e6517915b_31 1000000, check_a23e6517915b_31 5000000, check_a23e6517915b_31 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村、林业或者卫生健康行政主管部门按照各自职权责令改正，可以处二千元以上一万元以下的罚款：
（一）对一类、二类外来物种及其后代未按照规定进行标记或者标识的；
（二）未按照规定制作和保存生产经营外来物种档案的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村、林业或者卫生健康行政主管部门按照各自职权责令改正，可以处二千元以上一万元以下的罚款：」
-/
def check_a23e6517915b_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a23e6517915b_32 (x1 x2 : Bool) :
    check_a23e6517915b_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a23e6517915b_32]
example : (check_a23e6517915b_32 false false, check_a23e6517915b_32 false true, check_a23e6517915b_32 true false) =
    (false, true, true) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文
第四十六条　违反本条例规定，项目主管部门或者有关地方人民政府及其有关部门调整或者修改移民安置规划大纲、移民安置规划或者移民后期扶持规划的，由批准该规划大纲、规划的有关人民政府或者其移民管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；造成重大损失，有关责任人员构成犯罪的，依法追究刑事责任。
违反本条例规定，项目法人调整或者修改移民安置规划大纲、移民安置规划的，由批准该规划大纲、规划的有关人民政府或者其移民管理部门责令改正，处十万元以上五十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款；造成重大损失，有关责任人员构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_154248f7cd84_46 := inBand 10000000 50000000
theorem rule_154248f7cd84_46 (fen : Nat) :
    check_154248f7cd84_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_154248f7cd84_46 9999999, check_154248f7cd84_46 10000000, check_154248f7cd84_46 50000000, check_154248f7cd84_46 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文
第四十九条　违反本条例规定，在编制移民安置规划大纲、移民安置规划、移民后期扶持规划，或者在进行实物调查、移民安置监督评估中弄虚作假的，由批准该规划大纲、规划的人民政府或者移民管理部门责令改正，对有关单位处十万元以上五十万元以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_154248f7cd84_49 := inBand 10000000 50000000
theorem rule_154248f7cd84_49 (fen : Nat) :
    check_154248f7cd84_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_154248f7cd84_49 9999999, check_154248f7cd84_49 10000000, check_154248f7cd84_49 50000000, check_154248f7cd84_49 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第十五条　禁止学校从事下列行为：
（一）组织学生参加应由专业人员从事的抢险等活动；
（二）将学校场地用于生产经营或者储存易燃易爆、有毒有害等危险物品；
（三）在教育教学期间将学校操场等教育教学场所用于停放机动车辆；
（四）法律、法规禁止的其他行为。
禁止行为 · 「禁止学校从事下列行为：」
-/
def check_9d2f422ff47c_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9d2f422ff47c_15 (x1 x2 x3 x4 : Bool) :
    check_9d2f422ff47c_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9d2f422ff47c_15, and_assoc]
example : (check_9d2f422ff47c_15 false false false false, check_9d2f422ff47c_15 false false false true, check_9d2f422ff47c_15 true false false false) =
    (false, true, true) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第四十二条　学校应当在学生人身伤害事故处理结束后十五日内，将事故发生、处理情况和有关资料报送有关教育主管部门，不得瞒报、漏报。
日数余量 · 「十五日内」
-/
def check_9d2f422ff47c_42 := remaining .day 15
theorem rule_9d2f422ff47c_42 (used : Nat) :
    (∃ r : Int, check_9d2f422ff47c_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9d2f422ff47c_42 .day 14, check_9d2f422ff47c_42 .day 15, check_9d2f422ff47c_42 .day 16, check_9d2f422ff47c_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第十五条　在宗教活动场所内改建或者新建建筑物，应当经所在地县级以上人民政府宗教事务部门批准后，依法办理规划、建设等手续。属于文物的宗教活动场所，以及在文物保护范围和建设控制地带的相关建设和修缮活动，应当依法履行相关手续。
改建或者新建的建筑物不影响宗教活动场所现有布局和功能的，由县级人民政府宗教事务部门自受理之日起二十日内，作出批准或者不予批准的决定。
改建或者新建建筑物改变宗教活动场所现有布局和功能的，由县级人民政府宗教事务部门提出意见，属于寺观教堂的，经设区的市、自治州人民政府宗教事务部门审核，报省人民政府宗教事务部门，省人民政府宗教事务部门应当自收到报送的材料之日起二十日内，作出批准或者不予批准的决定；属于其他固定宗教活动处所的，报设区的市、自治州人民政府宗教事务部门，设区的市、自治州人民政府宗教事务部门应当自收到报送的材料之日起二十日内，作出批准或者不予批准的决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_39a4b2aab65b_15 := remaining .day 20
theorem rule_39a4b2aab65b_15 (used : Nat) :
    (∃ r : Int, check_39a4b2aab65b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_39a4b2aab65b_15 .day 19, check_39a4b2aab65b_15 .day 20, check_39a4b2aab65b_15 .day 21, check_39a4b2aab65b_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第二十七条　宗教教职人员有下列情形之一的，宗教团体应当到原备案的宗教事务部门办理注销备案手续，并予以公告：
（一）被宗教团体依照本宗教团体的有关规定解除宗教教职人员身份的；
（二）放弃宗教教职人员身份的；
（三）宗教教职人员死亡的；
（四）因其他原因丧失宗教教职人员身份的。
任一情形 · 「宗教教职人员有下列情形之一的，宗教团体应当到原备案的宗教事务部门办理注销备案手续，并予以公告：」
-/
def check_39a4b2aab65b_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_39a4b2aab65b_27 (x1 x2 x3 x4 : Bool) :
    check_39a4b2aab65b_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_39a4b2aab65b_27, and_assoc]
example : (check_39a4b2aab65b_27 false false false false, check_39a4b2aab65b_27 false false false true, check_39a4b2aab65b_27 true false false false) =
    (false, true, true) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第三十一条　由两个以上宗教团体、寺观教堂联合举办且超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举办的大型宗教活动，应当由主办的宗教团体或者寺观教堂在拟举行日三十日前，向举办地的设区的市、自治州人民政府宗教事务部门提出申请。设区的市、自治州人民政府宗教事务部门应当征求本级公安机关和举办地县级人民政府宗教事务部门的意见，并自受理之日起十五日内作出批准或者不予批准的决定。作出批准决定的，由批准机关报省人民政府宗教事务部门备案。
主办大型宗教活动的宗教团体或者寺观教堂应当预测参加活动的人数，评估活动风险，做好应急预案，采取安全防范措施，防止意外事故发生。
活动举办地的县级以上人民政府有关部门以及乡镇人民政府、街道办事处应当依据各自职责实施管理，保证活动安全有序进行。
日数余量 · 「自受理之日起十五日内」
-/
def check_39a4b2aab65b_31 := remaining .day 15
theorem rule_39a4b2aab65b_31 (used : Nat) :
    (∃ r : Int, check_39a4b2aab65b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_39a4b2aab65b_31 .day 14, check_39a4b2aab65b_31 .day 15, check_39a4b2aab65b_31 .day 16, check_39a4b2aab65b_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第四十七条　违反本条例第十八条规定，在寺观教堂外利用投影、灯光、绘画等手段营造大型露天宗教图像、影像的，由宗教事务部门责令改正；情节严重的，处一千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_39a4b2aab65b_47 := inBand 100000 1000000
theorem rule_39a4b2aab65b_47 (fen : Nat) :
    check_39a4b2aab65b_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_39a4b2aab65b_47 99999, check_39a4b2aab65b_47 100000, check_39a4b2aab65b_47 1000000, check_39a4b2aab65b_47 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第五十一条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_39a4b2aab65b_51 := reached 20210301
theorem rule_39a4b2aab65b_51 (d : Nat) (h : check_39a4b2aab65b_51 d) (later : Nat) (le : d ≤ later) :
    check_39a4b2aab65b_51 later := reached_later h le
example : ¬ check_39a4b2aab65b_51 20210228 ∧ check_39a4b2aab65b_51 20210301 := by
  unfold check_39a4b2aab65b_51 reached
  decide

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文
第三十四条　本办法自2020年11月1日起施行。
施行日 · 「本办法自2020年11月1日起施行。」
-/
def check_74c4c22163d5_34 := reached 20201101
theorem rule_74c4c22163d5_34 (d : Nat) (h : check_74c4c22163d5_34 d) (later : Nat) (le : d ≤ later) :
    check_74c4c22163d5_34 later := reached_later h le
example : ¬ check_74c4c22163d5_34 20201031 ∧ check_74c4c22163d5_34 20201101 := by
  unfold check_74c4c22163d5_34 reached
  decide

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文
第三十六条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_9df1f1e7481e_36 := reached 20210101
theorem rule_9df1f1e7481e_36 (d : Nat) (h : check_9df1f1e7481e_36 d) (later : Nat) (le : d ≤ later) :
    check_9df1f1e7481e_36 later := reached_later h le
example : ¬ check_9df1f1e7481e_36 20201231 ∧ check_9df1f1e7481e_36 20210101 := by
  unfold check_9df1f1e7481e_36 reached
  decide

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文
第三十八条　教师不得有下列行为：
（一）擅自停课；
（二）擅自到其他教育机构兼职兼课；
（三）对本校学生进行有偿家教活动或者提供其他有偿服务，组织本校学生参加校外有偿家教活动或者接受其他有偿服务；
（四）索取或者变相索取学生及其监护人的财物或者其他利益；
（五）法律、法规禁止的其他行为。
禁止行为 · 「教师不得有下列行为：」
-/
def check_86fa7b368847_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_86fa7b368847_38 (x1 x2 x3 x4 x5 : Bool) :
    check_86fa7b368847_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_86fa7b368847_38, and_assoc]
example : (check_86fa7b368847_38 false false false false false, check_86fa7b368847_38 false false false false true, check_86fa7b368847_38 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文
第二十条　从事代理记账业务的机构，应当具备下列条件，并向县级以上人民政府财政部门提出申请：
（一）为依法设立的企业；
（二）有三名以上专职从业人员；
（三）从业人员具有会计类专业基础知识和业务技能，能够独立处理基本会计业务，并由代理记账机构自主评价认定。主管代理记账业务的负责人具有会计师以上专业技术职务资格或者从事会计工作不少于三年，且为专职从业人员；
（四）有健全的代理记账业务内部规范。
财政部门收到申请后，应当在十个工作日内决定是否批准；决定不予批准的，应当书面通知申请人并说明理由。
财政部门应当加强对代理记账、会计咨询工作的指导和监督。
工作日数余量 · 「十个工作日内」
-/
def check_a645d43621d8_20 := remaining .workday 10
theorem rule_a645d43621d8_20 (used : Nat) :
    (∃ r : Int, check_a645d43621d8_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a645d43621d8_20 .workday 9, check_a645d43621d8_20 .workday 10, check_a645d43621d8_20 .workday 11, check_a645d43621d8_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文
第三十条　本办法自2019年11月1日起施行。
施行日 · 「本办法自2019年11月1日起施行。」
-/
def check_47414119b925_30 := reached 20191101
theorem rule_47414119b925_30 (d : Nat) (h : check_47414119b925_30 d) (later : Nat) (le : d ≤ later) :
    check_47414119b925_30 later := reached_later h le
example : ¬ check_47414119b925_30 20191031 ∧ check_47414119b925_30 20191101 := by
  unfold check_47414119b925_30 reached
  decide

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文
第三十条　本办法自2020年9月1日起施行。
施行日 · 「本办法自2020年9月1日起施行。」
-/
def check_09ac27ab7732_30 := reached 20200901
theorem rule_09ac27ab7732_30 (d : Nat) (h : check_09ac27ab7732_30 d) (later : Nat) (le : d ≤ later) :
    check_09ac27ab7732_30 later := reached_later h le
example : ¬ check_09ac27ab7732_30 20200831 ∧ check_09ac27ab7732_30 20200901 := by
  unfold check_09ac27ab7732_30 reached
  decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文
第二十一条　禁止下列危害军用铁路专线安全的行为：
（一）损坏或者擅自移动、拆卸铁路设备、器材；
（二）在铁路专线两侧各八米范围内修建建筑物、构筑物，或者挖砂、取土、挖沟、采空作业；
（三）在威胁铁路专线安全的范围内设立生产或者贮存易燃易爆物品的场所、仓库，或者爆破、采矿、采石。
禁止行为 · 「禁止下列危害军用铁路专线安全的行为：」
-/
def check_99c123dc9228_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_99c123dc9228_21 (x1 x2 x3 : Bool) :
    check_99c123dc9228_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_99c123dc9228_21, and_assoc]
example : (check_99c123dc9228_21 false false false, check_99c123dc9228_21 false false true, check_99c123dc9228_21 true false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文
第二十三条　禁止下列危害军用输油、输气、输水管道安全的行为：
（一）损坏管道，移动、毁损、涂改管道标志，擅自开启、关闭管道阀门或者在管道上接口；
（二）在埋地管道上方巡查便道上行驶重型车辆；
（三）在地面管道线路、架空管道线路和管桥上行走或者放置重物；
（四）在管道线路中心线两侧各五米范围内修建建筑物、构筑物，取土、采石、用火、排放腐蚀性物质，使用机械工具进行挖掘施工，种植林木；
（五）在穿越河流的管道线路中心线两侧各五百米范围内，抛锚、拖锚、挖砂、挖泥、采石、爆破；
（六）在管道专用隧道中心线两侧各一千米范围内，采石、采矿、爆破。
禁止行为 · 「禁止下列危害军用输油、输气、输水管道安全的行为：」
-/
def check_99c123dc9228_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_99c123dc9228_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_99c123dc9228_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_99c123dc9228_23, and_assoc]
example : (check_99c123dc9228_23 false false false false false false, check_99c123dc9228_23 false false false false false true, check_99c123dc9228_23 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文
第二十四条　禁止下列危害军用输电线路安全的行为：
（一）擅自拆卸杆塔或者拉线上的器材，擅自在输电线路上接线，移动、损坏永久性标志或者标志牌；
（二）在架空线路两侧各五米范围内修建建筑物、构筑物，种植竹木，烧窑、烧荒，堆放谷物、草料、垃圾、矿渣、易燃易爆物品或者其他影响供电安全的物品；
（三）在地下电缆两侧各零点七五米范围内堆放垃圾、矿渣、易燃易爆物品，倾倒腐蚀性物质，修建建筑物、构筑物或者栽种深根植物。
禁止行为 · 「禁止下列危害军用输电线路安全的行为：」
-/
def check_99c123dc9228_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_99c123dc9228_24 (x1 x2 x3 : Bool) :
    check_99c123dc9228_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_99c123dc9228_24, and_assoc]
example : (check_99c123dc9228_24 false false false, check_99c123dc9228_24 false false true, check_99c123dc9228_24 true false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文
第二十七条　有下列情形之一，涉及军事设施保护的，县级以上人民政府应当征求同级军事机关的意见：
（一）编制、调整经济和社会发展规划、国土空间规划；
（二）设立经济技术开发区、产业园区；
（三）开辟口岸、贸易区、旅游景点；
（四）申请核电、风电、火电、铁路、高速公路、大型水利工程等建设项目。
任一情形 · 「有下列情形之一，涉及军事设施保护的，县级以上人民政府应当征求同级军事机关的意见：」
-/
def check_99c123dc9228_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_99c123dc9228_27 (x1 x2 x3 x4 : Bool) :
    check_99c123dc9228_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_99c123dc9228_27, and_assoc]
example : (check_99c123dc9228_27 false false false false, check_99c123dc9228_27 false false false true, check_99c123dc9228_27 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第八条　发包方应当与承包方签订书面承包合同。承包合同由发包方、发包方负责人和承包方代表签名或者盖章。
承包合同一式三份，合同双方各执一份，由发包方在合同签订之日起三十日内向乡镇人民政府或者街道办事处备案一份。
省人民政府农村土地承包及承包合同管理机构应当对承包合同文本进行规范。
日数余量 · 「三十日内」
-/
def check_48c22238d545_8 := remaining .day 30
theorem rule_48c22238d545_8 (used : Nat) :
    (∃ r : Int, check_48c22238d545_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_48c22238d545_8 .day 29, check_48c22238d545_8 .day 30, check_48c22238d545_8 .day 31, check_48c22238d545_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第九条　承包方自承包合同生效时起取得农村土地承包经营权。
土地承包经营权证、林权证等证书由乡镇人民政府、街道办事处向县级人民政府统一领取，并于领取之日起三十日内向承包方发放。
土地承包经营权证、林权证等证书式样，分别按照国务院农业农村、自然资源主管部门的规定执行。
日数余量 · 「三十日内」
-/
def check_48c22238d545_9 := remaining .day 30
theorem rule_48c22238d545_9 (used : Nat) :
    (∃ r : Int, check_48c22238d545_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_48c22238d545_9 .day 29, check_48c22238d545_9 .day 30, check_48c22238d545_9 .day 31, check_48c22238d545_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第二十条　有下列情形之一，需要变更承包合同和土地承包经营权证或者林权证等证书的，应当按照本办法第八条、第九条规定的程序办理：
(一)承包方部分交回承包地的；
(二)承包方互换、转让土地承包经营权的；
(三)承包方部分土地依法被征收、征用或者按照本办法第十九条的规定被占用的；
(四)发包方依照法律、法规规定对承包方土地进行调整的。
任一情形 · 「有下列情形之一，需要变更承包合同和土地承包经营权证或者林权证等证书的，应当按照本办法第八条、第九条规定的程序办理：」
-/
def check_48c22238d545_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_48c22238d545_20 (x1 x2 x3 x4 : Bool) :
    check_48c22238d545_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_48c22238d545_20, and_assoc]
example : (check_48c22238d545_20 false false false false, check_48c22238d545_20 false false false true, check_48c22238d545_20 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文
第二十六条　县级以上人民政府有关行政管理部门及其工作人员或者其他组织和个人违反本办法规定，有下列行为之一的，依法追究法律责任：
（一）强迫、非法阻挠农民或者其他单位、个人，建立、加入或者退出农民专业合作社；
（二）非法干预农民专业合作社及其成员的生产经营活动；
（三）侵占、挪用、截留、私分国家财政补助资金和他人捐赠给农民专业合作社的财产，以及农民专业合作社及其成员的合法财产；
（四）向农民专业合作社及其成员进行非法收费、摊派；
（五）强迫农民专业合作社及其成员接受有偿服务；
（六）其他侵害农民专业合作社及其成员合法权益的行为。
任一情形 · 「县级以上人民政府有关行政管理部门及其工作人员或者其他组织和个人违反本办法规定，有下列行为之一的，依法追究法律责任：」
-/
def check_f303f6afd141_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f303f6afd141_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f303f6afd141_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f303f6afd141_26, and_assoc]
example : (check_f303f6afd141_26 false false false false false false, check_f303f6afd141_26 false false false false false true, check_f303f6afd141_26 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文
第二十一条　违反本办法规定，有下列行为之一的，由县级以上人民政府农业农村主管部门按照下列规定予以处理：
（一）经营动物、动物产品的集贸市场未按照本办法要求休市、清洗和消毒的，责令改正；拒不改正的，处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
（二）接收未经指定通道查验并加盖专用章进入本省的动物的，对接收单位或者个人予以警告，并处三千元以上三万元以下罚款。
（三）从本省行政区域外引进用于饲养、销售的非种用、非乳用动物，未向输入地动物卫生监督机构报告的，对个人处五百元罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_44f9854dd5e5_21 := inBand 300000 1000000
theorem rule_44f9854dd5e5_21 (fen : Nat) :
    check_44f9854dd5e5_21 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_44f9854dd5e5_21 299999, check_44f9854dd5e5_21 300000, check_44f9854dd5e5_21 1000000, check_44f9854dd5e5_21 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文
第二十四条　本办法自2023年12月1日起施行。
施行日 · 「本办法自2023年12月1日起施行。」
-/
def check_44f9854dd5e5_24 := reached 20231201
theorem rule_44f9854dd5e5_24 (d : Nat) (h : check_44f9854dd5e5_24 d) (later : Nat) (le : d ≤ later) :
    check_44f9854dd5e5_24 later := reached_later h le
example : ¬ check_44f9854dd5e5_24 20231130 ∧ check_44f9854dd5e5_24 20231201 := by
  unfold check_44f9854dd5e5_24 reached
  decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第十六条　旅馆业经营者、服务提供者应当通过主管部门信息管理系统如实登记旅客姓名、证件类别和号码、开房退房时间等信息。
互联网住宿经营者、服务提供者应当对房源信息包括住宿房屋基本情况、房屋所有权人身份信息和通信方式进行登记。
房屋出租人应当如实登记承租人身份信息和通信方式，并在房屋出租后的三个工作日内将登记信息报辖区公安派出所或者村（居）民委员会。
工作日数余量 · 「三个工作日内」
-/
def check_22c157c3bc7f_16 := remaining .workday 3
theorem rule_22c157c3bc7f_16 (used : Nat) :
    (∃ r : Int, check_22c157c3bc7f_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_22c157c3bc7f_16 .workday 2, check_22c157c3bc7f_16 .workday 3, check_22c157c3bc7f_16 .workday 4, check_22c157c3bc7f_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第二十七条　违反本办法第十八条和第二十一条第一款规定，二手车交易经营者、服务提供者未对交易双方当事人身份进行查验或者对身份不明、拒绝身份查验的交易当事人提供服务的，民用无人驾驶航空器销售经营者未通过主管部门信息系统如实登记有关信息的，由主管部门责令改正，是单位的，对单位处十万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款；是个人的，处一万元以上十万元以下罚款。
违反本办法第二十一条第一款规定，民用无人驾驶航空器使用者未通过主管部门信息系统如实登记有关信息或者未在机身上粘贴登记标志的，由主管部门责令改正，拒不改正，是单位的，对单位处一万元以上十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处二千元以上一万元以下罚款；是个人的，处二千元以上一万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_22c157c3bc7f_27 := inBand 10000000 20000000
theorem rule_22c157c3bc7f_27 (fen : Nat) :
    check_22c157c3bc7f_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_22c157c3bc7f_27 9999999, check_22c157c3bc7f_27 10000000, check_22c157c3bc7f_27 20000000, check_22c157c3bc7f_27 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第二十八条　违反本办法第二十条规定，互联网服务提供者发现客户购买特定物品可能用于制作危险物品而未及时报告的，由公安机关责令改正；拒不改正的，处一万元以上五万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款；情节严重的，处五万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22c157c3bc7f_28 := inBand 1000000 5000000
theorem rule_22c157c3bc7f_28 (fen : Nat) :
    check_22c157c3bc7f_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22c157c3bc7f_28 999999, check_22c157c3bc7f_28 1000000, check_22c157c3bc7f_28 5000000, check_22c157c3bc7f_28 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第三十条　本办法自2020年9月1日起施行。
施行日 · 「本办法自2020年9月1日起施行。」
-/
def check_22c157c3bc7f_30 := reached 20200901
theorem rule_22c157c3bc7f_30 (d : Nat) (h : check_22c157c3bc7f_30 d) (later : Nat) (le : d ≤ later) :
    check_22c157c3bc7f_30 later := reached_later h le
example : ¬ check_22c157c3bc7f_30 20200831 ∧ check_22c157c3bc7f_30 20200901 := by
  unfold check_22c157c3bc7f_30 reached
  decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第三十条　各级人民政府及生态环境主管部门和其他有关部门有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：
（一）未依法作出许可决定的；
（二）发现违法行为或者接到对违法行为的举报不按规定予以查处的；
（三）未编制、实施固体废物污染环境防治专项规划的；
（四）未依法公开固体废物污染环境信息的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「各级人民政府及生态环境主管部门和其他有关部门有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_fc4674586c53_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fc4674586c53_30 (x1 x2 x3 x4 x5 : Bool) :
    check_fc4674586c53_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fc4674586c53_30, and_assoc]
example : (check_fc4674586c53_30 false false false false false, check_fc4674586c53_30 false false false false true, check_fc4674586c53_30 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第三十一条　违反本办法第十六条规定，将餐厨垃圾及其资源化利用新产品作为食品销售或者用于食品生产的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销许可证。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_fc4674586c53_31 := inBand 10000000 15000000
theorem rule_fc4674586c53_31 (fen : Nat) :
    check_fc4674586c53_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_fc4674586c53_31 9999999, check_fc4674586c53_31 10000000, check_fc4674586c53_31 15000000, check_fc4674586c53_31 15000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第三十二条　违反本办法第十八条规定，未申请领取危险废物经营许可证从事危险废物经营活动的，由生态环境主管部门责令改正，处一百万元以上五百万元以下的罚款，并报经有批准权的人民政府批准，责令停业或者关闭；对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，处十万元以上一百万元以下的罚款。
未按照经营许可证规定从事危险废物经营活动的，由生态环境主管部门责令改正，限制生产、停产整治，处五十万元以上二百万元以下的罚款；对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，处五万元以上五十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭，还可以由发证机关吊销许可证。
罚款区间 · 「一百万元以上五百万元以下的罚款」
-/
def check_fc4674586c53_32 := inBand 100000000 500000000
theorem rule_fc4674586c53_32 (fen : Nat) :
    check_fc4674586c53_32 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (check_fc4674586c53_32 99999999, check_fc4674586c53_32 100000000, check_fc4674586c53_32 500000000, check_fc4674586c53_32 500000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第三十三条　违反本办法第二十一条规定，将省外危险废物转移至本省行政区内贮存或者处置，或者未经批准，擅自从省外转移危险废物至本省行政区域内进行资源化利用的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_fc4674586c53_33 := inBand 10000000 100000000
theorem rule_fc4674586c53_33 (fen : Nat) :
    check_fc4674586c53_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_fc4674586c53_33 9999999, check_fc4674586c53_33 10000000, check_fc4674586c53_33 100000000, check_fc4674586c53_33 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文
第二十九条　有下列行为之一的，由人民政府有关部门依法处理：
(一)拒不开展国防教育活动的；
(二)挪用、克扣国防教育经费的；
(三)侵占、破坏国防教育基地设施、损毁展品的；
(四)寻衅滋事、扰乱国防教育工作和活动秩序的；
(五)负责国防教育的国家工作人员玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「有下列行为之一的，由人民政府有关部门依法处理：」
-/
def check_6a3d19fac669_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6a3d19fac669_29 (x1 x2 x3 x4 x5 : Bool) :
    check_6a3d19fac669_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6a3d19fac669_29, and_assoc]
example : (check_6a3d19fac669_29 false false false false false, check_6a3d19fac669_29 false false false false true, check_6a3d19fac669_29 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第二十六条　征地补偿安置方案拟定后，应当在拟征收土地所在的乡（镇）政务公开栏和村务公开栏以及村民小组显著位置予以公告，公告时间不少于三十日。
在征地补偿安置方案公告期内，有下列情形之一的，设区的市（自治州）、县（市、区）人民政府应当在公告期满后十五日内组织听证，认为确需修改的，应当组织修改，并重新公布，公布时间不少于五个工作日：
（一）二分之一以上被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的；
（二）被征地农村集体经济组织或者被征地农村集体经济组织成员或者利害关系人申请听证且符合听证相关规定的。
任一情形 · 「在征地补偿安置方案公告期内，有下列情形之一的，设区的市（自治州）、县（市、区）人民政府应当在公告期满后十五日内组织听证，认为确需修改的，应当组织修改，并重新公布，公布时间不少于五个工作日：」
-/
def check_291b9d3cfd4d_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_291b9d3cfd4d_26 (x1 x2 : Bool) :
    check_291b9d3cfd4d_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_291b9d3cfd4d_26]
example : (check_291b9d3cfd4d_26 false false, check_291b9d3cfd4d_26 false true, check_291b9d3cfd4d_26 true false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第三十九条　出让国有建设用地使用权，由设区的市（自治州）、县（市）人民政府自然资源主管部门会同相关部门根据规划条件、评估结果拟定宗地出让方案，明确出让底价和出让条件，报同级人民政府批准后实施。出让条件不得影响公平竞争。
工业、商业、旅游、娱乐和商品住宅等经营性用地，或者同一土地有两个以上意向用地者，或者采用租让结合方式供应工业用地的，应当采取招标、拍卖、挂牌等公开竞价的方式。
申请协议出让国有建设用地使用权的，应当符合法律法规规定，经自然资源主管部门审查，并会同相关部门报同级人民政府批准。协议出让合同签订后七日内应当予以公布，公布时间不得少于十五日。
禁止违法低价出让国有建设用地使用权。禁止以零地价、负地价等名义减免土地使用权出让收入或者以土地换项目、先征后返、补贴等形式变相减免土地使用权出让收入。
日数余量 · 「七日内」
-/
def check_291b9d3cfd4d_39 := remaining .day 7
theorem rule_291b9d3cfd4d_39 (used : Nat) :
    (∃ r : Int, check_291b9d3cfd4d_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_291b9d3cfd4d_39 .day 6, check_291b9d3cfd4d_39 .day 7, check_291b9d3cfd4d_39 .day 8, check_291b9d3cfd4d_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第五十三条　各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定权限、条件和程序批准或者修改国土空间规划；
（二）违反法定权限、条件和程序批准农用地转用、批准和实施土地征收；
（三）违反法定权限、条件和程序批准划拨、出让、出租等方式使用国有建设用地；
（四）违反法定权限、条件和程序批准使用农村集体建设用地；
（五）违法减免耕地开垦费、被征地农民社会保障费、土地复垦费、土地有偿使用费等费用；
（六）拒绝、阻碍自然资源督察；
（七）因故意或者重大过失造成新增耕地不符合质量要求、土地闲置；
（八）未依法全面履行土地监督检查职责；
（九）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_291b9d3cfd4d_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_291b9d3cfd4d_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_291b9d3cfd4d_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_291b9d3cfd4d_53, and_assoc]
example : (check_291b9d3cfd4d_53 false false false false false false false false false, check_291b9d3cfd4d_53 false false false false false false false false true, check_291b9d3cfd4d_53 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第五十五条　未经批准或者采取欺骗手段骗取批准，非法占用土地，依照《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》给予罚款处罚的，按照下列标准执行：
（一）占用永久基本农田的，处每平方米五百元以上一千元以下罚款；
（二）占用永久基本农田以外的耕地的，处每平方米三百元以上五百元以下罚款；
（三）占用其他土地的，处每平方米一百元以上三百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_291b9d3cfd4d_55 := inBand 50000 100000
theorem rule_291b9d3cfd4d_55 (fen : Nat) :
    check_291b9d3cfd4d_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_291b9d3cfd4d_55 49999, check_291b9d3cfd4d_55 50000, check_291b9d3cfd4d_55 100000, check_291b9d3cfd4d_55 100001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文
第二十条　建设用地地块有下列情形之一的，土地使用权人应当依法开展土壤污染状况调查：
（一）有色金属冶炼、有色金属矿采选、化工、火力发电、电解锰、电镀、制革、石油加工、煤炭开采、铅酸蓄电池制造等企业关停、搬迁的；
（二）固体废物处理、污水处理、危险化学品仓储、加油站等场所关闭、封场的；
（三）用途拟变更为住宅、公共管理与公共服务用地的；
（四）土壤污染重点监管单位的生产经营用地用途拟变更或者土地使用权拟收回、转让的；
（五）土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
（六）法律法规规定的其他情形。
任一情形 · 「建设用地地块有下列情形之一的，土地使用权人应当依法开展土壤污染状况调查：」
-/
def check_08778ddacb4f_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_08778ddacb4f_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_08778ddacb4f_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_08778ddacb4f_20, and_assoc]
example : (check_08778ddacb4f_20 false false false false false false, check_08778ddacb4f_20 false false false false false true, check_08778ddacb4f_20 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文
第二十六条　本办法自2020年7月1日起施行。
施行日 · 「本办法自2020年7月1日起施行。」
-/
def check_08778ddacb4f_26 := reached 20200701
theorem rule_08778ddacb4f_26 (d : Nat) (h : check_08778ddacb4f_26 d) (later : Nat) (le : d ≤ later) :
    check_08778ddacb4f_26 later := reached_later h le
example : ¬ check_08778ddacb4f_26 20200630 ∧ check_08778ddacb4f_26 20200701 := by
  unfold check_08778ddacb4f_26 reached
  decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第二十条　城乡规划报送审批前，规划组织编制机关应当依法将规划编制的依据、规划文本的主要内容和主要图纸等予以公示，公示时间不得少于三十日。
规划组织编制机关应当采取座谈会、论证会或者听证会等方式听取专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。
城乡规划自批准后二十日内应当向社会公布，公布的内容应当包括规划批准文件、规划文本的主要内容和主要图纸。但是，法律法规规定不得公开的内容除外。
日数余量 · 「二十日内」
-/
def check_b1c5fb2e22f5_20 := remaining .day 20
theorem rule_b1c5fb2e22f5_20 (used : Nat) :
    (∃ r : Int, check_b1c5fb2e22f5_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b1c5fb2e22f5_20 .day 19, check_b1c5fb2e22f5_20 .day 20, check_b1c5fb2e22f5_20 .day 21, check_b1c5fb2e22f5_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第三十二条　有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设规划审批手续：
（一）历史文化名镇、名村核心保护范围和历史文化街区内；
（二）影响近期建设规划、控制性详细规划实施的；
（三）影响道路交通、公共安全、市容市貌或者其他公共利益的；
（四）侵占绿地、水面和广场、公共停车场等公共活动场地的；
（五）侵占电力、通信、人防、气象观测、防洪保护区域或者压占城市地下管线的；
（六）法律法规禁止的其他情形。
任一情形 · 「有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设规划审批手续：」
-/
def check_b1c5fb2e22f5_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b1c5fb2e22f5_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b1c5fb2e22f5_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b1c5fb2e22f5_32, and_assoc]
example : (check_b1c5fb2e22f5_32 false false false false false false, check_b1c5fb2e22f5_32 false false false false false true, check_b1c5fb2e22f5_32 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第三十三条　临时建设不得超过二层且高度不超过十二米，使用期限不得超过二年。临时建设因特殊情况需要延长使用期限的，经原批准机关批准，可以延长一次，但延长期限不得超过二年。延期申请应当在使用期限届满前三十日内提出。
临时建设使用期限届满，或者因城乡规划建设需要，原批准机关通知提前拆除的，使用人应当自届满之日或者接到通知之日起十五日内自行拆除并清理场地。因施工需要的临时建设，应当在建设工程用地范围内全部建设工程申请规划核实之前拆除。
临时建设使用期限未满，因城乡规划建设需要提前拆除造成损失的，依法给予补偿。
日数余量 · 「自届满之日或者接到通知之日起十五日内」
-/
def check_b1c5fb2e22f5_33 := remaining .day 15
theorem rule_b1c5fb2e22f5_33 (used : Nat) :
    (∃ r : Int, check_b1c5fb2e22f5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1c5fb2e22f5_33 .day 14, check_b1c5fb2e22f5_33 .day 15, check_b1c5fb2e22f5_33 .day 16, check_b1c5fb2e22f5_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第四十七条　违反本办法规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市、县人民政府城乡规划主管部门或者镇、乡人民政府责令停止建设，当事人应当自接到停止建设通知书之日起立即停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
有下列情形之一的，属于前款规定的无法采取改正措施消除影响的情形：
（一）未依法取得建设工程规划许可证，且不符合控制性详细规划的强制性内容或者超过建设用地规划条件确定的容积率、建筑高度、建筑密度的；
（二）超过建设工程规划许可证确定的建筑面积（计算容积率部分）或者建筑高度，且超出合理误差范围的；
（三）在已竣工验收的建设项目用地范围内擅自新（改、扩）建，或者利用建设项目擅自新（改、扩）建的；
（四）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻建筑的通风、采光、日照无法满足国家和省有关强制性标准的；
（五）侵占现状以及规划确定的道路、消防通道、广场、公共绿地、河湖水面、地下工程、轨道交通设施、通讯设施或者压占城市管线、永久性测量标志等公共设施、公共场所用地的；
（六）其他应当认定为无法采取改正措施消除影响的。
任一情形 · 「有下列情形之一的，属于前款规定的无法采取改正措施消除影响的情形：」
-/
def check_b1c5fb2e22f5_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b1c5fb2e22f5_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b1c5fb2e22f5_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b1c5fb2e22f5_47, and_assoc]
example : (check_b1c5fb2e22f5_47 false false false false false false, check_b1c5fb2e22f5_47 false false false false false true, check_b1c5fb2e22f5_47 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第四十八条　违反本办法规定，未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由城市、县人民政府城乡规划主管部门或者镇、乡人民政府责令停止建设，限期改正，当事人应当自接到停止建设通知书之日起立即停止建设，并在十五日内采取改正措施，消除对规划实施的影响；对逾期不改正或者无法采取改正措施消除影响的，可以责令限期拆除。
日数余量 · 「十五日内」
-/
def check_b1c5fb2e22f5_48 := remaining .day 15
theorem rule_b1c5fb2e22f5_48 (used : Nat) :
    (∃ r : Int, check_b1c5fb2e22f5_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1c5fb2e22f5_48 .day 14, check_b1c5fb2e22f5_48 .day 15, check_b1c5fb2e22f5_48 .day 16, check_b1c5fb2e22f5_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第四十九条　违反本办法规定，单位或者个人未经批准或者未按照批准内容进行临时建设的，由城市、县人民政府城乡规划主管部门发出责令停止建设通知书，当事人应当自接到停止建设通知书之日起立即停止建设，并在十五日内自行拆除；临时建设超过批准使用期限不自行拆除的，责令当事人自接到拆除通知书之日起十五日内自行拆除。在十五日内不自行拆除的，可以并处临时建设工程造价的百分之三十以上一倍以下的罚款。
日数余量 · 「自接到拆除通知书之日起十五日内」
-/
def check_b1c5fb2e22f5_49 := remaining .day 15
theorem rule_b1c5fb2e22f5_49 (used : Nat) :
    (∃ r : Int, check_b1c5fb2e22f5_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1c5fb2e22f5_49 .day 14, check_b1c5fb2e22f5_49 .day 15, check_b1c5fb2e22f5_49 .day 16, check_b1c5fb2e22f5_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文
第二十八条　本办法自2025年10月1日起施行。
施行日 · 「本办法自2025年10月1日起施行。」
-/
def check_e1ec24e0b964_28 := reached 20251001
theorem rule_e1ec24e0b964_28 (d : Nat) (h : check_e1ec24e0b964_28 d) (later : Nat) (le : d ≤ later) :
    check_e1ec24e0b964_28 later := reached_later h le
example : ¬ check_e1ec24e0b964_28 20250930 ∧ check_e1ec24e0b964_28 20251001 := by
  unfold check_e1ec24e0b964_28 reached
  decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文
第二十八条　职业中介机构应当诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示从业人员姓名、照片等信息，公布投诉举报电话，建立服务台账，记录服务对象、服务过程、服务结果和收费情况。
职业中介机构不得有下列行为：
(一)欺诈求职者；
(二)提供虚假就业信息；
(三)将求职者介绍到无合法证照的用人单位就业；
(四)扣押求职者的身份证件或者向求职者收取押金；
(五)介绍无职业资格证书的劳动者从事国家规定的特殊工种工作；
(六)法律法规禁止的其他行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_af64e3cfc67c_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_af64e3cfc67c_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_af64e3cfc67c_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_af64e3cfc67c_28, and_assoc]
example : (check_af64e3cfc67c_28 false false false false false false, check_af64e3cfc67c_28 false false false false false true, check_af64e3cfc67c_28 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文
第四十二条　违反本办法第二十七条第三款规定，未经许可和登记，擅自从事职业中介活动的，由县级以上人民政府人力资源和社会保障行政部门或者其他主管部门依法予以关闭；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_af64e3cfc67c_42 := inBand 1000000 5000000
theorem rule_af64e3cfc67c_42 (fen : Nat) :
    check_af64e3cfc67c_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_af64e3cfc67c_42 999999, check_af64e3cfc67c_42 1000000, check_af64e3cfc67c_42 5000000, check_af64e3cfc67c_42 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文
第二十三条　归侨、侨眷有下列行为之一的，由县级以上人民政府给予表彰和奖励：
（一）在引进资金、技术、人才、智力成果、设备等方面有突出贡献的；
（二）在商品出口、劳务输出及对外联络工作中有突出贡献的；
（三）在科技、文化交流和兴办教育、文化、卫生、养老等公益事业方面有突出贡献的；
（四）有其他突出贡献的。
任一情形 · 「归侨、侨眷有下列行为之一的，由县级以上人民政府给予表彰和奖励：」
-/
def check_b1fc0502039e_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b1fc0502039e_23 (x1 x2 x3 x4 : Bool) :
    check_b1fc0502039e_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b1fc0502039e_23, and_assoc]
example : (check_b1fc0502039e_23 false false false false, check_b1fc0502039e_23 false false false true, check_b1fc0502039e_23 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国慈善法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6c636190ff9
原文
第十条　本规定自2022年1月1日起施行。
施行日 · 「本规定自2022年1月1日起施行。」
-/
def check_6cf3778b243e_10 := reached 20220101
theorem rule_6cf3778b243e_10 (d : Nat) (h : check_6cf3778b243e_10 d) (later : Nat) (le : d ≤ later) :
    check_6cf3778b243e_10 later := reached_later h le
example : ¬ check_6cf3778b243e_10 20211231 ∧ check_6cf3778b243e_10 20220101 := by
  unfold check_6cf3778b243e_10 reached
  decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第十五条　工程建设项目招标应当具备下列条件：
（一）可行性研究报告或者初步设计已获批准，建设用地征用手续已经办妥；
（二）有相应资金或者资金来源已经落实；
（三）有满足需要的技术资料。
全部条件 · 「工程建设项目招标应当具备下列条件：」
-/
def check_4067b4996b07_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_4067b4996b07_15 (x1 x2 x3 : Bool) :
    check_4067b4996b07_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_4067b4996b07_15, and_assoc]
example : (check_4067b4996b07_15 true true true, check_4067b4996b07_15 true true false, check_4067b4996b07_15 false true true) =
    (true, false, false) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第三十条　有下列情形之一的，不得担任评标委员会成员：
（一）投标人或者投标人主要负责人的近亲属；
（二）项目主管部门或者行政监督部门的人员；
（三）与投标人有经济利益关系，可能影响对投标公正评审的；
（四）在招标、评标活动中从事违法行为而受过处罚的。
任一情形 · 「有下列情形之一的，不得担任评标委员会成员：」
-/
def check_4067b4996b07_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4067b4996b07_30 (x1 x2 x3 x4 : Bool) :
    check_4067b4996b07_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4067b4996b07_30, and_assoc]
example : (check_4067b4996b07_30 false false false false, check_4067b4996b07_30 false false false true, check_4067b4996b07_30 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第三十三条　评标和定标应当在开标后三十日内完成，不能按期完成的，招标人应当通知所有投标人延长期限。投标人拒绝延长的，有权收回投标保证金。因延长期限造成投标人损失的，招标人应当给予补偿，但因不可抗力需延长的除外。
日数余量 · 「三十日内」
-/
def check_4067b4996b07_33 := remaining .day 30
theorem rule_4067b4996b07_33 (used : Nat) :
    (∃ r : Int, check_4067b4996b07_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4067b4996b07_33 .day 29, check_4067b4996b07_33 .day 30, check_4067b4996b07_33 .day 31, check_4067b4996b07_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第三十九条　投标人或者其他利害关系人认为招标投标活动不符合《中华人民共和国招标投标法》和本办法有关规定的，有权向招标人提出异议，或者向有关行政监督部门及其他有关国家机关投诉，有关单位应当在受理投诉之日起三十日内调查处理并答复投诉人。
日数余量 · 「三十日内」
-/
def check_4067b4996b07_39 := remaining .day 30
theorem rule_4067b4996b07_39 (used : Nat) :
    (∃ r : Int, check_4067b4996b07_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4067b4996b07_39 .day 29, check_4067b4996b07_39 .day 30, check_4067b4996b07_39 .day 31, check_4067b4996b07_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文
第三十七条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_b35fcc6b4aaa_37 := reached 20240701
theorem rule_b35fcc6b4aaa_37 (d : Nat) (h : check_b35fcc6b4aaa_37 d) (later : Nat) (le : d ≤ later) :
    check_b35fcc6b4aaa_37 later := reached_later h le
example : ¬ check_b35fcc6b4aaa_37 20240630 ∧ check_b35fcc6b4aaa_37 20240701 := by
  unfold check_b35fcc6b4aaa_37 reached
  decide

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文
第四十一条　违反本办法规定，有下列行为之一的，由任免机关或者监察机关按照管理权限，依法给予行政处分：
（一）拒不接收残疾学生入学或者在国家规定的录取要求以外附加条件限制残疾学生就学的；
（二）拒不按照规定安排残疾人就业的；
（三）未按照规定为残疾人缴纳各项社会保险费的；
（四）违反法律、法规规定解除或者终止与残疾职工签订的劳动合同的；
（五）出具虚假残疾评定证明的；
（六）拒不执行残疾人优惠政策的。
任一情形 · 「违反本办法规定，有下列行为之一的，由任免机关或者监察机关按照管理权限，依法给予行政处分：」
-/
def check_8ff6bb81b949_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8ff6bb81b949_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8ff6bb81b949_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8ff6bb81b949_41, and_assoc]
example : (check_8ff6bb81b949_41 false false false false false false, check_8ff6bb81b949_41 false false false false false true, check_8ff6bb81b949_41 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文
第二十九条　当事人要求进行母婴保健医学技术鉴定，应当在收到婚前医学检查、遗传病诊断或者产前诊断结果之日起十五日内，向当地母婴保健医学技术鉴定组织提交书面申请和有关材料。母婴保健医学技术鉴定组织应当在收到鉴定申请之日起三十日内作出鉴定结论；如有特殊情况，需要延长鉴定时间的，延长时间不得超过六十日，并及时告知当事人。
日数余量 · 「十五日内」
-/
def check_d836c11ece02_29 := remaining .day 15
theorem rule_d836c11ece02_29 (used : Nat) :
    (∃ r : Int, check_d836c11ece02_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d836c11ece02_29 .day 14, check_d836c11ece02_29 .day 15, check_d836c11ece02_29 .day 16, check_d836c11ece02_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文
第三十条　当事人对鉴定结论有异议的，可以在收到鉴定结论之日起十五日内，向上一级母婴保健医学技术鉴定组织申请重新鉴定。上一级母婴保健医学技术鉴定组织应当在收到书面申请之日起三十日内作出鉴定结论。
省母婴保健医学技术鉴定组织的鉴定为最终鉴定。
日数余量 · 「十五日内」
-/
def check_d836c11ece02_30 := remaining .day 15
theorem rule_d836c11ece02_30 (used : Nat) :
    (∃ r : Int, check_d836c11ece02_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d836c11ece02_30 .day 14, check_d836c11ece02_30 .day 15, check_d836c11ece02_30 .day 16, check_d836c11ece02_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文
第二十六条　违反本办法第七条规定，由有关气象主管机构按照下列规定进行处理：
（一）在气象探测环境保护范围内从事砌墙、堆物、植树、种植高秆作物、焚烧等行为，影响气象探测的，责令改正；拒不改正、情节严重的，可以处五十元以上、一千元以下罚款；
（二）在气象探测环境保护范围内爆破、采石、烧窑的，责令停止违法行为，限期排除妨碍、恢复原状，可以并处三百元以上、三千元以下罚款；
（三）在气象探测环境保护范围内从事冶炼、化工、设置影响气象探测设施工作效能的高频电磁辐射装置的，责令停止违法行为，限期排除妨碍、恢复原状，可以并处五千元以上、五万元以下罚款。
罚款区间 · 「五十元以上、一千元以下罚款」
-/
def check_33a8cb61dc35_26 := inBand 5000 100000
theorem rule_33a8cb61dc35_26 (fen : Nat) :
    check_33a8cb61dc35_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_33a8cb61dc35_26 4999, check_33a8cb61dc35_26 5000, check_33a8cb61dc35_26 100000, check_33a8cb61dc35_26 100001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文
第二十七条　违反本办法第十条第二款规定，侵占、损毁或者擅自移动气象设施的，由有关气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处一千元以上、一万元以下罚款；情节严重的，处一万元以上、五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上、一万元以下罚款」
-/
def check_33a8cb61dc35_27 := inBand 100000 1000000
theorem rule_33a8cb61dc35_27 (fen : Nat) :
    check_33a8cb61dc35_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_33a8cb61dc35_27 99999, check_33a8cb61dc35_27 100000, check_33a8cb61dc35_27 1000000, check_33a8cb61dc35_27 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文
第三十一条　违反本办法第十九条规定的，由县级以上人民政府水行政主管部门按照下列规定进行处理：
(一)从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动的，责令停止违法行为、采取补救措施，对在水工程保护范围内的可以并处一万元以上二万元以下罚款，对在水工程管理范围内的可以并处二万元以上三万元以下罚款，对在大坝、堤防上的可以并处三万元以上五万元以下罚款。
(二)从事影响水工程运行和危害水工程安全的建房、开渠、倾倒垃圾渣土等活动的，责令停止违法行为、采取补救措施，对在水工程管理范围内的可以并处五百元以上三千元以下罚款，对在大坝、堤防上的可以并处一千元以上五千元以下罚款。
(三)在大坝、堤防上从事垦殖、铲草、设立墟场等活动的，责令停止违法行为，给予警告；情节严重的，可以并处五十元以上二百元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_85db4955626b_31 := inBand 1000000 2000000
theorem rule_85db4955626b_31 (fen : Nat) :
    check_85db4955626b_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_85db4955626b_31 999999, check_85db4955626b_31 1000000, check_85db4955626b_31 2000000, check_85db4955626b_31 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文
第三十二条　违反本办法第二十一条规定，采砂的单位和个人未按照防洪和通航安全的需要及时清理尾堆、平整河道的，由县级以上人民政府水行政主管部门责令限期清理，恢复原状；逾期不清理的，由县级以上人民政府水行政主管部门强制清理，所需费用由采砂的单位和个人承担，并处一万元以上二万元以下罚款；情节严重的，并处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_85db4955626b_32 := inBand 1000000 2000000
theorem rule_85db4955626b_32 (fen : Nat) :
    check_85db4955626b_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_85db4955626b_32 999999, check_85db4955626b_32 1000000, check_85db4955626b_32 2000000, check_85db4955626b_32 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文
第三十三条　违反本办法第二十八条第二款的规定填埋山塘的，由县级人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；拒不恢复原状或者采取其他补救措施的，由县级人民政府水行政主管部门强制恢复原状或者采取其他补救措施，所需费用由违法者承担；情节严重、对生产生活等造成严重危害的，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_85db4955626b_33 := inBand 1000000 3000000
theorem rule_85db4955626b_33 (fen : Nat) :
    check_85db4955626b_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_85db4955626b_33 999999, check_85db4955626b_33 1000000, check_85db4955626b_33 3000000, check_85db4955626b_33 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十条　住房和城乡建设部门、消防救援机构、公安派出所的工作人员有下列行为之一的，依法给予行政处分：
（一）对不符合消防安全要求的消防设计文件、建设工程、场所准予审查合格、消防验收合格、消防安全检查合格的；
（二）无故拖延消防设计审查、消防验收、消防安全检查，不在法定期限内履行职责的；
（三）发现火灾隐患不及时通知有关单位或者个人整改的；
（四）利用职权为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位的；
（五）将消防车、消防艇以及消防器材、装备、设施用于与消防、应急救援无关的事项的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「住房和城乡建设部门、消防救援机构、公安派出所的工作人员有下列行为之一的，依法给予行政处分：」
-/
def check_043552042f00_60 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_043552042f00_60 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_043552042f00_60 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_043552042f00_60, and_assoc]
example : (check_043552042f00_60 false false false false false false, check_043552042f00_60 false false false false false true, check_043552042f00_60 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十一条　违反本办法第二十二条第二款、第二十四条第一款规定，建设单位要求设计、施工、工程监理等单位降低建设工程消防设计、施工质量，或者设计、施工单位擅自修改经住房和城乡建设部门审查合格或者受理备案的建设工程消防设计文件，违反消防技术标准强制性要求，降低消防施工质量的，由住房和城乡建设部门责令改正或者停止施工，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；情节特别严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_043552042f00_61 := inBand 1000000 3000000
theorem rule_043552042f00_61 (fen : Nat) :
    check_043552042f00_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_043552042f00_61 999999, check_043552042f00_61 1000000, check_043552042f00_61 3000000, check_043552042f00_61 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十二条　违反本办法第二十三条第一款规定，对依法应当经住房和城乡建设部门进行消防设计审查的建设工程，未经依法审查或者审查不合格，擅自施工的；或者对依法应当进行消防验收的建设工程，未经消防验收或者验收不合格，擅自投入使用的，由住房和城乡建设部门责令停止施工、使用，处三万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；情节特别严重的，处二十万元以上三十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_043552042f00_62 := inBand 3000000 10000000
theorem rule_043552042f00_62 (fen : Nat) :
    check_043552042f00_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_043552042f00_62 2999999, check_043552042f00_62 3000000, check_043552042f00_62 10000000, check_043552042f00_62 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十三条　违反本办法第二十五条第二款规定，施工单位未在施工现场设置临时消防车通道、配备必要的消防器材，未设置临时消防水源或者消防给水设施满足施工现场火灾扑救的消防供水要求的，由消防救援机构责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；情节特别严重的，处三万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_043552042f00_63 := inBand 500000 1000000
theorem rule_043552042f00_63 (fen : Nat) :
    check_043552042f00_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_043552042f00_63 499999, check_043552042f00_63 500000, check_043552042f00_63 1000000, check_043552042f00_63 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十四条　违反本办法第三十条规定，公众聚集场所未配置消防设施、器材或者配置的消防设施、器材未保持完好有效的，由消防救援机构责令改正，处一万元以上五万元以下罚款。
违反本办法第三十三条规定，公共交通工具和学校、幼儿园专门用于接送学生、幼儿的车辆未配置消防设施、器材或者配置的消防设施、器材未保持完好有效的，由消防救援机构责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_043552042f00_64 := inBand 1000000 5000000
theorem rule_043552042f00_64 (fen : Nat) :
    check_043552042f00_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_043552042f00_64 999999, check_043552042f00_64 1000000, check_043552042f00_64 5000000, check_043552042f00_64 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文
第三十五条　违反本办法规定的，由有管辖权的港口管理机构按照下列规定予以处理：
（一）违反本办法第九条、第十三条第一款规定，未经许可使用港口岸线或者擅自变更港口岸线的使用权人、用途或者范围的，责令限期改正；对违法建筑物，责令限期拆除、恢复原状；逾期未拆除的，申请人民法院强制拆除，可以处五千元以上三万元以下罚款；
（二）违反本办法第十八条规定，在规划港区内建设影响港口规划实施的永久性建筑物、构筑物的，责令限期拆除，恢复原状；逾期未拆除的，申请人民法院强制拆除，可以处一万元以上五万元以下罚款；
（三）违反本办法第二十一条第二款规定，港口经营人变更企业法定代表人、经营范围不向原许可机关办理变更登记手续的，责令限期改正。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_45418695b22d_35 := inBand 500000 3000000
theorem rule_45418695b22d_35 (fen : Nat) :
    check_45418695b22d_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_45418695b22d_35 499999, check_45418695b22d_35 500000, check_45418695b22d_35 3000000, check_45418695b22d_35 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文
第二十二条　有下列情形之一的单位和个人，由人民政府及其有关部门给予表彰、奖励：
(一)在矿山安全生产、管理或者安全监督工作中成绩显著的；
(二)防止矿山事故或者参加矿山事故抢险救护有功的；
(三)研究和推广矿山安全科学技术取得显著成绩的；
(四)提出矿山安全生产合理化建议，效果显著的。
任一情形 · 「有下列情形之一的单位和个人，由人民政府及其有关部门给予表彰、奖励：」
-/
def check_fd41d37ee818_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fd41d37ee818_22 (x1 x2 x3 x4 : Bool) :
    check_fd41d37ee818_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fd41d37ee818_22, and_assoc]
example : (check_fd41d37ee818_22 false false false false, check_fd41d37ee818_22 false false false true, check_fd41d37ee818_22 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文
第三十三条　有下列情形之一的，不再实行动态管控，被解除动态管控的人员可以要求公安机关出具解除动态管控的相应证明：
(一)吸毒未成瘾人员纳入动态管控后满三年未发现有复吸行为的；
(二)自愿戒毒结束后满三年未发现有复吸行为的；
(三)社区戒毒、社区康复人员和戒毒康复人员自执行之日起满三年未发现有复吸行为的；
(四)强制隔离戒毒人员解除强制隔离戒毒后满三年未发现有复吸行为的。
任一情形 · 「有下列情形之一的，不再实行动态管控，被解除动态管控的人员可以要求公安机关出具解除动态管控的相应证明：」
-/
def check_796b1feae33f_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_796b1feae33f_33 (x1 x2 x3 x4 : Bool) :
    check_796b1feae33f_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_796b1feae33f_33, and_assoc]
example : (check_796b1feae33f_33 false false false false, check_796b1feae33f_33 false false false true, check_796b1feae33f_33 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文
第四十六条　本办法自2015年3月1日起施行。
施行日 · 「本办法自2015年3月1日起施行。」
-/
def check_796b1feae33f_46 := reached 20150301
theorem rule_796b1feae33f_46 (d : Nat) (h : check_796b1feae33f_46 d) (later : Nat) (le : d ≤ later) :
    check_796b1feae33f_46 later := reached_later h le
example : ¬ check_796b1feae33f_46 20150228 ∧ check_796b1feae33f_46 20150301 := by
  unfold check_796b1feae33f_46 reached
  decide

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文
第四十四条　在突发事件应对工作中，县级以上人民政府及其有关部门、乡镇人民政府、街道办事处违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
(一)未按照规定制定应急预案的；
(二)未对不符合突发事件应对需要的建筑物、构筑物和其他设施、设备采取必要的防范措施、制定改造方案的；
(三)未对危险源、危险区域进行调查登记、动态管理和定期检查、监控的；
(四)未按照规定建立应急救援队伍或者组织开展应急演练的；
(五)未按照规定报告突发事件信息的；
(六)未在突发事件可能发生或者已经发生期间实行二十四小时值班的；
(七)其他违反本办法应当给予处分的行为。
任一情形 · 「在突发事件应对工作中，县级以上人民政府及其有关部门、乡镇人民政府、街道办事处违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_29affa43c86a_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_29affa43c86a_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_29affa43c86a_44 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_29affa43c86a_44, and_assoc]
example : (check_29affa43c86a_44 false false false false false false false, check_29affa43c86a_44 false false false false false false true, check_29affa43c86a_44 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文
第十一条　本办法自2023年9月1日起施行。
施行日 · 「本办法自2023年9月1日起施行。」
-/
def check_d16895b023b7_11 := reached 20230901
theorem rule_d16895b023b7_11 (d : Nat) (h : check_d16895b023b7_11 d) (later : Nat) (le : d ≤ later) :
    check_d16895b023b7_11 later := reached_later h le
example : ¬ check_d16895b023b7_11 20230831 ∧ check_d16895b023b7_11 20230901 := by
  unfold check_d16895b023b7_11 reached
  decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第四十二条　公安机关交通管理部门在处理交通事故时，根据需要可以扣留交通事故当事人的机动车驾驶证，并出具凭证；除依法给予暂扣或者吊销机动车驾驶证的处罚外，应当在十日内返还。
因处理交通事故需要检验、鉴定、评估，属公安机关交通管理部门职责的，不得向当事人收取费用；确需由社会中介机构实施的，其费用由事故当事人按照过错大小承担。
对不符合机动车注册登记条件的电动车，根据车辆结构特征，按照车辆长度、乘坐人数、总质量、驱动电机功率、最大设计车速等参数确定车辆类型。
日数余量 · 「十日内」
-/
def check_bd2f37a387fe_42 := remaining .day 10
theorem rule_bd2f37a387fe_42 (used : Nat) :
    (∃ r : Int, check_bd2f37a387fe_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bd2f37a387fe_42 .day 9, check_bd2f37a387fe_42 .day 10, check_bd2f37a387fe_42 .day 11, check_bd2f37a387fe_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第四十六条　现场发现的道路交通违法行为，需要适用一般程序进行处理的，公安机关交通管理部门应当制发违法行为处理通知书。当事人应当在收到违法行为处理通知书后十五日内接受调查、处理。
当事人逾期未接受调查、处理，且违法事实清楚、证据确凿的，公安机关交通管理部门应当按照备案信息中的联系方式，通过移动互联网应用程序、手机短信或者邮寄等方式告知当事人拟作出的行政处罚决定的事实、理由、依据以及依法享有的权利。当事人未在告知后三十日内接受处理的，可以采取公告方式告知拟作出的行政处罚决定的事实、理由、依据、依法享有的权利以及公告期届满后将依法作出行政处罚决定。公告期为七日。当事人公告期满未提出申辩的，公安机关交通管理部门可以依法作出行政处罚决定。
日数余量 · 「十五日内」
-/
def check_bd2f37a387fe_46 := remaining .day 15
theorem rule_bd2f37a387fe_46 (used : Nat) :
    (∃ r : Int, check_bd2f37a387fe_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bd2f37a387fe_46 .day 14, check_bd2f37a387fe_46 .day 15, check_bd2f37a387fe_46 .day 16, check_bd2f37a387fe_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第四十七条　有下列情形之一的，相关信息纳入公共信用信息服务平台：
（一）实施严重道路交通违法行为，依法被处以吊销机动车驾驶证、拘留等行政处罚的；
（二）替代他人记分或者介绍替代记分，并从中牟取经济利益的；
（三）发生交通事故后逃逸的；
（四）一年内有五次以上道路交通违法行为逾期不履行行政处罚决定的。
任一情形 · 「有下列情形之一的，相关信息纳入公共信用信息服务平台：」
-/
def check_bd2f37a387fe_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bd2f37a387fe_47 (x1 x2 x3 x4 : Bool) :
    check_bd2f37a387fe_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bd2f37a387fe_47, and_assoc]
example : (check_bd2f37a387fe_47 false false false false, check_bd2f37a387fe_47 false false false true, check_bd2f37a387fe_47 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第四十八条　行人、乘车人违反法律、法规关于道路通行规定的，视情节处十元以上二十元以下罚款。
非机动车驾驶人违反法律、法规关于道路通行规定的，视情节处二十元以上五十元以下罚款。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_bd2f37a387fe_48 := inBand 1000 2000
theorem rule_bd2f37a387fe_48 (fen : Nat) :
    check_bd2f37a387fe_48 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_bd2f37a387fe_48 999, check_bd2f37a387fe_48 1000, check_bd2f37a387fe_48 2000, check_bd2f37a387fe_48 2001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第四十九条　驾驶机动车有下列行为之一的，处五十元罚款：
（一）未按照规定使用安全带的；
（二）驾驶摩托车未按照规定使用安全头盔的；
（三）允许未满十二周岁未成年人乘坐副驾驶座位的；
（四）行车时车门、车厢未关好的；
（五）进出停车场或者道路停车泊位故意妨碍其他车辆或者行人正常通行的。
任一情形 · 「驾驶机动车有下列行为之一的，处五十元罚款：」
-/
def check_bd2f37a387fe_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bd2f37a387fe_49 (x1 x2 x3 x4 x5 : Bool) :
    check_bd2f37a387fe_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bd2f37a387fe_49, and_assoc]
example : (check_bd2f37a387fe_49 false false false false false, check_bd2f37a387fe_49 false false false false true, check_bd2f37a387fe_49 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十一条　机动车载人、载物有下列情形之一的，处一百元罚款：
（一）非公路客运车辆载人超过核定人数但不足百分之二十的；
（二）驾驶摩托车、拖拉机违反规定载人的；
（三）载客汽车违反规定载货的；
（四）载物违反装载要求的。
任一情形 · 「机动车载人、载物有下列情形之一的，处一百元罚款：」
-/
def check_bd2f37a387fe_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bd2f37a387fe_51 (x1 x2 x3 x4 : Bool) :
    check_bd2f37a387fe_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bd2f37a387fe_51, and_assoc]
example : (check_bd2f37a387fe_51 false false false false, check_bd2f37a387fe_51 false false false true, check_bd2f37a387fe_51 true false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十二条　驾驶机动车有下列情形之一的，处二百元罚款：
（一）驾驶安全设施不全或者机件不符合技术标准等具有安全隐患的机动车上道路行驶的；
（二）服用国家管制的精神药品或者麻醉药品影响安全驾驶仍驾驶机动车的；
（三）患有妨碍安全驾驶机动车的疾病驾驶机动车的；
（四）安装号牌违反规定的；
（五）故意遮挡或者污损机动车号牌的；
（六）改变车身颜色、更换发动机、更换车身或者车架，未办理变更登记的；
（七）客运车辆、重中型载货汽车及其挂车未按规定喷涂放大的牌号、放大牌号不清晰的；
（八）未悬挂机动车号牌或者未放置临时号牌的；
（九）未依法进行注册登记、未取得临时号牌以及未按规定进行安全技术检验上道路行驶的。
任一情形 · 「驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_bd2f37a387fe_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bd2f37a387fe_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bd2f37a387fe_52 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bd2f37a387fe_52, and_assoc]
example : (check_bd2f37a387fe_52 false false false false false false false false false, check_bd2f37a387fe_52 false false false false false false false false true, check_bd2f37a387fe_52 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十四条　驾驶机动车有下列情形之一的，处二百元罚款：
（一）拨打、接听电话、观看电视的；
（二）使用耳机、耳塞收听广播，查阅通讯信息的；
（三）下陡坡时熄火或者空档滑行的；
（四）连续驾驶超过四个小时，未停车休息或者停车休息时间少于二十分钟的；
（五）驾驶危险货物道路运输车辆、班线客车、包车客车、旅游客车或者校车，在二十四小时内累计超过八小时或者在晚十时至次日晨六时连续超过两小时的；长途客运车辆违反规定在凌晨二时至五时载客运行的；
（六）拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车、拖挂施工机具的车辆、专项作业车、带挂车的汽车、悬挂教练汽车号牌和试验用临时行驶车号牌的机动车、设计最高时速低于六十公里的机动车在城市快速路行驶的；
（七）警车、消防车、救护车、工程救险车违反规定使用警报器、标志灯具的；
（八）出租汽车违反规定在道路上停车待客的；
（九）公共汽车违反规定停车上下乘客、违反规定驶入停靠站及在停靠站待客的。
任一情形 · 「驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_bd2f37a387fe_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bd2f37a387fe_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bd2f37a387fe_54 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bd2f37a387fe_54, and_assoc]
example : (check_bd2f37a387fe_54 false false false false false false false false false, check_bd2f37a387fe_54 false false false false false false false false true, check_bd2f37a387fe_54 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十五条　遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处二百元罚款：
（一）违反规定进入路口的；
（二）违反规定在人行横道或者网状线区域内停车等候的；
（三）借道超车的；
（四）占用对面车道的；
（五）穿插等候车辆的；
（六）进入非机动车道、人行道行驶的。
任一情形 · 「遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_bd2f37a387fe_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bd2f37a387fe_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bd2f37a387fe_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bd2f37a387fe_55, and_assoc]
example : (check_bd2f37a387fe_55 false false false false false false, check_bd2f37a387fe_55 false false false false false true, check_bd2f37a387fe_55 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十六条　驾驶机动车发生故障或者事故，有下列情形之一的，处二百元罚款：
（一）不按照规定开启危险报警闪光灯的；
（二）不按照规定设置警告标志的；
（三）夜间不开启示廓灯和后位灯的；
（四）机动车发生故障后尚能移动，不移至不妨碍交通地点的；
（五）未组织车上人员转移到安全地点的。
任一情形 · 「驾驶机动车发生故障或者事故，有下列情形之一的，处二百元罚款：」
-/
def check_bd2f37a387fe_56 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bd2f37a387fe_56 (x1 x2 x3 x4 x5 : Bool) :
    check_bd2f37a387fe_56 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bd2f37a387fe_56, and_assoc]
example : (check_bd2f37a387fe_56 false false false false false, check_bd2f37a387fe_56 false false false false true, check_bd2f37a387fe_56 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十七条　在道路上学习驾驶未按照指定路线、时间进行或者教练车乘坐无关人员的，对教练员处二百元罚款。
在实习期内驾驶禁止驾驶的机动车或者未按照规定在车身后部粘贴或者悬挂统一式样的实习标志的，对驾驶人处二百元罚款。
饮酒后进行随车实操教学的，对教练员处一千元以上二千元以下罚款，并处暂扣六个月机动车驾驶证；情节严重的，并处吊销机动车驾驶证。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_bd2f37a387fe_57 := inBand 100000 200000
theorem rule_bd2f37a387fe_57 (fen : Nat) :
    check_bd2f37a387fe_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_bd2f37a387fe_57 99999, check_bd2f37a387fe_57 100000, check_bd2f37a387fe_57 200000, check_bd2f37a387fe_57 200001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十九条　机动车驾驶证被暂扣期间驾驶机动车的，处五百元罚款；属营运载客汽车的，处一千元罚款；属摩托车的，处二百元罚款。
机动车驾驶证被吊销后驾驶机动车的，处八百元罚款；属营运载客汽车的，处一千五百元罚款；属摩托车的，处二百元以上四百元以下罚款。
未取得机动车驾驶证驾驶机动车的，处一千元罚款；属营运载客汽车的，处二千元罚款；属摩托车的，处二百元以上五百元以下罚款。
将机动车交由未取得机动车驾驶证或者机动车驾驶证被暂扣、被吊销的人驾驶的，分别按照前款规定处罚。
罚款区间 · 「二百元以上四百元以下罚款」
-/
def check_bd2f37a387fe_59 := inBand 20000 40000
theorem rule_bd2f37a387fe_59 (fen : Nat) :
    check_bd2f37a387fe_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 20000 :=
  offset_iff 20000 40000 fen (by decide)
example : (check_bd2f37a387fe_59 19999, check_bd2f37a387fe_59 20000, check_bd2f37a387fe_59 40000, check_bd2f37a387fe_59 40001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第六十五条　公安、交通运输、住房和城乡建设等有关职能部门或者其他单位的工作人员在道路交通安全管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定的条件、程序作出审批决定或者发放牌证、许可证的；
（二）没有按照规定实施安全检查的；
（三）对违法行为只处罚不纠正的；
（四）新建、改建、扩建道路，未按照国家标准同步设计、同步建设交通安全设施或者未经验收或者验收不合格交付使用的；
（五）贯彻执行道路交通安全管理法律、法规和交通安全责任制工作不力，造成严重后果的；
（六）对存在的交通安全隐患，没有及时报告或者未及时整改或者整改不力的；
（七）接到发生交通事故的报告后不及时出警，或者因处置不当、组织抢救不及时，导致事故后果扩大的；
（八）发生重特大交通事故后，未按照规定的程序和时限上报，或者故意隐瞒不报、拖延报告的；
（九）阻碍、干涉交通事故调查处理或者提供虚假证明的；
（十）其他不按照规定履行职责或者失职、渎职的行为。
任一情形 · 「公安、交通运输、住房和城乡建设等有关职能部门或者其他单位的工作人员在道路交通安全管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_bd2f37a387fe_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_bd2f37a387fe_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_bd2f37a387fe_65 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_bd2f37a387fe_65, and_assoc]
example : (check_bd2f37a387fe_65 false false false false false false false false false false, check_bd2f37a387fe_65 false false false false false false false false false true, check_bd2f37a387fe_65 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文
第二十七条　本办法自2016年7月1日起施行。
施行日 · 「本办法自2016年7月1日起施行。」
-/
def check_026da5afed9f_27 := reached 20160701
theorem rule_026da5afed9f_27 (d : Nat) (h : check_026da5afed9f_27 d) (later : Nat) (le : d ≤ later) :
    check_026da5afed9f_27 later := reached_later h le
example : ¬ check_026da5afed9f_27 20160630 ∧ check_026da5afed9f_27 20160701 := by
  unfold check_026da5afed9f_27 reached
  decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文
第二十一条　违反本条例第六条规定，超出实验动物许可证范围从事实验动物工作或者涂改、倒卖、出租、出借以及以其他形式非法转让实验动物许可证的，由县级以上人民政府科学技术主管部门责令改正，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；违法所得在一万元以上的，可以并处违法所得五倍以上十倍以下罚款；情节严重的，由省人民政府科学技术主管部门吊销实验动物许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6541e4dba106_21 := inBand 1000000 5000000
theorem rule_6541e4dba106_21 (fen : Nat) :
    check_6541e4dba106_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6541e4dba106_21 999999, check_6541e4dba106_21 1000000, check_6541e4dba106_21 5000000, check_6541e4dba106_21 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文
第二十二条　违反本条例第十二条第三款规定，将使用后的实验动物或者组织器官流入市场的，由县级以上人民政府科学技术主管部门责令改正，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；违法所得在一万元以上的，可以并处违法所得五倍以上十倍以下罚款；情节严重的，由省人民政府科学技术主管部门吊销实验动物许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6541e4dba106_22 := inBand 1000000 5000000
theorem rule_6541e4dba106_22 (fen : Nat) :
    check_6541e4dba106_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6541e4dba106_22 999999, check_6541e4dba106_22 1000000, check_6541e4dba106_22 5000000, check_6541e4dba106_22 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_6541e4dba106_24 := reached 20250101
theorem rule_6541e4dba106_24 (d : Nat) (h : check_6541e4dba106_24 d) (later : Nat) (le : d ≤ later) :
    check_6541e4dba106_24 later := reached_later h le
example : ¬ check_6541e4dba106_24 20241231 ∧ check_6541e4dba106_24 20250101 := by
  unfold check_6541e4dba106_24 reached
  decide

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文
第三十条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_1a7c0d9fe3ff_30 := reached 20210301
theorem rule_1a7c0d9fe3ff_30 (d : Nat) (h : check_1a7c0d9fe3ff_30 d) (later : Nat) (le : d ≤ later) :
    check_1a7c0d9fe3ff_30 later := reached_later h le
example : ¬ check_1a7c0d9fe3ff_30 20210228 ∧ check_1a7c0d9fe3ff_30 20210301 := by
  unfold check_1a7c0d9fe3ff_30 reached
  decide

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文
第二十三条　国家工作人员在小型农田水利工作中有下列行为之一的，依法给予处分：
（一）擅自调整、修改小型农田水利规划或者违反小型农田水利规划从事工程建设的；
（二）侵占、挪用、截留小型农田水利资金的；
（三）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「国家工作人员在小型农田水利工作中有下列行为之一的，依法给予处分：」
-/
def check_1dfa1eef3b32_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1dfa1eef3b32_23 (x1 x2 x3 : Bool) :
    check_1dfa1eef3b32_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1dfa1eef3b32_23, and_assoc]
example : (check_1dfa1eef3b32_23 false false false, check_1dfa1eef3b32_23 false false true, check_1dfa1eef3b32_23 true false false) =
    (false, true, true) := by decide

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文
第十七条　房屋使用安全责任人违反本规定第七条，未依法委托房屋安全鉴定机构进行安全鉴定的，由县级人民政府住房城乡建设主管部门或者乡镇人民政府处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_908427f30307_17 := inBand 500000 1000000
theorem rule_908427f30307_17 (fen : Nat) :
    check_908427f30307_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_908427f30307_17 499999, check_908427f30307_17 500000, check_908427f30307_17 1000000, check_908427f30307_17 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文
第十八条　房屋安全鉴定机构违反本规定第八条第三款，出具虚假鉴定报告的，由县级以上人民政府住房城乡建设主管部门责令改正，处十万元以上三十万元以下罚款；情节严重的，处三十万元以上五十万元以下罚款；有违法所得的，没收违法所得。房屋安全鉴定机构和负有责任的鉴定人员在房屋安全鉴定活动中，违反国家、省有关禁止性规定，三年内不得从事房屋安全鉴定活动。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_908427f30307_18 := inBand 10000000 30000000
theorem rule_908427f30307_18 (fen : Nat) :
    check_908427f30307_18 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_908427f30307_18 9999999, check_908427f30307_18 10000000, check_908427f30307_18 30000000, check_908427f30307_18 30000001) =
    (false, true, true, false) := by decide

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文
第十九条　房屋使用安全责任人违反本规定第十条第一款第一项规定的，由县级人民政府有关主管部门或者乡镇人民政府责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_908427f30307_19 := inBand 500000 5000000
theorem rule_908427f30307_19 (fen : Nat) :
    check_908427f30307_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_908427f30307_19 499999, check_908427f30307_19 500000, check_908427f30307_19 5000000, check_908427f30307_19 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文
第十八条　在崀山风景名胜区一级、二级保护区内，除禁止第十六条、第十七条规定的行为外，还禁止下列行为：
（一）砍柴、铲草皮、放牧；
（二）采集野生药材和幼苗、种子等林副产品；
（三）野外生火、烧灰、烧田埂；
（四）燃放孔明灯等带有明火的空中飘移物，在非指定地点吸烟、烧香点烛、燃放烟花爆竹；
（五）擅自张贴广告。
禁止行为 · 「在崀山风景名胜区一级、二级保护区内，除禁止第十六条、第十七条规定的行为外，还禁止下列行为：」
-/
def check_a7a7aa1d3ac1_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a7a7aa1d3ac1_18 (x1 x2 x3 x4 x5 : Bool) :
    check_a7a7aa1d3ac1_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a7a7aa1d3ac1_18, and_assoc]
example : (check_a7a7aa1d3ac1_18 false false false false false, check_a7a7aa1d3ac1_18 false false false false true, check_a7a7aa1d3ac1_18 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文
第三十二条　违反本条例规定，在崀山风景名胜区内，设立造纸、制革、化工、冶炼、印染、炼油、电镀、酿造、制药和其他污染环境的企业的，由崀山风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上、一百万元以下罚款。
罚款区间 · 「五十万元以上、一百万元以下罚款」
-/
def check_a7a7aa1d3ac1_32 := inBand 50000000 100000000
theorem rule_a7a7aa1d3ac1_32 (fen : Nat) :
    check_a7a7aa1d3ac1_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_a7a7aa1d3ac1_32 49999999, check_a7a7aa1d3ac1_32 50000000, check_a7a7aa1d3ac1_32 100000000, check_a7a7aa1d3ac1_32 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文
第三十三条　违反本条例第十七条第（二）、（三）、（四）项规定，破坏景观、植被、地形地貌的，由崀山风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上、一万元以下罚款；开山、采石的，并处五十万元以上、一百万元以下罚款。
对在一级、二级保护区内违反本条例第十七条第（二）、（三）、（四）项规定的，从重处罚。
罚款区间 · 「一千元以上、一万元以下罚款」
-/
def check_a7a7aa1d3ac1_33 := inBand 100000 1000000
theorem rule_a7a7aa1d3ac1_33 (fen : Nat) :
    check_a7a7aa1d3ac1_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a7a7aa1d3ac1_33 99999, check_a7a7aa1d3ac1_33 100000, check_a7a7aa1d3ac1_33 1000000, check_a7a7aa1d3ac1_33 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文
第三十四条　违反本条例第十八条第（一）、（二）、（三）、（四）项规定，破坏景观、植被、地形地貌的，由崀山风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施。其中违反第（三）、（四）项规定的，没收违法所得，并处一千元以上、一万元以下罚款。
罚款区间 · 「一千元以上、一万元以下罚款」
-/
def check_a7a7aa1d3ac1_34 := inBand 100000 1000000
theorem rule_a7a7aa1d3ac1_34 (fen : Nat) :
    check_a7a7aa1d3ac1_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a7a7aa1d3ac1_34 99999, check_a7a7aa1d3ac1_34 100000, check_a7a7aa1d3ac1_34 1000000, check_a7a7aa1d3ac1_34 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文
第十六条　县级以上人民政府人力资源社会保障部门收到《工会劳动法律监督建议书》后，符合立案条件的，应当在五个工作日内立案；认为不符合立案条件的，应当书面说明理由。
县级以上人民政府人力资源社会保障部门应当在结案后七个工作日内将调查情况和处理结果书面告知同级总工会。
工作日数余量 · 「五个工作日内」
-/
def check_e849a244c811_16 := remaining .workday 5
theorem rule_e849a244c811_16 (used : Nat) :
    (∃ r : Int, check_e849a244c811_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e849a244c811_16 .workday 4, check_e849a244c811_16 .workday 5, check_e849a244c811_16 .workday 6, check_e849a244c811_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
