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

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文
第三十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a847682e649c_33 := reached 20240101
theorem rule_a847682e649c_33 (d : Nat) (h : check_a847682e649c_33 d) (later : Nat) (le : d ≤ later) :
    check_a847682e649c_33 later := reached_later h le
example : ¬ check_a847682e649c_33 20231231 ∧ check_a847682e649c_33 20240101 := by
  unfold check_a847682e649c_33 reached
  decide

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文
第二十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_45c98f39f27d_29 := reached 20230701
theorem rule_45c98f39f27d_29 (d : Nat) (h : check_45c98f39f27d_29 d) (later : Nat) (le : d ≤ later) :
    check_45c98f39f27d_29 later := reached_later h le
example : ¬ check_45c98f39f27d_29 20230630 ∧ check_45c98f39f27d_29 20230701 := by
  unfold check_45c98f39f27d_29 reached
  decide

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文
第十一条　文物主管部门从尚未核定公布为文物保护单位的不可移动文物中，选择具有一定历史、艺术、科学价值的文物确定为文物保护申报单位（以下简称申报单位），依法申报核定文物保护单位。
单位或者个人认为尚未核定公布为文物保护单位的不可移动文物，应当申报核定为文物保护单位的，可以向文物主管部门提出建议。
文物主管部门在确定申报单位时，应当征求文物所有人或者使用人的意见，并组织专家进行鉴定，还应当征求有关部门的意见。文物主管部门确定申报单位的时间最长不得超过三个月，并应当在申报单位确定后十个工作日内向社会公布。
工作日数余量 · 「十个工作日内」
-/
def check_6d93b3acc809_11 := remaining .workday 10
theorem rule_6d93b3acc809_11 (used : Nat) :
    (∃ r : Int, check_6d93b3acc809_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6d93b3acc809_11 .workday 9, check_6d93b3acc809_11 .workday 10, check_6d93b3acc809_11 .workday 11, check_6d93b3acc809_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文
第六十六条　地方性法规经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。公告应当载明该地方性法规的制定机关、批准机关，通过、批准和施行日期。
地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当在十个工作日内在常务委员会公报、大连人大官方网站以及《大连日报》上刊载。
在常务委员会公报上刊登的地方性法规文本为标准文本。
工作日数余量 · 「十个工作日内」
-/
def check_36c6976a8d08_66 := remaining .workday 10
theorem rule_36c6976a8d08_66 (used : Nat) :
    (∃ r : Int, check_36c6976a8d08_66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_36c6976a8d08_66 .workday 9, check_36c6976a8d08_66 .workday 10, check_36c6976a8d08_66 .workday 11, check_36c6976a8d08_66 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文
第二十条　违反本规定，有下列情形之一的，市人大常委会应当责成其限期改正或者依法撤销：
（一）对应当向市人大常委会报告的重大事项，不及时向市人大常委会报告的；
（二）对市人大常委会作出的有关重大事项的决定、决议，未在规定期限内报告执行情况的；
（三）对应当由市人大常委会讨论、决定的事项擅自作出决定的。
任一情形 · 「违反本规定，有下列情形之一的，市人大常委会应当责成其限期改正或者依法撤销：」
-/
def check_99d4e1d7223e_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_99d4e1d7223e_20 (x1 x2 x3 : Bool) :
    check_99d4e1d7223e_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_99d4e1d7223e_20, and_assoc]
example : (check_99d4e1d7223e_20 false false false, check_99d4e1d7223e_20 false false true, check_99d4e1d7223e_20 true false false) =
    (false, true, true) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第五条　新设立或者录用新职工的单位，应当自设立或者与职工签订劳动合同之日起三十日内依法办理住房公积金缴存登记和账户设立手续。
对不依法办理住房公积金缴存登记、不为本单位职工办理住房公积金账户设立手续的，可以由公积金管理中心直接办理缴存登记或者账户设立手续。
单位的名称、地址和职工情况发生变化的，应当自发生变化之日起三十日内到公积金管理中心办理变更登记。
日数余量 · 「自设立或者与职工签订劳动合同之日起三十日内」
-/
def check_13fe8609b061_5 := remaining .day 30
theorem rule_13fe8609b061_5 (used : Nat) :
    (∃ r : Int, check_13fe8609b061_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_13fe8609b061_5 .day 29, check_13fe8609b061_5 .day 30, check_13fe8609b061_5 .day 31, check_13fe8609b061_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第十四条　职工提取住房公积金账户内存储余额，应当向公积金管理中心提出申请。
公积金管理中心应当在受理申请之日起三个工作日内作出准予提取或者不准提取的决定，准予提取的，办理提取手续；不准提取的，向申请人说明理由。
工作日数余量 · 「三个工作日内」
-/
def check_13fe8609b061_14 := remaining .workday 3
theorem rule_13fe8609b061_14 (used : Nat) :
    (∃ r : Int, check_13fe8609b061_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_13fe8609b061_14 .workday 2, check_13fe8609b061_14 .workday 3, check_13fe8609b061_14 .workday 4, check_13fe8609b061_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第十六条　职工办理住房公积金贷款，应当持能够证明其符合第十五条第（一）（二）（三）（四）项条件的材料，向公积金管理中心提出申请。
公积金管理中心应当在受理申请之日起三个工作日内作出准予贷款或者不予贷款的决定，准予贷款的，办理贷款手续；不予贷款的，向申请人说明理由。
工作日数余量 · 「三个工作日内」
-/
def check_13fe8609b061_16 := remaining .workday 3
theorem rule_13fe8609b061_16 (used : Nat) :
    (∃ r : Int, check_13fe8609b061_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_13fe8609b061_16 .workday 2, check_13fe8609b061_16 .workday 3, check_13fe8609b061_16 .workday 4, check_13fe8609b061_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第二十四条　违反本规定的行为，由公积金管理中心按下列规定处理：
（一）单位不依法办理住房公积金缴存登记、不为本单位职工办理住房公积金账户设立手续、不依法缴存住房公积金或者少缴住房公积金的，按照《住房公积金管理条
例》的规定处理。
（二）单位不按规定办理名称、地址、职工情况变更登记，以及不按规定为职工办理住房公积金账户转移、封存、启封手续的，责令限期办理；逾期不办理的，处2000元以上5000元以下罚款。
（三）以欺骗手段提取本人住房公积金账户内存储余额的，责令限期退回所提款项，取消其一年至三年的住房公积金贷款资格。
（四）以欺骗手段提取他人住房公积金账户内存储余额、获得住房公积金贷款的，责令限期退回所提款项，且五年内不得提取住房公积金账户存储余额和申请住房公积金贷款。
（五）单位拒绝公积金管理中心检查，不如实反映情况或者不按要求提供有关资料的，责令改正；拒不改正的，予以通报批评。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_13fe8609b061_24 := inBand 200000 500000
theorem rule_13fe8609b061_24 (fen : Nat) :
    check_13fe8609b061_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_13fe8609b061_24 199999, check_13fe8609b061_24 200000, check_13fe8609b061_24 500000, check_13fe8609b061_24 500001) =
    (false, true, true, false) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第三十四条　新增用户用水或者用户要求增加供水量，应当向供水企业提出申请。供水企业应当自接到申请之日起五个工作日内作出答复，对不具备供水条件的，应当书面说明理由。
用户更名、销户、改变用水性质，应当到供水企业办理相关手续，供水企业应当在五个工作日内为用户办理，需要结清水费的，应当结清。
工作日数余量 · 「自接到申请之日起五个工作日内」
-/
def check_eebe28fada6e_34 := remaining .workday 5
theorem rule_eebe28fada6e_34 (used : Nat) :
    (∃ r : Int, check_eebe28fada6e_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eebe28fada6e_34 .workday 4, check_eebe28fada6e_34 .workday 5, check_eebe28fada6e_34 .workday 6, check_eebe28fada6e_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第三十七条　用户对交纳水费有异议的，可以自接到水费交纳通知书之日起十个工作日内向供水企业提出异议，供水企业应当自接到异议之日起十个工作日内进行核实并书面答复用户，逾期未答复的，视为异议成立。用户对供水企业答复有异议的，可以自接到答复之日起十个工作日内向供水用水主管部门申请确认，供水用水主管部门应当自接到申请之日起十个工作日内予以确认并书面告知供水企业及用户。
工作日数余量 · 「自接到水费交纳通知书之日起十个工作日内」
-/
def check_eebe28fada6e_37 := remaining .workday 10
theorem rule_eebe28fada6e_37 (used : Nat) :
    (∃ r : Int, check_eebe28fada6e_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_eebe28fada6e_37 .workday 9, check_eebe28fada6e_37 .workday 10, check_eebe28fada6e_37 .workday 11, check_eebe28fada6e_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第四十条　用户对水表计量准确性有异议的，可以向供水企业提出检验要求，供水企业应当自接到检验要求之日起五个工作日内与用户共同委托有资质的计量检定机构检验。经检验水表计量准确的，由用户承担检验费用并按照水表计量的用水量交纳水费；计量不准确的，由供水企业承担检验费用和超出规定误差标准的水费。
工作日数余量 · 「自接到检验要求之日起五个工作日内」
-/
def check_eebe28fada6e_40 := remaining .workday 5
theorem rule_eebe28fada6e_40 (used : Nat) :
    (∃ r : Int, check_eebe28fada6e_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eebe28fada6e_40 .workday 4, check_eebe28fada6e_40 .workday 5, check_eebe28fada6e_40 .workday 6, check_eebe28fada6e_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第四十四条　单位和个人有权对违反供水用水管理的行为向供水用水主管部门投诉、举报。
供水用水主管部门在接到投诉、举报信息后，应当当场处理，不能够当场处理的，应当在三个工作日内提出处理或者答复意见，供水企业对处理意见应当执行；需要由供水企业处理的，供水企业应当在二个工作日内处理，并将处理结果报告供水用水主管部门，供水用水主管部门应当将处理情况向有关单位或者个人反馈。
工作日数余量 · 「三个工作日内」
-/
def check_eebe28fada6e_44 := remaining .workday 3
theorem rule_eebe28fada6e_44 (used : Nat) :
    (∃ r : Int, check_eebe28fada6e_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_eebe28fada6e_44 .workday 2, check_eebe28fada6e_44 .workday 3, check_eebe28fada6e_44 .workday 4, check_eebe28fada6e_44 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第四十五条　违反本条例的规定，有下列行为之一的，由供水用水主管部门责令停止违法行为、限期改正，按照下列规定予以处罚：
违反第十一条第一款规定，无证或者超越资质证书规定的经营范围进行公共供水工程的设计、施工，或者未按国家规定的技术标准和规范进行公共供水工程的设计、施工的，处五千元以上二万元以下罚款；
违反第十三条规定，擅自将自建设施供水管网系统与公共供水管网系统连接，或者将非饮用水管网系统与公共供水管网系统连接的，处一万元以上五万元以下罚款；
违反第十五条第一项、第四项规定，擅自改装、拆除、迁移，或者损坏公共供水设施的，处一万元以上五万元以下罚款；
违反第十五条第二项规定，擅自启闭公共供水阀门影响公共供水设施使用功能的，处一千元罚款；
违反第十五条第三项、第五项、第六项、第八项规定，损害供水设施或者影响其使用功能的，处五千元以上五万元以下罚款；
违反第十八条第一款、第二款规定，擅自停止供水、未履行停水通知义务以及对供水设施发生的故障未及时抢修的，处二千元以上二万元以下罚款；
违反第十九条第一款、第二十条规定，供水水质、水压未达到国家规定标准的，处二千元以上二万元以下罚款；
违反第二十三条第一款规定，二次供水水质未达到国家规定标准的，处二千元以上二万元以下罚款；
违反第二十八条第一款规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，处五万元以上十万元以下罚款；
违反第三十一条第一款、第三十二条规定，转供或者盗用公共供水的，单位用户处五千元以上五万元以下罚款，居民用户处五百元以上五千元以下罚款；
违反第三十四条第二款规定，擅自改变用水性质的，处五千元以上五万元以下罚款；
违反第三十八条第一项、第二项、第三项规定，供水企业不承担供水设施维修责任的，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_eebe28fada6e_45 := inBand 500000 2000000
theorem rule_eebe28fada6e_45 (fen : Nat) :
    check_eebe28fada6e_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_eebe28fada6e_45 499999, check_eebe28fada6e_45 500000, check_eebe28fada6e_45 2000000, check_eebe28fada6e_45 2000001) =
    (false, true, true, false) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文
第十二条　在供热管网及其附属设施外缘一点五米范围内，禁止下列行为：
（一）修建建筑物、构筑物；
（二）挖掘、钻探、打桩、爆破；
（三）栽植树木；
（四）堆放垃圾、杂物，排放废液；
（五）其他影响供热管网及其附属设施安全的行为。
禁止行为 · 「在供热管网及其附属设施外缘一点五米范围内，禁止下列行为：」
-/
def check_374104cb7bb5_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_374104cb7bb5_12 (x1 x2 x3 x4 x5 : Bool) :
    check_374104cb7bb5_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_374104cb7bb5_12, and_assoc]
example : (check_374104cb7bb5_12 false false false false false, check_374104cb7bb5_12 false false false false true, check_374104cb7bb5_12 true false false false false) =
    (false, true, true) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文
第二十一条　用户不得有下列行为：
（一）损坏供热用热设施或者在供热用热设施上安装或者使用循环泵、放水装置等其他设施；
（二）放掉或者盗用供热用热管网循环水、蒸汽；
（三）从事影响供热设施检查或者维修的装饰、装修；
（四）阻挠或者拒绝供热单位维修、抢修供热用热设施；
（五）妨碍、阻挠经依法批准的新建和改造供热用热设施施工；
（六）其他损害供热用热设施和影响供热用热的行为。
禁止行为 · 「用户不得有下列行为：」
-/
def check_374104cb7bb5_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_374104cb7bb5_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_374104cb7bb5_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_374104cb7bb5_21, and_assoc]
example : (check_374104cb7bb5_21 false false false false false false, check_374104cb7bb5_21 false false false false false true, check_374104cb7bb5_21 true false false false false false) =
    (false, true, true) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文
第三十五条　单位或者个人有权对违反供热用热行为向供热用热主管部门或者供热用热管理机构投诉、举报。
供热用热主管部门或者供热用热管理机构在接到要求提供服务或者投诉、举报信息后，应当当场处理；不能当场处理的，应当在三日内提出处理意见。需要由供热单位处理的，供热单位应当在二十四小时内处理，并将处理结果报告供热用热主管部门或者供热用热管理机构，供热用热主管部门或者供热用热管理机构应当将处理情况向有关单位或者个人反馈。
日数余量 · 「三日内」
-/
def check_374104cb7bb5_35 := remaining .day 3
theorem rule_374104cb7bb5_35 (used : Nat) :
    (∃ r : Int, check_374104cb7bb5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_374104cb7bb5_35 .day 2, check_374104cb7bb5_35 .day 3, check_374104cb7bb5_35 .day 4, check_374104cb7bb5_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文
第三十六条　违反本条例的行为，由供热用热主管部门或者供热用热管理机构按照下列规定处理：
（一）违反第九条规定，供热工程的设计、施工单位不具有相应资质，不执行国家有关设计和施工技术规范的，责令改正，没收违法所得，对设计单位处合同约定的设计费一倍以上二倍以下罚款，对施工单位处工程合同价款百分之二以上百分之四以下的罚款；
（二）违反第十二条第一项、第二项、第五项规定的，责令改正，未造成共用供热设施损坏但拒不停止危害行为的，可处两千元罚款；造成共用供热设施损坏的，应当及时通知供热单位修复，并承担修复费用，赔偿相应损失，可以并处赔偿费五倍的罚款，但最高不得超过二万元；
（三）违反第十四条规定的，责令停止经营，没收违法所得，并处十万元罚款；
（四）违反第十五条、第二十九条第一款规定，以及违反第二十四条第一款、第二款规定供热单位未设定固定测温点或者接到用户测温要求后不按规定测温的，责令改正，处一千元以上五千元以下罚款；
（五）违反第十七条规定，未立即组织抢修恢复供热的，责令限期改正，处二万元罚款；逾期不改正的，处十万元罚款；
（六）违反第十六条第一款、第二款规定，供热单位不能保证供热设施安全、稳定、正常运行，处五万元以上十万元以下罚款。擅自转让供热经营许可证的，责令限期改正；逾期不改正的，处五万元罚款；情节严重的，吊销供热经营许可证；
（七）违反第二十四条第三款、第二十七条第二款规定，以及违反第二十六条第二款规定以用户拖欠费用等理由拒绝收费或者同其他收费项目捆绑收费的，责令限期改正，可以处一万元以上三万元以下罚款；
（八）违反第二十五条第一款规定，供热单位擅自推迟或者提前停止供热的，责令按照推迟供热或者提前停止供热日数向用户退还日标准热费两倍的热费，并处以等额罚款；供热期擅自中断供热的，责令限期改正，处十万元罚款；
（九）违反第二十一条规定的，责令限期改正，对个人可以处三百元以上一千元以下罚款；对单位可以处一万元以上五万元以下罚款；
（十）违反第二十八条规定，供热单位不履行供热用热设施更新、改造、维修、养护义务的，责令限期改正，可以处一千元以上五千元以下罚款；
（十一）违反第三十五条第二款规定，供热单位未在规定时间内处理投诉、举报信息，并向供热用热主管部门或者供热用热管理机构报告处理情况的，处一千元以上五千元以下罚款。
违反本条例给单位或者个人造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_374104cb7bb5_36 := inBand 5000000 10000000
theorem rule_374104cb7bb5_36 (fen : Nat) :
    check_374104cb7bb5_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_374104cb7bb5_36 4999999, check_374104cb7bb5_36 5000000, check_374104cb7bb5_36 10000000, check_374104cb7bb5_36 10000001) =
    (false, true, true, false) := by decide

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文
第二十五条　本条例自2007年1月1日起施行。
施行日 · 「本条例自2007年1月1日起施行。」
-/
def check_48f4f5e7cbf3_25 := reached 20070101
theorem rule_48f4f5e7cbf3_25 (d : Nat) (h : check_48f4f5e7cbf3_25 d) (later : Nat) (le : d ≤ later) :
    check_48f4f5e7cbf3_25 later := reached_later h le
example : ¬ check_48f4f5e7cbf3_25 20061231 ∧ check_48f4f5e7cbf3_25 20070101 := by
  unfold check_48f4f5e7cbf3_25 reached
  decide

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文
第二十二条　劳动保障行政部门实施行政处罚或行政处理，应下达行政处罚决定书或行政处理决定书，并在作出行政处罚或行政处理决定之日起7日内，将行政处罚决定书或行政处理决定书送达当事人。
行政处罚决定书或行政处理决定书自送达之日起生效。
日数余量 · 「7日内」
-/
def check_2b221d147d5a_22 := remaining .day 7
theorem rule_2b221d147d5a_22 (used : Nat) :
    (∃ r : Int, check_2b221d147d5a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2b221d147d5a_22 .day 6, check_2b221d147d5a_22 .day 7, check_2b221d147d5a_22 .day 8, check_2b221d147d5a_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文
第二十七条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_4aac768808f1_27 := reached 20170701
theorem rule_4aac768808f1_27 (d : Nat) (h : check_4aac768808f1_27 d) (later : Nat) (le : d ≤ later) :
    check_4aac768808f1_27 later := reached_later h le
example : ¬ check_4aac768808f1_27 20170630 ∧ check_4aac768808f1_27 20170701 := by
  unfold check_4aac768808f1_27 reached
  decide

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文
第三十一条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_f52d7f10f5c5_31 := reached 20221001
theorem rule_f52d7f10f5c5_31 (d : Nat) (h : check_f52d7f10f5c5_31 d) (later : Nat) (le : d ≤ later) :
    check_f52d7f10f5c5_31 later := reached_later h le
example : ¬ check_f52d7f10f5c5_31 20220930 ∧ check_f52d7f10f5c5_31 20221001 := by
  unfold check_f52d7f10f5c5_31 reached
  decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第五十三条　违反本条例规定，国家机关及其工作人员有下列情形之一的，由市及区（市）县人民政府或者相关主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未组织编制或者未按照法定程序组织编制保护规划的；
（二）擅自修改或者未将批准的保护规划予以公布的；
（三）未按照法定程序或者未按照保护规划的要求履行审批职责的；
（四）因保护不力，导致已批准公布的历史文化名城、历史文化名镇、历史文化名村被列入濒危名单的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，国家机关及其工作人员有下列情形之一的，由市及区（市）县人民政府或者相关主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_2028b2c6187d_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2028b2c6187d_53 (x1 x2 x3 x4 x5 : Bool) :
    check_2028b2c6187d_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2028b2c6187d_53, and_assoc]
example : (check_2028b2c6187d_53 false false false false false, check_2028b2c6187d_53 false false false false true, check_2028b2c6187d_53 true false false false false) =
    (false, true, true) := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第五十四条　违反本条例规定，有下列行为之一的，由执法机关责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，执法机关可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
（一）破坏预先保护对象的；
（二）违反本条例第三十二条第一、二、三项规定的；
（三）未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，或者经批准进行上述活动对传统格局、历史风貌或者历史建筑构成破坏性影响的；
（四）损坏或者擅自迁移、拆除历史建筑的。
违反前款行为，造成严重后果的，单位有前款第一项、第三项行为之一的，并处五万元以上十万元以下的罚款；有前款第二项行为的，并处六十万元以上一百万元以下的罚款；有前款第四项行为的，并处三十万元以上五十万元以下的罚款。个人有前款第一项，第三项行为之一的，并处二万元以上五万元以下的罚款；有前款第二项行为的，并处六万元以上十万元以下的罚款；有前款第四项行为的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2028b2c6187d_54 := inBand 5000000 10000000
theorem rule_2028b2c6187d_54 (fen : Nat) :
    check_2028b2c6187d_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2028b2c6187d_54 4999999, check_2028b2c6187d_54 5000000, check_2028b2c6187d_54 10000000, check_2028b2c6187d_54 10000001) =
    (false, true, true, false) := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第五十五条　违反本条例第四十八条规定，擅自设置、移动、涂改或者损毁保护标志的，由执法机关责令限期改正；逾期不改正的，对单位处二万元以上五万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_2028b2c6187d_55 := inBand 2000000 5000000
theorem rule_2028b2c6187d_55 (fen : Nat) :
    check_2028b2c6187d_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2028b2c6187d_55 1999999, check_2028b2c6187d_55 2000000, check_2028b2c6187d_55 5000000, check_2028b2c6187d_55 5000001) =
    (false, true, true, false) := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文
第二十条　市场开办者在招商和经营管理中不得有下列行为：
（一）非法限制场内经营者经营自主权的；
（二）单方强行向场内经营者收取合同约定以外费用的；
（三）以排挤竞争对手为目的，采取低于合理价格底线收取摊位费、租赁费等不正当竞争方式招商的；
（四）为无照经营者和经营禁止上市商品的场内经营者提供摊位、仓储、运输、保管、票证等便利条件的。
禁止行为 · 「市场开办者在招商和经营管理中不得有下列行为：」
-/
def check_ba7d9dd75abb_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba7d9dd75abb_20 (x1 x2 x3 x4 : Bool) :
    check_ba7d9dd75abb_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba7d9dd75abb_20, and_assoc]
example : (check_ba7d9dd75abb_20 false false false false, check_ba7d9dd75abb_20 false false false true, check_ba7d9dd75abb_20 true false false false) =
    (false, true, true) := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文
第二十八条　场内经营者不得有下列行为：
（一）销售不符合保障人体健康和人身、财产安全技术标准的商品；
（二）销售以次充好、以假充真、掺杂使假、以不合格冒充合格的商品，国家明令淘汰或者超过保质期、失效、变质的商品，未予说明或者谎称是正品的残次品、等外品；
（三）销售假冒他人注册商标的商品，伪造或者冒用商品产地、企业名称、地址的商品，伪造或者冒用认证标志等质量标志的商品；
（四）销售未按规定检疫检验或者检疫检验不合格的商品；
（五）销售赃物、毒品、淫秽物品或者非法出版物；
（六）欺行霸市、垄断货源、囤积居奇、哄抬物价或者串通操纵商品价格；
（七）使用不合格的计量器具，销售商品短尺少秤；
（八）以虚假的"清仓价""甩卖价""优惠价""折扣价""最低价"或者其他欺骗性价格表示提供商品或者服务；
（九）以虚假的广告、说明、标准、样品、演示等方式欺骗或者误导他人；
（十）法律、法规禁止的其他行为。
禁止行为 · 「场内经营者不得有下列行为：」
-/
def check_ba7d9dd75abb_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ba7d9dd75abb_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ba7d9dd75abb_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ba7d9dd75abb_28, and_assoc]
example : (check_ba7d9dd75abb_28 false false false false false false false false false false, check_ba7d9dd75abb_28 false false false false false false false false false true, check_ba7d9dd75abb_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文
第二十一条　有下列情形之一的，经审批机关同意，组织编制机关依照法定程序修改国土空间总体规划：
（一）上级国土空间总体规划发生变更，提出修改要求的；
（二）行政区划调整确需修改规划的；
（三）国家重大战略调整确需修改规划的；
（四）国务院批准重大项目建设确需修改规划的；
（五）经监测评估确需修改规划的；
（六）审批机关认为应当修改规划的其他情形。
任一情形 · 「有下列情形之一的，经审批机关同意，组织编制机关依照法定程序修改国土空间总体规划：」
-/
def check_a10de80f26eb_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a10de80f26eb_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a10de80f26eb_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a10de80f26eb_21, and_assoc]
example : (check_a10de80f26eb_21 false false false false false false, check_a10de80f26eb_21 false false false false false true, check_a10de80f26eb_21 true false false false false false) =
    (false, true, true) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文
第二十二条　详细规划、专项规划有下列情形之一的，组织编制机关应当经审批机关同意后，依照法定程序组织修改、报请审批：
（一）所依据的有关国土空间规划发生变更的；
（二）市政基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（三）因实施国家、省市重点建设项目需要修改规划的；
（四）经监测评估确需修改规划的；
（五）其他因经济社会发展、公共利益及公共安全等需要确需修改规划的。
任一情形 · 「详细规划、专项规划有下列情形之一的，组织编制机关应当经审批机关同意后，依照法定程序组织修改、报请审批：」
-/
def check_a10de80f26eb_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a10de80f26eb_22 (x1 x2 x3 x4 x5 : Bool) :
    check_a10de80f26eb_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a10de80f26eb_22, and_assoc]
example : (check_a10de80f26eb_22 false false false false false, check_a10de80f26eb_22 false false false false true, check_a10de80f26eb_22 true false false false false) =
    (false, true, true) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文
第十七条　任何单位和个人不得有下列行为：
（一）擅自占用城市道路、广场从事商业活动以及超出店铺门窗店外经营；
（二）擅自在城市道路及两侧堆放物品，搭建建筑物、构筑物，设置商亭（棚）及其他设施；
（三）擅自在城市道路、住宅楼之间设置架空管线；
（四）在城市道路两侧和住宅区内的护栏、电杆、树木、绿篱、花坛、景观小品、健身器械等处架设管线、搭放物品；
（五）在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_9298c057eda6_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9298c057eda6_17 (x1 x2 x3 x4 x5 : Bool) :
    check_9298c057eda6_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9298c057eda6_17, and_assoc]
example : (check_9298c057eda6_17 false false false false false, check_9298c057eda6_17 false false false false true, check_9298c057eda6_17 true false false false false) =
    (false, true, true) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文
第三十五条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产或者人民生活，损害市容市貌的；
（四）利用行道树或者损毁绿地的；
（五）在国家机关、文物保护单位和风景名胜区的建筑控制地带设置的。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_9298c057eda6_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9298c057eda6_35 (x1 x2 x3 x4 x5 : Bool) :
    check_9298c057eda6_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9298c057eda6_35, and_assoc]
example : (check_9298c057eda6_35 false false false false false, check_9298c057eda6_35 false false false false true, check_9298c057eda6_35 true false false false false) =
    (false, true, true) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文
第四十四条　任何单位和个人不得有下列行为：
（一）占用城市道路、广场维修和清洗机动车；
（二）在城市道路上依法施划的停车泊位以外的区域停放机动车；
（三）擅自拆除、移动、损毁和涂改道路停车设施、设备；
（四）擅自占用城市道路及设施设置停车场或者施划停车泊位。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_9298c057eda6_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9298c057eda6_44 (x1 x2 x3 x4 : Bool) :
    check_9298c057eda6_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9298c057eda6_44, and_assoc]
example : (check_9298c057eda6_44 false false false false, check_9298c057eda6_44 false false false true, check_9298c057eda6_44 true false false false) =
    (false, true, true) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文
第四十五条　违反本条例的行为，由城市市容执法机关按照下列规定处理：
（一）违反第十条规定，公共设施、标识设施的所有人或者管理人未确保公共设施、标识整洁完好的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
（二）违反第十七条第一项规定，擅自超出店铺门窗店外经营的，责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
（三）违反第十七条第二项规定，擅自在城市道路搭建建筑物、构筑物，设置商亭（棚）及其他设施的，责令其停止违法行为，限期清理、拆除；逾期不改正的，对个人处五百元以上二千元以下罚款，对单位处一万元以上五万元以下罚款。
（四）违反第十九条第二款规定，在主次干道和重点地区临街建筑物的外廊、阳台外和窗外吊挂、放置影响市容的物品的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
（五）违反第二十条规定的，责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
（六）违反本条例第二十一条规定的，责令限期改正；逾期不改正的，对个人处五百元以上二千元以下罚款，对单位处五千元以上一万元以下罚款 。
（七）违反第二十二条规定，未保持排放油烟管道外观整洁的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
（八）违反第三十一条第一款规定，未按照广告编制规划或者设置规范设置广告设施、标识的，责令限期清理、拆除；逾期未清理、拆除的，对个人处二千元以上一万元以下罚款，对单位处一万元以上三万元以下罚款。
（九）违反第三十三条第一款规定，未经城市市容主管部门同意擅自设置大型户外广告的，责令限期清理、拆除；逾期未清理、拆除的，处二万元以上五万元以下罚款。
（十）违反第三十六条第一款、第三十七条规定的，责令停止违法行为，限期清理；逾期不改正的，对个人处五百元以上二千元以下罚款，对单位处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9298c057eda6_45 := inBand 100000 500000
theorem rule_9298c057eda6_45 (fen : Nat) :
    check_9298c057eda6_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9298c057eda6_45 99999, check_9298c057eda6_45 100000, check_9298c057eda6_45 500000, check_9298c057eda6_45 500001) =
    (false, true, true, false) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文
第二十一条　在城市道路上禁止下列行为：
（一）擅自占用道路；
（二）擅自挖掘道路；
（三）在铺装路面上进行有损路面的各种作业；
（四）擅自在非指定路段试刹车；
（五）机动车碾压道路边石；
（六）擅自在铺装的自行车专用道及人行道上行驶或停放客货车；
（七）向路面排放腐蚀性污水；
（八）擅自在桥梁设施上设置广告牌或者其他挂浮物；
（九）擅自在桥梁、隧道设施安全保护区内进行牵拉、吊装、打桩、顶进、挖砂、取土、爆破、新（扩）建建筑物和构筑物、架设压力在零点四兆帕（四公斤/平方厘米）以上的燃气管线和十千伏以上的高压电力线以及其他易燃易爆管线；
（十）擅自依附城市道路建设各种管线、杆线等设施；
（十一）毁损、收购检查井、箱盖或者城市道路附属设施；
（十二）其他危害城市道路设施以及依附城市市政设施建设设施的行为。
禁止行为 · 「在城市道路上禁止下列行为：」
-/
def check_ab2ca66d99b5_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_ab2ca66d99b5_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_ab2ca66d99b5_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_ab2ca66d99b5_21, and_assoc]
example : (check_ab2ca66d99b5_21 false false false false false false false false false false false false, check_ab2ca66d99b5_21 false false false false false false false false false false false true, check_ab2ca66d99b5_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文
第三十七条　在排水设施范围内禁止下列行为：
（一）破坏、堵塞或擅自移动、占压排水设施；
（二）排放腐蚀性物质、剧毒物质、易燃易爆性物质和易产生有害气体的污水；
（三）倾倒垃圾、废渣、施工废料和排放灰浆及其他杂物；
（四）修建妨碍排水设施功能发挥和安全的建筑物、构筑物；
（五）在沟（河）渠及其保护区范围内采掘沙石土、开荒种地或堆放物料；
（六）其他损坏排水设施的行为。
禁止行为 · 「在排水设施范围内禁止下列行为：」
-/
def check_ab2ca66d99b5_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ab2ca66d99b5_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ab2ca66d99b5_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ab2ca66d99b5_37, and_assoc]
example : (check_ab2ca66d99b5_37 false false false false false false, check_ab2ca66d99b5_37 false false false false false true, check_ab2ca66d99b5_37 true false false false false false) =
    (false, true, true) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文
第四十七条　在城市照明设施上禁止下列行为：
（一）擅自增设、迁移、拆除城市照明设施或使用城市照明电源；
（二）擅自在城市照明设施上设置广告牌或者其他挂浮物；
（三）依附城市照明设施搭建构筑物，堆放、悬挂物品或利用城市照明设施从事牵引作业，搭设通讯线路等；
（四）向城市照明设施投掷物体、倾倒污物、乱贴乱画以及其他有损城市照明设施的安全行为。
禁止行为 · 「在城市照明设施上禁止下列行为：」
-/
def check_ab2ca66d99b5_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ab2ca66d99b5_47 (x1 x2 x3 x4 : Bool) :
    check_ab2ca66d99b5_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ab2ca66d99b5_47, and_assoc]
example : (check_ab2ca66d99b5_47 false false false false, check_ab2ca66d99b5_47 false false false true, check_ab2ca66d99b5_47 true false false false) =
    (false, true, true) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文
第十二条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢烟蒂、果皮核、纸屑、口香糖、饮料罐（瓶、盒）、塑料袋等废弃物；
（三）从室内、车内、船内向外抛弃废弃物；
（四）抛撒、焚烧冥纸；
（五）在露天场所和垃圾收集容器内焚烧树叶、枯草或者其他废弃物；
（六）在道路、广场等露天场所屠宰家禽、家畜等动物；
（七）乱倒垃圾、污水、粪便，乱扔动物尸体；
（八）翻扒、倾倒垃圾收集容器或者收集点内垃圾；
（九）挤占、堵塞用于收集、运输、中转和处置垃圾的作业场所或者通道；
（十）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_48e1b85af5a7_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_48e1b85af5a7_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_48e1b85af5a7_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_48e1b85af5a7_12, and_assoc]
example : (check_48e1b85af5a7_12 false false false false false false false false false false, check_48e1b85af5a7_12 false false false false false false false false false true, check_48e1b85af5a7_12 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文
第五十条　违反本条例规定占用环境卫生设施的，由环境卫生管理机构责令恢复原状，拒不恢复原状的，由环境卫生管理机构代为恢复，所需费用由违法行为人承担，并可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_48e1b85af5a7_50 := inBand 200000 2000000
theorem rule_48e1b85af5a7_50 (fen : Nat) :
    check_48e1b85af5a7_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_48e1b85af5a7_50 199999, check_48e1b85af5a7_50 200000, check_48e1b85af5a7_50 2000000, check_48e1b85af5a7_50 2000001) =
    (false, true, true, false) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第十二条　在燃气发展规划确定的管道燃气覆盖范围内，有下列情形之一的，建设单位应当会同管道燃气经营者确定燃气供应方案：
（一）新建、改建、扩建住宅的；
（二）符合安全用气条件的公共建筑建设项目需要使用管道燃气的。
任一情形 · 「在燃气发展规划确定的管道燃气覆盖范围内，有下列情形之一的，建设单位应当会同管道燃气经营者确定燃气供应方案：」
-/
def check_5f04f24adbbb_12 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5f04f24adbbb_12 (x1 x2 : Bool) :
    check_5f04f24adbbb_12 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5f04f24adbbb_12]
example : (check_5f04f24adbbb_12 false false, check_5f04f24adbbb_12 false true, check_5f04f24adbbb_12 true false) =
    (false, true, true) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第四十一条　管道和瓶装燃气经营者违反本条例第十九条第一款第一项规定的，由燃气管理部门责令限期改正；逾期不改正的，由行使城镇燃气行政处罚权的机关处一万元以上两万元以下罚款。
罚款区间 · 「一万元以上两万元以下罚款」
-/
def check_5f04f24adbbb_41 := inBand 1000000 2000000
theorem rule_5f04f24adbbb_41 (fen : Nat) :
    check_5f04f24adbbb_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5f04f24adbbb_41 999999, check_5f04f24adbbb_41 1000000, check_5f04f24adbbb_41 2000000, check_5f04f24adbbb_41 2000001) =
    (false, true, true, false) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第四十二条　管道燃气经营者违反本条例第十九条第一款第二项规定的，由燃气管理部门责令限期改正；逾期不改正或者三个月内出现同一违法行为的，由行使城镇燃气行政处罚权的机关处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5f04f24adbbb_42 := inBand 1000000 5000000
theorem rule_5f04f24adbbb_42 (fen : Nat) :
    check_5f04f24adbbb_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5f04f24adbbb_42 999999, check_5f04f24adbbb_42 1000000, check_5f04f24adbbb_42 5000000, check_5f04f24adbbb_42 5000001) =
    (false, true, true, false) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第四十三条　管道和瓶装燃气经营者违反本条例第十九条第一款第三项规定，未按照其承诺的时限或者与燃气用户约定的时间到现场维修的，由燃气管理部门责令限期改正；逾期不改正或者三个月内出现同一违法行为的，由行使城镇燃气行政处罚权的机关处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5f04f24adbbb_43 := inBand 1000000 5000000
theorem rule_5f04f24adbbb_43 (fen : Nat) :
    check_5f04f24adbbb_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5f04f24adbbb_43 999999, check_5f04f24adbbb_43 1000000, check_5f04f24adbbb_43 5000000, check_5f04f24adbbb_43 5000001) =
    (false, true, true, false) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第四十四条　管道和瓶装燃气经营者违反本条例规定，向不符合安全用气条件的燃气用户提供燃气的，由燃气管理部门责令限期改正，并由行使城镇燃气行政处罚权的机关处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5f04f24adbbb_44 := inBand 1000000 10000000
theorem rule_5f04f24adbbb_44 (fen : Nat) :
    check_5f04f24adbbb_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5f04f24adbbb_44 999999, check_5f04f24adbbb_44 1000000, check_5f04f24adbbb_44 10000000, check_5f04f24adbbb_44 10000001) =
    (false, true, true, false) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第四十五条　管道和瓶装燃气经营者违反本条例第二十九条规定，未建立燃气用户信息化档案或者未按规定时限更新用户信息化档案信息的，由燃气管理部门责令限期改正；逾期不改正的，由行使城镇燃气行政处罚权的机关处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5f04f24adbbb_45 := inBand 1000000 5000000
theorem rule_5f04f24adbbb_45 (fen : Nat) :
    check_5f04f24adbbb_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5f04f24adbbb_45 999999, check_5f04f24adbbb_45 1000000, check_5f04f24adbbb_45 5000000, check_5f04f24adbbb_45 5000001) =
    (false, true, true, false) := by decide

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文
第四十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_39094a5725f9_45 := reached 20240701
theorem rule_39094a5725f9_45 (d : Nat) (h : check_39094a5725f9_45 d) (later : Nat) (le : d ≤ later) :
    check_39094a5725f9_45 later := reached_later h le
example : ¬ check_39094a5725f9_45 20240630 ∧ check_39094a5725f9_45 20240701 := by
  unfold check_39094a5725f9_45 reached
  decide

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文
第三十二条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_f976b1814a85_32 := reached 20231201
theorem rule_f976b1814a85_32 (d : Nat) (h : check_f976b1814a85_32 d) (later : Nat) (le : d ≤ later) :
    check_f976b1814a85_32 later := reached_later h le
example : ¬ check_f976b1814a85_32 20231130 ∧ check_f976b1814a85_32 20231201 := by
  unfold check_f976b1814a85_32 reached
  decide

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文
第五十七条　生产经营单位违反本条例规定，将生产经营设施设备维修、维护项目发包给不具备安全生产条件或者相应资质的单位或者个人的，由市及区（市）县人民政府负有安全生产监督管理职责的部门责令限期改正，处十万元以上二十万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；导致发生生产安全事故给他人造成损害的，与承包方承担连带赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a35407d43299_57 := inBand 10000000 20000000
theorem rule_a35407d43299_57 (fen : Nat) :
    check_a35407d43299_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a35407d43299_57 9999999, check_a35407d43299_57 10000000, check_a35407d43299_57 20000000, check_a35407d43299_57 20000001) =
    (false, true, true, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第十二条　申请客运出租汽车营运号牌和经营资格证，应当具备下列条件：
（一）有与经营规模相适应的资金；
（二）在营运区域有与经营规模相适应的经营场所和停车场地；
（三）有与经营业务和规模相适应的管理人员；
（四）有健全的客运服务、行车安全等经营管理制度；
（五）法律、法规规定的其他条件。
全部条件 · 「申请客运出租汽车营运号牌和经营资格证，应当具备下列条件：」
-/
def check_968474dd1085_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_968474dd1085_12 (x1 x2 x3 x4 x5 : Bool) :
    check_968474dd1085_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_968474dd1085_12, and_assoc]
example : (check_968474dd1085_12 true true true true true, check_968474dd1085_12 true true true true false, check_968474dd1085_12 false true true true true) =
    (true, false, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第十五条　客运出租汽车经营者在营运一年后可以转让营运号牌和经营资格证，受让方应当符合本条例第十二条规定的条件。
客运出租汽车经营者转让营运号牌和经营资格证的，应当与受让方共同向市客运出租汽车管理机构提出申请。市客运出租汽车管理机构应当自受理之日起二十日内作出决定。受让方符合规定条件的，准予转让并发给转让方和受让方准予转让通知书，由转让方和受让方持准予转让通知书到市客运出租汽车管理机构指定的场所办理转让手续；受让方不符合条件的，不准予转让，向转让方和受让方书面说明理由。
客运出租汽车营运号牌和经营资格证转让的，其有效期不变。
日数余量 · 「自受理之日起二十日内」
-/
def check_968474dd1085_15 := remaining .day 20
theorem rule_968474dd1085_15 (used : Nat) :
    (∃ r : Int, check_968474dd1085_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_968474dd1085_15 .day 19, check_968474dd1085_15 .day 20, check_968474dd1085_15 .day 21, check_968474dd1085_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第十八条　客运出租汽车经营者申请车辆营运证和准运标志，应当持营运号牌和经营资格证、购车发票、公安机关交通管理部门核发的机动车行驶证，向市客运出租汽车管理机构提出申请，并交验车辆。
市客运出租汽车管理机构应当自受理申请之日起五日内作出决定。交验的车辆符合规定条件的，发给车辆营运证和准运标志；不符合规定条件的，不予核发，并书面说明理由。
日数余量 · 「自受理申请之日起五日内」
-/
def check_968474dd1085_18 := remaining .day 5
theorem rule_968474dd1085_18 (used : Nat) :
    (∃ r : Int, check_968474dd1085_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_968474dd1085_18 .day 4, check_968474dd1085_18 .day 5, check_968474dd1085_18 .day 6, check_968474dd1085_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第十九条　客运出租汽车经营者在营运号牌和经营资格证有效期内需要更新车辆的，应当向市客运出租汽车管理机构报告，并在车辆更新后五日内到市客运出租汽车管理机构办理车辆营运证和准运标志变更手续。
市客运出租汽车管理机构应当自受理申请之日起五日内作出决定。更新车辆符合规定条件的，变更车辆营运证和准运标志；不符合规定条件的，不予变更，并书面说明理由。
因更新退出营运的车辆，按照市人民政府有关规定处理。
日数余量 · 「自受理申请之日起五日内」
-/
def check_968474dd1085_19 := remaining .day 5
theorem rule_968474dd1085_19 (used : Nat) :
    (∃ r : Int, check_968474dd1085_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_968474dd1085_19 .day 4, check_968474dd1085_19 .day 5, check_968474dd1085_19 .day 6, check_968474dd1085_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第二十条　申请客运出租汽车驾驶员从业资格证的，应当具备下列条件：
（一）年龄不超过六十周岁，身体健康；
（二）取得相应的机动车驾驶证三年以上；
（三）无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（四）无暴力犯罪记录；
（五）法律、法规规定的其他条件。
全部条件 · 「申请客运出租汽车驾驶员从业资格证的，应当具备下列条件：」
-/
def check_968474dd1085_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_968474dd1085_20 (x1 x2 x3 x4 x5 : Bool) :
    check_968474dd1085_20 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_968474dd1085_20, and_assoc]
example : (check_968474dd1085_20 true true true true true, check_968474dd1085_20 true true true true false, check_968474dd1085_20 false true true true true) =
    (true, false, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第三十一条　乘客遇有下列情形之一的，可以拒绝支付车费：
（一）驾驶员不按照规定使用出租汽车计价器或者出租汽车计价器失灵的；
（二）驾驶员不出具本次车费发票的；
（三）租乘的汽车在起步费里程内发生故障，无法完成运送服务的。
任一情形 · 「乘客遇有下列情形之一的，可以拒绝支付车费：」
-/
def check_968474dd1085_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_968474dd1085_31 (x1 x2 x3 : Bool) :
    check_968474dd1085_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_968474dd1085_31, and_assoc]
example : (check_968474dd1085_31 false false false, check_968474dd1085_31 false false true, check_968474dd1085_31 true false false) =
    (false, true, true) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第三十二条　乘客应当文明乘车，按照规定支付车费。
乘客有下列情形之一的，客运出租汽车驾驶员应当劝阻并拒绝为其服务：
（一）携带易燃、易爆、有毒等危险物品的；
（二）醉酒者、精神病患者乘车无人陪同的；
（三）离开城区不按照规定配合驾驶员到公安机关设立的检查处登记的。
任一情形 · 「乘客有下列情形之一的，客运出租汽车驾驶员应当劝阻并拒绝为其服务：」
-/
def check_968474dd1085_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_968474dd1085_32 (x1 x2 x3 : Bool) :
    check_968474dd1085_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_968474dd1085_32, and_assoc]
example : (check_968474dd1085_32 false false false, check_968474dd1085_32 false false true, check_968474dd1085_32 true false false) =
    (false, true, true) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第三十六条　投诉、举报违反客运出租汽车管理行为，应当自违法行为发生之日起十五日内向客运出租汽车管理机构提出，并提供有关证据。客运出租汽车管理机构对能够提供有关证据的，应当受理；对未提供有关证据或者证据不足的，应当告知其提供或者补齐。
客运出租汽车管理机构处理投诉、举报，应当自受理之日起十日内办结；情况复杂十日内不能办结的，经本机构负责人批准，可以延长二十日，并应当将延期的理由告知投诉人或者举报人。
日数余量 · 「自违法行为发生之日起十五日内」
-/
def check_968474dd1085_36 := remaining .day 15
theorem rule_968474dd1085_36 (used : Nat) :
    (∃ r : Int, check_968474dd1085_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_968474dd1085_36 .day 14, check_968474dd1085_36 .day 15, check_968474dd1085_36 .day 16, check_968474dd1085_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第三十八条　违反本条例第十一条规定，未取得客运出租汽车营运号牌和经营资格证从事客运出租汽车经营活动，或者将未取得车辆营运证和准运标志的车辆投入营运的，由客运出租汽车管理机构责令停止营运，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_968474dd1085_38 := inBand 500000 3000000
theorem rule_968474dd1085_38 (fen : Nat) :
    check_968474dd1085_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_968474dd1085_38 499999, check_968474dd1085_38 500000, check_968474dd1085_38 3000000, check_968474dd1085_38 3000001) =
    (false, true, true, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第三十九条　违反本条例第十五条第二款、第二十二条规定，未经市客运出租汽车管理机构批准转让客运出租汽车营运号牌和经营资格证，或者出租、出借、涂改、伪造客运出租汽车营运号牌和经营资格证、车辆营运证和准运标志、驾驶员从业资格证的，由客运出租汽车管理机构责令改正，并处三千元以上一万元以下罚款，对未经客运出租汽车管理机构批准转让客运出租汽车营运号牌和经营资格证的，可以并处暂扣营运号牌和经营资格证、车辆营运证五日至十日。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_968474dd1085_39 := inBand 300000 1000000
theorem rule_968474dd1085_39 (fen : Nat) :
    check_968474dd1085_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_968474dd1085_39 299999, check_968474dd1085_39 300000, check_968474dd1085_39 1000000, check_968474dd1085_39 1000001) =
    (false, true, true, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第四十条　违反本条例有下列行为之一的，由客运出租汽车管理机构责令改正，处一千元以上三千元以下罚款：
（一）违反第十一条规定，未取得客运出租汽车驾驶员从业资格证从事营运的；
（二）违反第十六条规定，停业或者歇业未到客运出租汽车管理机构办理相关手续的；
（三）违反第十九条规定，更新车辆未到客运出租汽车管理机构办理车辆营运证和准运标志变更手续的；
（四）违反第二十三条规定，不在客运出租汽车营运号牌和经营资格证规定的区域内经营的；
（五）违反第二十五条第二项规定，未按照规定安装出租汽车计价器、车载收费设施和空车待租标志，以及电子识别装置、营运服务数据信息采集传输系统和卫星定位终端等装置的；
（六）违反第二十六条第一款规定，将出租汽车计价器失灵的车辆投入营运的；
（七）违反第二十七条第一项规定，不协助客运出租汽车管理机构处理投诉、举报的；
（八）违反第二十七条第四项规定，未建立单车技术档案，未按时接受车辆审验和车辆检测的；
（九）违反第二十七条第五项规定，未按照规定对驾驶员进行安全、职业道德教育的；
（十）违反第二十七条第六项规定，不执行市人民政府规定的承包费、日收班费等费用标准的；
（十一）违反第二十八条第五项规定，未按照规定使用出租汽车计价器和车载收费设施的；
（十二）违反第二十八条第六项规定，拒绝载客或者采取欺骗、威胁等方式招揽他人同乘的；
（十三）违反第二十八条第九项规定，不接受市交通主管部门的管理和岗位培训的；
（十四）违反第三十条规定，遇有突发公共事件和重大活动不服从政府统一指挥、调度的。
实施前款第六项、第十二项罚款处罚时，可以并处暂扣客运出租汽车驾驶员从业资格证五日至十日；实施前款第八项罚款处罚后，违法行为人拒不改正的，可以并处吊销车辆营运证和准运标志。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_968474dd1085_40 := inBand 100000 300000
theorem rule_968474dd1085_40 (fen : Nat) :
    check_968474dd1085_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_968474dd1085_40 99999, check_968474dd1085_40 100000, check_968474dd1085_40 300000, check_968474dd1085_40 300001) =
    (false, true, true, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第四十一条　违反本条例有下列行为之一的，由客运出租汽车管理机构责令改正，处一百元以上五百元以下罚款：
（一）违反第二十五条第一项规定，未按照规定安装客运出租汽车营运号牌、标志灯，粘贴准运标志、租价标签的；
（二）违反第二十五条第三项规定，未按照规定设置服务卡，粘贴禁烟标识，以及未保持车容整洁、设备设施完好的；
（三）违反第二十五条第四项规定，设置车体广告不符合法律、法规或者出租汽车行业营运安全和服务管理规定的。
任一情形 · 「违反本条例有下列行为之一的，由客运出租汽车管理机构责令改正，处一百元以上五百元以下罚款：」
-/
def check_968474dd1085_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_968474dd1085_41 (x1 x2 x3 : Bool) :
    check_968474dd1085_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_968474dd1085_41, and_assoc]
example : (check_968474dd1085_41 false false false, check_968474dd1085_41 false false true, check_968474dd1085_41 true false false) =
    (false, true, true) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第四十二条　违反本条例有下列行为之一的，由客运出租汽车管理机构责令改正，处五十元以上二百元以下罚款：
（一）违反第二十八条第一项规定，未携带客运出租汽车驾驶员从业资格证和车辆营运证，未按照客运出租汽车管理机构的规定着装，仪表不整洁的；
（二）违反第二十八条第二项规定，未保持号牌齐全清晰，未按照客运出租汽车管理机构的规定及时更换坐椅套，并定期消毒的；
（三）违反第二十八条第三项规定，不礼貌待客、文明服务的，未按照合理路线或者乘客要求的路线行驶的；
（四）违反第二十八条第四项规定，未按照乘客合理要求使用空调、音响，未按照规定使用对讲通信设施的；
（五）违反第二十八条第七项规定，不遵守停车场（站）、乘降点、返程搭载站点秩序，不服从调度管理的。
任一情形 · 「违反本条例有下列行为之一的，由客运出租汽车管理机构责令改正，处五十元以上二百元以下罚款：」
-/
def check_968474dd1085_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_968474dd1085_42 (x1 x2 x3 x4 x5 : Bool) :
    check_968474dd1085_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_968474dd1085_42, and_assoc]
example : (check_968474dd1085_42 false false false false false, check_968474dd1085_42 false false false false true, check_968474dd1085_42 true false false false false) =
    (false, true, true) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第四十三条　违反本条例第二十八条第五项规定，未按照出租汽车计价器显示金额收费的，由客运出租汽车管理机构责令退还多收的费用，并处二百元以下罚款；未按照规定使用票据的，由客运出租汽车管理机构处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_968474dd1085_43 := inBand 100000 500000
theorem rule_968474dd1085_43 (fen : Nat) :
    check_968474dd1085_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_968474dd1085_43 99999, check_968474dd1085_43 100000, check_968474dd1085_43 500000, check_968474dd1085_43 500001) =
    (false, true, true, false) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第四十六条　对违反本条例规定不能当场处理的行为，客运出租汽车管理机构可以暂扣车辆营运证或者出租汽车驾驶员从业资格证，签发待理证作为其继续营运的凭证，并责令当事人在规定期限内到指定地点接受处理。
对拒不接受客运出租汽车管理机构监督检查，以及未取得营运号牌和经营资格证、车辆营运证和准运标志从事营运的，客运出租汽车管理机构可暂扣车辆，并出具暂扣凭证。
违法当事人应当在车辆被暂扣之日起七日内到指定地点接受处理。逾期不接受处理的，客运出租汽车管理机构可依法作出处罚决定，并将处罚决定书送达违法当事人。违法当事人无正当理由逾期不履行处罚决定的，客运出租汽车管理机构可申请人民法院强制执行。
日数余量 · 「七日内」
-/
def check_968474dd1085_46 := remaining .day 7
theorem rule_968474dd1085_46 (used : Nat) :
    (∃ r : Int, check_968474dd1085_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_968474dd1085_46 .day 6, check_968474dd1085_46 .day 7, check_968474dd1085_46 .day 8, check_968474dd1085_46 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文
第二十二条　志愿服务组织、志愿者和志愿服务对象之间，应当就志愿服务的主要内容协商一致。
有下列情形之一的，应当签订书面志愿服务协议：
（一）志愿服务活动对志愿者人身安全、身心健康等有较高风险的；
（二）需要志愿者连续提供一个月以上专门服务的；
（三）为大型社会活动提供志愿服务的；
（四）志愿服务组织、志愿者、志愿服务对象任何一方要求签订书面协议的；
（五）法律、法规规定必须签订书面协议的。
任一情形 · 「有下列情形之一的，应当签订书面志愿服务协议：」
-/
def check_674908747713_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_674908747713_22 (x1 x2 x3 x4 x5 : Bool) :
    check_674908747713_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_674908747713_22, and_assoc]
example : (check_674908747713_22 false false false false false, check_674908747713_22 false false false false true, check_674908747713_22 true false false false false) =
    (false, true, true) := by decide

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文
第八条　技术开发、技术转让应当订立书面合同；技术咨询、技术服务经当事人约定，可以订立书面合同。书面合同订立后，可由技术开发合同的研究开发人、技术转让合同的让与人、技术咨询和服务合同的受托人或技术交易的中介方，向市技术合同登记机构或市科学技术行政部门委托的技术合同登记机构，申请认定登记，同一技术合同不得重复登记。技术合同登记机构对申请认定登记的技术合同，应依照国家有关规定，在接到技术合同认定登记申请之日起7日内最迟不得超过30日审核完毕。对符合认定登记条例的技术合同应当予以登记，对不符合的不予登记。当事人对不予登记有异议的，可在接到通知之日起15日内向市科学技术行政部门申请重新审核。
技术合同的订立、履行、变更和解除以及争议的处理，应当依据《中华人民共和国合同法》及其他法律、法规规定执行。
日数余量 · 「7日内」
-/
def check_24e467591258_8 := remaining .day 7
theorem rule_24e467591258_8 (used : Nat) :
    (∃ r : Int, check_24e467591258_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_24e467591258_8 .day 6, check_24e467591258_8 .day 7, check_24e467591258_8 .day 8, check_24e467591258_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文
第十一条　在技术交易活动中，禁止下列行为：
（一）侵犯他人知识产权、技术权益；
（二）窃取他人技术秘密；
（三）假冒专利技术；
（四）做虚假广告、宣传；
（五）串通招标、投标；
（六）以欺骗、胁迫等手段签订技术合同；
（七）国家法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_24e467591258_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_24e467591258_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_24e467591258_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_24e467591258_11, and_assoc]
example : (check_24e467591258_11 false false false false false false false, check_24e467591258_11 false false false false false false true, check_24e467591258_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文
第十三条　设立以促进技术成果商品化为目的、专门为技术交易提供场所、经纪、咨询、评估、信息等活动的技术交易服务机构，应当具备下列条件：
（一）有组织章程和服务规范；
（二）有与服务范围、规模相适应的专业技术人员和管理人员；
（三）有固定的场所和必需的资金、设施；
（四）法律、法规规定的其他必须具备的条件。
全部条件 · 「设立以促进技术成果商品化为目的、专门为技术交易提供场所、经纪、咨询、评估、信息等活动的技术交易服务机构，应当具备下列条件：」
-/
def check_24e467591258_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_24e467591258_13 (x1 x2 x3 x4 : Bool) :
    check_24e467591258_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_24e467591258_13, and_assoc]
example : (check_24e467591258_13 true true true true, check_24e467591258_13 true true true false, check_24e467591258_13 false true true true) =
    (true, false, false) := by decide

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文
第十四条　设立技术交易服务机构，应按规定向市科学技术行政部门申请从业资格认定。市科学技术行政部门应在接到申请之日起15日内最迟不超过30日作出决定并通知当事人，对认定的，发给资格证书。在规定期限内未作出决定的，视为认定。取得资格证书的还应按照国家有关规定到工商行政管理部门登记注册。
日数余量 · 「15日内」
-/
def check_24e467591258_14 := remaining .day 15
theorem rule_24e467591258_14 (used : Nat) :
    (∃ r : Int, check_24e467591258_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_24e467591258_14 .day 14, check_24e467591258_14 .day 15, check_24e467591258_14 .day 16, check_24e467591258_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文
第二十条　被督导单位及其有关人员有下列情形之一的，由教育督导机构给予通报批评，并建议有关部门依法对其主要负责人和直接责任人员给予行政处分：
（一）阻挠、抗拒教育督导机构和督学依法行使职权的；
（二）弄虚作假、欺骗教育督导机构和督学的；
（三）无正当理由拒不执行教育督导机构提出的整改意见的；
（四）阻挠有关人员向教育督导机构和督学反映情况，或者对反映情况的人员进行打击报复的；
（五）打击报复督学的；
（六）其他妨碍教育督导工作的行为。
任一情形 · 「被督导单位及其有关人员有下列情形之一的，由教育督导机构给予通报批评，并建议有关部门依法对其主要负责人和直接责任人员给予行政处分：」
-/
def check_d7e5847b1a5c_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7e5847b1a5c_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7e5847b1a5c_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7e5847b1a5c_20, and_assoc]
example : (check_d7e5847b1a5c_20 false false false false false false, check_d7e5847b1a5c_20 false false false false false true, check_d7e5847b1a5c_20 true false false false false false) =
    (false, true, true) := by decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文
第五十一条　违反本条例规定，旅行社有下列情形之一的，由旅游主管部门依照《旅行社条例》第五十五条规定予以处罚：
（一）与旅游者约定安排购物场所和付费旅游项目，未在旅游合同中明示的；
（二）双方协商一致或者应旅游者要求，增加购物场所或者另行付费旅游项目，未签订补充协议的；
（三）从事"一日游"经营业务，未与旅游者签订合同的；
（四）委托其他旅行社代理销售包价旅游产品，未订立书面委托代理合同的。
任一情形 · 「违反本条例规定，旅行社有下列情形之一的，由旅游主管部门依照《旅行社条例》第五十五条规定予以处罚：」
-/
def check_fbac4d2b03b2_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fbac4d2b03b2_51 (x1 x2 x3 x4 : Bool) :
    check_fbac4d2b03b2_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fbac4d2b03b2_51, and_assoc]
example : (check_fbac4d2b03b2_51 false false false false, check_fbac4d2b03b2_51 false false false true, check_fbac4d2b03b2_51 true false false false) =
    (false, true, true) := by decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文
第五十二条　违反本条例第二十九条规定，有下列情形之一的，由旅游主管部门依照《辽宁省旅游条例》第四十九条的规定予以处罚：
（一）购物场所属于非法营业或者未向社会公众开放的；
（二）旅行社及其从业人员获取回扣等不正当利益的。
任一情形 · 「违反本条例第二十九条规定，有下列情形之一的，由旅游主管部门依照《辽宁省旅游条例》第四十九条的规定予以处罚：」
-/
def check_fbac4d2b03b2_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fbac4d2b03b2_52 (x1 x2 : Bool) :
    check_fbac4d2b03b2_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fbac4d2b03b2_52]
example : (check_fbac4d2b03b2_52 false false, check_fbac4d2b03b2_52 false true, check_fbac4d2b03b2_52 true false) =
    (false, true, true) := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文
第二十九条　办理丧事和从事祭扫活动应当遵守法律、法规和社会公德，不得有下列行为：
（一）占用道路、居民住宅小区或者公共场所搭设灵棚；
（二）燃放鞭炮，抛撒或者焚烧冥币、冥纸、纸钱、纸扎实物；
（三）高音播放或者吹奏哀乐妨碍他人正常工作和生活；
（四）提供、使用、焚烧一次性花圈。
禁止行为 · 「办理丧事和从事祭扫活动应当遵守法律、法规和社会公德，不得有下列行为：」
-/
def check_e2dbbb55ca39_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e2dbbb55ca39_29 (x1 x2 x3 x4 : Bool) :
    check_e2dbbb55ca39_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e2dbbb55ca39_29, and_assoc]
example : (check_e2dbbb55ca39_29 false false false false, check_e2dbbb55ca39_29 false false false true, check_e2dbbb55ca39_29 true false false false) =
    (false, true, true) := by decide

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）无资质或者超越资质许可范围从事雷电防护装置检测的；
（二）在雷电防护装置设计、施工、检测中弄虚作假的；
（三）违反本条例第十八条第三款的规定，雷电防护装置未经设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d349e684a890_39 := inBand 5000000 10000000
theorem rule_d349e684a890_39 (fen : Nat) :
    check_d349e684a890_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d349e684a890_39 4999999, check_d349e684a890_39 5000000, check_d349e684a890_39 10000000, check_d349e684a890_39 10000001) =
    (false, true, true, false) := by decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文
第四十四条　违反本条例第二十四条规定，依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的，由市及有关区（市）县人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处十万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_fe93f5db987d_44 := inBand 10000000 50000000
theorem rule_fe93f5db987d_44 (fen : Nat) :
    check_fe93f5db987d_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fe93f5db987d_44 9999999, check_fe93f5db987d_44 10000000, check_fe93f5db987d_44 50000000, check_fe93f5db987d_44 50000001) =
    (false, true, true, false) := by decide

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文
第三十条　有下列情形之一的，取水申请不予批准：
（一）在取水许可总量已经达到或者超过取水许可控制总量的地区增加取水的；
（二）超出行业用水定额标准的；
（三）未通过水资源论证审查，以及未按照规定重新编制水资源论证报告书并通过审查的；
（四）取水、退水布局不合理的；
（五）可能对水功能区水域使用功能造成重大损害的；
（六）公共供水管网能够满足用水需要时，建设项目自备取水设施取用地下水的；
（七）可能对第三者或者公共利益产生重大损害的；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，取水申请不予批准：」
-/
def check_0e48293ea89e_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0e48293ea89e_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0e48293ea89e_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0e48293ea89e_30, and_assoc]
example : (check_0e48293ea89e_30 false false false false false false false false, check_0e48293ea89e_30 false false false false false false false true, check_0e48293ea89e_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第十一条　公民在刑事诉讼中有下列情形之一的，可以申请法律援助：
（一）犯罪嫌疑人在被侦查机关第一次讯问后或者采取强制措施之日起，因经济困难没有聘请律师的；
（二）公诉案件中的被害人及其法定代理人或者近亲属，自案件移送审查起诉之日起，因经济困难没有委托诉讼代理人的；
（三）自诉案件的自诉人及其法定代理人，自案件被人民法院受理之日起，因经济困难没有委托诉讼代理人的；
（四）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的，共同犯罪案件中其他犯罪嫌疑人、被告人已委托辩护人的，人民检察院抗诉的，案件具有重大社会影响的等情形，且犯罪嫌疑人、被告人没有委托辩护人的。
任一情形 · 「公民在刑事诉讼中有下列情形之一的，可以申请法律援助：」
-/
def check_ba7f9f4980ba_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba7f9f4980ba_11 (x1 x2 x3 x4 : Bool) :
    check_ba7f9f4980ba_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba7f9f4980ba_11, and_assoc]
example : (check_ba7f9f4980ba_11 false false false false, check_ba7f9f4980ba_11 false false false true, check_ba7f9f4980ba_11 true false false false) =
    (false, true, true) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第十九条　法律援助机构应当自受理申请之日起七个工作日内进行审查，并作出是否给予法律援助的决定。对符合法律援助条件的，作出给予法律援助决定书；对不符合法律援助条件的，作出不予法律援助决定书，不予法律援助决定书应当载明不予法律援助的理由以及申请人提出异议的权利。
法律援助机构经过审查，认为不属于该法律援助机构受理的，应当告知申请人向有关法律援助机构提出；认为申请人提交的证件、证明材料不齐全的，可以要求申请人作出必要的补充或者说明，申请人未按照要求作出补充或者说明的，视为撤销申请；认为申请人提交的证件、证明材料需要查证的，由法律援助机构向有关机关、单位查证。
工作日数余量 · 「自受理申请之日起七个工作日内」
-/
def check_ba7f9f4980ba_19 := remaining .workday 7
theorem rule_ba7f9f4980ba_19 (used : Nat) :
    (∃ r : Int, check_ba7f9f4980ba_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ba7f9f4980ba_19 .workday 6, check_ba7f9f4980ba_19 .workday 7, check_ba7f9f4980ba_19 .workday 8, check_ba7f9f4980ba_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第二十一条　申请人对法律援助机构不予法律援助的决定有异议的，可以向主管该法律援助机构的司法行政部门提出。
司法行政部门应当在收到异议之日起五个工作日内进行审查，经审查认为申请人符合法律援助条件的，应当书面责令法律援助机构及时对该申请人提供法律援助并书面告知申请人；认为申请人不符合法律援助条件的，应当维持法律援助机构不予法律援助的决定，同时书面告知申请人并说明理由。
受援人对法律援助机构终止法律援助的决定有异议的，按照前款规定办理。
工作日数余量 · 「五个工作日内」
-/
def check_ba7f9f4980ba_21 := remaining .workday 5
theorem rule_ba7f9f4980ba_21 (used : Nat) :
    (∃ r : Int, check_ba7f9f4980ba_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ba7f9f4980ba_21 .workday 4, check_ba7f9f4980ba_21 .workday 5, check_ba7f9f4980ba_21 .workday 6, check_ba7f9f4980ba_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第十二条　海洋行政主管部门对决定受理的申请材料，应当按照下列规定处理：
（一）区（市）县海洋行政主管部门对属于本级人民政府批准的项目用海，按照本条例规定提出意见后，报本级人民政府批准；属于市人民政府批准的项目用海，自收到申请材料之日起10个工作日内提出意见，报市海洋行政主管部门；
（二）市海洋行政主管部门对属于市人民政府批准的项目用海，按照本条例规定提出意见后，报市人民政府批准。
工作日数余量 · 「自收到申请材料之日起10个工作日内」
-/
def check_b0d9c219fc9c_12 := remaining .workday 10
theorem rule_b0d9c219fc9c_12 (used : Nat) :
    (∃ r : Int, check_b0d9c219fc9c_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b0d9c219fc9c_12 .workday 9, check_b0d9c219fc9c_12 .workday 10, check_b0d9c219fc9c_12 .workday 11, check_b0d9c219fc9c_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第三十四条　违反本条例第二十七条第（五）项规定，海域使用权终止后，原海域使用权人不按规定拆除用海设施和构筑物的，责令限期拆除；逾期不拆除的，处5000元以上5万元以下罚款，并由海洋行政主管部门或者其所属的中国海监机构委托有关单位代为拆除，所需费用由原海域使用权人承担。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_b0d9c219fc9c_34 := inBand 500000 5000000
theorem rule_b0d9c219fc9c_34 (fen : Nat) :
    check_b0d9c219fc9c_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b0d9c219fc9c_34 499999, check_b0d9c219fc9c_34 500000, check_b0d9c219fc9c_34 5000000, check_b0d9c219fc9c_34 5000001) =
    (false, true, true, false) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第三十六条　违反本条例第二十七条第（七）项规定，拒不接受海洋行政主管部门或者其所属的中国海监机构监督检查、不如实反映情况或者不提供有关资料的，责令限期改正，给予警告，可以并处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_b0d9c219fc9c_36 := inBand 200000 2000000
theorem rule_b0d9c219fc9c_36 (fen : Nat) :
    check_b0d9c219fc9c_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b0d9c219fc9c_36 199999, check_b0d9c219fc9c_36 200000, check_b0d9c219fc9c_36 2000000, check_b0d9c219fc9c_36 2000001) =
    (false, true, true, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第三十五条　设置入海排污口，应当根据国土空间规划、海洋环境保护规划、海洋生态红线和海水动力条件，经科学论证后，报市生态环境主管部门备案。
市生态环境主管部门应当在完成备案后十五个工作日内将入海排污口设置情况通报市自然资源、农业农村等主管部门和海事管理机构以及军队环境保护部门，并向社会公开。
禁止在海洋特别保护区、海洋自然保护区、海滨风景名胜区、海水浴场、盐场保护区、重要渔业水域和其他需要特别保护的区域新建排污口。
前款所列区域已建成的排污口，应当逐步实现深海设置、离岸排放。
工作日数余量 · 「十五个工作日内」
-/
def check_5dad91f0e2d5_35 := remaining .workday 15
theorem rule_5dad91f0e2d5_35 (used : Nat) :
    (∃ r : Int, check_5dad91f0e2d5_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5dad91f0e2d5_35 .workday 14, check_5dad91f0e2d5_35 .workday 15, check_5dad91f0e2d5_35 .workday 16, check_5dad91f0e2d5_35 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第四十九条　违反本条例第十九条第三款规定，采挖海砂、砾石或者开发海岛及周围海域资源，造成海岛地形、岸滩、植被及海岛周围海域生态环境破坏的,由依法行使海洋环境保护行政处罚权的机关责令限期改正和采取补救措施，并处五万元以上十万元以下的罚款；有违法所得的，没收其违法所得。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_5dad91f0e2d5_49 := inBand 5000000 10000000
theorem rule_5dad91f0e2d5_49 (fen : Nat) :
    check_5dad91f0e2d5_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5dad91f0e2d5_49 4999999, check_5dad91f0e2d5_49 5000000, check_5dad91f0e2d5_49 10000000, check_5dad91f0e2d5_49 10000001) =
    (false, true, true, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十条　违反本条例第三十条第二款规定，有下列情形之一的，分别按照以下规定处罚：
（一）围填海建设项目配套的环境保护设施未申请验收或者经验收不合格即投入运行的，由依法行使海洋环境保护行政处罚权的机关责令停止建设、运行，限期整改，并处十万元以上二十万元以下的罚款；
（二）在围填海工程中使用生活垃圾、医疗废物、已被污染土壤或者其他不符合环境保护相关标准的填充材料的，由依法行使海洋环境保护行政处罚权的机关责令限期改正；逾期不改正的，责令停止建设、运行，并处十万元以上二十万元以下的罚款。
任一情形 · 「违反本条例第三十条第二款规定，有下列情形之一的，分别按照以下规定处罚：」
-/
def check_5dad91f0e2d5_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5dad91f0e2d5_50 (x1 x2 : Bool) :
    check_5dad91f0e2d5_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5dad91f0e2d5_50]
example : (check_5dad91f0e2d5_50 false false, check_5dad91f0e2d5_50 false true, check_5dad91f0e2d5_50 true false) =
    (false, true, true) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十一条　违反本条例第三十四条规定，分别按照以下规定处罚：
（一）向滨海沙滩倾倒、抛撒、堆放生活垃圾等废弃物以及动物尸体的，由市及区（市）县行使环境卫生行政处罚权的部门责令改正，对单位处十万元以上五十万元以下的罚款，对个人处二百元以上五百元以下的罚款；有违法所得的，没收违法所得；
（二）向滨海沙滩倾倒、抛撒、堆放建筑垃圾的，由市及区（市）县行使环境卫生行政处罚权的部门责令改正，对工程施工单位处二十万元以上一百万元以下的罚款；有违法所得的，没收违法所得；
（三）向滨海沙滩倾倒、抛撒、堆放工业固体废物的，由市生态环境主管部门责令改正，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5dad91f0e2d5_51 := inBand 10000000 50000000
theorem rule_5dad91f0e2d5_51 (fen : Nat) :
    check_5dad91f0e2d5_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5dad91f0e2d5_51 9999999, check_5dad91f0e2d5_51 10000000, check_5dad91f0e2d5_51 50000000, check_5dad91f0e2d5_51 50000001) =
    (false, true, true, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十三条　违反本条例第四十条规定，港口、码头、装卸站及船舶未配备防污设施、设备、器材的，由依法行使海洋环境保护行政处罚权的机关或者海事管理机构予以警告，或者处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5dad91f0e2d5_53 := inBand 5000000 10000000
theorem rule_5dad91f0e2d5_53 (fen : Nat) :
    check_5dad91f0e2d5_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5dad91f0e2d5_53 4999999, check_5dad91f0e2d5_53 5000000, check_5dad91f0e2d5_53 10000000, check_5dad91f0e2d5_53 10000001) =
    (false, true, true, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十四条　违反本条例第四十三条规定，船舶在本市海域向海洋排放的船舶垃圾、生活污水、含油污水、含有毒有害物质污水、废气等污染物以及压载水，不符合法律、法规以及其他有关规定、排放标准的要求的，由依法行使海洋环境保护行政处罚权的机关或者海事管理机构责令停止违法行为、限期改正或者责令采取限制生产、停产整治等措施，并处五万元以上十万元以下的罚款。拒不改正的，依法作出处罚决定的部门可以自责令改正之日的次日起，按照原罚款数额按日连续处罚。情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_5dad91f0e2d5_54 := inBand 5000000 10000000
theorem rule_5dad91f0e2d5_54 (fen : Nat) :
    check_5dad91f0e2d5_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5dad91f0e2d5_54 4999999, check_5dad91f0e2d5_54 5000000, check_5dad91f0e2d5_54 10000000, check_5dad91f0e2d5_54 10000001) =
    (false, true, true, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十五条　违反本条例第四十五条第二款规定，接收单位接收、转运、处置污染物，有下列情形之一的，由海事管理机构依法责令改正、予以警告，或者处二万元以下罚款：
（一）未按联单要求如实填写船舶污染物转运、处置信息并签字盖章；
（二）未按要求保存污染物联单。
任一情形 · 「违反本条例第四十五条第二款规定，接收单位接收、转运、处置污染物，有下列情形之一的，由海事管理机构依法责令改正、予以警告，或者处二万元以下罚款：」
-/
def check_5dad91f0e2d5_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5dad91f0e2d5_55 (x1 x2 : Bool) :
    check_5dad91f0e2d5_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5dad91f0e2d5_55]
example : (check_5dad91f0e2d5_55 false false, check_5dad91f0e2d5_55 false true, check_5dad91f0e2d5_55 true false) =
    (false, true, true) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第三十八条　违反本条例规定，有下列行为之一的，由行使住房和城乡建设领域相关处罚权的执法机关责令停止施工、停止使用或者停产停业，并处三万元以上三十万元以下罚款：
依法应当进行消防设计审查的建设工程，未经依法审查或者审查不合格，擅自施工的；
依法应当进行消防验收的建设工程，未经消防验收或者消防验收不合格，擅自投入使用的；
本条例第十六条规定的其他建设工程验收后经依法抽查不合格，不停止使用的。
建设单位未依照本条例规定在验收后报住房和城乡建设主管部门备案的，由行使住房和城乡建设领域相关处罚权的执法机关责令改正，处五千元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_f8dcfaf8042b_38 := inBand 3000000 30000000
theorem rule_f8dcfaf8042b_38 (fen : Nat) :
    check_f8dcfaf8042b_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_f8dcfaf8042b_38 2999999, check_f8dcfaf8042b_38 3000000, check_f8dcfaf8042b_38 30000000, check_f8dcfaf8042b_38 30000001) =
    (false, true, true, false) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第四十条　违反本条例第二十条规定，有下列行为之一，存在火灾隐患，经消防救援机构通知后不及时采取措施消除的，责令改正，并处一万元以上五万元以下的罚款：
人员密集场所用火、动火作业时，未设置专人看护并配备相应的灭火器材的；
人员密集场所施工时未将需要动火施工的区域与使用、营业区之间进行防火分隔的；
商店、公共娱乐场所在营业时间进行动火施工的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f8dcfaf8042b_40 := inBand 1000000 5000000
theorem rule_f8dcfaf8042b_40 (fen : Nat) :
    check_f8dcfaf8042b_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8dcfaf8042b_40 999999, check_f8dcfaf8042b_40 1000000, check_f8dcfaf8042b_40 5000000, check_f8dcfaf8042b_40 5000001) =
    (false, true, true, false) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第四十一条　违反本条例第二十四条第一款规定，占用、堵塞、封闭消防车通道、消防车登高操作场地的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f8dcfaf8042b_41 := inBand 500000 5000000
theorem rule_f8dcfaf8042b_41 (fen : Nat) :
    check_f8dcfaf8042b_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f8dcfaf8042b_41 499999, check_f8dcfaf8042b_41 500000, check_f8dcfaf8042b_41 5000000, check_f8dcfaf8042b_41 5000001) =
    (false, true, true, false) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第四十三条　单位违反本条例第二十六条规定，消防安全标志的设置不符合国家标准、行业标准，或者未保持完好有效的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f8dcfaf8042b_43 := inBand 500000 5000000
theorem rule_f8dcfaf8042b_43 (fen : Nat) :
    check_f8dcfaf8042b_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f8dcfaf8042b_43 499999, check_f8dcfaf8042b_43 500000, check_f8dcfaf8042b_43 5000000, check_f8dcfaf8042b_43 5000001) =
    (false, true, true, false) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文
第二十一条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）在候鸟主要繁殖、栖息的湿地捡拾、非法收售鸟卵以及其他破坏候鸟繁殖、栖息湿地的行为；
（六）擅自向湿地引进、放生外来物种；
（七）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_417873be954a_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_417873be954a_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_417873be954a_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_417873be954a_21, and_assoc]
example : (check_417873be954a_21 false false false false false false false, check_417873be954a_21 false false false false false false true, check_417873be954a_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文
第三十一条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_417873be954a_31 := reached 20250601
theorem rule_417873be954a_31 (d : Nat) (h : check_417873be954a_31 d) (later : Nat) (le : d ≤ later) :
    check_417873be954a_31 later := reached_later h le
example : ¬ check_417873be954a_31 20250531 ∧ check_417873be954a_31 20250601 := by
  unfold check_417873be954a_31 reached
  decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第十三条　建设单位与其选聘的物业服务人签订的前期物业服务合同，应当包括以下内容：
（一）物业服务事项、标准、收费价格和委托代收费事项；
（二）各分项服务的标准（含人员配置）和费用分项测算；
（三）调整物业服务收费的约定；
（四）物业服务质量的评估方式；
（五）物业服务用房的面积和位置；
（六）共用设施设备清册；
（七）利用共有部分开展经营活动的主体、所得收益的核算及分配办法；
（八）违约责任及合同解除的条件；
（九）合同期限；
（十）与前期物业服务有关的其他事项。
建设单位应当自签订前期物业服务合同之日起三十日内，依法到区（市）县物业主管部门备案。
前期物业服务合同应当作为商品房买卖合同的附件。
日数余量 · 「自签订前期物业服务合同之日起三十日内」
-/
def check_588eaf6617b7_13 := remaining .day 30
theorem rule_588eaf6617b7_13 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_588eaf6617b7_13 .day 29, check_588eaf6617b7_13 .day 30, check_588eaf6617b7_13 .day 31, check_588eaf6617b7_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第十四条　新建物业交付使用前，建设单位应当依法向物业服务人移交相关资料，并按照国家有关规定和前期物业服务合同约定，共同对物业管理区域内的物业服务用房、物业共用部位、共用设施设备进行承接查验。实施承接查验的物业，应当具备下列条件：
（一）建设工程竣工验收合格，取得规划、消防、环保等部门出具的认可或者准许使用文件，并报建设行政主管部门备案；
（二）供水、排水、供电、供气、供热、通信、有线电视等公用设施设备按照规划设计要求建成并取得相关部门准许使用的文件，供水、供电、供气、供热已安装独立合格的计量表具；
（三）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等公共设施设备已取得使用合格证书；
（四）物业使用、维护和管理的相关技术资料完整齐全；
（五）车位、车库和物业服务用房等公共配套设施按照规划设计要求建成，并满足功能使用要求；
（六）住宅小区分期交付的，交付的住宅周边场地与施工工地之间设置符合安全要求的隔离设施；交付区域内道路、绿地等公共配套设施按照规划设计要求建成，并满足功能使用要求；
（七）住宅小区整体交付时，教育、邮政、文化体育、医疗卫生、环境卫生、社区服务等公共服务设施已按照规划要求设计建成；
（八）法律、法规和前期物业服务合同约定的其他条件。
全部条件 · 「实施承接查验的物业，应当具备下列条件：」
-/
def check_588eaf6617b7_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_588eaf6617b7_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_588eaf6617b7_14 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_588eaf6617b7_14, and_assoc]
example : (check_588eaf6617b7_14 true true true true true true true true, check_588eaf6617b7_14 true true true true true true true false, check_588eaf6617b7_14 false true true true true true true true) =
    (true, false, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第十五条　承接查验可以邀请区（市）县物业主管部门、街道办事处或者乡镇人民政府参加。承接查验合格的，建设单位应当与物业服务人签订承接查验协议，作为前期物业服务合同的补充协议。
承接查验协议应当载明物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项。未经查验或者查验不合格的，物业服务人不得承接。
物业服务人应当自新建物业交接后三十日内至区（市）县物业主管部门依法办理备案，并于备案后十五日内将备案情况在物业管理区域内显著位置进行不少于七日的公告。
物业服务人应当将承接查验的有关文件、资料和记录及时归档，建立物业承接查验档案，并妥善保管。
日数余量 · 「三十日内」
-/
def check_588eaf6617b7_15 := remaining .day 30
theorem rule_588eaf6617b7_15 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_588eaf6617b7_15 .day 29, check_588eaf6617b7_15 .day 30, check_588eaf6617b7_15 .day 31, check_588eaf6617b7_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十条　筹备组组长应当及时召集并主持筹备组会议，组织筹备组成员依法履行拟定首次业主大会会议审议事项、确定会议表决规则等工作职责，筹备组成员不得委托代理人参加会议。
筹备组会议就相关事项作出的决定，应当经筹备组全体成员过半数同意和签字确认，制作书面记录并存档。
筹备组会议决定应当自作出之日起三日内、首次业主大会会议召开十五日前在物业管理区域内显著位置向全体业主进行不少于七日的公告。业主有异议的，应当在公告期满前以书面形式向筹备组提出，筹备组应当自收到书面意见之日起七日内组织复核，根据复核结果决定是否修改，并书面告知异议人。
日数余量 · 「自作出之日起三日内」
-/
def check_588eaf6617b7_20 := remaining .day 3
theorem rule_588eaf6617b7_20 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_588eaf6617b7_20 .day 2, check_588eaf6617b7_20 .day 3, check_588eaf6617b7_20 .day 4, check_588eaf6617b7_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十一条　筹备组应当自成立之日起六十日内组织召开首次业主大会会议，一百八十日内组织完成首次业主大会会议审议事项的表决工作和选举产生业主委员会，异议处理期间不包括在内。筹备组逾期未完成首次业主大会会议筹备工作的，由街道办事处或者乡镇人民政府书面公告筹备组解散并另行组建。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立。业主大会成立后，筹备组应当将首次业主大会会议形成的会议记录及相关材料移交业主委员会，并自行解散。
日数余量 · 「自成立之日起六十日内」
-/
def check_588eaf6617b7_21 := remaining .day 60
theorem rule_588eaf6617b7_21 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_588eaf6617b7_21 .day 59, check_588eaf6617b7_21 .day 60, check_588eaf6617b7_21 .day 61, check_588eaf6617b7_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第三十条　业主委员会应当自选举产生之日起三十日内依法到街道办事处或者乡镇人民政府办理备案。街道办事处或者乡镇人民政府应当自收到备案资料后十日内出具备案回执，并在出具回执之日起二十日内将备案资料抄送区（市）县物业主管部门及所在地公安机关、居（村）民委员会。业主委员会可以依法刻制业主大会和业主委员会印章，并到金融机构申请开立帐户。
业主委员会任期内备案内容发生变更的，业主委员会应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_588eaf6617b7_30 := remaining .day 30
theorem rule_588eaf6617b7_30 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_588eaf6617b7_30 .day 29, check_588eaf6617b7_30 .day 30, check_588eaf6617b7_30 .day 31, check_588eaf6617b7_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第三十二条　业主委员会委员除不得有《辽宁省物业管理条例》第三十七条第一款规定的行为外，还不得有下列行为：
（一）阻挠业主委员会履行职责；
（二）转移、隐匿、篡改、毁弃或者拒绝提供有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章。
禁止行为 · 「业主委员会委员除不得有《辽宁省物业管理条例》第三十七条第一款规定的行为外，还不得有下列行为：」
-/
def check_588eaf6617b7_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_588eaf6617b7_32 (x1 x2 x3 : Bool) :
    check_588eaf6617b7_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_588eaf6617b7_32, and_assoc]
example : (check_588eaf6617b7_32 false false false, check_588eaf6617b7_32 false false true, check_588eaf6617b7_32 true false false) =
    (false, true, true) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第三十三条　召开业主委员会会议，应当有全体委员半数以上出席。业主委员会委员不能委托代理人参加会议。
业主委员会作出决定应当经全体委员半数以上签字同意，并自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
日数余量 · 「自决定作出之日起三日内」
-/
def check_588eaf6617b7_33 := remaining .day 3
theorem rule_588eaf6617b7_33 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_588eaf6617b7_33 .day 2, check_588eaf6617b7_33 .day 3, check_588eaf6617b7_33 .day 4, check_588eaf6617b7_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第三十八条　业主委员会委员资格的终止，依照《辽宁省物业管理条例》有关规定执行。
业主委员会委员任期内资格终止的，应当自终止之日起三日内移交其保管的档案资料、印章以及业主共有的工作经费、公共收益及其他财物。
日数余量 · 「自终止之日起三日内」
-/
def check_588eaf6617b7_38 := remaining .day 3
theorem rule_588eaf6617b7_38 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_588eaf6617b7_38 .day 2, check_588eaf6617b7_38 .day 3, check_588eaf6617b7_38 .day 4, check_588eaf6617b7_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第五十条　物业服务人的退出和交接，依照《辽宁省物业管理条例》有关规定执行。新聘物业服务人应当自承接物业后三十日内，持物业服务合同、管理规约、物业承接查验协议、查验记录、交接记录以及交接资料清单等到区（市）县物业主管部门办理备案。
日数余量 · 「三十日内」
-/
def check_588eaf6617b7_50 := remaining .day 30
theorem rule_588eaf6617b7_50 (used : Nat) :
    (∃ r : Int, check_588eaf6617b7_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_588eaf6617b7_50 .day 29, check_588eaf6617b7_50 .day 30, check_588eaf6617b7_50 .day 31, check_588eaf6617b7_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第六十九条　违反本条例第十二条规定，建设单位未通过招标投标的方式选聘住宅前期物业服务企业，或者未经批准，擅自采用协议方式选聘住宅前期物业服务人的，由区（市）县物业管理执法部门责令限期改正，给予警告，可以并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_588eaf6617b7_69 := inBand 5000000 10000000
theorem rule_588eaf6617b7_69 (fen : Nat) :
    check_588eaf6617b7_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_588eaf6617b7_69 4999999, check_588eaf6617b7_69 5000000, check_588eaf6617b7_69 10000000, check_588eaf6617b7_69 10000001) =
    (false, true, true, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第七十条　违反本条例第十四条规定，建设单位未向物业服务人移交国家规定的相关资料的，由区（市）县物业管理执法部门责令限期改正；逾期仍不移交相关资料的，对建设单位予以通报，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_588eaf6617b7_70 := inBand 5000000 10000000
theorem rule_588eaf6617b7_70 (fen : Nat) :
    check_588eaf6617b7_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_588eaf6617b7_70 4999999, check_588eaf6617b7_70 5000000, check_588eaf6617b7_70 10000000, check_588eaf6617b7_70 10000001) =
    (false, true, true, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第七十一条　违反本条例第十九条第二款规定，未报送房屋等建筑物面积清册、建筑规划总平面图、业主名册等筹备首次业主大会会议所需的必要资料的，由区（市）县物业管理执法部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_588eaf6617b7_71 := inBand 5000000 10000000
theorem rule_588eaf6617b7_71 (fen : Nat) :
    check_588eaf6617b7_71 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_588eaf6617b7_71 4999999, check_588eaf6617b7_71 5000000, check_588eaf6617b7_71 10000000, check_588eaf6617b7_71 10000001) =
    (false, true, true, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第七十二条　违反本条例第五十五条规定的，由物业管理执法部门按照下列规定予以处罚：
（一）违反第一款第五项规定，使用地锁、石墩、栅栏等障碍物占用公共道路、公共停车泊位停放车辆的，责令限期改正；逾期不改正的，对个人处三千元以上一万元以下罚款，对单位处五万元以上十万元以下罚款；
（二）违反第一款第十项规定，种植果树、蔬菜的，责令限期改正，恢复原状；逾期不恢复原状的，对个人处五千元以上一万元以下罚款，对单位处五万元以上十万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_588eaf6617b7_72 := inBand 300000 1000000
theorem rule_588eaf6617b7_72 (fen : Nat) :
    check_588eaf6617b7_72 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_588eaf6617b7_72 299999, check_588eaf6617b7_72 300000, check_588eaf6617b7_72 1000000, check_588eaf6617b7_72 1000001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第三十七条　实行重点污染物排放总量控制制度。
市及区（市）县生态环境主管部门应当根据上一级人民政府确定的重点污染物排放总量控制计划的要求，结合本行政区域环境容量以及经济社会发展水平，拟定重点污染物排放总量控制计划和实施方案，报本级人民政府批准后组织实施，并在批准后十五日内报上一级生态环境主管部门备案。
市生态环境主管部门可以结合本市环境保护的需要，制定国家、省未作规定的其他污染物的排放总量控制计划，按规定程序报请批准后组织实施。
排污单位应当遵守总量管理相关规定及分解落实到本单位的重点污染物排放总量控制指标。
鼓励开展重点污染物排污权交易。
日数余量 · 「十五日内」
-/
def check_320925f3caed_37 := remaining .day 15
theorem rule_320925f3caed_37 (used : Nat) :
    (∃ r : Int, check_320925f3caed_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_320925f3caed_37 .day 14, check_320925f3caed_37 .day 15, check_320925f3caed_37 .day 16, check_320925f3caed_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第六十一条　对依法应当编制环境影响报告书的建设项目，建设单位应当按照规定在编制时向可能受影响的公众说明情况，充分征求公众意见。建设单位报批的环境影响报告书应当附具对相关意见采纳或者不采纳的说明。
负责审批的生态环境主管部门受理环境影响评价文件后，除涉及国家秘密、商业秘密外，应当通过政府网络信息平台或者其他方式向社会全文公开，征求公众意见。
前款规定的建设项目竣工环境保护验收合格后五个工作日内，除按照国家规定需要保密的情形外，建设单位应当通过政府网络信息平台或者其他方式，向社会公开项目竣工环境保护设施验收报告，公开的期限不得少于二十个工作日。
工作日数余量 · 「五个工作日内」
-/
def check_320925f3caed_61 := remaining .workday 5
theorem rule_320925f3caed_61 (used : Nat) :
    (∃ r : Int, check_320925f3caed_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_320925f3caed_61 .workday 4, check_320925f3caed_61 .workday 5, check_320925f3caed_61 .workday 6, check_320925f3caed_61 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第六十六条　违反本条例第十六条第三款规定，擅自撤销或者变动生态环境主管部门确定的环境质量监测点或者断面的，由生态环境主管部门责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_320925f3caed_66 := inBand 2000000 5000000
theorem rule_320925f3caed_66 (fen : Nat) :
    check_320925f3caed_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_320925f3caed_66 1999999, check_320925f3caed_66 2000000, check_320925f3caed_66 5000000, check_320925f3caed_66 5000001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第六十七条　违反本条例第四十三条第一款规定，在集中供热管网覆盖地区新建、扩建分散燃煤供热锅炉的，由生态环境主管部门组织拆除燃煤供热锅炉，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_320925f3caed_67 := inBand 2000000 20000000
theorem rule_320925f3caed_67 (fen : Nat) :
    check_320925f3caed_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_320925f3caed_67 1999999, check_320925f3caed_67 2000000, check_320925f3caed_67 20000000, check_320925f3caed_67 20000001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第六十九条　违反本条例第四十五条规定，船舶进入本市港口水域国家确定的船舶大气污染排放控制区，使用不符合要求的燃油的，由海事部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_320925f3caed_69 := inBand 1000000 10000000
theorem rule_320925f3caed_69 (fen : Nat) :
    check_320925f3caed_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_320925f3caed_69 999999, check_320925f3caed_69 1000000, check_320925f3caed_69 10000000, check_320925f3caed_69 10000001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第七十条　违反本条例第四十七条第二款规定，利用渗井、渗坑、裂隙、溶洞、雨水管网，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_320925f3caed_70 := inBand 10000000 100000000
theorem rule_320925f3caed_70 (fen : Nat) :
    check_320925f3caed_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_320925f3caed_70 9999999, check_320925f3caed_70 10000000, check_320925f3caed_70 100000000, check_320925f3caed_70 100000001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第七十一条　违反本条例第五十四条第二款规定，每日十二时至十四时、二十时至次日八时，在已竣工使用的住宅楼、商铺、办公楼等建筑物室内进行产生噪声污染装修活动的，由区（市）县人民政府指定的部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_320925f3caed_71 := inBand 20000 100000
theorem rule_320925f3caed_71 (fen : Nat) :
    check_320925f3caed_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_320925f3caed_71 19999, check_320925f3caed_71 20000, check_320925f3caed_71 100000, check_320925f3caed_71 100001) =
    (false, true, true, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第七十二条　违反本条例第六十一条第三款规定，建设单位未向社会公开项目竣工环境保护设施验收报告的，由生态环境主管部门或其他负有环境保护监督管理职责的部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_320925f3caed_72 := inBand 5000000 20000000
theorem rule_320925f3caed_72 (fen : Nat) :
    check_320925f3caed_72 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_320925f3caed_72 4999999, check_320925f3caed_72 5000000, check_320925f3caed_72 20000000, check_320925f3caed_72 20000001) =
    (false, true, true, false) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第五十六条　单位和个人有权对违反生活垃圾分类管理规定的行为向所在地区（市）县人民政府生活垃圾分类管理主管部门投诉、举报。
区（市）县人民政府生活垃圾分类管理主管部门应当向社会公布投诉、举报受理方式和电话。接到投诉、举报后，应当按照规定及时处理并在七个工作日内向投诉、举报人反馈处理结果。
工作日数余量 · 「七个工作日内」
-/
def check_4f9a76a581cd_56 := remaining .workday 7
theorem rule_4f9a76a581cd_56 (used : Nat) :
    (∃ r : Int, check_4f9a76a581cd_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_4f9a76a581cd_56 .workday 6, check_4f9a76a581cd_56 .workday 7, check_4f9a76a581cd_56 .workday 8, check_4f9a76a581cd_56 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第五十九条　违反本条例第二十一条第一款规定，生产经营者未遵守限制商品过度包装的强制性标准的，由市及区（市）县人民政府市场监督管理主管部门或者有关部门责令改正；拒不改正的，处五千元以上二万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4f9a76a581cd_59 := inBand 500000 2000000
theorem rule_4f9a76a581cd_59 (fen : Nat) :
    check_4f9a76a581cd_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4f9a76a581cd_59 499999, check_4f9a76a581cd_59 500000, check_4f9a76a581cd_59 2000000, check_4f9a76a581cd_59 2000001) =
    (false, true, true, false) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第六十条　违反本条例第三十三条规定，有下列行为之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：
（一）产生生活垃圾的单位和个人未在指定地点分类投放生活垃圾的，责令改正；情节严重的，对单位处十万元以上五十万元以下罚款，对个人处二百元以上五百元以下罚款；
（二）随意倾倒、抛撒、堆放或者焚烧生活垃圾，责令改正，对单位处十万元以上五十万元以下罚款，对个人处二百元以上五百元以下罚款，有违法所得的，没收违法所得。
任一情形 · 「违反本条例第三十三条规定，有下列行为之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：」
-/
def check_4f9a76a581cd_60 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4f9a76a581cd_60 (x1 x2 : Bool) :
    check_4f9a76a581cd_60 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4f9a76a581cd_60]
example : (check_4f9a76a581cd_60 false false, check_4f9a76a581cd_60 false true, check_4f9a76a581cd_60 true false) =
    (false, true, true) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第六十一条　生活垃圾收集、运输、处置单位有下列情形之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：
（一）违反本条例第三十八条第一款规定，擅自停业、歇业的，责令改正，并可处一万元以上三万元以下罚款；
（二）违反本条例第四十三条第一款规定，擅自停业、歇业的，责令改正，并可处五万元以上十万元以下罚款。
任一情形 · 「生活垃圾收集、运输、处置单位有下列情形之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：」
-/
def check_4f9a76a581cd_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4f9a76a581cd_61 (x1 x2 : Bool) :
    check_4f9a76a581cd_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4f9a76a581cd_61]
example : (check_4f9a76a581cd_61 false false, check_4f9a76a581cd_61 false true, check_4f9a76a581cd_61 true false) =
    (false, true, true) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第六十二条　违反本条例第四十条规定，有下列行为之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：
（一）生活垃圾收集、运输作业车辆、船舶未做到密闭整洁的，责令改正，并可处以五千元以上三万元以下罚款；
（二）未将餐厨垃圾交由具备法定资质条件的单位进行处理的，责令改正，对单位处以二十万元以上一百万元以下罚款，对个人处二百元以上五百元以下罚款；有违法所得的，没收违法所得；
（三）在运输过程中沿途丢弃、遗撒生活垃圾的，责令改正，对单位处十万元以上五十万元以下罚款，对个人处二百元以上五百元以下罚款；有违法所得的，没收违法所得。
任一情形 · 「违反本条例第四十条规定，有下列行为之一的，由市及区（市）县人民政府生活垃圾分类管理主管部门按照下列规定处罚：」
-/
def check_4f9a76a581cd_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f9a76a581cd_62 (x1 x2 x3 : Bool) :
    check_4f9a76a581cd_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f9a76a581cd_62, and_assoc]
example : (check_4f9a76a581cd_62 false false false, check_4f9a76a581cd_62 false false true, check_4f9a76a581cd_62 true false false) =
    (false, true, true) := by decide

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文
第三十七条　违反本条例第十九条规定，畜禽养殖场、养殖小区、养殖专业户、养殖散户未建立畜禽养殖污染防治台账的，由市人民政府生态环境主管部门责令限期改正；逾期拒不改正的，对畜禽养殖场、养殖小区处二千元以上一万元以下罚款，对养殖专业户、养殖散户处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2ee7efad73e6_37 := inBand 200000 1000000
theorem rule_2ee7efad73e6_37 (fen : Nat) :
    check_2ee7efad73e6_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2ee7efad73e6_37 199999, check_2ee7efad73e6_37 200000, check_2ee7efad73e6_37 1000000, check_2ee7efad73e6_37 1000001) =
    (false, true, true, false) := by decide

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文
第三十八条　违反本条例第二十七条规定，畜禽养殖专业户、养殖散户未及时收集、贮存、清运粪便、污水等畜禽养殖废弃物或者向环境排放未经处理的畜禽养殖废弃物的，由市人民政府生态环境主管部门责令限期改正；逾期拒不改正的，对畜禽养殖专业户处三百元以上三千元以下罚款，对养殖散户处一百元以上一千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_2ee7efad73e6_38 := inBand 30000 300000
theorem rule_2ee7efad73e6_38 (fen : Nat) :
    check_2ee7efad73e6_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_2ee7efad73e6_38 29999, check_2ee7efad73e6_38 30000, check_2ee7efad73e6_38 300000, check_2ee7efad73e6_38 300001) =
    (false, true, true, false) := by decide

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文
第三十二条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_7c7a67370032_32 := reached 20251201
theorem rule_7c7a67370032_32 (d : Nat) (h : check_7c7a67370032_32 d) (later : Nat) (le : d ≤ later) :
    check_7c7a67370032_32 later := reached_later h le
example : ¬ check_7c7a67370032_32 20251130 ∧ check_7c7a67370032_32 20251201 := by
  unfold check_7c7a67370032_32 reached
  decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第三十二条　社会信用主体有下列行为之一的，应当将其列入严重失信主体名单，通过“信用中国（辽宁大连）”网站向社会披露：
（一）严重危害人民群众身体健康和生命安全的行为；
（二）严重破坏市场公平竞争秩序和社会正常秩序的行为；
（三）拒不履行法定义务且严重影响司法机关和行政机关公信力的行为；
（四）拒不履行国防义务，拒绝、逃避兵役，拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造，危害国防利益，破坏国防设施等行为；
（五）法律、法规或者国家有关规定确定的其他应当列入严重失信名单的行为。
任一情形 · 「社会信用主体有下列行为之一的，应当将其列入严重失信主体名单，通过“信用中国（辽宁大连）”网站向社会披露：」
-/
def check_d15e3820234d_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d15e3820234d_32 (x1 x2 x3 x4 x5 : Bool) :
    check_d15e3820234d_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d15e3820234d_32, and_assoc]
example : (check_d15e3820234d_32 false false false false false, check_d15e3820234d_32 false false false false true, check_d15e3820234d_32 true false false false false) =
    (false, true, true) := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第四十一条　社会信用主体认为其社会信用信息的归集、采集、存储、披露或者使用有下列情形之一的，有权向市公共信用信息工作机构、公共信用信息提供主体、信用服务机构提出异议：
（一）存在错误、遗漏信息的；
（二）侵犯其商业秘密、个人隐私或者其他合法权益的；
（三）法律、法规规定的其他情形。
任一情形 · 「社会信用主体认为其社会信用信息的归集、采集、存储、披露或者使用有下列情形之一的，有权向市公共信用信息工作机构、公共信用信息提供主体、信用服务机构提出异议：」
-/
def check_d15e3820234d_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d15e3820234d_41 (x1 x2 x3 : Bool) :
    check_d15e3820234d_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d15e3820234d_41, and_assoc]
example : (check_d15e3820234d_41 false false false, check_d15e3820234d_41 false false true, check_d15e3820234d_41 true false false) =
    (false, true, true) := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第四十三条　社会信用主体的公共信用信息向市公共信用信息管理平台归集后，据以认定其失信状态的行政行为被行政机关自行更正或者被复议机关决定撤销、人民法院判决撤销的，原公共信用信息提供主体应当及时告知市公共信用信息工作机构。市公共信用信息工作机构应当在收到该告知之日起的三个工作日内，在公示的信用档案中进行相应变更或删除该信息。
工作日数余量 · 「三个工作日内」
-/
def check_d15e3820234d_43 := remaining .workday 3
theorem rule_d15e3820234d_43 (used : Nat) :
    (∃ r : Int, check_d15e3820234d_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d15e3820234d_43 .workday 2, check_d15e3820234d_43 .workday 3, check_d15e3820234d_43 .workday 4, check_d15e3820234d_43 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第五十九条　市场信用信息提供主体及其工作人员违反本条例规定，有下列行为之一的，由社会信用主管部门或者法律、法规规定的部门责令改正，对单位处五万元以上五十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款；有违法所得的，没收违法所得：
未经信用主体同意，采集的市场信用信息涉及个人信息的；
通过虚假宣传、承诺评价等级等方式承揽业务，或者对信用主体进行虚假评级评价的；
未按规定对异议信息进行核查和处理的；
（四）侵害信用主体合法权益的其他行为。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d15e3820234d_59 := inBand 5000000 50000000
theorem rule_d15e3820234d_59 (fen : Nat) :
    check_d15e3820234d_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d15e3820234d_59 4999999, check_d15e3820234d_59 5000000, check_d15e3820234d_59 50000000, check_d15e3820234d_59 50000001) =
    (false, true, true, false) := by decide

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文
第三十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7ac28435bc4a_37 := reached 20250301
theorem rule_7ac28435bc4a_37 (d : Nat) (h : check_7ac28435bc4a_37 d) (later : Nat) (le : d ≤ later) :
    check_7ac28435bc4a_37 later := reached_later h le
example : ¬ check_7ac28435bc4a_37 20250228 ∧ check_7ac28435bc4a_37 20250301 := by
  unfold check_7ac28435bc4a_37 reached
  decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第四十五条　禁止下列危害轨道交通设施的行为：
（一）非紧急状态下动用紧急装置；
（二）损坏车辆、隧道、轨道、线网、路基、车站、桥梁等设施设备；
（三）损坏和干扰机电设备、电缆和通信信号系统；
（四）污损安全、消防、疏散导向、站牌等标志，防护监视等设备；
（五）危害轨道交通设施的其他行为。
禁止行为 · 「禁止下列危害轨道交通设施的行为：」
-/
def check_146540e08c10_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_146540e08c10_45 (x1 x2 x3 x4 x5 : Bool) :
    check_146540e08c10_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_146540e08c10_45, and_assoc]
example : (check_146540e08c10_45 false false false false false, check_146540e08c10_45 false false false false true, check_146540e08c10_45 true false false false false) =
    (false, true, true) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第五十二条　违反本条例规定，轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构责令限期改正，逾期未改正的，处一千元以上五千元以下罚款：
（一）违反本条例第二十五条规定，安排未经培训合格的工作人员上岗或者未在车站配备急救箱的；
（二）违反本条例第二十六条、第二十七条规定，未在车站周边、车站出入口以及车站内醒目位置设置轨道交通导向标识、安全标识等运营服务标志的，未保持车站、车厢等公共场所卫生整洁，保持轨道交通车站、出入口、通道畅通的；
（三）违反本条例第二十八条规定，未在车站醒目位置公布首末班车行车时刻、运行状况及换乘指示的；
（四）违反本条例第三十六条规定，未建立投诉受理制度或者未按规定时间作出答复的。
任一情形 · 「违反本条例规定，轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构责令限期改正，逾期未改正的，处一千元以上五千元以下罚款：」
-/
def check_146540e08c10_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_146540e08c10_52 (x1 x2 x3 x4 : Bool) :
    check_146540e08c10_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_146540e08c10_52, and_assoc]
example : (check_146540e08c10_52 false false false false, check_146540e08c10_52 false false false true, check_146540e08c10_52 true false false false) =
    (false, true, true) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第五十四条　违反本条例第三十四条第一项、第二项、第六项至第十三项规定的，轨道交通运营单位应当对行为人进行劝阻和制止，责令其改正，拒不改正的，由轨道交通运营单位处五十元以上二百元以下罚款。
违反本条例第三十四条第三项、第四项、第五项规定的，轨道交通运营单位有权对行为人进行劝阻和制止，并移交公安机关依法处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_146540e08c10_54 := inBand 5000 20000
theorem rule_146540e08c10_54 (fen : Nat) :
    check_146540e08c10_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_146540e08c10_54 4999, check_146540e08c10_54 5000, check_146540e08c10_54 20000, check_146540e08c10_54 20001) =
    (false, true, true, false) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第五十六条　违反本条例规定，轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构给予警告，责令限期改正，可并处三千元以上一万元以下罚款：
（一）违反本条例第三十八条规定，未设置逃生、防汛、防爆、防护监视、救援等器材和设备，并确保完好的；
（二）违反本条例第三十九条规定，未按照规定定期检查和及时维护城市轨道交通设施的；
（三）违反本条例第四十七条规定，未按照规定制定运营突发事件应急预案的。
任一情形 · 「违反本条例规定，轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构给予警告，责令限期改正，可并处三千元以上一万元以下罚款：」
-/
def check_146540e08c10_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_146540e08c10_56 (x1 x2 x3 : Bool) :
    check_146540e08c10_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_146540e08c10_56, and_assoc]
example : (check_146540e08c10_56 false false false, check_146540e08c10_56 false false true, check_146540e08c10_56 true false false) =
    (false, true, true) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第五十七条　违反本条例第四十二条规定，有下列行为之一的，由轨道交通运营管理机构给予警告，责令限期改正，可并处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；情节严重，构成犯罪的，依法追究刑事责任：
（一）在轨道交通控制保护区内进行作业的单位未制定安全防护方案，或者未征得轨道交通运营单位同意的；
（二）轨道交通运营单位对轨道交通进行扩建、改建和设施改造时，未制定安全防护方案的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_146540e08c10_57 := inBand 1000000 3000000
theorem rule_146540e08c10_57 (fen : Nat) :
    check_146540e08c10_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_146540e08c10_57 999999, check_146540e08c10_57 1000000, check_146540e08c10_57 3000000, check_146540e08c10_57 3000001) =
    (false, true, true, false) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第五十九条　轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构给予警告，责令限期改正，可并处三千元以上一万元以下罚款：
（一）违反本条例第四十九条规定，在客流量激增危及安全运营时，未采取限制客流量的临时措施的；
（二）违反本条例第五十条规定，暂时停止运营时，未向轨道交通运营行政主管部门报告，并及时向社会公告的。
任一情形 · 「轨道交通运营单位有下列行为之一的，由轨道交通运营管理机构给予警告，责令限期改正，可并处三千元以上一万元以下罚款：」
-/
def check_146540e08c10_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_146540e08c10_59 (x1 x2 : Bool) :
    check_146540e08c10_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_146540e08c10_59]
example : (check_146540e08c10_59 false false, check_146540e08c10_59 false true, check_146540e08c10_59 true false) =
    (false, true, true) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第六十三条　本条例自2015年8月1日起施行。
施行日 · 「本条例自2015年8月1日起施行。」
-/
def check_146540e08c10_63 := reached 20150801
theorem rule_146540e08c10_63 (d : Nat) (h : check_146540e08c10_63 d) (later : Nat) (le : d ≤ later) :
    check_146540e08c10_63 later := reached_later h le
example : ¬ check_146540e08c10_63 20150731 ∧ check_146540e08c10_63 20150801 := by
  unfold check_146540e08c10_63 reached
  decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文
第二十三条　禁止下列危害通信基础设施安全的行为：
（一）盗窃、损毁、哄抢通信基础设施；
（二）擅自改动或者迁移他人的通信线路以及其他通信基础设施；
（三）擅自接入通信供电系统；
（四）在依法划定的通信基础设施安全保护范围内挖沙、采石、取土、堆土、钻探、打桩、挖沟，修建粪池、牲畜圈、沼气池等；
（五）在有地下管道、通信光缆、电缆标志的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（六）在危及通信基础设施安全的范围内烧荒、爆破、堆放或者停放易燃易爆物品；
（七）在通信基础设施上附挂物体、攀附农作物、拴系牲畜、攀爬杆塔；
（八）涂改、移动、拆除或者损毁通信基础设施安全警示标志、保护设施；
（九）法律法规规定的其他危害通信基础设施安全的行为。
禁止行为 · 「禁止下列危害通信基础设施安全的行为：」
-/
def check_b27b22a96bca_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b27b22a96bca_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b27b22a96bca_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b27b22a96bca_23, and_assoc]
example : (check_b27b22a96bca_23 false false false false false false false false false, check_b27b22a96bca_23 false false false false false false false false true, check_b27b22a96bca_23 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文
第二十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_b27b22a96bca_28 := reached 20251001
theorem rule_b27b22a96bca_28 (d : Nat) (h : check_b27b22a96bca_28 d) (later : Nat) (le : d ≤ later) :
    check_b27b22a96bca_28 later := reached_later h le
example : ¬ check_b27b22a96bca_28 20250930 ∧ check_b27b22a96bca_28 20251001 := by
  unfold check_b27b22a96bca_28 reached
  decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第十七条　邮政企业停止办理或者限制办理邮政普遍服务和特殊服务业务，应当向市邮政管理部门提出申请；市邮政管理部门在收到申请之日起二十日内作出批准或者不予批准的决定。邮政企业应当至迟在正式停业前三日向社会公告。
因不可抗力或者其他特殊原因暂时停止办理或者限制办理的，邮政企业应当及时公告，采取相应的补救措施，并在二十四小时内向市邮政管理部门报告。不可抗力或者其他特殊原因消除后，应当立即恢复办理邮政业务。
日数余量 · 「二十日内」
-/
def check_282d85aeb833_17 := remaining .day 20
theorem rule_282d85aeb833_17 (used : Nat) :
    (∃ r : Int, check_282d85aeb833_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_282d85aeb833_17 .day 19, check_282d85aeb833_17 .day 20, check_282d85aeb833_17 .day 21, check_282d85aeb833_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第二十一条　邮政企业及其从业人员不得有下列行为：
（一）故意延误投递邮件；
（二）限定或者指定用户使用高资费邮政业务或者搭售其他商品；
（三）转让、出借、出租带有邮政专用标志的车辆；
（四）擅自改变邮政设施使用用途；
（五）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_282d85aeb833_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_282d85aeb833_21 (x1 x2 x3 x4 x5 : Bool) :
    check_282d85aeb833_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_282d85aeb833_21, and_assoc]
example : (check_282d85aeb833_21 false false false false false, check_282d85aeb833_21 false false false false true, check_282d85aeb833_21 true false false false false) =
    (false, true, true) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第二十三条　邮政企业应当建立服务投诉制度。对用户的投诉，应当及时处理，并在接到投诉之日起三十日内答复用户。
日数余量 · 「三十日内」
-/
def check_282d85aeb833_23 := remaining .day 30
theorem rule_282d85aeb833_23 (used : Nat) :
    (∃ r : Int, check_282d85aeb833_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_282d85aeb833_23 .day 29, check_282d85aeb833_23 .day 30, check_282d85aeb833_23 .day 31, check_282d85aeb833_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第二十四条　在本市范围内经营快递业务的企业，应当依法取得快递业务经营许可，并在工商注册登记之日起二十日内到市邮政管理部门备案。
市邮政管理部门应当定期向社会公布本市取得快递业务经营许可的企业名录。
日数余量 · 「二十日内」
-/
def check_282d85aeb833_24 := remaining .day 20
theorem rule_282d85aeb833_24 (used : Nat) :
    (∃ r : Int, check_282d85aeb833_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_282d85aeb833_24 .day 19, check_282d85aeb833_24 .day 20, check_282d85aeb833_24 .day 21, check_282d85aeb833_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第二十五条　以加盟方式经营快递业务的，被加盟人和加盟人应当在取得快递业务经营许可后订立书面协议，明确双方权利义务，加盟人应当自协议签订之日起十五日内到市邮政管理部门备案。
日数余量 · 「自协议签订之日起十五日内」
-/
def check_282d85aeb833_25 := remaining .day 15
theorem rule_282d85aeb833_25 (used : Nat) :
    (∃ r : Int, check_282d85aeb833_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_282d85aeb833_25 .day 14, check_282d85aeb833_25 .day 15, check_282d85aeb833_25 .day 16, check_282d85aeb833_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第四十条　邮政企业提供的邮政普遍服务不符合邮政普遍服务标准的，由市邮政管理部门责令限期改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_282d85aeb833_40 := inBand 1000000 5000000
theorem rule_282d85aeb833_40 (fen : Nat) :
    check_282d85aeb833_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_282d85aeb833_40 999999, check_282d85aeb833_40 1000000, check_282d85aeb833_40 5000000, check_282d85aeb833_40 5000001) =
    (false, true, true, false) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第四十一条　快递企业经营快递业务不符合快递服务标准，由市邮政管理部门责令改正，严重损害用户利益的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_282d85aeb833_41 := inBand 500000 3000000
theorem rule_282d85aeb833_41 (fen : Nat) :
    check_282d85aeb833_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_282d85aeb833_41 499999, check_282d85aeb833_41 500000, check_282d85aeb833_41 3000000, check_282d85aeb833_41 3000001) =
    (false, true, true, false) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第四十二条　违反本条例第十七条规定，邮政企业未经市邮政管理部门批准，停止办理或者限制办理普遍服务业务和特殊服务业务的，或者撤销提供邮政普遍服务的邮政营业场所的，由市邮政管理部门责令限期改正，可以处二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_282d85aeb833_42 := inBand 2000000 10000000
theorem rule_282d85aeb833_42 (fen : Nat) :
    check_282d85aeb833_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_282d85aeb833_42 1999999, check_282d85aeb833_42 2000000, check_282d85aeb833_42 10000000, check_282d85aeb833_42 10000001) =
    (false, true, true, false) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第四十三条　违反本条例第二十一条第（二）项规定，限定或者指定用户使用高资费邮政业务或者搭售其他商品的，由市邮政管理部门责令限期改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_282d85aeb833_43 := inBand 1000000 5000000
theorem rule_282d85aeb833_43 (fen : Nat) :
    check_282d85aeb833_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_282d85aeb833_43 999999, check_282d85aeb833_43 1000000, check_282d85aeb833_43 5000000, check_282d85aeb833_43 5000001) =
    (false, true, true, false) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第四十四条　违反本条例第二十二条第二款规定，邮政企业、快递企业违法使用在服务过程中知悉的用户信息，尚不构成犯罪的，由市邮政管理部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；对快递企业，市邮政管理部门还可以责令停业整顿。
邮政企业、快递企业从业人员有前款规定的违法行为，尚不构成犯罪的，由市邮政管理部门责令改正，没收违法所得，并处五千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_282d85aeb833_44 := inBand 1000000 5000000
theorem rule_282d85aeb833_44 (fen : Nat) :
    check_282d85aeb833_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_282d85aeb833_44 999999, check_282d85aeb833_44 1000000, check_282d85aeb833_44 5000000, check_282d85aeb833_44 5000001) =
    (false, true, true, false) := by decide

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文
第三十条　本条例自2011年9月1日起施行。
施行日 · 「本条例自2011年9月1日起施行。」
-/
def check_5dda7c4c56ac_30 := reached 20110901
theorem rule_5dda7c4c56ac_30 (d : Nat) (h : check_5dda7c4c56ac_30 d) (later : Nat) (le : d ≤ later) :
    check_5dda7c4c56ac_30 later := reached_later h le
example : ¬ check_5dda7c4c56ac_30 20110831 ∧ check_5dda7c4c56ac_30 20110901 := by
  unfold check_5dda7c4c56ac_30 reached
  decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文
第三十四条　违反本条例的行为，由港口主管部门按照下列规定处罚：
（一）违反第八条第一款、第三款，第九条第一款或者第十一条的规定，未经依法批准使用、临时使用，或者未按照批准的用途使用港口岸线，以及未经依法批准新建、改建、扩建建设项目及其相关配套设施的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款，申请人民法院强制拆除违法建设的设施。
（二）违反第八条第一款规定，取得港口岸线使用权后未按规定投入开发建设的，责令限期改正；逾期不改正的，收回港口岸线使用权。
（三）违反第九条第三款规定，临时使用港口岸线建设永久性设施或者使用期限届满时不拆除临时性设施的，责令限期拆除；逾期不拆除的，处五千元以上二万元以下罚款。
（四）违反第十四条第一款、第二款规定，未经依法批准从事港口经营或者变更经营范围的，责令停止经营，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；违法所得不足十万元的，处五万元以上二十万元以下罚款。
（五）违反第十七条第一款规定，未按照市或者区（市）县人民政府的指令优先安排抢险物资、救灾物资、国防建设急需物资作业的，责令改正，造成严重后果的，吊销港口经营许可证。
（六）违反第二十三条、第三十条、第三十二条第一款有关安全生产规定，情节严重的，可以吊销港口经营许可证。
（七）违反第二十七条规定，未经依法批准建设或者改建、扩建危险货物作业场所、实施卫生除害处理的专用场所的，责令停止建设或者使用，限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_073d63c669fb_34 := inBand 500000 5000000
theorem rule_073d63c669fb_34 (fen : Nat) :
    check_073d63c669fb_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_073d63c669fb_34 499999, check_073d63c669fb_34 500000, check_073d63c669fb_34 5000000, check_073d63c669fb_34 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
